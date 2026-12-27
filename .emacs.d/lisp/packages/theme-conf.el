;; lisp/packages/theme-conf.el  -*- lexical-binding: t; -*-

(require 'package)

(unless (package-installed-p 'naysayer-theme)
  (package-install 'naysayer-theme))

(load-theme 'naysayer t)

(provide 'theme-conf)
