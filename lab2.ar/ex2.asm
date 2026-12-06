; Exercise 2 - Swap on output
; Reads two values into memory words X and Y, then prints them in
; REVERSED order (Y first, then X) using only data-movement instructions.
;

ORG   X'100'
X     RM 1                      ; first value
Y     RM 1                      ; second value

DEBUT ENT 01                    ; ACC <- keyboard (1st value)
      RGM X                     ; X <- ACC
      ENT 01                    ; ACC <- keyboard (2nd value)
      RGM Y                     ; Y <- ACC
      CHM Y                     ; ACC <- Y  (print Y first)
      SOR 02                    ; screen <- ACC
      CHM X                     ; ACC <- X  (then X)
      SOR 02                    ; screen <- ACC
      STOP
END   DEBUT