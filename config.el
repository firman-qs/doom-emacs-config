;;; $DOOMDIR/config.el -*- lexical-binding: t; -*-
(setq frame-title-format "Hahaha Hehehe Emacs")

;; Whenever you reconfigure a package, make sure to wrap your config in an
;; `with-eval-after-load' block, otherwise Doom's defaults may override your
;; settings. E.g.
;;
;;   (with-eval-after-load 'PACKAGE
;;     (setq x y))
;;
;; The exceptions to this rule:
;;
;;   - Setting file/directory variables (like `org-directory')
;;   - Setting variables which explicitly tell you to set them before their
;;     package is loaded (see 'C-h v VARIABLE' to look them up).
;;   - Setting doom variables (which start with 'doom-' or '+').
;;
;; Here are some additional functions/macros that will help you configure Doom.
;;
;; - `load!' for loading external *.el files relative to this one
;; - `add-load-path!' for adding directories to the `load-path', relative to
;;   this file. Emacs searches the `load-path' when you load packages with
;;   `require' or `use-package'.
;; - `map!' for binding new keys
;;
;; To get information about any of these functions/macros, move the cursor over
;; the highlighted symbol at press 'K' (non-evil users must press 'C-c c k').
;; This will open documentation for it, including demos of how they are used.
;; Alternatively, use `C-h o' to look up a symbol (functions, variables, faces,
;; etc).
;;
;; You can also try 'gd' (or 'C-c c d') to jump to their definition and see how
;; they are implemented.

;; There are two ways to load a theme. Both assume the theme is installed and
;; available. You can either set `doom-theme' or manually load a theme with the
;; `load-theme' function. Specify both a dark and light theme, like so and Doom
;; will choose which one to load based on your system light/dark setting:
;;
;;   (setq doom-theme '(doom-one   . doom-one-light))   ; (DARK . LIGHT)
;;
;; If you want more pro-active theme switching based on OS light/dark mode, look
;; up the `auto-dark' package.
(setq doom-theme 'modus-vivendi-focus-mono)

(setq modus-vivendi-palette-overrides
      '((bg-mode-line-active "#202020")
        (bg-mode-line-inactive "#101010")
        (border-mode-line-active unspecified)
        (border-mode-line-inactive unspecified)
        (bg-prompt "#101010")))

(after! evil
  (setq evil-echo-state nil
        evil-normal-state-cursor '("#ffffff" box)
        evil-insert-state-cursor '("#e5c07b" box)))

(custom-theme-set-faces! 'modus-vivendi
  '(doom-minibuffer-background :background "#101010")
  '(internal-border :background "#101010")
  '(window-divider :foreground "#000000")
  '(window-divider-first-pixel :foreground "#000000")
  '(window-divider-last-pixel :foreground "#000000")
  '(line-number-current-line :inherit line-number
    :foreground "#ffffff"
    :weight normal))

(defun firman/match-current-line-number-background ()
  "Use the gutter background for the current line number."
  (set-face-attribute 'line-number-current-line nil
                      :background (face-background 'line-number nil t)))

(add-hook 'doom-load-theme-hook #'firman/match-current-line-number-background 90)

(remove-hook 'doom-first-buffer-hook #'global-hl-line-mode)

(add-hook 'after-change-major-mode-hook
          (lambda ()
            (hl-line-mode -1)))

(add-hook 'doom-after-init-hook
          (lambda ()
            (global-hl-line-mode -1)))

(setq window-divider-default-bottom-width 0)

(add-hook 'doom-init-ui-hook
          (lambda ()
            (set-frame-parameter nil 'bottom-divider-width 0)))

;; If you or Emacs can't find your font, use 'M-x describe-font' to look them
;; up, `M-x eval-region' to execute elisp code, and 'M-x doom/reload-font' to
;; refresh your font settings. If Emacs still can't find your font, it likely
;; wasn't installed correctly. Font issues are rarely Doom issues!
(setq doom-font (font-spec :family "JetBrainsMono Nerd Font" :size 17) ;; the primary font to use
      ;; doom-variable-pitch-font (font-spec :family "Fira Sans" :size 13) ;; a non-monospace font (where applicable)
      ;; doom-big-font (font-spec :family "Fira Sans" :size 13) ;; used for `doom-big-font-mode' ;; use this for presentations or streaming.
      ;; doom-symbol-font (font-spec :family "Fira Sans" :size 13) ;; for symbols
      ;; doom-serif-font (font-spec :family "Fira Sans" :size 13) ;; for the `fixed-pitch-serif' face
      )
(setq display-line-numbers-type t)
(setq org-directory "~/org/")
(setq scroll-margin 2)
(setq fill-column 80)
(setq delete-by-moving-to-trash t)

(load! "modeline")

(remove-hook 'ido-mode-hook #'ido-vertical-mode)
(when (bound-and-true-p ido-vertical-mode)
  (ido-vertical-mode -1))

(after! ido
  (map! :map ido-common-completion-map
        "C-j" #'ido-next-match
        :map (ido-common-completion-map ido-buffer-completion-map)
        "C-k" #'ido-prev-match))

(after! projectile
  ;; Doom disables this command by default. The rg package supplies its backend.
  (put 'projectile-ripgrep 'disabled nil))

(after! corfu
  (setq corfu-preselect 'first))

(defun firman/emureader-pdf-only ()
  "Limit EMuReader's automatic file associations to PDF."
  (setq auto-mode-alist
        (seq-remove (lambda (entry)
                      (and (eq (cdr entry) 'emureader-mode)
                           (not (equal (car entry) "\\.pdf\\'"))))
                    auto-mode-alist)))

(firman/emureader-pdf-only)

(defun firman/emureader-refit-visible-windows ()
  "Fit each PDF window when it is first shown or its width changes."
  (dolist (window (get-buffer-window-list (current-buffer) nil t))
    (let* ((width (window-body-width window t))
           (fit (cons (emureader-current-doc-overlay window) width)))
      (when (and (emureader--window-owned-p window)
                 (not (equal fit (window-parameter window 'firman/emureader-fit))))
        (with-selected-window window
          (let ((scroll (window-vscroll window t)))
            (emureader-fit-to-width)
            (let ((height (cdr (emureader--get-current-doc-image-size window))))
              (set-window-vscroll
               window (min scroll (max 0 (- height (window-body-height window t)))) t))))
        (set-window-parameter window 'firman/emureader-fit fit)))))

(defun firman/emureader-refit-on-window-change ()
  "Refit the PDF when it is displayed in a pane."
  (add-hook 'window-configuration-change-hook
            #'firman/emureader-refit-visible-windows 90 t))

(defun firman/toggle-pdf-continuous-view ()
  "Switch the current PDF between EMuReader and continuous PDF Tools."
  (interactive)
  (unless (and buffer-file-name (not (buffer-modified-p)))
    (user-error "Continuous view requires a saved PDF"))
  (cond
   ((derived-mode-p 'emureader-mode)
    (require 'pdf-view)
    (require 'pdf-roll)
    (pdf-info-check-epdfinfo)
    (let ((page (emureader-current-doc-pagenumber)))
      (emureader--clear-doc-memory)
      ;; The native close frees the document but leaves this buffer flag set.
      (setq-local emureader-current-doc-render-status nil)
      (pdf-view-mode)
      (setq-local pdf-view-display-size 'fit-width)
      (pdf-view-roll-minor-mode 1)
      (pdf-roll-goto-page page)
      (set-buffer-modified-p nil)))
   ((derived-mode-p 'pdf-view-mode)
    (let ((page (pdf-view-current-page)))
      (when (bound-and-true-p pdf-view-roll-minor-mode)
        (pdf-view-roll-minor-mode -1))
      (pdf-view-close-document)
      (emureader-mode)
      (emureader-goto-page page)))
   (t (user-error "Open a PDF first"))))

(use-package! emureader
  :mode ("\\.pdf\\'" . emureader-mode)
  :magic ("%PDF-" . emureader-mode)
  :hook (emureader-mode . firman/emureader-refit-on-window-change)
  :init
  (setq emureader-default-fit #'emureader-fit-to-width)
  :config
  (firman/emureader-pdf-only)
  (map! :map emureader-mode-map
        "C-c C-r" #'firman/toggle-pdf-continuous-view
        :nm "j" #'emureader-scroll-down-or-next-page
        :nm "k" #'emureader-scroll-up-or-prev-page
        :nm "q" #'quit-window))

(after! pdf-roll
  (map! :map pdf-view-roll-minor-mode-map
        "C-c C-r" #'firman/toggle-pdf-continuous-view
        :nm "j" #'pdf-roll-scroll-forward
        :nm "k" #'pdf-roll-scroll-backward
        :nm "q" #'quit-window))

(with-eval-after-load 'evil
  (define-key evil-motion-state-map (kbd "g C-a") #'evil-numbers/inc-at-pt-incremental)
  (define-key evil-motion-state-map (kbd "g C-x") #'evil-numbers/dec-at-pt-incremental))

(map! "C-s" #'save-buffer)

(map! "M-j" #'drag-stuff-down
      "M-k" #'drag-stuff-up)

(map! :n "M-h" #'evil-shift-left-line
      :n "M-l" #'evil-shift-right-line
      :n "j" #'evil-next-visual-line
      :n "k" #'evil-previous-visual-line
      :v "M-h" (cmd! (call-interactively #'evil-shift-left)
                     (evil-normal-state)
                     (evil-visual-restore))
      :v "M-l" (cmd! (call-interactively #'evil-shift-right)
                     (evil-normal-state)
                     (evil-visual-restore)))

(map! :n "C-t" #'tab-new
      :n "C-w" #'tab-close
      :n "M-c" #'tab-close
      :n "M-," #'tab-previous
      :n "M-." #'tab-next
      :n "L" #'tab-bar-move-tab
      :n "H" #'tab-bar-move-tab-backward)

(map! :nvi "M-1" (cmd! (tab-bar-select-tab 1))
      :nvi "M-2" (cmd! (tab-bar-select-tab 2))
      :nvi "M-3" (cmd! (tab-bar-select-tab 3))
      :nvi "M-4" (cmd! (tab-bar-select-tab 4))
      :nvi "M-5" (cmd! (tab-bar-select-tab 5))
      :nvi "M-6" (cmd! (tab-bar-select-tab 6))
      :nvi "M-7" (cmd! (tab-bar-select-tab 7))
      :nvi "M-8" (cmd! (tab-bar-select-tab 8))
      :nvi "M-9" (cmd! (tab-bar-select-tab 9))
      :nvi "M-0" (cmd! (tab-bar-select-tab -1)))

;; remaping unusefull evil bindings
(map! :nvi "C-e" #'evil-end-of-visual-line)
(map! :m "C-a" #'evil-next-line-1-first-non-blank)

(load! "julia")
(load! "typst")
