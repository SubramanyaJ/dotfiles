(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)
(setq initial-scratch-message nil)

(require 'package)
(setq package-archives
      '(("gnu" . "https://elpa.gnu.org/packages/")
        ("melpa" . "https://melpa.org/packages/")))
(package-initialize)

(setq initial-buffer-choice "~/probe")
(setq dired-listing-switches "-lah")
(setq dired-kill-when-opening-new-dired-buffer t)
(fset 'yes-or-no-p 'y-or-n-p)

(set-frame-font "Iosevka Term 18")
(global-visual-line-mode 1)
(setq ring-bell-function 'ignore)
(setq display-line-numbers-type 'relative)
(global-display-line-numbers-mode 1)
;; (add-to-list 'default-frame-alist '(fullscreen . fullboth))

(add-to-list 'warning-suppress-log-types '(files missing-lexbind-cookie))
(setq make-backup-files nil
      auto-save-default nil
      create-lockfiles nil)

(global-set-key (kbd "M-c") #'compile)
(setq compile-command "make")

(setq-default indent-tabs-mode t
              tab-width 4)

(require 'consult)
(global-set-key (kbd "C-x b") #'consult-buffer)

(require 'vertico)
(vertico-mode 1)

(require 'marginalia)
(marginalia-mode 1)

(require 'orderless)
(setq completion-styles '(orderless basic)
      completion-category-defaults nil
      completion-category-overrides
      '((file (styles partial-completion))))

(require 'evil)
(evil-mode 1)
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-enabled-themes '(modus-vivendi-tritanopia)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
