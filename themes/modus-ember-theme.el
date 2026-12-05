;;; modus-ember-theme.el --- High-contrast plum and copper colors -*- lexical-binding: t; -*-

(eval-and-compile
  (require-theme 'modus-vivendi-theme))

(deftheme modus-ember
  "Pure black with plum panels, warm ivory text, and copper accents."
  :background-mode 'dark
  :kind 'color-scheme
  :family 'modus)

(eval-and-compile
  (defconst modus-ember-palette
    (let ((ember
           '((bg-main "#000000")
             (bg-dim "#21151B")
             (bg-active "#332123")
             (bg-inactive "#1D1419")
             (fg-main "#FFF1E5")
             (fg-dim "#C5A9AE")
             (fg-alt "#E2C5BA")
             (border "#78575E")

             (red-warmer "#FFAA99")
             (red-cooler "#FFB5C4")
             (yellow-warmer "#FFC07C")
             (yellow-faint "#FBE09A")
             (green-faint "#CEDD9E")
             (blue-faint "#BED3F1")
             (magenta-cooler "#DBC7FF")

             (fringe bg-main)
             (cursor fg-main)
             (comment fg-dim)
             (docstring fg-alt)
             (builtin magenta-cooler)
             (constant yellow-faint)
             (fnname yellow-warmer)
             (keyword red-cooler)
             (preprocessor red-warmer)
             (string green-faint)
             (type blue-faint)
             (variable fg-main)
             (err red-warmer)
             (warning yellow-faint)
             (info blue-faint)
             (fg-link blue-faint)
             (underline-link blue-faint)

             (bg-region "#482A3D")
             (fg-region fg-main)
             (bg-completion bg-region)
             (bg-hl-line bg-dim)
             (bg-hover bg-region)
             (bg-paren-match bg-region)
             (fg-paren-match yellow-faint)
             (bg-search-current "#50341F")
             (bg-search-lazy "#302E50")
             (bg-search-replace "#512734")
             (fg-prompt yellow-warmer)
             (bg-prompt bg-inactive)

             (bg-line-number-inactive bg-main)
             (fg-line-number-inactive fg-dim)
             (bg-line-number-active bg-active)
             (fg-line-number-active yellow-warmer)
             (bg-mode-line-active bg-active)
             (fg-mode-line-active fg-main)
             (border-mode-line-active unspecified)
             (bg-mode-line-inactive bg-inactive)
             (fg-mode-line-inactive fg-dim)
             (border-mode-line-inactive unspecified)
             (modeline-info blue-faint)
             (modeline-warning yellow-faint)
             (modeline-err red-warmer)

             (fg-heading-0 yellow-warmer)
             (fg-heading-1 yellow-warmer)
             (fg-heading-2 red-cooler)
             (fg-heading-3 blue-faint)
             (fg-heading-4 green-faint))))
      (mapcar (lambda (entry) (or (assq (car entry) ember) entry))
              modus-vivendi-palette))
    "Modus Vivendi's palette with Ember's warm surfaces and accents."))

(defcustom modus-ember-palette-overrides nil
  "Additional palette overrides for Modus Ember."
  :group 'modus-themes
  :type '(repeat (list symbol (choice symbol string))))

(modus-themes-theme modus-ember
                    modus-ember-palette
                    modus-ember-palette-overrides)

(let ((display '((class color) (min-colors 256)))
      (panel (modus-themes-get-color-value 'bg-inactive t 'modus-ember)))
  (custom-theme-set-faces
   'modus-ember
   `(doom-minibuffer-background ((,display :background ,panel)))
   `(internal-border ((,display :background ,panel)))))

(provide-theme 'modus-ember)
;;; modus-ember-theme.el ends here
