;;; Functions I find useful

(defun wdouglas/mark-line (&optional arg)
  "Marks a line from start of indentation to end"
  (interactive "P")
  (let ((move (if arg
                  arg
                0)))
    (forward-line move)
    (wdouglas/end-of-line-mark)
    (forward-line (- move)))
  (back-to-indentation))

(defun wdouglas/copy-line (&optional arg)
  "adds line(s) to kill ring, not including leading indentation"
  (interactive "P")
  (save-excursion
    (wdouglas/mark-line arg)
    (kill-ring-save (point) (mark))))

(defun wdouglas/my-kill-line (&optional arg)
  "kills line(s) and adds them to kill ring, not including leading indentation"
  (interactive "P")
  (save-excursion
    (wdouglas/mark-line arg)
    (kill-region (point) (mark))))

(defun wdouglas/end-of-line-mark ()
  "Marks the end of a line"
  (end-of-line)
  (push-mark))

(defun wdouglas/half-back (&optional arg)
  "Moves the cursor halfway back on the current line not including indentation"
  (interactive "p")
  (let
      ((far (point)))
    (back-to-indentation)
    (forward-char (/ (- far (point)) 2))))

(defun wdouglas/half-forward (&optional arg)
  "Moves the cursor halfway forward on the current line not including indentation"
  (interactive "p")
  (let
      ((beg (point)))
    (end-of-line)
    (backward-char (/ (- (point) beg) 2))))

;; from https://emacs.wordpress.com/2007/01/17/eval-and-replace-anywhere/
(defun wdouglas/fc-eval-and-replace ()
  "Replace the preceding sexp with its value."
  (interactive)
  (backward-kill-sexp)
  (condition-case nil
      (prin1 (eval (read (current-kill 0)))
             (current-buffer))
    (error (message "Invalid expression")
           (insert (current-kill 0)))))

(defun wdouglas/goto-match-paren (arg)
  "Go to the matching parenthesis if on parenthesis. Else go to the opening parenthesis one level up."
  (interactive "p")
  (cond ((looking-at "\\s\(") (forward-list 1))
        (t
         (backward-char 1)
         (cond ((looking-at "\\s\)")
                (forward-char 1) (backward-list 1))
               (t
                (while (not (looking-at "\\s("))
                  (backward-char 1)
                  (cond ((looking-at "\\s\)")
                         (message "->> )")
                         (forward-char 1)
                         (backward-list 1)
                         (backward-char)))
                  ))))))

;; Author: Eberhard Mattes <mattes@azu.informatik.uni-stuttgart.de>
(defun wdouglas/emx-dup-line (arg)
  "Duplicate current line.
Set mark to the beginning of the new line.
With argument, do this that many times."
  (interactive "*p")
  (setq last-command 'identity) ; Don't append to kill ring
  (let ((s (point)))
    (beginning-of-line)
    (let ((b (point)))
      (forward-line)
      (if (not (eq (preceding-char) ?\n)) (insert ?\n))
      (copy-region-as-kill b (point))
      (while (> arg 0)
	(yank)
	(setq arg (1- arg)))
      (goto-char s))))

(defun wdouglas/find-alternative-file-with-sudo ()
  "Toggle current file to be opened with sudo (can be used with dired)

From: http://www.emacswiki.org/emacs/TrampMode"
  (interactive)
  (let ((fname (or buffer-file-name
		   dired-directory)))
    (when fname
      (if (string-match "^/sudo:root@localhost:" fname)
	  (setq fname (replace-regexp-in-string
		       "^/sudo:root@localhost:" ""
		       fname))
	(setq fname (concat "/sudo:root@localhost:" fname)))
      (find-alternate-file fname))))

;; Clears out annoying erc-track-mode stuff for when we don't care.
;; Useful for when ChanServ restarts :P
(defun wdouglas/reset-erc-track-mode ()
  (interactive)
  (setq erc-modified-channels-alist nil)
  (erc-modified-channels-update))
