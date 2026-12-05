;;; modus-vivendi-focus-gold-theme.el --- Vivendi Focus with bright yellow accents -*- lexical-binding: t; -*-

(eval-and-compile
  (require-theme 'modus-vivendi-focus-theme))

(deftheme modus-vivendi-focus-gold
  "Pure black Vivendi Focus with blue keywords and bright yellow accents."
  :background-mode 'dark
  :kind 'color-scheme
  :family 'modus)

(eval-and-compile
  (defconst modus-vivendi-focus-gold-palette
    (let ((gold-accents
           '((yellow "#ffdd33")
             (keyword blue-warmer)
             (string yellow)
             (constant yellow)
             (fg-prompt yellow)
             (fg-completion-match-0 yellow)
             (bg-completion "#2C281F")
             (fg-line-number-active yellow)
             (underline-paren-match yellow)
             (bg-search-current "#40371E"))))
      (mapcar (lambda (entry) (or (assq (car entry) gold-accents) entry))
              modus-vivendi-focus-palette))
    "Vivendi Focus with blue keywords and bright yellow strings and constants."))

(defcustom modus-vivendi-focus-gold-palette-overrides nil
  "Additional palette overrides for Modus Vivendi Focus Gold."
  :group 'modus-themes
  :type '(repeat (list symbol (choice symbol string))))

(modus-themes-theme modus-vivendi-focus-gold
                    modus-vivendi-focus-gold-palette
                    modus-vivendi-focus-gold-palette-overrides)

(let ((display '((class color) (min-colors 256)))
      (panel (modus-themes-get-color-value 'bg-inactive t 'modus-vivendi-focus-gold))
      (namespace-color (modus-themes-get-color-value 'constant t 'modus-vivendi-focus-gold)))
  (custom-theme-set-faces
   'modus-vivendi-focus-gold
   `(doom-minibuffer-background ((,display :background ,panel)))
   `(internal-border ((,display :background ,panel)))
   `(lsp-face-semhl-namespace ((,display :inherit lsp-face-semhl-type
                                        :weight bold :foreground ,namespace-color)))))

(provide-theme 'modus-vivendi-focus-gold)
;;; modus-vivendi-focus-gold-theme.el ends here
