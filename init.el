;; ~/.emacs.d/init.el

(setq gnutls-algorithm-priority "NORMAL:-VERS-TLS1.3")

(require 'package)

(setq package-archives
      '(("gnu"   . "http://elpa.gnu.org/packages/")
        ("melpa" . "http://melpa.org/packages/")))

(package-initialize)

(unless package-archive-contents
  (package-refresh-contents))

(dolist (pkg '(evil vertico marginalia consult multiple-cursors orderless modus-themes))
  (unless (package-installed-p pkg)
    (package-install pkg)))

(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)

(setq inhibit-startup-screen t
      inhibit-startup-message t
      initial-scratch-message nil)

(setq initial-buffer-choice
      (lambda () (dired default-directory)))

(load-theme 'modus-vivendi t)

(setq display-line-numbers-type 'relative)
(global-display-line-numbers-mode 1)

(require 'evil)
(evil-mode 1)

(require 'vertico)
(vertico-mode 1)

(setq completion-styles '(orderless basic)
      completion-category-defaults nil
      completion-category-overrides '((file (styles partial-completion))))

(require 'marginalia)
(marginalia-mode 1)

(global-set-key (kbd "C-x b") #'consult-buffer)

(fset 'yes-or-no-p 'y-or-n-p)

(defvar autosave-dir (expand-file-name "autosave/" user-emacs-directory))
(defvar backup-dir   (expand-file-name "saves/" user-emacs-directory))

(make-directory autosave-dir t)
(make-directory backup-dir t)

(setq create-lockfiles nil
      auto-save-file-name-transforms `((".*" ,autosave-dir t))
      backup-directory-alist `(("." . ,backup-dir)))

(setq-default indent-tabs-mode t
              tab-width 4)
(setq c-basic-offset 4)

(require 'multiple-cursors)
(global-set-key (kbd "C-l") #'mc/mark-next-like-this)

(global-set-key (kbd "M-c") #'compile)
(define-key key-translation-map [?\C-h] [?\C-?])
(global-set-key (kbd "<backspace>") #'delete-backward-char)
(global-set-key (kbd "DEL") #'delete-backward-char)

