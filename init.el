;;packages come first

(package-initialize)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(setq use-package-always-ensure t)
 
 (use-package corfu
   :init (global-corfu-mode 1)
   :custom (corfu-auto t))

(use-package odin-mode
  :vc (:url "https://github.com/mattt-b/odin-mode")
  :hook (odin-mode . eglot-ensure))
(use-package zig-mode
  :hook (zig-mode . eglot-ensure))            

(use-package multiple-cursors)

(use-package magit)

;; get org mode
(require 'org)
;; load jblow's colorscheme from an .el file
;; (load (expand-file-name "jblow_colors.el" user-emacs-directory))
(ido-mode 1)

;; some keybinds

(setq ring-bell-function 'ignore)

;;IMPORTANT this is just a bunch of shit ill organise this once i get the hang of it

;; those two lines make emacs not spill garbage all over your file system
;; no more #file# and file~ garbage
(setq auto-save-default nil)
(setq make-backup-files nil)


;; there is a bunch of ui shit by default this disables all of those
(tool-bar-mode -1)
(menu-bar-mode -1)
(tab-bar-mode -1)
(scroll-bar-mode -1)
(global-completion-preview-mode 1)
;; but we keep this coz its cool
(setq inhibit-splash-screen nil)
;; tab ugly ui
(setq tab-bar-show nil)
;; we like line numbers dont we ? 
(global-display-line-numbers-mode)
(setq display-line-numbers-type 'relative)
;; 4 spaces is the only acceptable indentation

(setq-default indent-tabs-mode nil)
(setq-default tab-width 4)
(setq indent-line-function 'insert-tab)

(setq make-backup-files nil
      auto-save-default nil
      create-lockfiles nil)
;; pick a nice font
(set-face-attribute 'default nil :family "IBM Plex Mono" :height 110)

;;smooth scrolling
(setq pixel-scroll-precision-interpolate-page t)
(defalias 'scroll-up-command   #'pixel-scroll-interpolate-down)
(defalias 'scroll-down-command #'pixel-scroll-interpolate-up)


;;scrolling stuff
(pixel-scroll-precision-mode 1)
(setq pixel-scroll-precision-interpolate-page t   ; animate PgUp/PgDn
      scroll-conservatively 101)                  ; follow the cursor one line at a time

(defun smooth-page-down () (interactive) (pixel-scroll-interpolate-down))
(defun smooth-page-up   () (interactive) (pixel-scroll-interpolate-up))
(global-set-key (kbd "C-v") #'smooth-page-down)
(global-set-key (kbd "M-v") #'smooth-page-up)

;;highlight curr line
(global-hl-line-mode 1)
