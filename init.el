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


;;corfu stuff
(global-corfu-mode 1)
(setq corfu-auto t
      corfu-auto-delay 0.1
      corfu-auto-prefix 2)
;; Set up package.el to work with MELPA
(require 'package)
(add-to-list 'package-archives
             '("melpa" . "https://melpa.org/packages/"))
(package-initialize)
;; make sure packages are only installed if you dont have them
(unless package-archive-contents (package-refresh-contents))
(unless (package-installed-p 'odin-mode)
  (package-vc-install "https://github.com/mattt-b/odin-mode"))
(add-to-list 'auto-mode-alist '("\\.odin\\'" . odin-mode))
(add-to-list 'auto-mode-alist '("\\.zig\\'" . zig-mode))
(custom-set-variables
 '(package-selected-packages '(evil odin-mode zig-mode magit multiple-cursors corfu))
 '(package-vc-selected-packages
   '((odin-mode :vc-backend Git :url
                "https://github.com/mattt-b/odin-mode"))))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
