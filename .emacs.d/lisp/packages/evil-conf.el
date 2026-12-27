;; lisp/packages/evil-conf.el  -*- lexical-binding: t; -*-

(require 'package)

(unless (package-installed-p 'evil)
  (package-install 'evil))

(require 'evil)
(evil-mode 1)

(provide 'evil-conf)
