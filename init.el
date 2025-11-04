(load (concat user-emacs-directory user-login-name "/wdouglas-defuns.el"))
(load (concat user-emacs-directory user-login-name "/wdouglas-basic-bindings.el"))
(load (concat user-emacs-directory user-login-name "/wdouglas-profile.el"))

(setq package-archives '(("gnu" . "http://elpa.gnu.org/packages/")
                         ("melpa" . "https://melpa.org/packages/")))

(package-initialize)

(when (not package-archive-contents)
  (package-refresh-contents))

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages
   '(anaconda-mode bazel bpftrace-mode c-eldoc cm-mode company
                   company-anaconda company-c-headers company-flx
                   company-irony dash eglot ein elisp-slime-nav envrc
                   ess find-file-in-project flycheck
                   flycheck-pycheckers fuzzy gist go-mode gptel
                   graphql idle-highlight-mode ido-completing-read+
                   lsp-mode magit paredit pylint rustic smart-tab smex
                   solarized-theme swiper toml-mode use-package
                   virtualenv wgsl-mode yaml-mode yasnippet
                   yasnippet-snippets))
 '(safe-local-variable-values '((c-indent-level . 4)))
 '(virtualenv-root "/home/wdouglas/src/tmp/python/")
 '(warning-suppress-types '((comp))))

(package-install-selected-packages)

(load (concat user-emacs-directory user-login-name "/wdouglas-settings.el"))
(load (concat user-emacs-directory user-login-name "/wdouglas-bindings.el"))

(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
