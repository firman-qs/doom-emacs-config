;;; $DOOMDIR/packages.el -*- lexical-binding: t; no-byte-compile: t -*-

;; To install a package:
;;
;;   1. Declare them here in a `package!' statement,
;;   2. Run 'doom sync' in the shell,
;;   3. Restart Emacs.
;;
;; Use 'C-h f package\!' to look up documentation for the `package!' macro.


;; To install SOME-PACKAGE from MELPA, ELPA or emacsmirror:
;; (package! some-package)

;; To install a package directly from a remote git repo, you must specify a
;; `:recipe'. You'll find documentation on what `:recipe' accepts here:
;; https://github.com/radian-software/straight.el#the-recipe-format
;; (package! another-package
;;   :recipe (:host github :repo "username/repo"))

;; If the package you are trying to install does not contain a PACKAGENAME.el
;; file, or is located in a subdirectory of the repo, you'll need to specify
;; `:files' in the `:recipe':
;; (package! this-package
;;   :recipe (:host github :repo "username/repo"
;;            :files ("some-file.el" "src/lisp/*.el")))

;; If you'd like to disable a package included with Doom, you can do so here
;; with the `:disable' property:
;; (package! builtin-package :disable t)

;; You can override the recipe of a built in package without having to specify
;; all the properties for `:recipe'. These will inherit the rest of its recipe
;; from Doom or MELPA/ELPA/Emacsmirror:
;; (package! builtin-package :recipe (:nonrecursive t))
;; (package! builtin-package-2 :recipe (:repo "myfork/package"))

;; Specify a `:branch' to install a package from a particular branch or tag.
;; This is required for some packages whose default branch isn't 'master' (which
;; our package manager can't deal with; see radian-software/straight.el#279)
;; (package! builtin-package :recipe (:branch "develop"))

;; Use `:pin' to specify a particular commit to install.
;; (package! builtin-package :pin "1a2b3c4d5e")


;; Doom's packages are pinned to a specific commit and updated from release to
;; release. The `unpin!' macro allows you to unpin single packages...
;; (unpin! pinned-package)
;; ...or multiple packages
;; (unpin! pinned-package another-pinned-package)
;; ...Or *all* packages (NOT RECOMMENDED; will likely break things)
;; (unpin! t)
(package! tron-legacy-theme)
(package! adwaita-dark-theme)
(package! spacemacs-theme)
(package! drag-stuff)

;; Projectile uses rg.el to launch the installed ripgrep executable.
(package! rg)

(package! typst-ts-mode
  :recipe (:host github :repo "emacsmirror/typst-ts-mode" :files ("*.el"))
  :pin "5fc2e73e0391903272509452d5c12e3104face99")

(package! emureader
  :recipe (:type git :host nil :repo "https://codeberg.org/MonadicSheep/emureader.git"
           :local-repo "emureader"
           :files ("emureader*.el" "emureader-dyn.*")
           :pre-build
           (let ((process-environment (copy-sequence process-environment))
                 (pkgconfig
                  (expand-file-name "emureader/mupdf-sdk/lib/pkgconfig"
                                    (or (getenv "XDG_DATA_HOME") "~/.local/share"))))
             (when (file-directory-p pkgconfig)
               (setenv "PKG_CONFIG_PATH"
                       (if-let* ((existing (getenv "PKG_CONFIG_PATH")))
                           (concat pkgconfig path-separator existing)
                         pkgconfig)))
             (with-temp-buffer
               (unless (eq (call-process "make" nil t nil "module") 0)
                 (error "EMuReader renderer build failed:\n%s" (buffer-string))))))
  :pin "5626ad45e1e3c94b32ca2ca45a6c0ebcb9348cac")

;; Keep PDF Tools available for continuous scrolling without taking over PDFs.
(package! pdf-tools
  :recipe (:post-build
           (let ((target (straight--build-dir "pdf-tools")))
             (with-temp-buffer
               (unless (eq (call-process "sh" nil t nil
                                         (expand-file-name "build/server/autobuild" target)
                                         "-D" "-i" target)
                           0)
                 (error "PDF Tools renderer build failed:\n%s" (buffer-string))))))
  :pin "365f88238f46f9b1425685562105881800f10386")
