;;; typst.el -*- lexical-binding: t; -*-

(defconst firman/typst-indent-width 2
  "Number of spaces for Typst indentation and formatting.")

(after! treesit
  ;; Doom's generated profile uses a different user-emacs-directory.
  (add-to-list 'treesit-extra-load-path (expand-file-name "tree-sitter" doom-emacs-dir)))

(defun firman/typst-root (file)
  "Return the compilation root for FILE."
  (let ((directory (file-name-directory file))
        (override (getenv "TYPST_ROOT")))
    (expand-file-name
     (if (and override (not (string-empty-p override)))
         override
       (or (locate-dominating-file
            directory
            (lambda (parent)
              (or (file-exists-p (expand-file-name "typst.toml" parent))
                  (file-exists-p (expand-file-name ".git" parent)))))
           directory)))))

(defun firman/typst-tinymist ()
  "Find the installed Tinymist executable."
  (or (executable-find "tinymist")
      (let ((local (expand-file-name "~/.local/bin/tinymist")))
        (when (file-executable-p local) local))))

(defun firman/typst-compile-options ()
  "Set Typst's root after reading any main-file setting."
  (when-let* ((file (typst-ts-compile-get-target-file)))
    (let ((root (firman/typst-root file)))
      (setq-local lsp-typst-root-path root
                  typst-ts-common-options
                  (list "--root" (shell-quote-argument root))))))

(defun firman/typst-format-on-save ()
  "Format with Tinymist when it has registered document formatting."
  (when (and (bound-and-true-p lsp-managed-mode)
             (lsp-feature? "textDocument/formatting"))
    (with-demoted-errors "Typst formatting failed: %S"
      (lsp-format-buffer))))

(defun firman/typst-setup ()
  "Prepare a Typst buffer for editing and compilation."
  (when-let* ((compiler (or (executable-find "typst")
                            (let ((local (expand-file-name "~/.cargo/bin/typst")))
                              (when (file-executable-p local) local)))))
    ;; The mode passes the executable to a shell command.
    (setq-local typst-ts-compile-executable-location (shell-quote-argument compiler)))
  (add-hook 'before-save-hook #'firman/typst-format-on-save nil t)
  (add-hook 'hack-local-variables-hook #'firman/typst-compile-options 80 t)
  (add-hook 'hack-local-variables-hook #'lsp! 90 t))

(defun firman/typst-view-pdf (file)
  "Open the compiled Typst PDF FILE in Emacs."
  (unless (and file (file-readable-p file))
    (user-error "Compile the Typst document first"))
  (find-file-other-window file))

(defun firman/typst-compile ()
  "Compile the current Typst document to PDF."
  (interactive)
  (firman/typst-compile-options)
  (typst-ts-compile))

(defvar-local firman/typst-preview-process nil)

(defun firman/typst-stop-preview ()
  "Stop the live preview attached to this source buffer."
  (when (process-live-p firman/typst-preview-process)
    (delete-process firman/typst-preview-process))
  (setq firman/typst-preview-process nil))

(defun firman/typst-toggle-preview ()
  "Start or stop Tinymist's browser preview for this Typst document."
  (interactive)
  (if (process-live-p firman/typst-preview-process)
      (progn (firman/typst-stop-preview) (message "Typst preview stopped"))
    (let* ((file (or (typst-ts-compile-get-target-file)
                     (user-error "Save the Typst document first")))
           (tinymist (or (firman/typst-tinymist)
                         (user-error "Tinymist executable not found")))
           (log (generate-new-buffer (format "*Typst preview: %s*" (file-name-nondirectory file)))))
      (when (buffer-modified-p) (save-buffer))
      (setq firman/typst-preview-process
            (make-process
             :name "typst-preview"
             :buffer log
             :command (list tinymist "preview" "--open"
                            "--data-plane-host" "127.0.0.1:0"
                            "--control-plane-host" "127.0.0.1:0"
                            "--root" (firman/typst-root file) file)
             :noquery t
             :sentinel (lambda (process _event)
                         (when (and (eq (process-status process) 'exit)
                                    (not (zerop (process-exit-status process))))
                           (display-buffer (process-buffer process))))))
      (add-hook 'kill-buffer-hook #'firman/typst-stop-preview nil t)
      (add-hook 'change-major-mode-hook #'firman/typst-stop-preview nil t)
      (message "Starting Typst preview"))))

(use-package! typst-ts-mode
  :mode "\\.typ\\'"
  :hook (typst-ts-mode . firman/typst-setup)
  :init
  (set-indent-vars! 'typst-ts-mode 'typst-ts-indent-offset)
  (add-to-list '+whitespace-guess-excluded-modes 'typst-ts-mode)
  ;; Doom's Apheleia bridge only checks capabilities advertised at startup.
  (unless (eq +format-on-save-disabled-modes t)
    (add-to-list '+format-on-save-disabled-modes 'typst-ts-mode))
  :config
  (setq typst-ts-indent-offset firman/typst-indent-width
        typst-ts-preview-function #'firman/typst-view-pdf)
  (map! :map typst-ts-mode-map
        :localleader
        :desc "Compile PDF" "c" #'firman/typst-compile
        :desc "View compiled PDF" "v" #'typst-ts-preview
        :desc "Toggle live preview" "p" #'firman/typst-toggle-preview
        :desc "Format buffer" "f" #'lsp-format-buffer
        :desc "Set main file" "m" #'typst-ts-main-file-ask))

;; Use the Tinymist client already provided by lsp-mode.
(after! lsp-typst
  (setq lsp-typst-formatter-indent-size firman/typst-indent-width)
  (when-let* ((tinymist (firman/typst-tinymist)))
    (setq lsp-typst-server-command (list tinymist))))
