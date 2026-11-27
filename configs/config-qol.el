;; Enable mouse support
(unless window-system
  (require 'mouse)
  (xterm-mouse-mode t)
  (global-set-key [mouse-4] (lambda ()
                              (interactive)
                              (scroll-down 1)))
  (global-set-key [mouse-5] (lambda ()
                              (interactive)
                              (scroll-up 1)))
  (defun track-mouse (e))
  (setq mouse-sel-mode t))


;; set tab-width to 4
(setq-default tab-width 4)
(setq tab-width 4)

;; fix remote keybinding in terminal
(define-key input-decode-map "\e[1;2D" [S-left])
(define-key input-decode-map "\e[1;2C" [S-right])
(define-key input-decode-map "\e[1;2A" [S-up])
(define-key input-decode-map "\e[1;2B" [S-down])

;; enable auto revert mode
(global-auto-revert-mode t)

;; which key
(use-package which-key
  :diminish which-key-mode
  :config
  (which-key-mode))

;; TRAMP remote development
(use-package tramp
  :ensure nil
  :config
  (setq enable-remote-dir-locals t)
  (add-to-list 'tramp-remote-path 'tramp-own-remote-path)
  (let ((process-environment tramp-remote-process-environment))
    (setenv "ENV" "$HOME/.profile")
    (setq tramp-remote-process-environment process-environment))
  (connection-local-set-profile-variables
   'my/tramp-direct-async '((tramp-direct-async-process . t)))
  (connection-local-set-profiles
   '(:application tramp :protocol "ssh") 'my/tramp-direct-async)
  ;; SSH config owns connection sharing, including ProxyCommand hosts.
  (setq tramp-use-connection-share nil))

(use-package tramp-rpc
  :ensure (:host github :repo "ArthurHeymans/emacs-tramp-rpc"
                 :ref "v0.15.0" :files ("lisp/*.el"))
  :after tramp
  :init
  (setq tramp-rpc-deploy-git-build-policy 'release)
  :config
  (setq tramp-default-method "rpc"))


;; multiple-cursors
(use-package multiple-cursors
  :defer t
  :bind ("C-c m" . 'mc/edit-lines))


;; autopair
(electric-pair-mode 1)

;; try for trying new packages
(use-package try
  :defer t)

;; emacs-libvterm
(use-package vterm
  :defer t)
(use-package multi-vterm
  :defer t
  :after vterm)

;; restart-emacs
(use-package restart-emacs
  :defer t)

;; centeralize buffer
(use-package olivetti
  :defer t
  :bind ("C-c o" . olivetti-mode))

;; display help-at-pt
(help-at-pt-set-timer)
(setq help-at-pt-display-when-idle t)

;; tty frontend
(use-package mistty
  :defer t
  :bind (:map mistty-prompt-map
			  ("M-<up>" . mistty-send-key)
			  ("M-<down>" . mistty-send-key)
			  ("M-<left>" . mistty-send-key)
			  ("M-<right>" . mistty-send-key))
  :config
  (set-face-foreground 'mistty-fringe-face "#8FBCBB")
  (setq mistty-allow-tramp-paths t))

;; breadcrumb
(use-package breadcrumb
  :ensure (:host github :repo "joaotavora/breadcrumb" :files ("*.el"))
  :config
  (custom-set-faces '(breadcrumb-face ((t (:foreground "#616e88")))))
  (custom-set-variables '(breadcrumb-project-max-length 0.7))
  (breadcrumb-mode))

(use-package selectric-mode)

;; WakaTime
(use-package wakatime-mode
  :config (global-wakatime-mode)
  :diminish wakatime-mode)

(use-package flymake
  :defer t
  :hook
  (prog-mode . flymake-mode))

(use-package deadgrep
  :defer t)

(use-package kotlin-mode
  :defer t)

(use-package graphql-mode
  :ensure t
  :mode "\\.\\(gql\\|graphql\\|graphqls\\)\\'")

(use-package makefile-executor
  :defer t
  :hook
  ((makefile-mode makefile-ts-mode) . makefile-executor-mode))

(use-package git-timemachine
  :defer t)

(use-package cov
  :preface
  (defun my/cov-mode-local ()
    "Enable coverage only for local files."
    (unless (file-remote-p default-directory)
      (cov-mode 1)))
  :demand t
  :defer t
  :after python
  :init
  (setq cov-coverage-mode t)
  (setq cov-fringe-symbol 'vertical-bar)
  (custom-set-faces
   '(cov-coverage-not-run-face ((t (:foreground "#bf616a"))))
   '(cov-coverage-run-face ((t (:foreground "#3b4252"))))
   '(cov-none-face ((t (:foreground "#d08770")))))

  :config
  (add-to-list 'cov-lcov-patterns (lambda (path file) (concat (car(cdr(cdr(project-current)))) "lcov.info")))
  :hook
  (python-mode . my/cov-mode-local)
  (python-ts-mode . my/cov-mode-local)
  (rust-mode . my/cov-mode-local)
  (rust-ts-mode . my/cov-mode-local)
  (go-mode . my/cov-mode-local)
  (go-ts-mode . my/cov-mode-local)
  (typescript-ts-mode . my/cov-mode-local)
  (tsx-ts-mode . my/cov-mode-local))

(use-package direnv
  :config
  (direnv-mode))

(use-package nushell-mode
  :defer t)

(use-package nushell-ts-mode
  :defer t
  :after nushell-mode)

(use-package protobuf-mode
  :defer t
  :mode "\\.proto\\'")

(use-package csv-mode
  :ensure (:host github :repo "emacsmirror/csv-mode")
  :config
  (add-to-list 'auto-mode-alist '("\\.[Cc][Ss][Vv]\\'" . csv-mode)))

(use-package casual
  :defer t
  :ensure (:host github :repo "kickingvegas/casual" :files ("lisp/*.el"))
  :config ((require 'casual-dired))
  :bind (:map dired-mode-map
			  ("C-o" . casual-dired-tmenu)))

(use-package hl-todo
  :config
  (global-hl-todo-mode))

(use-package hcl-mode
  :mode "\\.hcl\\'"
  :defer t)

;; alt/option move line
(use-package move-text
  :defer t
  :bind
  ("M-<up>" . 'move-text-up)
  ("M-<down>" . 'move-text-down))

;; bind find-file-at-point to C-c f
(bind-key "C-c f" 'find-file-at-point)

;; dired extensions
(use-package dired-subtree
  :ensure (:host github :repo "Fuco1/dired-hacks" :files ("dired-subtree.el"))
  :bind
  (:map dired-mode-map
		;; Toggle dired-subtree with tab
		("<tab>" . dired-subtree-toggle)))

(use-package dired-collapse
  :ensure (:host github :repo "Fuco1/dired-hacks" :files ("dired-collapse.el"))
  :bind
  (:map dired-mode-map
		;; Toggle dired-collapse-mode
		("C-c C-c" . dired-collapse-mode)))


(provide 'config-qol)
;;; config-qol.el ends here
