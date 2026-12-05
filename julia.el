;;; julia.el -*- lexical-binding: t; -*-

(defconst firman/juliaup-executable (expand-file-name "~/.juliaup/bin/julia"))

;; Share the Mason server and its version/receipt-checked sysimage with Neovim.
(defconst firman/julia-nvim-data
  (expand-file-name "nvim/" (or (getenv "XDG_DATA_HOME") "~/.local/share/")))

(defconst firman/julia-mason-executable
  (expand-file-name "mason/bin/julia-lsp" firman/julia-nvim-data))

(defconst firman/julia-nvim-wrapper
  (expand-file-name "nvim/scripts/julials-julia"
                    (or (getenv "XDG_CONFIG_HOME") "~/.config/")))

(defun firman/julia-lsp-available-p ()
  (and (file-executable-p firman/julia-mason-executable)
       (file-executable-p firman/julia-nvim-wrapper)
       (file-executable-p firman/juliaup-executable)))

(defun firman/julia-lsp-command ()
  "Launch the Neovim Julia language server for the nearest Julia project."
  (let ((project
         (locate-dominating-file
          default-directory
          (lambda (dir)
            (or (file-exists-p (expand-file-name "Project.toml" dir))
                (file-exists-p (expand-file-name "JuliaProject.toml" dir)))))))
    (list "env"
          (concat "PATH=" (directory-file-name (file-name-directory firman/juliaup-executable))
                  path-separator (getenv "PATH"))
          "JULIAUP_CHANNEL=1.12"
          (concat "JULIA_LSP_JULIA_BIN=" firman/julia-nvim-wrapper)
          (concat "NVIM_JULIALS_SYSIMAGE_DIR="
                  (expand-file-name "julials-sysimages" firman/julia-nvim-data))
          firman/julia-mason-executable
          ;; locate-dominating-file abbreviates paths under the home directory.
          (directory-file-name (expand-file-name (or project default-directory))))))

(after! lsp-mode
  (dolist (mode '(julia-mode julia-ts-mode))
    (add-to-list 'lsp-language-id-configuration (cons mode "julia")))
  (lsp-register-client
   (make-lsp-client
    :new-connection (lsp-stdio-connection #'firman/julia-lsp-command
                                         #'firman/julia-lsp-available-p)
    :major-modes '(julia-mode julia-ts-mode)
    :priority 1
    :server-id 'firman-julia-mason)))

(after! julia-repl
  ;; The language-server sysimage contains server packages. Use the regular
  ;; Juliaup executable and current project when evaluating user code.
  (when (file-executable-p firman/juliaup-executable)
    (setf (alist-get 'default julia-repl-executable-records)
          (list firman/juliaup-executable)))
  (setq-default julia-repl-switches "--project=@."))

(map! :after julia-repl
      :map (julia-mode-map julia-ts-mode-map)
      :localleader
      :desc "Open Julia REPL" "'" #'+julia/open-repl
      :desc "Send buffer" "e b" #'julia-repl-send-buffer
      :desc "Send line or region" "e e" #'julia-repl-send-region-or-line)
