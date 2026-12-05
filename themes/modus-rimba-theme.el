;;; modus-rimba-theme.el --- High-contrast forest colors for Emacs -*- lexical-binding: t; -*-

(eval-and-compile
  (require-theme 'modus-vivendi-theme))

(deftheme modus-rimba
  "Rimba's forest palette with the face coverage of Modus Vivendi."
  :background-mode 'dark
  :kind 'color-scheme
  :family 'modus)

(eval-and-compile
  (defconst modus-rimba-palette
    (let ((rimba
           '((bg-main "#000000")
             (bg-dim "#141F1A")
             (bg-active "#233329")
             (bg-inactive "#101A15")
             (fg-main "#EDF5EE")
             (fg-dim "#A8BFB2")
             (fg-alt "#C2D8CB")
             (border "#4C685B")

             (cyan-cooler "#99E3BF")
             (blue-warmer "#B1D9EB")
             (magenta-cooler "#DDC5F4")
             (green-warmer "#D6E598")
             (yellow-warmer "#F4D29D")
             (red-faint "#F1BDA3")
             (red "#FFADB2")

             (fringe bg-main)
             (cursor cyan-cooler)
             (comment fg-dim)
             (builtin red-faint)
             (constant yellow-warmer)
             (docstring fg-alt)
             (fnname cyan-cooler)
             (keyword magenta-cooler)
             (preprocessor magenta-cooler)
             (string green-warmer)
             (type blue-warmer)
             (variable fg-main)
             (keybind cyan-cooler)
             (warning yellow-warmer)
             (info blue-warmer)

             (bg-region "#2C493D")
             (fg-region fg-main)
             (bg-completion bg-region)
             (bg-hl-line bg-active)
             (bg-hover bg-region)
             (bg-paren-match bg-region)
             (fg-paren-match cyan-cooler)
             (bg-search-current "#51411F")
             (bg-search-lazy "#224839")
             (bg-search-replace "#542E37")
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
             (fg-heading-2 yellow-warmer)
             (fg-heading-3 blue-warmer)
             (fg-heading-4 magenta-cooler)
             (fg-heading-5 green-warmer)

             (bg-diff-context bg-inactive)
             (bg-added "#203C2A")
             (bg-added-faint "#172C20")
             (fg-added cyan-cooler)
             (bg-changed "#243743")
             (bg-changed-faint "#192A34")
             (fg-changed blue-warmer)
             (bg-removed "#452C33")
             (bg-removed-faint "#302027")
             (fg-removed red))))
      (mapcar (lambda (entry) (or (assq (car entry) rimba) entry))
              modus-vivendi-palette))
    "Modus Vivendi's palette with Rimba's colors and semantic mappings."))

(defcustom modus-rimba-palette-overrides nil
  "Additional palette overrides for Modus Rimba."
  :group 'modus-themes
  :type '(repeat (list symbol (choice symbol string))))

(modus-themes-theme modus-rimba
                    modus-rimba-palette
                    modus-rimba-palette-overrides)

(let ((display '((class color) (min-colors 256)))
      (panel (modus-themes-get-color-value 'bg-inactive t 'modus-rimba)))
  (custom-theme-set-faces
   'modus-rimba
   `(doom-minibuffer-background ((,display :background ,panel)))
   `(internal-border ((,display :background ,panel)))))

(provide-theme 'modus-rimba)
;;; modus-rimba-theme.el ends here
