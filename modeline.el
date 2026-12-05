;;; modeline.el -*- lexical-binding: t; -*-

(require 'color)

(defface firman-modeline-state
  '((t :inherit mode-line-active :weight normal))
  "Evil state in the active modeline.")

(defface firman-modeline-section
  '((t :inherit mode-line-active :weight normal))
  "Mode, branch, and position in the active modeline.")

(defface firman-modeline-buffer
  '((t :inherit mode-line-active :weight normal))
  "Buffer name in the active modeline.")

(defvar firman/modeline-waves (make-hash-table :test #'equal))

(defun firman/modeline-blend (background color amount)
  "Blend COLOR into BACKGROUND by AMOUNT, using normalized RGB values."
  (when (and background color)
    (cl-mapcar (lambda (base tint) (+ base (* amount (- tint base))))
               background color)))

(defun firman/modeline-refresh-colors (&rest _)
  "Rebuild segment colors from the active theme's modeline palette."
  (let* ((background (color-name-to-rgb (face-background 'mode-line-active nil 'default)))
         (foreground (color-name-to-rgb (face-foreground 'mode-line-active nil 'default)))
         (accent-color (or (face-foreground 'completions-common-part nil t)
                           (face-foreground 'minibuffer-prompt nil t)))
         (accent (or (and accent-color (color-name-to-rgb accent-color)) foreground))
         (section (firman/modeline-blend background foreground 0.06))
         (badge (firman/modeline-blend background accent 0.34)))
    (set-face-attribute
     'firman-modeline-section nil :background
     (if section
         (apply #'color-rgb-to-hex (append section '(2)))
       'unspecified))
    (set-face-attribute
     'firman-modeline-state nil
     :background (if badge (apply #'color-rgb-to-hex (append badge '(2))) 'unspecified)
     ;; Choose the text color with greater contrast against the badge.
     :foreground (cond ((null badge) 'unspecified)
                       ((> (cadr (apply #'color-srgb-to-xyz badge)) 0.179) "#000000")
                       (t "#ffffff"))))
  (clrhash firman/modeline-waves)
  (force-mode-line-update t))

(add-hook 'enable-theme-functions #'firman/modeline-refresh-colors)
(add-hook 'disable-theme-functions #'firman/modeline-refresh-colors)
(firman/modeline-refresh-colors)

(defun firman/modeline-wave (left right &optional reverse)
  "Draw a narrow wave joining the backgrounds of LEFT and RIGHT.
REVERSE mirrors the wave for segments on the right of the modeline."
  (when (and (display-graphic-p) (image-type-available-p 'svg))
    (let* ((height (frame-char-height))
           (width (max 4 (/ height 3)))
           (left-color (face-background left nil 'default))
           (right-color (face-background right nil 'default))
           (key (list width height left-color right-color reverse)))
      (or (gethash key firman/modeline-waves)
          (puthash
           key
           (propertize
            " " 'display
            (create-image
             (format (concat "<svg xmlns='http://www.w3.org/2000/svg' width='%d' height='%d' viewBox='0 0 8 24' preserveAspectRatio='none'>"
                             "<rect width='8' height='24' fill='%s'/>"
                             "<path d='%s' fill='%s'/></svg>")
                     width height right-color
                     (if reverse
                         "M0 0 C7 3 3 21 8 24 H0 Z"
                       "M8 0 C1 3 5 21 0 24 V0 Z")
                     left-color)
             'svg t :ascent 'center))
           firman/modeline-waves)))))

(defun firman/modeline-left ()
  "Show Evil state and buffer context with a compact layout in splits."
  (let* ((active (mode-line-window-selected-p))
         (width (window-total-width))
         (state (if (bound-and-true-p evil-local-mode)
                    (truncate-string-to-width (upcase (symbol-name evil-state)) 3)
                  "EMA"))
         (status (cond (buffer-read-only " RO")
                       ((buffer-modified-p) " +")
                       (t "")))
         (name (truncate-string-to-width
                (buffer-name) (max 8 (min 36 (/ width 4))) nil nil "…"))
         (mode (when (>= width 54) (format-mode-line mode-name)))
         (project (when (and (>= width 112) buffer-file-name
                             (not (file-remote-p default-directory))
                             (bound-and-true-p projectile-mode))
                    (let ((name (projectile-project-name)))
                      (unless (member name '(nil "-" ""))
                        (truncate-string-to-width name 19 nil nil "…")))))
         (branch (when (and (>= width 90) vc-mode)
                   (truncate-string-to-width
                    (string-trim (format-mode-line vc-mode)) 21 nil nil "…")))
         (buffer-label (concat " " name status " "))
         (mode-label (when mode (concat " " mode (when project (concat " · " project)) " ")))
         (branch-label (when branch (concat " " branch " "))))
    (if active
        (list (propertize (concat " " state " ") 'face 'firman-modeline-state)
              (firman/modeline-wave 'firman-modeline-state 'mode-line-active)
              (propertize buffer-label 'face 'firman-modeline-buffer)
              (firman/modeline-wave 'mode-line-active 'firman-modeline-section)
              (when mode-label (propertize mode-label 'face 'firman-modeline-section))
              (when branch-label
                (list (firman/modeline-wave 'firman-modeline-section 'mode-line-active t)
                      (propertize branch-label 'face 'firman-modeline-buffer)
                      (firman/modeline-wave 'mode-line-active 'firman-modeline-section))))
      (propertize (concat " " state " " buffer-label mode-label branch-label)
                  'face '(:weight normal)))))

(defun firman/modeline-diagnostics ()
  "Summarize reported Flycheck errors and warnings."
  (when (and (bound-and-true-p flycheck-mode) (bound-and-true-p flycheck-current-errors))
    (let* ((counts (flycheck-count-errors flycheck-current-errors))
           (errors (alist-get 'error counts))
           (warnings (alist-get 'warning counts)))
      (when (or errors warnings)
        (string-join (delq nil (list (when errors (format "Errors %d" errors))
                                    (when warnings (format "Warnings %d" warnings))))
                     " · ")))))

(defun firman/modeline-right ()
  "Show position and, when space permits, buffer encoding."
  (let* ((width (window-total-width))
         (pdf (derived-mode-p 'emureader-mode 'pdf-view-mode))
         (position (if pdf
                       (string-trim (format-mode-line mode-line-position))
                     (format-mode-line "%l:%c")))
         (scroll (unless (or pdf (< width 54))
                   (propertize (concat "  " (format-mode-line "%p") " ")
                               'face '(:weight normal))))
         (encoding
          (when (and buffer-file-name (>= width 76) (not pdf))
            (let ((coding (coding-system-base buffer-file-coding-system)))
              (cond ((memq coding '(utf-8 prefer-utf-8)) "UTF-8")
                    ((not (memq coding '(nil undecided))) (symbol-name coding))))))
         (diagnostics (when (>= width 100) (firman/modeline-diagnostics)))
         (text (concat " " (when diagnostics (concat diagnostics "  |  "))
                       (when encoding (concat encoding "  |  ")) position "  ")))
    (if (mode-line-window-selected-p)
        (list (propertize text 'face 'firman-modeline-section)
              (firman/modeline-wave 'firman-modeline-section 'mode-line-active t)
              (or scroll " "))
      (list (propertize text 'face '(:weight normal)) scroll))))

(defun firman/modeline-fill ()
  "Extend the center band and align the position to the right edge."
  (let* ((right (format-mode-line '(:eval (firman/modeline-right)) 'mode-line))
         (edge (- (window-pixel-width) (window-scroll-bar-width)
                  (window-right-divider-width)
                  (* (+ 1 (or (car (window-margins)) 0)) (frame-char-width)))))
    (propertize " " 'display `(space :align-to (,(max 0 (- edge (string-pixel-width right)))))
                'face (if (mode-line-window-selected-p) 'firman-modeline-section
                        'mode-line-inactive))))

(setq-default mode-line-format
              '((:eval (firman/modeline-left))
                (:eval (firman/modeline-fill))
                (:eval (firman/modeline-right))))
