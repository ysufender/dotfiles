;; early-init.el  -*- lexical-binding: t; -*-

;; Set up Melpa and Elpa
(setq package-enable-at-startup nil)
(setq package-user-dir
      (expand-file-name "elpa/" user-emacs-directory))

(setq package-archives
      '(("gnu"    . "https://elpa.gnu.org/packages/")
	("nongnu" . "https://elpa.nongnu.org/nongnu/")
	("melpa"  . "https://melpa.org/packages/")))

;; No bells
(setq ring-bell-function #'ignore
      visible-bell nil)

;; Disable Windows System Beep
(when (fboundp 'set-message-beep)
  (set-message-beep 'silent))
