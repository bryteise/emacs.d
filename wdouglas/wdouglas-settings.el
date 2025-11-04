;;; default theme
(load-theme 'leuven t)

;;; configure auth file
(setq auth-sources '((:source "~/.emacs.d/.authinfo.gpg")))

;;; Overwrite or set settings up differently from the default
;;; Just print it out =P
(setq browse-url-browser-function 'print)

;;; add zsh to be opened in sh-mode
(setq auto-mode-alist (cons '("\\.zsh$" . sh-mode) auto-mode-alist))

;;; whitespace settings
(use-package whitespace
  :ensure nil
  :config
  (setq whitespace-style '(trailing lines space-before-tab
				    indentation space-after-tab)
	whitespace-line-column 80))

;;; yasnippet settings
(use-package yasnippet
  :ensure t
  :init
  (yas-global-mode 1)
  :bind
  (("C-c C-y i" . 'yas-insert-snippet)
   ("C-c C-y e" . 'yas-expand)))

;;; Some erc config
(use-package erc
  :ensure nil
  :defer t
  :config
  (setq erc-user-full-name "William Douglas")

  ;; (setq erc-autojoin-channels-alist
  ;;       '(("irc.server.com" "#channel")))
  ;; Truncate buffers so they don't hog core.
  (setq erc-lurker-hide-list '("JOIN" "PART" "QUIT"))
  (setq erc-lurker-threshold-time 3600)
  (setq erc-max-buffer-size 20000))

;;; global flycheck
(use-package flycheck
  :ensure t
  :init
  (global-flycheck-mode))

;;; c stuff
(use-package c-mode
  :hook ((c-mode . eglot-ensure)
	 (c++-mode . eglot-ensure)
	 (c-mode-common . (lambda ()
			    (setq-default c-basic-offset 4
					  tab-width 4
					  indent-tabs-mode t)))))

;;; company-mode
(use-package company
  :ensure t
  :defer t
  :hook (after-init . global-company-mode)
  :config
  (use-package company-irony :ensure t :defer t)
  (setq company-idle-delay                nil
        company-minimum-prefix-length     5
        company-show-quick-access         t
        company-tooltip-limit             20
        company-tooltip-align-annotations t)
  :bind ("C-t" . company-complete-common))

;;; go config
(use-package go-mode
  :init
  (defun eglot-format-buffer-on-save ()
    (add-hook 'before-save-hook #'eglot-format-buffer -10 t))
  :hook ((go-mode . eglot-format-buffer-on-save)
	 (go-mode . eglot-ensure)
	 (go-mode . flycheck-mode)
	 (go-mode . yas-minor-mode)))

;;; rust config
(use-package rust-mode
  :ensure t
  :init
  (setq rust-mode-treesitter-derive t))

(use-package rustic
  :ensure t
  :config
  (setq rustic-format-on-save t)
  (setq rustic-lsp-client 'eglot)
  :custom
  (rustic-analyzer-command '("rustup" "run" "stable" "rust-analyzer"))
  :after (rust-mode))

;;; python config
(use-package python-mode
  :ensure nil
  :defer t
  :hook
  (python-mode . eglot-ensure))

;;; direnv
(use-package envrc
  :ensure t
  :hook (after-init . envrc-global-mode))

;;; gptel config
(use-package gptel
  :ensure t
  :bind
  ( :prefix "C-c g"
    :prefix-map wdouglas-gptel-prefix-map
    ("g" . #'gptel-send)
    ("w" . #'gptel-rewrite))
  :config
  (setq gptel-model 'gemini-2.5-pro)
  (setq gptel-include-reasoning "*Reasoning*")
  (setq gptel-backend (gptel-make-gemini "Gemini"
                        :key #'gptel-api-key-from-auth-source
                        :stream t)))

;;; configuration from tramp  with zsh
(setq tramp-shell-prompt-pattern "^[^$>\n]*[#$%>] *\\(\[[0-9;]*[a-zA-Z] *\\)*")

;;; zap up to char
(autoload 'zap-up-to-char "misc"
  "Kill up to, but not including ARGth occurrence of CHAR." t)

;;; smex
(use-package smex
  :ensure t
  :demand t
  :bind
  ("M-x" . #'smex))

;;; saveplace
(use-package saveplace
  :ensure t
  :init
  (toggle-save-place-globally))

;;; ido mode as much as possible
(use-package ido-completing-read+
  :ensure t
  :init
  (setq ido-enable-flex-matching t)
  (ido-ubiquitous-mode t)
  (ido-mode t))
