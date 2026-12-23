#lang racket/base
(require quickscript
         fmt
         racket/class)

(script-help-string "Format the selection or the whole program using `fmt`")

(define-script fmt
               #:label "fmt"
               #:menu-path ("Re&factor")
               #:shortcut #\y
               #:shortcut-prefix (ctl shift) ; on macOS, try (cmd shift)
               (λ (selection #:definitions defs)
                 (cond
                   [(equal? selection "")
                    (define txt (send defs get-text))
                    (define new-txt (program-format txt))
                    (send defs begin-edit-sequence)
                    (send defs erase)
                    (send defs insert new-txt)
                    (send defs insert "\n") ; ensure newline at end of file
                    (send defs end-edit-sequence)
                    #f]
                   [else (program-format selection)])))
