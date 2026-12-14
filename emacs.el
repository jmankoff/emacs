(require 'package)

(setq package-enable-at-startup nil)
(add-to-list 'package-archives  '("melpa" . "https://melpa.org/packages/") t)
(add-to-list 'package-archives '("non-gnu" . "http://elpa.nongnu.org/nongnu/") t)
(package-initialize)
(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package))
(setq package-enable-at-startup nil)

(defvar use-package-verbose t)
(require 'use-package)
(setq use-package-always-ensure t)
(setq use-package-always-defer t)
(use-package diminish)
(require 'bind-key)

(message "JM:  loading Emacs Path")
(setenv "PATH" (concat "/Users/jmankoff/bin:" (getenv "PATH")))
(setenv "PATH" (concat "/usr/local/bin:" (getenv "PATH")))
(setenv "PATH" (concat "/opt/homebrow/bin:" (getenv "PATH")))
(setq exec-path (split-string (getenv "PATH") ":"))

(message "JM:  loading Personal Information")
(setq user-full-name "Jen Mankoff"
      user-mail-address "jmankoff@acm.org")

(use-package all-the-icons-ibuffer
  :init (all-the-icons-ibuffer-mode 1))

(use-package all-the-icons-dired
  :hook (dired-mode . all-the-icons-dired-mode))

(message "JM: setting up global defaults")
  (message (format-time-string "%Y-%m-%d %H:%M:%S"))
  ;(setq initial-major-mode 'org-mode)

  (load "server")
  (unless (server-running-p) (server-start))

  (setq-default auto-mode-case-fold t)
  (setq kill-whole-line t)          ; delete newline too
  (setq next-line-add-newlines nil) ; CTRL-n stops at bottom. 
  (setq scroll-step 1)              ; one line per scroll
  (setq scroll-margin 3)
  (setq transient-mark-mode t)     ; highlight regions
  (setq toggle-truncate-lines t)   ; show $ rather than wrap lines
  (setq visual-line-mode t)
  (setq scroll-error-top-bottom 'true)
  (setq x-stretch-cursor t)
  (delete-selection-mode t)  ; overwrite selected text
  ;; Clean up prompt so that Org Babel Shell Sessions work
  (setenv "PS1" "$ ")
  (setenv "PROMPT_COMMAND" "")
  (fset 'yes-or-no-p 'y-or-n-p) ; stop forcing me to spell out "yes"
  (setq make-backup-files t)
  (setq backup-directory-alist '(("." . "~/tmp/emacs-backups"))) ; No backup~s
  (setq load-prefer-newer t)
  ;(setq ispell-extra-args '("--master=custom"))
  (setq ispell-list-command "list")
  (setq ispell-program-name "/opt/homebrew/bin/aspell")
  (global-set-key (kbd "C-c j") 'flyspell-check-previous-highlighted-word)
  (setq flyspell-use-meta-tab nil)

  (setq line-number-mode t)         ; show line numbers in status bar
  (setq column-number-mode t)
  (setq fancy-splash-delay 0)
  (setq inhibit-startup-screen t)
  (setq inhibit-splash-screen t)
  ;(setq initial-scratch-buffer nil)
  (setq initial-scratch-message "")
  (setq inhibit-startup-message t)
  (setq visible-bell t)
  (setq echo-keystrokes 0.1
  	   use-dialog-box nil)
  (setq tab-width 4) ;; Automatically becomes buffer-local when set. So why bother?
  (setq one-buffer-one-frame nil)
  (setq sentence-end-double-space nil)
  (setq desktop-save-mode 1)
  (setq-default display-line-numbers-current-absolute t
  	    display-line-numbers-width 2
  	    display-line-numbers-widen t
  	    display-line-numbers nil) ;; t or 'visual or 'relative
  (size-indication-mode)
  (setq browse-url-browser-function 'browse-url-default-macosx-browser)
  (display-battery-mode)
  (display-time-mode)
  (tool-bar-mode -1)

  (defun show-file-name ()
  "Show the full path file name in the minibuffer."
  (interactive)
  (message (buffer-file-name))
  (kill-new (file-truename buffer-file-name))
)

;; global keybindings
;;(setq mac-command-modifier 'meta)
(setq mac-command-key-is-meta 'meta)
(message "JM: setting up global keybindings")
(message (format-time-string "%Y-%m-%d %H:%M:%S"))
(global-set-key "\C-c2" 'make-frame-command)
(global-set-key "\C-c0" 'delete-frame)
(global-set-key "\C-o" 'other-frame)
;;(global-set-key (kbd "C-x k") 'kill-this-buffer)
(global-set-key (kbd "C-x W") (lambda () (interactive) (kill-this-buffer) (delete-frame)))
(global-set-key (kbd "C-x C-b") 'ibuffer)

(global-set-key (kbd "C-+") 'text-scale-increase) ;; font sizes
(global-set-key (kbd "C--") 'text-scale-decrease)

(global-set-key (kbd "C-x k") 'kill-this-buffer)

(global-set-key "\C-cg" 'goto-line)
(global-set-key "\C-cS" 'shell)
(global-set-key "\C-cm" 'save-and-compile)
(global-set-key "\C-cM" 'man)
(global-set-key "\C-cy" 'yank-match)
(global-set-key [C-return] 'newline)

(global-set-key "\C-cl" 'org-store-link)
(global-set-key "\C-ca" 'org-agenda)
(global-set-key "\C-ct" 'org-toggle-link-display)

(global-set-key "\C-cz" 'show-file-name)

(defun kill-this-buffer ()	; for the menu bar
  "Kill the current buffer.
When called in the minibuffer, get out of the minibuffer
using `abort-recursive-edit'.

This command can be reliably invoked only from the menu bar,
otherwise it could decide to silently do nothing."
  (interactive)
  (kill-buffer (current-buffer)))

;(global-set-key (kbd "M-x") 'helm-M-x)

(use-package ido
  :init 
  (ido-mode t)
  (ido-everywhere t)
  :config
  (ido-mode (quote both))
  (setq read-file-name-completion-ignore-case t)
  (setq read-buffer-completion-ignore-case t)
  (mapc (lambda (x)
  (add-to-list 'completion-ignored-extensions x))
  '(".aux" ".bbl" ".blg" ".exe"
  ".log" ".meta" ".out" ".pdf"
  ".synctex.gz" ".tdo" ".toc"
  "-pkg.el" "-autoloads.el"
  "Notes.bib" "auto/")))
(use-package ido-vertical-mode
  :init (ido-vertical-mode t))

(use-package remark-mode)

(use-package ox-reveal
:ensure ox-reveal)

(setq org-reveal-root "http://cdn.jsdelivr.net/reveal.js/3.0.0/")
(setq org-reveal-mathjax t)

(use-package htmlize
:ensure t)

;; Or, with use-package:
(use-package quarto-mode
  :mode (("\\.Rmd" . poly-quarto-mode))
)

(use-package smartparens-config
    :ensure smartparens
    :config
    (progn
      (show-smartparens-global-mode t)))


;; (add-hook 'org-mode-hook 'turn-on-smartparens-strict-mode)
;; (add-hook 'prog-mode-hook 'turn-on-smartparens-strict-mode)
;; (add-hook 'markdown-mode-hook 'turn-on-smartparens-strict-mode)

(use-package paren
  ;; :defer nil
  :init (show-paren-mode)
  :config
  (setq show-paren-style 'expression ;; or 'parenthesis
	  show-paren-when-point-inside-paren t
	  show-paren-highlight-openparen t
	  show-paren-when-point-in-periphery t)
  (set-face-attribute 'show-paren-match nil :background nil :underline nil :foreground nil :bold t)
  (set-face-attribute 'show-paren-match-expression nil :background nil :underline nil :foreground nil :bold t)
  )

(setq uniquify-buffer-name-style 'forward)
(setq uniquify-separator "/")
(setq uniquify-after-kill-buffer-p t)    ; rename after killing uniquified
(setq uniquify-ignore-buffers-re "^\\*") ; don't muck with special buffers

;; https://github.com/seth/my-emacs-dot-d/blob/master/emacs-init.org
(use-package saveplace
  :config 
  (setq save-place-file (concat user-emacs-directory "saveplace"))
  (setq-default save-place t))

(use-package highlight-numbers
  :commands highlight-numbers-mode
  :init (add-hook 'prog-mode-hook 'highlight-numbers-mode))

(message "JM:  setting up org mode critical files")
  (setq-default org-directory "~/org/")

  (setq org-agenda-files
    ; (list "work/" "current/" "family/" "google-calendar/" "old/" "other/" )
	(list (concat org-directory "work/")
              (concat org-directory "current/")
	      (concat org-directory "family/")
					;(concat org-directory "google-calendar")
	      (concat org-directory "other/")
	      )
	)
    ;; jm-org-teaching-files jm-org-writing-files)
  


(setq jm-org-teaching-files 		  
        (list  (concat org-directory "current/teaching.org")
               (concat org-directory "current/26aucapstone-todos.org")
               (concat org-directory "current/27wi.org")
               (concat org-directory "current/access-teaching.org")
              ;;  "teaching/340.trello"
              ;;  "teaching/cse340-w20.trello"
              ))

  (setq jm-org-writing-files 		  
        (list  (concat org-directory "current/ref-letters.org")
               (concat org-directory "current/writing.org")
               (concat org-directory "work/reviews.org")
               (concat org-directory "current/funding.org")))

  (setq jm-org-current-projects
        (list (concat org-directory "current/create.org")
              (concat org-directory "current/students.org")
              (concat org-directory "current/knitting.org")
              (concat org-directory "current/27wi.org")
              (concat org-directory "other/loans.org")
              (concat org-directory "work/irb.org")
              (concat org-directory "work/reimbursements.org")
              (concat org-directory "other/3dprinter.org")
              (concat org-directory "current/todos.org")))

  (setq jm-org-family-files
        (list (concat org-directory "family/anind.org")
              (concat org-directory "current/birthdays.org")
              (concat org-directory "family/donations.org")
              (concat org-directory "family/finances.org")
              (concat org-directory "family/me.org")
              (concat org-directory "family/gifts.org")
              (concat org-directory "current/honeydo.org")
              (concat org-directory "family/kids.org")
              (concat org-directory "family/chickens.org")
              (concat org-directory "current/health.org")
              (concat org-directory "family/travel-planning.org")))

(setq jm-org-critical-files (append jm-org-writing-files jm-org-teaching-files jm-org-current-projects))

  (setq jm-org-clocktable-files
        org-agenda-files)
;	  (append jm-org-writing-files
;		  (list (concat org-directory "work/create.org")
;			(concat org-directory "work/administration.org")
;			(concat org-directory "work/students.org")
;			(concat org-directory "other/todos.org")
;			(concat org-directory "family/health.org")
;			(concat org-directory "family/kids.org")
;			(concat org-directory "family/honeydo.org")
;			(concat org-directory "family/travel-planning.org")
;			(concat org-directory "family/gifts.org"))))

(defun jm-org-clocktable-files () "return timekeeping org files"
  (mapcar (lambda (s) (concat org-directory s)) jm-org-clocktable-files))

(setq jm-calendar (list (concat org-directory "google-calendar")))

(message "JM:  Setting up org mode")
    (message (format-time-string "%Y-%m-%d %H:%M:%S"))

    (use-package org
      ;; :load-path "~/local/src/org-mode/lisp"
      :ensure org-contrib
      ;ensure org-macs
      :ensure org-ql
      :hook ((org-mode . flyspell-mode)
    	   (org-mode . visual-line-mode))
      :init
      (setq org-directory "~/org/")

      

      :config
      (add-to-list 'auto-mode-alist '("\\.org_archive" . org-mode))

      ;(require 'org-install)
      ;; Enable habit tracking (and a bunch of other modules)
      (use-package org-autolist)
      (use-package htmlize)

      (add-hook 'org-mode-hook (lambda () (org-autolist-mode)))

      ; (setq org-id-link-to-org-use-id 'create-if-interactive-and-no-custom-id)
      ; (setq org-id-method 'ts)

      (setq org-agenda-span 8)
      (setq org-agenda-ndays 8)
      (setq org-deadline-warning-days 3)
      (setq org-agenda-show-all-dates t)
      (setq org-agenda-skip-additional-timestamps-same-entry t)
      (setq org-agenda-skip-function-global '(org-agenda-skip-entry-if 'todo '("CANCELLED" "DONE" "✅" "SUBMITTED" "ACCEPTED")))
      (setq org-agenda-skip-deadline-if-done t)
      ; (setq org-agenda-skip-scheduled-if-done t)
      (setq org-agenda-skip-scheduled-if-deadline-is-shown t)
      (setq org-agenda-start-on-weekday nil)
      ; (setq org-reverse-note-order t)
      (setq org-enforce-todo-dependencies t)
      (setq org-enforce-todo-checkbox-dependencies t)
      (setq org-agenda-dim-blocked-tasks t)
      ; (setq org-agenda-todo-ignore-deadlines nil)
      ; (setq org-agenda-todo-ignore-scheduled nil)
      ; (setq org-agenda-todo-ignore-timestamp nil)
      ; (setq org-agenda-todo-ignore-with-date nil)
      ; (setq org-agenda-todo-ignore-honor-ignore-options nil)
      (setq org-agenda-current-time-string "Current Time")
      (setq org-agenda-tags-column -105)
      ;;(setq org-agenda-time-grid '((daily today require-timed) (08:00 09:00 10:00 11:0 12:00) "" ""))
      (setq org-agenda-time-grid '((daily today require-timed) () nil nil))
      (setq org-agenda-use-time-grid t)
      (setq org-fill-context-prefix nil)
      (setq org-agenda-format-date "%Y-%m-%d (%a)")
      (setq export-latex-table-caption-above nil)
      (setq org-hide-block-startup t)
      (setq org-startup-with-inline-images "inlineimages")
      (setq org-latex-preview-ltxpng-directory "~/tmp/ltxpng")
      (setq org-format-latex-options (plist-put org-format-latex-options :scale 1.5))
      ;; (setq org-catch-invisible-edits 'smart)
      (setq org-catch-invisible-edits 'show-and-error)
      (setq org-image-actual-width 500)
      (setq org-cycle-separator-lines 0)
      (setq org-indirect-buffer-display 'new-frame)
      (setq org-display-custom-times t)
      (setq org-time-stamp-custom-formats '("<%m/%d/%y %a>" . "<%m/%d/%y %a %I:%M %p>"))
      ;;(setq search-invisible t) ;; search inside links
      (setq org-special-ctrl-a/e t)
      (setq org-export-with-broken-links t)
      (setq org-tags-column -66)
      (setq org-yank-adjusted-subtrees nil)
      (setq org-table-header-line-mode t)
      (setq org-support-shift-select t)
      (setq org-display-remote-inline-images 'cache)
      ;(setq org-todo-state-tags-triggers
      ;'(("CANCELLED" ("ARCHIVE" . t)))) 

      (setq org-ctrl-k-protect-subtree t)

      (setq org-drawers '("PROPERTIES" "CLOCK" "LOGBOOK" "RESULTS"))
      (setq org-drawers (append org-drawers '("NOTES" "COMMENTS" "DRAWER")))
      (setq org-log-into-drawer t)  ;; Use log drawers

      ;; @note; !timestamp; enter/leave; leave triggered iff entered state doesn't log. 
      ;; ♻️❕❎ ⚠️ ✔︎ ✘ 
      (setq org-todo-keywords
        '((sequence "REPORT" "BUG" "KNOWNCAUSE" "|" "FIXED")
    	(sequence "|" "CANCELLED(c!)")
    	(sequence "URGENT(u!)" "IMPORTANT(i@/@)" "NOT IMPORTANT(n!)" "|" "DONE" "✅(.)")
    	(sequence "WAITING(w@/!)" "|" )
    	(sequence "PRINT(p/!)" "|" )
    	(sequence "SUBMITTED(s)" "|"  "︎ACCEPTED(a)")
    	))

      ;(setq org-log-done 'note
      ;	  org-log-reschedule 'note
      ;	  org-log-delschedule 'note
      ;	  org-log-redeadline 'note
      ;	  org-log-deldeadline 'note
      ;	  org-log-refile 'note)

      (setq org-tag-persistent-alist '(("@create" . ?c) ("@work" . ?w) ("@anind" . ?a) 
    		    ("@jen" . ?j) ("@liz" . ?l) ("@arun" . ?r) ("@kavi" . ?k)
    		    ("@kathleen" . ?q) ("@tony" . ?y) ("@olivia" . ?o) ("@kathleen" . ?k)
    		    ("@home" . ?h) ("@teaching" . ?t) ("@funding" . ?f) 
    		    ("read") ("write") ("code") ("call") ("research")
    		    ("short") ("long") ("finance") 
    		    ("@phone" . ?p)
    		    )) 

      ;; Sorting order for tasks on the agenda
      (setq org-agenda-sorting-strategy
    	  (quote ((agenda time-up priority-down todo-state-up)
    		  (todo priority-down)
    		  (tags priority-down)
    		  )))


      ;; http://orgmode.org/manual/Link-abbreviations.html#Link-abbreviations
      (setq org-link-abbrev-alist
    	  '(("google"    . "http://www.google.com/search?q=")
    	    ("map"       . "http://maps.google.com/maps?q=%s")
    	    ;("mus"       . "mu4e:query:%s")
    	    ))

      

      )

    
  (defun jm/org-reset-and-refresh ()
    "Reset Org's parse cache in all buffers, then rebuild the agenda if it's open."
    (interactive)
    (org-element-cache-reset 'all)
    (when (get-buffer org-agenda-buffer-name)
      (with-current-buffer org-agenda-buffer-name
        (org-agenda-redo t)))
    (message "Org cache reset; agenda refreshed"))

(global-unset-key (kbd "C-c o"))
(global-set-key (kbd "C-c o r") #'jm/org-reset-and-refresh)

(message "JM: setting up org agendas")
(message (format-time-string "%Y-%m-%d %H:%M:%S"))
(defun my-org-agenda ()
  "Display the custom agenda."
  (interactive)
  (switch-to-buffer "*Org Agenda*")
  (org-agenda nil "e" nil)
  (delete-other-windows)
 )


(setq org-agenda-custom-commands
	'(
	  ("i" "Max info"  
	   (
	    (tags-todo "+DEADLINE<=\"<+3d>\""
		       ((org-agenda-overriding-header "Deadline <= 3 Days")))
	    (agenda "" ((org-agenda-span 1)
			(org-agenda-overriding-header "Scheduled Today")
			(org-deadline-warning-days 0)
			;(org-agenda-skip-scheduled-if-done t)
			;(org-agenda-skip-deadline-if-done t)		      
			;(org-agenda-skip-timestamp-if-done t)
			))
	    (todo "WAITING|DELEGATED")
	    (todo "IMPORTANT")
	    (todo "PRINT")
	    (agenda "" ((org-agenda-start-day "+1d")
			(org-agenda-overriding-header "Upcoming")
			;(org-agenda-skip-scheduled-if-done t)
			;(org-agenda-skip-deadline-if-done t)		      
			;(org-agenda-skip-timestamp-if-done t)
			;(org-deadline-warning-days 0)
			))
  	(todo "NOT IMPORTANT")
	    ))
	  ("u" "Urgent and Important"
	   (
	    (todo "IMPORTANT")
	    (todo "URGENT")
	    ))
	  ("s" "Stuck"
	   ((stuck ""
		   ((org-agenda-files jm-org-critical-files))
		   (org-agenda-overriding-header "Stuck work projects:")
		   (org-tags-list-sublevels nil)		   
		   )))
	  ("w" "Writing"
	   ((todo "URGENT"
		  ((org-agenda-files jm-org-writing-files))
		  )
	    (todo "IMPORTANT"
		  ((org-agenda-files jm-org-writing-files))
		  )
	    (todo "SUBMITTED"
		  ((org-agenda-skip-function '(org-agenda-skip-entry-if 'todo '("CANCELLED" "DONE" "✅" "ACCEPTED"))))
		  ((org-agenda-files jm-org-writing-files))
		  )
	    (todo "WAITING|DELEGATED"
	      ((org-agenda-files jm-org-writing-files))
		  )
	    (agenda "" (
			(org-agenda-files jm-org-writing-files)
			;(org-agenda-skip-scheduled-if-done t)
			;(org-agenda-skip-deadline-if-done t)		      
			(org-deadline-warning-days 7)))
	    ))
	    ("t" "Teaching" 
	     ((todo "URGENT"
		    ((org-agenda-files jm-org-teaching-files)))
	      (todo "IMPORTANT"
		    ((org-agenda-files jm-org-teaching-files)))
	      (todo "WAITING|DELEGATED"
		    ((org-agenda-files jm-org-teaching-files))) 
	      (todo "SUBMITTED"
		    ((org-agenda-files jm-org-teaching-files)))
	      (agenda "" (
		 (org-agenda-files jm-org-teaching-files)
		 (org-agenda-span 7)
		 (org-agenda-start-on-weekday nil)
		 ;(org-agenda-skip-scheduled-if-done t)
		 ;(org-agenda-skip-deadline-if-done t)		      
		 (org-deadline-warning-days 7) ))     
	      ))
	    ("c" "My Custom Agenda"
	     ((tags "REFILE" ((org-agenda-overriding-header "REFILE")))
	      (tags-todo "+DEADLINE<=\"<+3d>\""
			 ((org-agenda-overriding-header "Deadline <= 3 Days")
			  ))
	      (todo "INPROGRESS" ((org-agenda-overriding-header "In Progress")))
	      (todo "WAITING|VERIFY" ((org-agenda-overriding-header "Waiting or Verify")))
	      (agenda "" (
			  (org-agenda-span 1)
			  (org-agenda-overriding-header "Scheduled Today")
			  (org-deadline-warning-days 0)
			  ;(org-agenda-skip-scheduled-if-done t)
			  ;(org-agenda-skip-deadline-if-done t)		      
			  (org-agenda-skip-timestamp-if-done t)
			  ))
	      (agenda "" (
			  (org-agenda-start-day "+1d")
			  (org-agenda-overriding-header "Upcoming")
			  ;(org-agenda-skip-timestamp-if-done t)
			  (org-deadline-warning-days 0)
			  ;(org-agenda-skip-scheduled-if-done t)
			  ;(org-agenda-skip-deadline-if-done t)		      
			  ))
	      (todo "SOMEDAY" ((org-agenda-overriding-header "Someday"))))
	       nil ("~/Downloads/c-agenda.txt"))
	    ("p" "Printable Agenda" agenda "" nil ("~/Downloads/txt-agenda.txt"))
	    ))

(message "JM: setting up org habits")
(message (format-time-string "%Y-%m-%d %H:%M:%S"))


(with-eval-after-load 'org
  (add-to-list 'org-modules 'org-checklist t)    
  (add-to-list 'org-modules 'org-habit t))
(require 'org-habit)
(require 'org-checklist)  
(setq org-habit-show-habits-only-for-today nil)
(setq org-habit-graph-column 68)
(setq org-habit-show-habits t)
(setq org-habit-show-all-today t)
(setq org-habit-following-days 3)
(setq org-habit-preceding-days 7)

(message "JM: setting up org notifications")
(use-package org-notifications
  :after org
  :config (org-notifications-start))

(setq org-stuck-projects
      '("TODO={.+}/-DONE-ACCEPTED-CANCELLED" nil nil "SCHEDULED:\\|DEADLINE:"))

					;	'("/-INFO-DONE-ACCEPTED-CANCELLED" nil nil "SCHEDULED:\\|DEADLINE:\\@calendar"))
					;      '("TODO={.+}/-DONE-CANCELLED" nil nil "SCHEDULED:\\|DEADLINE:"))
					;      '("CANCELLED" "TODO"  "\\<IGNORE\\>")

(message "JM: setting up org archiving")
(setq org-archive-location (concat org-directory "/archive/%s_archive::"))
;; (define-key org-mode-map (kbd "C-c C-x C-s") nil)
;;(setq org-archive-default-command 'org-archive-subtree) ;; C-c C-x C-a

;;
;; Archive subtrees under the same hierarchy as the original org file.
;; Link: https://gist.github.com/Fuco1/e86fb5e0a5bb71ceafccedb5ca22fcfb
;;

;; From https://github.com/daviderestivo/emacs-config/blob/master/lisp/org-archive-subtree.el
;; (require 'dash)
(use-package dash)
(defadvice org-archive-subtree (around fix-hierarchy activate)
  (let* ((fix-archive-p (and (not current-prefix-arg)
			       (not (use-region-p))))
	   (afile  (car (org-archive--compute-location
			 (or (org-entry-get nil "ARCHIVE" 'inherit) org-archive-location))))
	   (buffer (or (find-buffer-visiting afile) (find-file-noselect afile))))
    ad-do-it
    (when fix-archive-p
	(with-current-buffer buffer
	  (goto-char (point-max))
	  (while (org-up-heading-safe))
	  (let* ((olpath (org-entry-get (point) "ARCHIVE_OLPATH"))
		 (path (and olpath (split-string olpath "/")))
		 (level 1)
		 tree-text)
	    (when olpath
	      (org-mark-subtree)
	      (setq tree-text (buffer-substring (region-beginning) (region-end)))
	      (let (this-command) (org-cut-subtree))
	      (goto-char (point-min))
	      (save-restriction
		(widen)
		(-each path
		  (lambda (heading)
		    (if (re-search-forward
			 (rx-to-string
			  `(: bol (repeat ,level "*") (1+ " ") ,heading)) nil t)
			(org-narrow-to-subtree)
		      (goto-char (point-max))
		      (unless (looking-at "^")
			(insert "\n"))
		      (insert (make-string level ?*)
			      " "
			      heading
			      "\n"))
		    (cl-incf level)))
		(widen)
		(org-end-of-subtree t t)
		(org-paste-subtree level tree-text))))))))

;; code in Org
(message "JM: setting up languages")
(org-babel-do-load-languages
 'org-babel-load-languages
 '((emacs-lisp . t)   
   (shell . t)
   ;;(ipython . t)
   (python . t)
   (gnuplot . t)
   ; (octave . t)
   ; (dot . t)
   ;; (latex . t)
   (calc . t)
   ;(typescript . t)
   ;; (R . t)
   ; (ditaa . t)
   (makefile . t)
   ;; (C . t)
   ;; (jupyter . t)
   ))

;; (setq org-ditaa-jar-path "/usr/local/Cellar/ditaa/0.10/libexec/ditaa0_10.jar") 
(setq org-ditaa-jar-path "/usr/share/ditaa/ditaa.jar")

(message "JM: setting up org trello")
(message (format-time-string "%Y-%m-%d %H:%M:%S"))
(use-package org-trello
  :after org
  :init     
    (add-to-list 'auto-mode-alist '("\\.trello$" . org-mode))
    (add-hook 'org-mode-hook
	      (lambda ()
		(let ((filename (buffer-file-name (current-buffer))))
		  (when (and filename (string= "trello" (file-name-extension filename)))
		    (org-trello-mode)))))
  :config 
    (message "config org-trello")
    (setq org-trello-current-prefix-keybinding "C-c t")
    )

(message "JM: setting up org clocking")
  (message (format-time-string "%Y-%m-%d %H:%M:%S"))
  (setq org-clock-into-drawer "CLOCK")
  (setq org-after-todo-state-change-hook '(org-clock-out-if-current))
  (setq org-clock-persist 'history) 
  (org-clock-persistence-insinuate) 
  ; (setq org-agenda-columns-add-appointments-to-effort-sum t)
  (setq org-columns-default-format "%40ITEM(Task) %TAGS %3PRIORITY %TODO %7Effort(Effort){:} %10CLOCKSUM  %10CLOCKSUM_T ")
  (setq org-clock-idle-time 10)
  (setq org-time-clocksum-format (quote (:hours "%d" :require-hours t :minutes ":%02d" :require-minutes t)))
  ;; Agenda clock report parameters
;(setq org-agenda-clockreport-parameter-plist
;	'(:link t :maxlevel 6 :fileskip0 t :compact t :narrow 60 :score 0))
(setq org-clocktable-default-properties '(:link t :scope agenda :compact t :block thismonth :emphasize t))

(message "JM: setting up org theme")
   (message (format-time-string "%Y-%m-%d %H:%M:%S"))
   (font-lock-add-keywords 'org-mode
                           '(("^ *\\([-]\\) "
                              (0 (prog1 () (compose-region (match-beginning 1)  (match-end 1) "•"))))))
   (use-package org-bullets
     :config
     (add-hook 'org-mode-hook (lambda () (org-bullets-mode 1))))

   (use-package spacemacs-theme
                 :init (load-theme 'spacemacs-light t)
   )

   ;(setq spacemacs-theme-custom-colors 
   ;(custom-set-faces
   ;   '(org-level-1 ((t (:foreground "#8a2aa7" :height 1))))
   ;   '(org-level-2 ((t (:foreground "#503fa9" :height 1))))
   ;   '(org-level-3 ((t (:foreground "#1d829e" :height 1))))
   ;   '(org-level-4 ((t (:foreground "#1d992a"))))
   ;   '(org-level-5 ((t (:foreground "#d6a525"))))
   ;   '(org-level-6 ((t (:foreground "dark-grey"))))
   ;   '(org-level-7 ((t (:foreground "black"))))
   ;   '(org-level-8 ((t (:foreground "black"))))
   ;)

   (setq org-todo-keyword-faces
         '(("URGENT" . org-warning)
           ("WAITING" . org-todo)
           ("IMPORTANT" . org-priority) ("NOT IMPORTANT" . org-footnote)
           ("DELEGATED" . org-todo)
           ("SUBMITTED" . org-done)
           ("INFO" . org-default)
           ("CANCELLED" . org-footnote)))


      (let* ((variable-tuple
           (cond ((x-list-fonts "Source Sans Pro") '(:font "Source Sans Pro"))
                 ((x-list-fonts "Lucida Grande")   '(:font "Lucida Grande"))
                 ((x-list-fonts "Verdana")         '(:font "Verdana"))
                 ((x-family-fonts "Sans Serif")    '(:family "Sans Serif"))
                 (nil (warn "Cannot find a Sans Serif Font.  Install Source Sans Pro."))))
          (base-font-color     (face-foreground 'default nil 'default))
          (headline           `(:inherit default :weight bold :foreground ,base-font-color)))
           (custom-theme-set-faces
      'user
      `(org-level-8 ((t (,@headline ,@variable-tuple))))
      `(org-level-7 ((t (,@headline ,@variable-tuple))))
      `(org-level-6 ((t (,@headline ,@variable-tuple))))
      `(org-level-5 ((t (,@headline ,@variable-tuple))))
      `(org-level-4 ((t (,@headline ,@variable-tuple :height 1.01))))
      `(org-level-3 ((t (,@headline ,@variable-tuple :height 1.05))))
      `(org-level-2 ((t (,@headline ,@variable-tuple :height 1.1))))
      `(org-level-1 ((t (,@headline ,@variable-tuple :height 1.15))))
      `(org-document-title ((t (,@headline ,@variable-tuple :height 2.0 :underline nil))))))

    ;; from https://lucidmanager.org/productivity/ricing-org-mode/
      (setq org-startup-indented t)
      (setq org-pretty-entities t)
      (setq org-use-sub-superscripts "{}")
      (setq org-hide-emphasis-markers t)
      (setq org-startup-with-inline-images t)
      (setq org-image-actual-width '(300))
      (setq-default line-spacing 2)

   (use-package org-appear
     :hook
     (org-mode . org-appear-mode))
 (use-package org-modern
     :hook
     (org-mode . global-org-modern-mode)
     :custom
     (org-modern-keyword nil)
     (org-modern-checkbox nil)
     (org-modern-table nil))
(use-package org-fragtog
   :after org
   :hook
   (org-mode . org-fragtog-mode)
   :custom
   (org-format-latex-options
    (plist-put org-format-latex-options :scale 2)
    (plist-put org-format-latex-options :foreground 'auto)
    (plist-put org-format-latex-options :background 'auto)))

(message "JM: setting up bash")
(add-hook 'shell-script-mode (setq sh-basic-offset 2))

(message "JM: setting up latex")
(use-package latex
  :ensure auctex
  :config
    (setq TeX-auto-save t)
    (setq TeX-parse-self t)
    (setq-default TeX-master nil)
    (setq reftex-label-alist '(AMSTeX))
    (setq reftex-enable-partial-scans t
	       reftex-save-parse-info t
	       reftex-use-multiple-selection-buffers t)
  :init
    (add-hook 'LaTeX-mode-hook   'visual-line-mode) ; with AUCTeX LaTeX mode
    (add-hook 'latex-mode-hook   'visual-line-mode) ; with AUCTeX LaTeX mode
    (add-hook 'latex-mode-hook 'turn-on-reftex)   ; with Emacs latex mode
    (add-hook 'LaTeX-mode-hook 'turn-on-reftex)   ; with AUCTeX LaTeX mode
)

(eval-after-load "latex"
  '(TeX-add-style-hook
    "cleveref"
    (lambda ()
	(if (boundp 'reftex-ref-style-alist)
	     (add-to-list
	      'reftex-ref-style-alist
	      '("Cleveref" "cleveref"
		(("\\cref" ?c) ("\\Cref" ?C) ("\\cpageref" ?d) ("\\Cpageref" ?D)))))
	(reftex-ref-style-activate "Cleveref")
	(TeX-add-symbols
	  '("cref" TeX-arg-ref)
	  '("Cref" TeX-arg-ref)
	  '("cpageref" TeX-arg-ref)
	  '("Cpageref" TeX-arg-ref)))))

(message "JM: setting up bibtex")
  (use-package bibtex
    :config
    (setq bibtex-entry-format '(opts-or-alts required-fields numerical-fields sort-fields))
    (setq bibtex-autokey-name-year-separator "")
    (setq bibtex-autokey-names 1)
    (setq bibtex-autokey-year-title-separator "")
    (setq bibtex-autokey-preserve-case t)
    (setq bibtex-autokey-titleword-separator "-")
    (setq bibtex-autokey-titleword-length 20)
    (setq bibtex-autokey-year-length 4)
    (setq bibtex-autokey-titlewords 1)
    (setq bibtex-autokey-titlewords-stretch 0)
    (setq bibtex-align-at-equal-sign t)
    (setq bibtex-autokey-name-case-convert-function 'capitalize)
    (setq bibtex-text-indentation 14)
    :init
    (add-hook 'bibtex-mode-hook
		'(lambda ()
		   (setq fill-column 100)))

    (message "JM: setting up bibtex-link-pdf")
    (defun my/bibtex-link-pdf ()
      "Prompt for PDF on disk. Refile and rename according to BibTeX entry"
      (interactive)
      (let ((case-fold-search t)
    	  (start (bibtex-beginning-of-entry))
    	  (_ (or (looking-at bibtex-any-entry-maybe-empty-head)
    		 (error "Not inside a BibTeX entry")))
    	  (entry-type (bibtex-type-in-head))
    	  (key (bibtex-key-in-head))
    	  )
        (setq thepdf (read-file-name "Select PDF to link to BibTeX entry: " "~/Desktop/"))
        (setq thefile (last (split-string thepdf "/")))
        (setq thename (car (split-string key "_" t)))
        (setq letter (car (split-string key "" t)))
        ;;(setq year (bibtex-autokey-get-field "year"))
        ;;(setq thefirstword (downcase (car (split-string (bibtex-autokey-get-field "title") " " t))))
        (setq newpath (concat "./" letter "/" thename))
        (setq newfile (concat key ".pdf"))
        (bibtex-end-of-entry)
        (previous-line)
        (bibtex-make-field "file" t t)
        (insert (concat newpath "/" newfile))
        (make-directory newpath t)
        (rename-file thepdf (concat newpath "/" newfile) 1)
        ))
    
    (eval-after-load 'bibtex '(define-key bibtex-mode-map (kbd "C-c C-p") 'my/bibtex-link-pdf))
    
    (defun my/open-pdf-from-bibtex ()
      (interactive)
      (let ((case-fold-search t)
    	  (start (bibtex-beginning-of-entry))
    	  (_ (or (looking-at bibtex-any-entry-maybe-empty-head)
    		 (error "Not inside a BibTeX entry")))
    	  (entry-type (bibtex-type-in-head))
    	  (key (bibtex-key-in-head))
    	  )
        (setq-local author (car (split-string key "_" t)))
        (setq-local cmd (concat
    		       "~/bin/o "
    		       "/home/kdm/Documents/Papers/"
    		       (substring author 0 1)
    		       "/"
    		       author
    		       "/"
    		       (concat key "*.pdf")))
        (message cmd)
        (shell-command-to-string cmd)
        ))
    
    (eval-after-load 'bibtex '(define-key bibtex-mode-map (kbd "C-c C-o") 'my/open-pdf-from-bibtex))
    
    (defun kdm/bibtex-electric-brace nil
      "When called twice, wrap next character in {}"
      (interactive)
      (if (looking-back "{")
    	(progn (forward-char 1)
    	       (insert "}"))
        (insert "{")))
    (eval-after-load 'bibtex '(define-key bibtex-mode-map (kbd "{") 'kdm/bibtex-electric-brace))
    
    ;; https://www.anghyflawn.net/blog/2014/emacs-give-a-doi-get-a-bibtex-entry/
    (defun my/get-bibtex-from-doi (doi)
      "Get a BibTeX entry from the DOI"
      (interactive "MDOI: ")
      (let ((url-mime-accept-string "text/bibliography;style=bibtex"))
        (with-current-buffer 
    	  (url-retrieve-synchronously 
    	   (format "http://dx.doi.org/%s" 
    		   (replace-regexp-in-string "http://dx.doi.org/" "" doi)))
    	(switch-to-buffer (current-buffer))
    	(goto-char (point-max))
    	(setq bibtex-entry 
    	      (buffer-substring 
    	       (string-match "@" (buffer-string))
    	       (point)))
    	(kill-buffer (current-buffer))))
      (insert (decode-coding-string bibtex-entry 'utf-8))
      (bibtex-fill-entry))
    
    (eval-after-load 'bibtex '(define-key bibtex-mode-map (kbd "C-c C-d") 'my/get-bibtex-from-doi))
    
    )

(message "JM: setting up bibtex")
  (use-package reftex
    :config
	(setq reftex-default-bibliography (list "." ".."))
	(setq reftex-bibliography-commands '("bibliography" "nobibliography" "addbibresource"))
	)

(message "JM: setting up typescript")
    (use-package tide
	:ensure t
	:config
	(progn
	  (company-mode +1)
	  ;; aligns annotation to the right hand side
	  (setq company-tooltip-align-annotations t)
	  (add-hook 'typescript-mode-hook #'setup-tide-mode)
	  (add-to-list 'auto-mode-alist '("\\.ts\\'" . typescript-mode))
	  (add-to-list 'auto-mode-alist '("\\.tsx\\'" . typescript-mode))
    ))

    (use-package json-mode
    :ensure t
    :config
    (progn
	(flycheck-add-mode 'json-jsonlint 'json-mode)
	(add-hook 'json-mode-hook 'flycheck-mode)
	(setq js-indent-level 2)
	(add-to-list 'auto-mode-alist '("\\.json" . json-mode))))

  ;; use web-mode + tide-mode for javascript instead
(use-package js2-mode
  :ensure t
  :config
  (progn
    (add-hook 'js2-mode-hook #'setup-tide-mode)
    ;; configure javascript-tide checker to run after your default javascript checker
    (setq js2-basic-offset 2)
    (flycheck-add-next-checker 'javascript-eslint 'javascript-tide 'append)
    (add-to-list 'interpreter-mode-alist '("node" . js2-mode))
    (add-to-list 'auto-mode-alist '("\\.js\\'" . js2-mode))))

  (use-package web-mode
    :ensure t
    :config
    (progn
	(add-to-list 'auto-mode-alist '("\\.tsx\\'" . web-mode))
	(add-to-list 'auto-mode-alist '("\\.js"     . web-mode))
	(add-to-list 'auto-mode-alist '("\\.html"   . web-mode))
	;; this magic incantation fixes highlighting of jsx syntax in .js files
	(setq web-mode-content-types-alist
	      '(("jsx" . "\\.js[x]?\\'")))
	(add-hook 'web-mode-hook
		  (lambda ()
		    (setq web-mode-code-indent-offset 2)
		    (when (string-equal "tsx" (file-name-extension buffer-file-name))
		      (setup-tide-mode))
		    (when (string-equal "jsx" (file-name-extension buffer-file-name))
		      (setup-tide-mode))
		    (when (string-equal "js" (file-name-extension buffer-file-name))
		      (progn
			(setup-tide-mode)
			(with-eval-after-load 'flycheck
			  (flycheck-add-mode 'typescript-tslint 'web-mode)
			  (flycheck-add-mode 'javascript-tide 'web-mode))))))
	))

(setq processing-location "/usr/local/bin/processing-java")
(setq processing-application-dir "/Applications/Processing.app")
(setq processing-sketchbook-dir "~/Documents/Processing")
(setq processing-output-dir "/tmp")

(defun processing-mode-init ()
  (make-local-variable 'ac-sources)
  (setq ac-sources '(ac-source-dictionary ac-source-yasnippet))
  (make-local-variable 'ac-user-dictionary)
  (setq ac-user-dictionary (append processing-functions
                                   processing-builtins
                                   processing-constants)))

;(add-to-list 'ac-modes 'processing-mode)
(add-hook 'processing-mode-hook 'processing-mode-init)

(message "JM: setting up shell")
(use-package shell
  :commands (kdm/shell)
  :bind ("M-S" . kdm/shell)
  :bind (:map shell-mode-map
		("C-p" . comint-previous-input)
		("C-n" . comint-next-input))
  :init
  (defun kdm/shell ()
    (interactive)
    (shell (kdm/shell-dir-name)))

  (defun kdm/shell-dir-name ()
    "Set shell name based on current folder name"
    (interactive)
    (concat "*"
	      (if (file-remote-p default-directory)
		  (concat 
		   (file-remote-p default-directory 'host) ":"
		   (file-remote-p default-directory 'localname)
		   )
		(file-name-nondirectory
		 (directory-file-name (expand-file-name default-directory))))
	      "-shell*"))
  :config
  (defun add-process-sentinel (sentinel &optional process)
    "Add SENTINEL to PROCESS.
  PROCESS defaults to the process of the current buffer.
  Use this function with care.
  If there is already a process sentinel SENTINEL is used as after-advice.
  That can fail if the process sentinel is reset by some other function."
    (unless process
      (setq process (get-buffer-process (current-buffer))))
    (let ((old (process-sentinel process)))
      (cond
       ((symbolp old)
        (advice-add old :after sentinel))
       ((null old)
        (set-process-sentinel process sentinel))
       (t (warn "Cannot set sentinel %S for process %S." sentinel process)))))
  
  (defun my/shell-mode-hook ()
    "Custom `shell-mode' behaviours."
    ;; Kill the buffer when the shell process exits.
    (add-process-sentinel
     (lambda (process signal)
       (and (memq (process-status process) '(exit signal))
            (buffer-live-p (process-buffer process))
            (kill-buffer (process-buffer process))))))
  
  (add-hook 'shell-mode-hook 'my/shell-mode-hook)
  ;; (global-set-key "\M-S" 'kdm/shell)
  (global-set-key "\M-s" 'kdm/sh-send-line-or-region)
  
  (defun kdm/sh-send-line-or-region () 
    (interactive)
    (if (use-region-p) 
        (append-to-buffer (get-buffer (kdm/shell-dir-name)) (mark)(point))
      (let (p1 p2)
        (setq p1 (line-beginning-position))
        (setq p2 (line-end-position))
        (append-to-buffer (get-buffer (kdm/shell-dir-name)) p1 p2)
        ))
    (let (b)
      (setq b (get-buffer (current-buffer)))
      (switch-to-buffer-other-window (get-buffer (kdm/shell-dir-name)))
      (execute-kbd-macro "\C-m")
      (switch-to-buffer-other-window b)
      )
    )
  (setq
   comint-scroll-to-bottom-on-input t  ; always insert at the bottom
   comint-scroll-to-bottom-on-output t ; always add output at the bottom
   comint-scroll-show-maximum-output t ; scroll to show max possible output
   comint-completion-autolist t        ; show completion list when ambiguous
   comint-input-ignoredups t           ; no duplicates in command history
   comint-completion-addsuffix t       ; insert space/slash after file completion
  )
  
  ;; interpret and use ansi color codes in shell output windows
  (ansi-color-for-comint-mode-on)
  (use-package bash-completion
    :after shell
    :config (bash-completion-setup))
  
  ;; ;; make completion buffers disappear after 3 seconds.
  ;; (add-hook 'completion-setup-hook
  ;;   (lambda () (run-at-time 3 nil
  ;;     (lambda () (delete-windows-on "*Completions*")))))
  )

(message "JM: setting up magit")
  (use-package magit
    :config (setq magit-diff-refine-hunk 'all)
    ;;(add-hook 'magit-mode-hook 'visual-line-mode)
    (setq magit-display-buffer-function #'magit-display-buffer-fullframe-status-v1)
    :init
	;; Close popup when commiting - this stops the commit window
	;; hanging around
	;; From: http://git.io/rPBE0Q
	(defadvice git-commit-commit (after delete-window activate) (delete-window))
	(defadvice git-commit-abort (after delete-window activate) (delete-window))
  )
  
  
  (defun endless/visit-pull-request-url ()
  "Visit the current branch's PR on Github."
  (interactive)
  (browse-url
   (format "https://github.com/%s/pull/new/%s"
	     (replace-regexp-in-string
	      "\\`.+github\\.com:\\(.+\\)\\.git\\'" "\\1"
	      (magit-get "remote"
			 (magit-get-push-remote)
			 "url"))
	     (magit-get-current-branch))))
  
  (defun endless/visit-merge-request-url-gitlab ()
  "Visit the current branch's PR on Gitlab."
  (interactive)
  (browse-url
   (format "https://gitlab.cs.washington.edu/%s/-/merge_requests/new"
           (replace-regexp-in-string
            "\\`.+gitlab\\.cs\\.washington\\.edu:\\(.+\\)\\.git\\'" "\\1"
            (magit-get "remote"
                       (magit-get-push-remote)
                       "url")
            (magit-get-current-branch)))))
  
(eval-after-load 'magit
  '(define-key magit-mode-map "v"
	       'endless/visit-pull-request-url))
(eval-after-load 'magit
  '(define-key magit-mode-map "h"
	       'endless/visit-merge-request-url-gitlab))


(message "JM: setting up forge")
(use-package forge)

(message "JM: setting up git-timemachine")
(use-package git-timemachine)

(message "JM: setting up dired")
(use-package dired
  :ensure nil ;; system package, just configure here, don't install
  :config
  ;; always delete and copy recursively
  (setq delete-by-moving-to-trash t)
  (setq dired-recursive-deletes 'always)
  (setq dired-recursive-copies 'always)

  (setq dired-listing-switches "-FGhol --group-directories-first --time-style=long-iso")
  (setq	dired-dwim-target t)

  (setq	dired-auto-revert-buffer t)
  (setq insert-directory-program "/opt/homebrew/opt/coreutils/libexec/gnubin/ls") ; use proper GNU ls 

  ;; (defadvice dired-readin
  ;;     (after dired-after-updating-hook first () activate)
  ;;   "Sort dired listings with directories first before adding mark."
  ;;   (netsight-sort-directories-first))

  (setq dired-guess-shell-alist-user '(("\\.shp\\'" "qgis")))
  (use-package openwith)
  (setq openwith-associations '(("\\.shp\\'" "qgis" (file))))
  (openwith-mode t)

  
)

(message "JM: setting up dired+")
(use-package dired+
  :after dired
  :load-path "~/.emacs.d/lisp"
  :config
  (set-face-attribute 'dired-ignored nil :foreground "#000000")
  (set-face-attribute 'diredp-ignored-file-name nil :foreground "#000000")
  (set-face-attribute 'diredp-file-suffix nil :bold t)
  (setq diredp-image-preview-in-tooltip 250)
  (setq diredp-auto-focus-frame-for-thumbnail-tooltip-flag t)
  )

(use-package image-dired)

(message "JM: setting up dired-filetype-face")
(use-package dired-filetype-face
  :config (deffiletype-face "pdf" "black")
  )

(message "JM: setting up dired-filter")
(use-package dired-filter
  :config
  (setq dired-filter-group-saved-groups '(("default"
					     ("PDF" (extension . "pdf"))
					     ("LaTeX" (extension "tex" "bib" "tex" "sty" "fls"))
					     ("Org" (extension . "org"))
					     ("Code" (extension "sh" "py"))
					     ("Images" (extension "jpg" "jpeg" "png" "gif"))
					     ("Geospatial" (extension "tif" "tiff" "shp" "gpk" "qgz"))
					     ("Archives" (extension "zip" "rar" "gz" "bz2" "tar")))
					    ("code"
					     ("Bash" (extension . "sh"))
					     ("Python" (extension . "py"))
					     ("Lisp" (extension "el" "elc"))
					     ("C" (extension "c" "h" "cpp" "c++" "cxx"))
					     ("Fortran" (extension "f" "f77" "f95"))
					     ("Octave" (extension . "m")))
					    ("docs"
					     ("Microsoft" (extension "doc" "docx" "ppt"))
					     ("PDF" (extension . "pdf")))
					    ("doc source"
					     ("Microsoft" (extension "doc" "docx" "ppt"))
					     ("PDF" (extension . "pdf"))
					     ("Bibliographies" (extension . "bib"))
					     ("LaTeX Source" (extension . "tex"))
					     ("LaTeX Extra" (extension "sty" "fls")))
					    ))
  :bind (:map dired-mode-map
		("/ i i" . dired-filter-by-git-ignored)
		("/ i G" . dired-filter-group-load-group)
		("/ i g" . dired-filter-group-mode)))

(message "JM: setting up peep-dired")
(use-package peep-dired
  :after dired
  :bind (:map dired-mode-map
		("P" . peep-dired))
  :config 
  (setq peep-dired-ignored-extensions '("mkv" "iso" "mp4"))
  (setq peep-dired-cleanup-on-disable t))

(message "JM: setting up dired-postframe")
(use-package dired-posframe
  :after dired)
;;  :bind (:map (dired-mode-map ("C-*" . dired-posframe-show))))

(message "JM: setting up iedite")
(use-package iedit
  :bind ("C-h C-;" . iedit-mode))

(message "JM: setting up expand-region")
(use-package expand-region
  :bind ("C-=" . er/expand-region))

(message "JM: setting up company")
(use-package company
  :init
  (add-hook 'after-init-hook 'global-company-mode)
  :config 
  (global-set-key (kbd "M-/") 'company-complete)
  (define-key company-active-map (kbd "C-f") 'company-filter-candidates)
  (setq company-show-numbers t)
  (setq company-idle-delay 0.5)
  (setq company-minimum-prefix-length 3)
  )

(message "JM: setting up which-key")
(use-package which-key
  :config (which-key-mode)
  ;; (which-key-setup-side-window-bottom)
  (which-key-setup-minibuffer)
  (setq which-key-idle-delay 0.5
	  ;; which-key-show-early-on-C-h t
	  ;; which-key-sort-order 'which-key-key-order
	  which-key-sort-order 'which-key-key-order-alpha))

(message "JM: setting up smart-beginning-off-line")
(defun smarter-move-beginning-of-line (arg)
  "Move point back to indentation of beginning of line.

Move point to the first non-whitespace character on this line.
If point is already there, move to the beginning of the line.
Effectively toggle between the first non-whitespace character and
the beginning of the line.

If ARG is not nil or 1, move forward ARG - 1 lines first.  If
point reaches the beginning or end of the buffer, stop there."
  (interactive "^p")
  (setq arg (or arg 1))

  ;; Move lines first
  (when (/= arg 1)
    (let ((line-move-visual nil))
	(forward-line (1- arg))))

  (let ((orig-point (point)))
    (back-to-indentation)
    (when (= orig-point (point))
	(move-beginning-of-line 1))))

;; remap C-a to `smarter-move-beginning-of-line'
(global-set-key [remap move-beginning-of-line]
				  'smarter-move-beginning-of-line)

(defun eovlp ()
  (= (point)
     (save-excursion
       (end-of-visual-line)
       (point))))

(defun smarter-move-end-of-line (arg)
  (interactive "P")
  (if (eovlp) (end-of-line) (end-of-visual-line)))

;; remap C-a to `smarter-move-beginning-of-line'
(global-set-key [remap org-end-of-line]
		                'smarter-move-end-of-line)

;; The opposite of fill-paragraph
(message "JM: setting up unfill-paragraph")
(defun unfill-paragraph ()
  "Takes a multi-line paragraph and makes it into a single line of text."
  (interactive)
  (let ((fill-column (point-max)))
    (fill-paragraph nil)))
;; Handy key definition
(define-key global-map "\M-Q" 'unfill-paragraph)

(defun kdm/kill-buffer-and-frame ()
  "kill the current buffer and the current frame"
  (interactive)
  (kill-buffer)
  (delete-frame))
(define-key global-map (kbd "C-x 4 0") 'kdm/kill-buffer-and-frame)

;;(ivy-mode t)  ; mu4e address completion bug
(message "JM: setting up swiper")
(use-package ivy)
(use-package swiper
  :bind (("\C-s" . swiper)
	   ("\C-\M-s" . isearch-forward)
	   ("\C-r" . swiper)
	   ("\C-c \C-r" . 'ivy-resume))
  :config 
  (setq ivy-use-virtual-buffers t)
  (setq ivy-display-style 'fancy)
  )

(message "JM: setting up macro-math")
(use-package macro-math
  :bind ("\C-x=" . macro-math-eval-region)
	  ("\C-x~" . macro-math-eval-and-round-region))

(message "JM: setting up google translate")
(use-package google-translate
  :after org
  :bind ("C-c T" . google-translate-smooth-translate)
  :init
  (setq google-translate-enable-ido-completion t
	  google-translate-output-destination nil
	  google-translate-pop-up-buffer-set-focus t
	  google-translate-backend-method 'curl
	  google-translate-translation-directions-alist
	  '(("da" . "en") ("en" . "da")
	    ("#auto" . "en")
	    ("fr" . "en") ("en" . "fr") 
	    ("it" . "en")
	    ("de" . "en")
	    ))

  (require 'google-translate-smooth-ui)
  (defun google-translate--search-tkk () "Search TKK." (list 430675 2721866130))
  :config
  (use-package ob-translate :defer nil))

;;   ;; hack for https://github.com/atykhonov/google-translate/issues/98
;;   (defun google-translate-json-suggestion (json)
;;     "Retrieve from JSON (which returns by the
;; `google-translate-request' function) suggestion. This function
;; does matter when translating misspelled word. So instead of
;; translation it is possible to get suggestion."
;;     (let ((info (aref json 7)))
;;       (if (and info (> (length info) 0))
;; 	  (aref info 1)
;; 	nil))
;;  ))

(use-package google-this
  :init (google-this-mode 1))

(message "JM: setting up ibuffer-vc")
(use-package ibuffer-vc
  :hook (ibuffer . ibuffer-vc-set-filter-groups-by-vc-root)
  :config
  (setq kill-buffer-query-functions
	  (remq 'process-kill-buffer-query-function
		kill-buffer-query-functions))
  (setq ibuffer-expert t))

(message "JM: setting up try")
(use-package try)

(message "JM: setting up diff-kill-ring")
(defun my/diff-last-two-kills (&optional ediff?)
  "Diff last couple of things in the kill-ring. With prefix open ediff."
  (interactive "P")
  (let ((old "/tmp/old-kill") (new "/tmp/new-kill"))
    (with-temp-file new
	(insert (current-kill 0 t)))
    (with-temp-file old
	(insert (current-kill 1 t)))
    (if ediff?
	(ediff old new)
	(diff old new "-u" t))))

(message "JM: setting up crux")
(use-package crux
  :bind (("C-c o" . crux-open-with) ;; open current file with xdg-open (also works with dired)
	   ("C-c d" . crux-duplicate-current-line-or-region) 
	   ("C-c M-d" . crux-duplicate-and-comment-current-line-or-region)
	   ))

(message "JM: setting up tramp")
(use-package tramp
  :ensure nil
  :config
  (setq tramp-default-method "ssh"))

(use-package emojify
  :hook (after-init . global-emojify-mode)
  (mu4e-view-mode-hook . emojify-mode))

;; (setq diary-file "~/.emacs.d/diary")
(setq calendar-mark-diary-entries-flag t)
;; see (org-diary)
(setq diary-comment-start ";")

(defun my/window-init ()
  (interactive)

  (my-org-agenda)
  (set-frame-position (selected-frame) 960 22)
  (set-frame-size (selected-frame) 960 (- 1080 22) t)
  (make-frame-command)
  (other-frame 1)
  ;;(mu4e)
  ;;(mu4e-headers-search-bookmark "m:/INBOX OR m:/GEUS OR m:/drafts")
  (set-frame-position (selected-frame) 360 200)
  (set-frame-size (selected-frame) 142 42)
  (other-frame 1)

  (set-face-attribute 'mode-line nil :box '(:line-width 1 :color "black"))
  )
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(org-agenda-files
   '("/Users/jmankoff/org/current/teaching.org"
     "/Users/jmankoff/org/current/27wi.org"
     "/Users/jmankoff/org/current/access-teaching.org")))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(org-document-title ((t (:inherit default :weight bold :foreground "#655370" :font "Lucida Grande" :height 2.0 :underline nil))))
 '(org-level-1 ((t (:inherit default :weight bold :foreground "#655370" :font "Lucida Grande" :height 1.15))))
 '(org-level-2 ((t (:inherit default :weight bold :foreground "#655370" :font "Lucida Grande" :height 1.1))))
 '(org-level-3 ((t (:inherit default :weight bold :foreground "#655370" :font "Lucida Grande" :height 1.05))))
 '(org-level-4 ((t (:inherit default :weight bold :foreground "#655370" :font "Lucida Grande" :height 1.01))))
 '(org-level-5 ((t (:inherit default :weight bold :foreground "#655370" :font "Lucida Grande"))))
 '(org-level-6 ((t (:inherit default :weight bold :foreground "#655370" :font "Lucida Grande"))))
 '(org-level-7 ((t (:inherit default :weight bold :foreground "#655370" :font "Lucida Grande"))))
 '(org-level-8 ((t (:inherit default :weight bold :foreground "#655370" :font "Lucida Grande")))))
