;;; options-conf.el -*- lexical-binding: t; -*-

;;
;; Line numbers
;;

(setq-default display-line-numbers-type 'relative)
(global-display-line-numbers-mode 1)


;;
;; Indentation
;;

(setq-default
 tab-width 4
 standard-indent 4
 indent-tabs-mode nil)

(electric-indent-mode 1)


;;
;; Display
;;

(setq-default truncate-lines t)

;;
;; Files
;;

(setq make-backup-files nil)


;;
;; Search
;;

(setq search-highlight t
      isearch-lazy-highlight nil)


;;
;; Shell
;;

(when (eq system-type 'windows-nt)
  (setq shell-file-name "powershell.exe"
        explicit-shell-file-name "powershell.exe"
        shell-command-switch "-Command"
        explicit-shell-args '("-NoLogo" "-NoProfile")))

;;
;; Project Root Detection
;;
(setq project-vc-extra-root-markers
      '(".project"
        "build.zig"
        "build.cole"
        "Cargo.toml"
        "go.mod"
        "package.json"
        "pyproject.toml"
        "project.godot"
        "*.csproj"
        "*.sln"))


(provide 'options-conf)
