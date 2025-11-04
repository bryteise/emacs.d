;; Simple profile preferences that should never fail to load

;; visual-line-mode is great for text modes
(add-hook 'text-mode-hook 'turn-on-visual-line-mode)

;; don't sleep emacs accidentally
(global-set-key [(control z)] nil)

;; column numbers
(column-number-mode)

;; camelCase word navigation
(when (boundp 'subword-mode)
  (add-hook 'after-change-major-mode-hook #'(lambda () (subword-mode 1))))

;; Always see that evil unintended whitespace
(setq-default show-trailing-whitespace t)

;; actually nice to upper and lower regions
(put 'downcase-region 'disabled nil)
(put 'upcase-region 'disabled nil)

;; no tabs indentation by default
(setq-default indent-tabs-mode nil)

;; highlight matching parens
(show-paren-mode 1)

;; no startup screen
(setq inhibit-startup-screen t)

;; no menu bar
(menu-bar-mode -1)
(when (fboundp 'tool-bar-mode)
  (tool-bar-mode -1))

;; no scroll bar
(when (fboundp 'scroll-bar-mode)
  (scroll-bar-mode -1))

;; various defaults
(setq apropos-do-all t
      backup-directory-alist `(("." . ,(concat user-emacs-directory "backups")))
      ediff-window-setup-function 'ediff-setup-windows-plain
      ido-enable-flex-matching t
      initial-scratch-message nil
      mouse-yank-at-point t
      partial-completion-mode t
      require-final-newline t
      save-interprogram-paste-before-kill t
      save-place-file (concat user-emacs-directory "places")
      visible-bell t
      x-alt-keysym 'meta
      x-select-enable-clipboard t
      x-select-enable-primary t
      x-super-keysym 'meta)
