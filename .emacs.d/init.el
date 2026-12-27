;; init.el  -*- lexical-binding: t; -*-

;; General
(setq inhibit-startup-screen t
      ring-vell-function #'ignore)

;; Interface
(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)

;; Quality of Life
(global-display-line-numbers-mode 2)
(save-place-mode 1)
(recentf-mode 1)
(global-auto-revert-mode 1)

(require 'package)
(package-initialize)

(require 'use-package)

(add-to-list 'load-path
	     (expand-file-name "lisp/packages/" user-emacs-directory))

(add-to-list 'load-path
	     (expand-file-name "lisp/modes/" user-emacs-directory))

(add-to-list 'load-path
	     (expand-file-name "lisp/"          user-emacs-directory))

(require 'options-conf)
(require 'evil-conf)
(require 'keymap-conf)
(require 'drag-stuff-conf)
(require 'telescope-conf)
(require 'theme-conf)
(require 'ghostel-conf)

(require 'cole-mode)

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages
   '(consult drag-stuff evil ghostel hotfuzz marginalia markdown-mode
             naysayer-theme orderless uxntal-mode vertico zig-mode))
 '(warning-suppress-types '((use-package))))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
