;;; fuzzy-conf.el -*- lexical-binding: t; -*-

(require 'vertico)
(require 'hotfuzz)
(require 'consult)
(require 'project)

;; Completion UI
(vertico-mode 1)

;; Actual fuzzy matching
(setq completion-styles '(hotfuzz basic)
      completion-category-defaults nil
      completion-category-overrides
      '((file (styles hotfuzz basic))))

;; Find files with fd.
;; fdfind is the Debian/Ubuntu executable name.
(setq consult-fd-args
      '((if (executable-find "fdfind")
            "fdfind"
          "fd")
        "--full-path --color=never --hidden --exclude .git"))

;; Use the project's root, not the current buffer's directory.
(defun telescope-project-root ()
  (let ((project (project-current t)))
    (unless project
      (user-error "No project selected"))
    (project-root project)))

;; Project file finder
(defun telescope-project-find-file ()
  (interactive)
  (consult-fd (telescope-project-root)))

;; Project-wide text search
(defun telescope-project-grep ()
  (interactive)
  (consult-ripgrep (telescope-project-root)))

;; Leader mappings
(keybind-set-leader "ff" #'telescope-project-find-file)
(keybind-set-leader "fg" #'telescope-project-grep)
(keybind-set-leader "fb" #'consult-buffer)
(keybind-set-leader "fl" #'consult-line)

(provide 'telescope-conf)
