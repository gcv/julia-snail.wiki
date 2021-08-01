# Tips and Tricks

## Workflow

###  Simple

...


###  Devise

...


## Alternative Unicode substitution

From [dahtah](https://github.com/dahtah) ([suggestion ticket link](https://github.com/gcv/julia-snail/issues/43)):

There's a [potentially] better way to insert unicode characters [than the default provided by julia-mode], and it's [xah-math-input](https://github.com/xahlee/xah-math-input). Basically, you type a (Roman) letter like "a", then shift-spc, and it substitutes the Greek equivalent, here α. Much better than \alpha then Tab, especially when you get to \varepsilon. Here's a function that makes it work in the REPL as well:
```elisp
(defun julia-snail--xah-math-substitute ()
  (interactive)
  (save-excursion
    (backward-char 1)
    (let ((newchar (xah-math-input--abbr-to-symbol (thing-at-point 'char t))))
      (forward-char 1)
      (vterm-send-backspace)
      (vterm-send-string newchar))))
```
and you can add
```elisp
(define-key julia-snail-repl-mode-map (kbd "S-SPC") 'julia-snail--xah-math-substitute)
```
in your `julia-snail-mode-hook` to make it work.
