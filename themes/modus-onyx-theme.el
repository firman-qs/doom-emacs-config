;;; modus-onyx-theme.el --- Pure black with cool accents -*- lexical-binding: t; -*-

(eval-and-compile
  (require-theme 'modus-vivendi-theme))

(deftheme modus-onyx
  "Pure black with graphite panels, icy blue syntax, and amber strings."
  :background-mode 'dark
  :kind 'color-scheme
  :family 'modus)

(eval-and-compile
  (defconst modus-onyx-palette
    (let ((onyx
           '((bg-main "#000000")
             (bg-dim "#111317")
             (bg-active "#21252D")
             (bg-inactive "#101115")
             (fg-main "#F1F3F7")
             (fg-dim "#A5ADBD")
             (fg-alt "#C9D3E4")
             (border "#566174")

             (cyan-cooler "#9DE2F5")
             (blue-warmer "#AFCBFF")
             (magenta-cooler "#D9C1FA")
             (green-cooler "#A5E4BF")
             (yellow-warmer "#FFD59B")
             (red "#FFB1BB")

             (fringe bg-main)
             (cursor fg-main)
             (comment fg-dim)
             (docstring fg-alt)
             (builtin magenta-cooler)
             (constant green-cooler)
             (fnname cyan-cooler)
             (keyword blue-warmer)
             (preprocessor magenta-cooler)
             (string yellow-warmer)
             (type magenta-cooler)
             (variable fg-main)
             (warning yellow-warmer)
             (info cyan-cooler)

             (bg-region "#263752")
             (fg-region fg-main)
             (bg-completion bg-region)
             (bg-hl-line bg-dim)
             (bg-hover bg-region)
             (bg-paren-match bg-region)
             (fg-paren-match cyan-cooler)
             (bg-search-current "#503D1F")
             (bg-search-lazy "#243B51")
             (bg-search-replace "#492632")
             (fg-prompt cyan-cooler)
             (bg-prompt bg-inactive)

             (bg-line-number-inactive bg-main)
             (fg-line-number-inactive fg-dim)
             (bg-line-number-active bg-active)
             (fg-line-number-active cyan-cooler)
             (bg-mode-line-active bg-active)
             (fg-mode-line-active fg-main)
             (border-mode-line-active unspecified)
             (bg-mode-line-inactive bg-inactive)
             (fg-mode-line-inactive fg-dim)
             (border-mode-line-inactive unspecified)
             (modeline-info cyan-cooler)
             (modeline-warning yellow-warmer)
             (modeline-err red)

             (fg-heading-0 cyan-cooler)
             (fg-heading-1 cyan-cooler)
             (fg-heading-2 blue-warmer)
             (fg-heading-3 magenta-cooler)
             (fg-heading-4 yellow-warmer))))
      (mapcar (lambda (entry) (or (assq (car entry) onyx) entry))
              modus-vivendi-palette))
    "Modus Vivendi's palette with Onyx's neutral surfaces and cool accents."))

(defcustom modus-onyx-palette-overrides nil
  "Additional palette overrides for Modus Onyx."
  :group 'modus-themes
  :type '(repeat (list symbol (choice symbol string))))

(modus-themes-theme modus-onyx
                    modus-onyx-palette
                    modus-onyx-palette-overrides)

(let ((display '((class color) (min-colors 256)))
      (panel (modus-themes-get-color-value 'bg-inactive t 'modus-onyx)))
  (custom-theme-set-faces
   'modus-onyx
   `(doom-minibuffer-background ((,display :background ,panel)))
   `(internal-border ((,display :background ,panel)))))

(provide-theme 'modus-onyx)
;;; modus-onyx-theme.el ends here
