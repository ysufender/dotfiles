;;; keymap-conf.el -*- lexical-binding: t; -*-

(require 'evil)
(require 'windmove)

;;
;; Leader keymaps
;;

(defvar keybind-normal-leader-map (make-sparse-keymap))
(defvar keybind-visual-leader-map (make-sparse-keymap))

(define-key evil-normal-state-map
            (kbd "SPC")
            keybind-normal-leader-map)

(define-key evil-visual-state-map
            (kbd "SPC")
            keybind-visual-leader-map)


;; Bind a key in both leader maps.
(defun keybind-set-leader (key command)
  (define-key keybind-normal-leader-map (kbd key) command)
  (define-key keybind-visual-leader-map (kbd key) command))


;;
;; Custom commands
;;

;; Substitute the symbol under the cursor throughout the buffer.
(defun keybind-substitute-symbol ()
  (interactive)

  (let ((old (thing-at-point 'symbol t)))
    (unless old
      (user-error "No symbol at point"))

    (let ((new (read-string
                (format "Replace '%s' with: " old)
                old))
          (case-fold-search t)
          (count 0))

      (save-excursion
        (goto-char (point-min))

        (while (re-search-forward
                (concat "\\_<" (regexp-quote old) "\\_>")
                nil t)

          (replace-match new t t)
          (setq count (1+ count))))

      (message "Replaced %d occurrence(s)" count))))


;; Execute a command in the underlying shell.
(defun keybind-run-shell-command ()
  (interactive)

  (async-shell-command
   (read-shell-command "Command to Execute >>> ")))


;; Delete into Evil's black-hole register.
(evil-define-operator keybind-delete-black-hole (beg end type)
  "Delete without modifying the yank register."
  (evil-delete beg end type ?_))


;; Visual paste without replacing the previous yank register.
(defun keybind-visual-paste-preserving-register ()
  (interactive)

  (let ((evil-kill-on-visual-paste nil))
    (evil-visual-paste 1 ?0)))


;;
;; Normal state
;;

(define-key evil-normal-state-map (kbd "Q") #'ignore)


;;
;; Leader mappings
;;

;; Search and replace
(keybind-set-leader "s"   #'keybind-substitute-symbol)
(keybind-set-leader "fw"  #'isearch-forward)

;; Evaluate current file
(keybind-set-leader "SPC" #'eval-buffer)

;; Shell
;; (keybind-set-leader "cmd" #'keybind-run-shell-command)

;; Buffer management
(keybind-set-leader "bd" #'kill-current-buffer)

;; Delete without overwriting registers
(keybind-set-leader "d" #'keybind-delete-black-hole)

;; Jump history
(keybind-set-leader "jp" #'evil-jump-backward)
(keybind-set-leader "jn" #'evil-jump-forward)

;; Window splitting
(keybind-set-leader "vs" #'split-window-right)
(keybind-set-leader "hs" #'split-window-below)

;; Window navigation
(keybind-set-leader "wl" #'windmove-right)
(keybind-set-leader "wh" #'windmove-left)
(keybind-set-leader "wj" #'windmove-down)
(keybind-set-leader "wk" #'windmove-up)

;; File navigation (native Emacs commands for now)
(keybind-set-leader "ff" #'find-file)
(keybind-set-leader "fg" #'rgrep)
(keybind-set-leader "fb" #'switch-to-buffer)

;; File explorer (temporary native implementation)
(keybind-set-leader "e" #'dired-jump)

;; LSP
(keybind-set-leader "rst" #'eglot-reconnect)
(keybind-set-leader "fr"  #'xref-find-references)
(keybind-set-leader "k"   #'eldoc-doc-buffer)
(keybind-set-leader "fd"  #'xref-find-definitions)
(keybind-set-leader "rn"  #'eglot-rename)
(keybind-set-leader "fm"  #'eglot-format-buffer)


;;
;; Diagnostics
;;

(evil-define-key 'normal eglot-mode-map
  (kbd "I") #'flymake-show-buffer-diagnostics)


;;
;; Visual-only mappings
;;

(define-key keybind-visual-leader-map
            (kbd "p")
            #'keybind-visual-paste-preserving-register)


(provide 'keymap-conf)
