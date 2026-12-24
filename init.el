;; -*- lexical-binding: t; -*-
(setq straight-vc-git-default-clone-depth 1)
(setq straight-process-buffer " *straight-process*")
(setq straight-check-for-modifications '(find-when-checking))
(defvar bootstrap-version)
(let ((bootstrap-file
       (expand-file-name
        "straight/repos/straight.el/bootstrap.el"
        (or (bound-and-true-p straight-base-dir)
            user-emacs-directory)))
      (bootstrap-version 7))
  (unless (file-exists-p bootstrap-file)
    (with-current-buffer
        (url-retrieve-synchronously
         "https://raw.githubusercontent.com/radian-software/straight.el/develop/install.el"
         'silent 'inhibit-cookies)
      (goto-char (point-max))
      (eval-print-last-sexp)))
  (load bootstrap-file nil 'nomessage))

(setq org-babel-default-header-args:emacs-lisp
      '((:shebang . ";; -*- lexical-binding: t; -*-")
        (:lexical . "no")))

(defun load-custom-file (org-filename)
  (let ((el-filename (concat (file-name-sans-extension org-filename) ".el")))
    (cond
     ((file-exists-p org-filename) (if (and (file-exists-p el-filename)
                                            (file-newer-than-file-p el-filename org-filename))
                                       (load el-filename)
                                     (org-babel-load-file org-filename)))
     ((file-exists-p el-filename) (load el-filename)))))

(load-custom-file (expand-file-name "orginit.org" user-emacs-directory))

