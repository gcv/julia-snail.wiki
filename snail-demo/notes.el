;;; -*- lexical-binding: t; -*-

(let* ((idx -1)
       (notes (list "\n   Welcome to Snail,  \n  a Julia development  \n      environment."
                    "\n  Start a Julia REPL: \n\n        C-c C-z"
                    "\n REPL display is fast \n  thanks to libvterm."
                    "\n\n  Let's show a graph. \n"
                    "\n  Flip back to source \n        buffer:        \n        C-c C-z"
                    "\n    Try to load the   \n        module:        \n        C-c C-k"
                    "\n    Inactive package.\n   Dismiss the error:  \n           q"
                    "\n Activate the package:\n\n        C-c C-a"
                    "\n   Load the module:   \n\n        C-c C-k"
                    "\n\n     Run some code.    "
                    "\n\n   Change some code.   "
                    "\n   Load the changed   \n       function:       \n        C-c C-c"
                    "\n\n        Run it.        "
                    "\n  Jump to definition: \n\n          M-."
                    "\n      Jump back:      \n\n          M-,"
                    "\n Jump to another file:\n\n          M-."
                    "\n      Jump back:      \n\n          M-,"
                    "\n      Completion:     \n\n M-x company-complete\n"
                    "\n\n     Happy hacking!")))
  (cl-defun screencast-posframe-notes (&optional arg)
    (interactive "P")
    (let* ((buf-name "*screencast-notes*")
           (buf (get-buffer-create buf-name)))
      (cond ((>= idx (length notes))
             (setq idx -1)
             (posframe-delete-frame buf)
             (kill-buffer buf))
            ;; argument or index is 0: reset and start over
            ((or arg (= -1 idx))
             (setq idx 0)
             (posframe-delete-frame buf)
             (posframe-show buf
                            :internal-border-width 2
                            :internal-border-color "white"
                            :min-width 23
                            :min-height 5
                            :poshandler (lambda (info) (cons 20
                                                             (- 0 50
                                                                (plist-get info :mode-line-height)
                                                                (plist-get info :minibuffer-height))))
                            :font (font-spec :family "Monaco"
                                             :width 'normal
                                             :slant 'normal
                                             :size 15
                                             :weight 'normal))
             (screencast-posframe-notes)
             )
            ;; normal case: show the note
            (t
             (with-current-buffer buf
               (text-mode)
               (erase-buffer)
               (insert (seq-elt notes idx))
               (incf idx)))))))

(global-set-key (kbd "H-n") #'screencast-posframe-notes)
