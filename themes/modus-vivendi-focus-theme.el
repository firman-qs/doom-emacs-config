;;; modus-vivendi-focus-theme.el --- Modus Vivendi with quieter interface colors -*- lexical-binding: t; -*-

(eval-and-compile
  (require-theme 'modus-vivendi-theme))

(deftheme modus-vivendi-focus
  "Vivendi's syntax colors on pure black, with subdued panels and highlights."
  :background-mode 'dark
  :kind 'color-scheme
  :family 'modus)

(eval-and-compile
  (defconst modus-vivendi-focus-palette
    (let ((focus
           '((bg-main "#000000")
             (fg-main "#ECEEF1")
             (fg-dim "#A0A5AD")
             (bg-dim "#101216")
             (bg-active "#252A32")
             (bg-inactive "#101010")
             (border "#454A53")
             (fringe bg-main)

             ;; Reserve stronger backgrounds for the active selection.
             (bg-region "#323843")
             (fg-region fg-main)
             (bg-completion "#242F40")
             (bg-hover "#242C36")
             (bg-hover-secondary "#342A22")
             (bg-hl-line bg-dim)
             (bg-search-current "#4A351D")
             (bg-search-lazy "#203543")
             (bg-search-replace "#422632")
             (bg-paren-match "#233541")
             (fg-paren-match fg-main)
             (underline-paren-match blue-cooler)
             (bg-paren-expression bg-dim)

             (bg-mode-line-active "#202020")
             (bg-mode-line-inactive bg-inactive)
             (fg-mode-line-active fg-main)
             (fg-mode-line-inactive fg-dim)
             (border-mode-line-active unspecified)
             (border-mode-line-inactive unspecified)
             (bg-prompt bg-inactive)
             (bg-line-number-inactive bg-main)
             (bg-line-number-active bg-active)
             (bg-tab-bar bg-inactive)
             (bg-tab-current bg-active)
             (bg-tab-other bg-inactive)

             (bg-added "#15291E")
             (bg-added-faint "#101E16")
             (bg-added-refine "#1C3727")
             (bg-changed "#2A2618")
             (bg-changed-faint "#211D12")
             (bg-changed-refine "#38301F")
             (bg-removed "#2D1B22")
             (bg-removed-faint "#22141A")
             (bg-removed-refine "#3E232D")
             (bg-diff-context bg-dim))))
      (mapcar (lambda (entry) (or (assq (car entry) focus) entry))
              modus-vivendi-palette))
    "Modus Vivendi's syntax palette with softer window, search, and diff colors."))

(defcustom modus-vivendi-focus-palette-overrides nil
  "Additional palette overrides for Modus Vivendi Focus."
  :group 'modus-themes
  :type '(repeat (list symbol (choice symbol string))))

(modus-themes-theme modus-vivendi-focus
                    modus-vivendi-focus-palette
                    modus-vivendi-focus-palette-overrides)

(let ((display '((class color) (min-colors 256)))
      (panel (modus-themes-get-color-value 'bg-inactive t 'modus-vivendi-focus)))
  (custom-theme-set-faces
   'modus-vivendi-focus
   `(doom-minibuffer-background ((,display :background ,panel)))
   `(internal-border ((,display :background ,panel)))))

(provide-theme 'modus-vivendi-focus)
;;; modus-vivendi-focus-theme.el ends here
