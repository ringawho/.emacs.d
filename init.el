(defun load-custom-file (org-filename)
  (let ((el-filename (concat (file-name-sans-extension org-filename) ".el")))
    (cond
     ((file-exists-p org-filename) (if (and (file-exists-p el-filename)
                                            (file-newer-than-file-p el-filename org-filename))
                                       (load el-filename)
                                     (org-babel-load-file org-filename)))
     ((file-exists-p el-filename) (load el-filename)))))

(load-custom-file (expand-file-name "orginit.org" user-emacs-directory))

