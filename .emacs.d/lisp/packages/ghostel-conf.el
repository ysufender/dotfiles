;; lisp/packages/ghostel-conf.el  -*- lexical-binding: t; -*-

(require 'package)

(unless (package-installed-p 'ghostel)
  (package-install 'ghostel))

(keybind-set-leader "cmd" #'ghostel-project)

(provide 'ghostel-conf)
