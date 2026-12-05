;;; modus-slate-theme.el --- Quiet, high-contrast slate colors -*- lexical-binding: t; -*-

(eval-and-compile
  (require-theme 'modus-vivendi-theme))

(deftheme modus-slate
  "Soft gray text and muted syntax colors on black with slate panels."
  :background-mode 'dark
  :kind 'color-scheme
  :family 'modus)

(eval-and-compile
  (defconst modus-slate-palette
    (let ((slate
           '((bg-main "#000000")
             (bg-dim "#1D2127")
             (bg-active "#262C34")
             (bg-inactive "#1C2026")
             (fg-main "#E0E3E7")
             (fg-dim "#A6AEB9")
             (fg-alt "#BAC1CB")
             (border "#505966")

             ;; Keep ordinary code close to the main text color.
             (blue-faint "#BCC8D8")
             (cyan-faint "#B6C9CA")
             (green-faint "#BBC7B2")
             (magenta-faint "#C5BDCE")
             (yellow-faint "#D0C6B3")
             (red "#E8ADB2")
             (yellow-warmer "#E3C38D")

             (fringe bg-main)
             (cursor fg-main)
             (comment fg-dim)
             (docstring fg-alt)
             (docmarkup blue-faint)
             (builtin magenta-faint)
             (constant yellow-faint)
             (fnname fg-main)
             (keyword blue-faint)
             (preprocessor magenta-faint)
             (string green-faint)
             (type cyan-faint)
             (variable fg-main)

             (err red)
             (warning yellow-warmer)
             (info blue-faint)
             (underline-err red)
             (underline-warning yellow-warmer)
             (underline-note blue-faint)

             (accent-0 blue-faint)
             (accent-1 magenta-faint)
             (accent-2 cyan-faint)
             (accent-3 yellow-faint)
             (keybind blue-faint)
             (fg-link blue-faint)
             (underline-link blue-faint)
             (fg-link-symbolic cyan-faint)
             (underline-link-symbolic cyan-faint)
             (fg-link-visited magenta-faint)
             (underline-link-visited magenta-faint)

             (bg-region "#303B49")
             (fg-region fg-main)
             (bg-completion bg-region)
             (fg-completion-match-0 blue-faint)
             (fg-completion-match-1 magenta-faint)
             (fg-completion-match-2 cyan-faint)
             (fg-completion-match-3 yellow-faint)
             (bg-hover bg-region)
             (bg-hl-line bg-dim)
             (bg-paren-match bg-region)
             (fg-paren-match fg-main)
             (bg-search-current "#493F30")
             (bg-search-lazy "#2C3845")
             (bg-search-replace "#47323B")
             (fg-prompt blue-faint)
             (bg-prompt bg-inactive)

             (bg-line-number-inactive bg-main)
             (fg-line-number-inactive fg-dim)
             (bg-line-number-active bg-active)
             (fg-line-number-active fg-main)
             (bg-mode-line-active bg-active)
             (fg-mode-line-active fg-main)
             (border-mode-line-active unspecified)
             (bg-mode-line-inactive bg-inactive)
             (fg-mode-line-inactive fg-dim)
             (border-mode-line-inactive unspecified)
             (modeline-info blue-faint)
             (modeline-warning yellow-warmer)
             (modeline-err red)

             (fg-heading-0 fg-main)
             (fg-heading-1 fg-main)
             (fg-heading-2 blue-faint)
             (fg-heading-3 fg-alt)
             (fg-heading-4 cyan-faint)
             (fg-heading-5 magenta-faint)
             (fg-heading-6 fg-alt)
             (fg-heading-7 fg-alt)

             (bg-diff-context bg-inactive)
             (bg-added "#222F28")
             (bg-added-faint "#1C2721")
             (bg-added-refine "#28362D")
             (fg-added green-faint)
             (bg-changed "#222D3A")
             (bg-changed-faint "#1C2530")
             (bg-changed-refine "#293644")
             (fg-changed blue-faint)
             (bg-removed "#32262E")
             (bg-removed-faint "#291F26")
             (bg-removed-refine "#372A32")
             (fg-removed red))))
      (mapcar (lambda (entry) (or (assq (car entry) slate) entry))
              modus-vivendi-palette))
    "Modus Vivendi's face mappings with Slate's muted colors."))

(defcustom modus-slate-palette-overrides nil
  "Additional palette overrides for Modus Slate."
  :group 'modus-themes
  :type '(repeat (list symbol (choice symbol string))))

(modus-themes-theme modus-slate modus-slate-palette modus-slate-palette-overrides)

(let ((display '((class color) (min-colors 256)))
      (panel (modus-themes-get-color-value 'bg-inactive t 'modus-slate)))
  (custom-theme-set-faces
   'modus-slate
   `(doom-minibuffer-background ((,display :background ,panel)))
   `(internal-border ((,display :background ,panel)))))

(provide-theme 'modus-slate)
;;; modus-slate-theme.el ends here
