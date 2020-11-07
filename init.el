(require 'package)
(setq package-enable-at-startup nil)
(add-to-list 'package-archives '("gnu"   . "https://elpa.emacs-china.org/gnu/"))
(add-to-list 'package-archives '("melpa" . "https://elpa.emacs-china.org/melpa/"))

(package-initialize)

(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package))

(use-package diminish :ensure t)
(use-package bind-key :ensure t)

(org-babel-load-file (expand-file-name "~/.emacs.d/orginit.org"))
