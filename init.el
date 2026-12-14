(setq gc-cons-threshold 64000000)
(global-auto-revert-mode 1)  
(add-hook 'after-init-hook #'(lambda ()
				 ;; restore after startup
				 (setq gc-cons-threshold 800000)))

(defconst emacs-start-time (current-time)) ;; Keep track of loading time

(load-file (expand-file-name "emacs.el" user-emacs-directory))

;; keep customize settings in their own file
;(setq custom-file "~/.emacs.d/emacs-custom.el")
;(when (file-exists-p custom-file)
;  (load custom-file))

(let ((elapsed (float-time (time-subtract (current-time) emacs-start-time))))
  (message "Loaded packages in %.3fs seconds (timing)" elapsed))
