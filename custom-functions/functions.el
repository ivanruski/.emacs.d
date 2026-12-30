;; -*- lexical-binding: nil; -*-
;; Place to save simple functions I need to execute from time to time

;; create ibuffer groups based on frequently used directories
;; Open IBuffer and from there eval-expression and then paste the function
((lambda ()
   (ibuffer-filter-by-filename "/playg")
   (ibuffer-filters-to-filter-group "playg")

   (ibuffer-filter-by-filename "/orgfiles")
   (ibuffer-filters-to-filter-group "orgfiles")

   (ibuffer-filter-by-filename "/bc/config-service")
   (ibuffer-filters-to-filter-group "config-service")

   (ibuffer-filter-by-filename "/bc/event-forwarder")
   (ibuffer-filters-to-filter-group "event-forwarder")

   (ibuffer-filter-by-filename "uma-config")
   (ibuffer-filters-to-filter-group "uma-config")

   (ibuffer-filter-by-filename "vmwcbc")
   (ibuffer-filters-to-filter-group "vmwcbc")

   ))


(when (not (cl-search "/Users/ivani4/go/bin:" (getenv "PATH")))
  (setenv "PATH" (concat "/Users/ivani4/go/bin:"
                         "/usr/local/bin:"
                         "/opt/homebrew/bin:"
                         "/Users/ivani4/.nvm/versions/node/v20.18.1/bin:"
                         (getenv "PATH")))
  (setq exec-path (cons "/Users/ivani4/go/bin"
                        (cons "/usr/local/bin"
                              (cons "/opt/homebrew/bin"
                                    (cons "/Users/ivani4/.nvm/versions/node/v20.18.1/bin" exec-path))))))

;; https://www.emacswiki.org/emacs/ToggleWindowSplit
(defun toggle-window-split ()
  (interactive)
  (if (= (count-windows) 2)
      (let* ((this-win-buffer (window-buffer))
	     (next-win-buffer (window-buffer (next-window)))
	     (this-win-edges (window-edges (selected-window)))
	     (next-win-edges (window-edges (next-window)))
	     (this-win-2nd (not (and (<= (car this-win-edges)
					 (car next-win-edges))
				     (<= (cadr this-win-edges)
					 (cadr next-win-edges)))))
	     (splitter
	      (if (= (car this-win-edges)
		     (car (window-edges (next-window))))
		  'split-window-horizontally
		'split-window-vertically)))
	(delete-other-windows)
	(let ((first-win (selected-window)))
	  (funcall splitter)
	  (if this-win-2nd (other-window 1))
	  (set-window-buffer (selected-window) this-win-buffer)
	  (set-window-buffer (next-window) next-win-buffer)
	  (select-window first-win)
	  (if this-win-2nd (other-window 1))))))

(global-set-key (kbd "C-x 5") 'toggle-window-split)
