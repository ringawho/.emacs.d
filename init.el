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

(defun load-custom-file (org-filename)
  (let ((el-filename (concat (file-name-sans-extension org-filename) ".el")))
    (cond
     ((file-exists-p org-filename) (if (and (file-exists-p el-filename)
                                            (file-newer-than-file-p el-filename org-filename))
                                       (load el-filename)
                                     (org-babel-load-file org-filename)))
     ((file-exists-p el-filename) (load el-filename)))))

(load-custom-file "~/.emacs.d/orginit.org")

