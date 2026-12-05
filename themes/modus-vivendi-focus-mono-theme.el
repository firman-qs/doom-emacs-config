;;; modus-vivendi-focus-mono-theme.el --- Vivendi Focus with quieter syntax -*- lexical-binding: t; -*-

(eval-and-compile
  (require-theme 'modus-vivendi-focus-theme))

(deftheme modus-vivendi-focus-mono
  "Pure black Vivendi Focus with mostly gray syntax and muted steel blue accents."
  :background-mode 'dark
  :kind 'color-scheme
  :family 'modus)

(eval-and-compile
  (defconst modus-vivendi-focus-mono-palette
    (let ((mono
           '((fg-main "#EDEDED")
             (fg-dim "#A1A1A1")
             (fg-alt "#C5C5C5")
             (bg-dim "#141414")
             (bg-active "#282828")
             (border "#494949")
             (blue-faint "#A9BCD0")

             (comment fg-dim)
             (docstring fg-dim)
             (builtin fg-alt)
             (constant fg-alt)
             (fnname fg-main)
             (keyword blue-faint)
             (preprocessor blue-faint)
             (string "#CFCFCF")
             (type blue-faint)
             (variable fg-main)
             (rx-backslash blue-faint)
             (rx-construct blue-faint)

             (bg-region "#343434")
             (bg-completion "#26292C")
             (bg-hover bg-active)
             (bg-hover-secondary bg-active)
             (bg-paren-match "#30363D")
             (underline-paren-match blue-faint)
             (fg-prompt blue-faint)
             (fg-completion-match-0 blue-faint)
             (fg-line-number-active fg-main)
             (bg-line-number-active bg-main))))
      (mapcar (lambda (entry) (or (assq (car entry) mono) entry))
              modus-vivendi-focus-palette))
    "Vivendi Focus with neutral surfaces and a reduced syntax palette."))

(defcustom modus-vivendi-focus-mono-palette-overrides nil
  "Additional palette overrides for Modus Vivendi Focus Mono."
  :group 'modus-themes
  :type '(repeat (list symbol (choice symbol string))))

(modus-themes-theme modus-vivendi-focus-mono
                    modus-vivendi-focus-mono-palette
                    modus-vivendi-focus-mono-palette-overrides)

(let ((display '((class color) (min-colors 256)))
      (panel (modus-themes-get-color-value 'bg-inactive t 'modus-vivendi-focus-mono)))
  (custom-theme-set-faces
   'modus-vivendi-focus-mono
   `(doom-minibuffer-background ((,display :background ,panel)))
   `(internal-border ((,display :background ,panel)))))

(provide-theme 'modus-vivendi-focus-mono)
;;; modus-vivendi-focus-mono-theme.el ends here
