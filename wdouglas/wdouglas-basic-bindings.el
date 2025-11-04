;;; keybindings

;; New kill region (you know like awesome)
(global-set-key (kbd "C-c k") 'kill-region)
;; New kill word because it is easist!
(global-set-key (kbd "C-w") 'backward-kill-word)
;; Yaay easy peasy spelling completion
(global-set-key (kbd "C-c C-w") (quote ispell-complete-word-interior-frag))
;; Just try and get the word!
(global-set-key (kbd "C-c <tab>") (quote ispell-complete-word))
;; Set begining of line for indented code
(global-set-key (kbd "C-c C-a") 'back-to-indentation)
;; comment uncomment for region
(global-set-key (kbd "C-c c") 'comment-or-uncomment-region)
;; Set backward-kill-sexp to something usable
(global-set-key (kbd "M-]") 'backward-kill-sexp)
;; Set indent with electric enabled (default)
(global-set-key (kbd "C-j") 'newline)
(global-set-key (kbd "RET") 'electric-newline-and-maybe-indent)
;; Set bindings for custom functions
(global-set-key (kbd "M-p") 'wdouglas/goto-match-paren)
(global-set-key (kbd "C-x C-R") 'wdouglas/find-alternative-file-with-sudo)
;; hippie expand is the best
(global-set-key (kbd "M-/") 'hippie-expand)
;; a slightly more advanced buffer manager
(global-set-key (kbd "C-x C-b") 'ibuffer)
;; regex search forward/back
(global-set-key (kbd "C-s") 'isearch-forward-regexp)
(global-set-key (kbd "C-r") 'isearch-backward-regexp)
;; Window movement
(global-set-key (kbd "C-x O") (lambda nil (interactive) (other-window -1)))
(global-set-key (kbd "C-x C-o") (lambda nil (interactive) (other-window 2)))
;; Font scaling
(define-key global-map (kbd "C-+") 'text-scale-increase)
(define-key global-map (kbd "C--") 'text-scale-decrease)
