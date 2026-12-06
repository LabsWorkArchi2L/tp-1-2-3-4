; Exercise 1 - Two in, two out
; Reads two values from the keyboard, stores each in its own memory word,
; then prints them back in the order they were entered.
;

ORG   X'100'
X     RM 1                      ; first value
Y     RM 1                      ; second value

DEBUT ENT 01                    ; ACC <- keyboard (1st value)
      RGM X                     ; X <- ACC
      ENT 01                    ; ACC <- keyboard (2nd value)
      RGM Y                     ; Y <- ACC
      CHM X                     ; ACC <- X
      SOR 02                    ; screen <- ACC
      CHM Y                     ; ACC <- Y
      SOR 02                    ; screen <- ACC
      STOP
END   DEBUT