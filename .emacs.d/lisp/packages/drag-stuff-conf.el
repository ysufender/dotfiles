;; lisp/packages/drag-stuff-conf.el  -*- lexical-binding: t; -*-

(require 'package)

(unless (package-installed-p 'drag-stuff)
  (package-install 'drag-stuff))

(autoload 'drag-stuff-down "drag-stuff" nil t)
(autoload 'drag-stuff-up "drag-stuff" nil t)

(define-key evil-visual-state-map
            (kbd "J") #'drag-stuff-down)

(define-key evil-visual-state-map
            (kbd "K") #'drag-stuff-up)


(provide 'drag-stuff-conf)
