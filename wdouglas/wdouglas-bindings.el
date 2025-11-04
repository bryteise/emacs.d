;;; keybindings

(global-set-key (kbd "C-c =") 'ispell-word)

;; up to character
(global-set-key (kbd "M-z") 'zap-up-to-char)

;; eval-replace from anywhere
(global-set-key (kbd "C-c e") 'wdouglas/fc-eval-and-replace)

(provide 'wdouglas-bindings)
