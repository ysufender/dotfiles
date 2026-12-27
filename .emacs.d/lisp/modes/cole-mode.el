;;; cole-mode.el --- Major mode for editing Cole files -*- lexical-binding: t; -*-

;;; Commentary:
;; Converted from Vim syntax file for Cole.

;;; Code:

(defconst cole-font-lock-keywords
  (let ((keywords '("pub" "mut" "fn" "struct" "let" "enum" "union"
                    "while" "if" "else" "code" "return" "switch"
                    "defer" "break" "continue" "and" "or" "for"
                    "extern" "unreachable"))
        (types '("u32" "i32" "u8" "i8" "float" "void" "bool" "type"
                 "noreturn" "any"))
        (builtins '("typeInfo" "hasField" "compileError" "bitSet"
                    "bitSizeOf" "unreachable" "enumStr" "typeOf"
                    "field" "fieldIndex" "hasDef" "definitionIndex"
                    "this" "sizeOf" "as" "cast" "compileLog" "unsafeCast"))
        (literals '("true" "false" "undefined"))
        (preprocs '("import")))
    `(
      ;; TODO inside comments (prepend so it overrides comment face)
      ("\\<\\(TODO\\)\\>" 1 'font-lock-warning-face prepend)

      ;; Preprocessor
      (,(regexp-opt preprocs 'words) . 'font-lock-preprocessor-face)

      ;; Directives: #(...)
      ("#([^)]*)" . 'font-lock-keyword-face)

      ;; Keywords
      (,(regexp-opt keywords 'words) . 'font-lock-keyword-face)

      ;; Builtins
      (,(regexp-opt builtins 'words) . 'font-lock-builtin-face)

      ;; Literals (keywords + @ident)
      (,(regexp-opt literals 'words) . 'font-lock-constant-face)
      ("@[A-Za-z_][A-Za-z0-9_]*" . 'font-lock-constant-face)

      ;; Types (keywords + PascalCase identifiers)
      (,(regexp-opt types 'words) . 'font-lock-type-face)
      ("\\<[A-Z][A-Za-z0-9_]*" . 'font-lock-type-face)

      ;; Scoping: Foo:: or bar::
      ("\\<\\([A-Za-z_][A-Za-z0-9_]*\\)[ \t]*::" 1 'font-lock-constant-face)

      ;; Function calls/definitions: foo(...)
      ("\\<\\([a-z_][A-Za-z0-9_]*\\)[ \t]*(" 1 'font-lock-function-name-face)

      ;; Numbers
      ("\\<[0-9]+" . 'font-lock-constant-face)

      ;; Single-character literals: 'a'
      ("'[^']'" . 'font-lock-string-face)

      ;; Identifiers (fallback for remaining lowercase/underscore names)
      ("\\<[a-z_][A-Za-z0-9_]*" . 'font-lock-variable-name-face)

      ;; Operators / punctuation
      ("[+\\-*/!=><:(){},.|;&\\[\\]]" . 'font-lock-delimiter-face)))
  "Syntax highlighting rules for `cole-mode'.")

(defvar cole-mode-syntax-table
  (let ((st (make-syntax-table)))
    ;; Underscores are part of words
    (modify-syntax-entry ?_ "w" st)

    ;; Double quotes for strings
    (modify-syntax-entry ?\" "\"" st)

    ;; C-style // line comments and nested /* */ block comments
    (modify-syntax-entry ?/ ". 124b" st)
    (modify-syntax-entry ?* ". 23n" st)
    (modify-syntax-entry ?\n "> b" st)

    ;; Single quotes handled as single-char literals in font-lock
    (modify-syntax-entry ?' "." st)
    st)
  "Syntax table for `cole-mode'.")

(defun cole-indent-line ()
  "Indent current line of Cole code based on brace/paren depth."
  (interactive)
  (let ((indent-col 0))
    (save-excursion
      (beginning-of-line)
      (let ((depth (car (syntax-ppss))))
        (setq indent-col (* depth 4)))
      (when (looking-at "^[ \t]*[]})]")
        (setq indent-col (max 0 (- indent-col 4)))))
    (indent-line-to indent-col)))

;;;###autoload
(define-derived-mode cole-mode prog-mode "Cole"
  "Major mode for editing Cole source files."
  :syntax-table cole-mode-syntax-table
  (setq-local font-lock-defaults '(cole-font-lock-keywords))
  (setq-local comment-start "// ")
  (setq-local comment-end "")
  (setq-local indent-line-function #'cole-indent-line)
  (setq-local indent-tabs-mode nil))

;;;###autoload
(add-to-list 'auto-mode-alist '("\\.cole\\'" . cole-mode))

(provide 'cole-mode)
;;; cole-mode.el ends here
