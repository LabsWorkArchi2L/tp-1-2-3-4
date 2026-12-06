; Exercise 3 - Sum of two values
; Reads two values and prints their sum. Traced with 25 and 17.
;

ORG   X'100'                    ; program origin
SOM   RM 1                      ; sum
X     RM 1                      ; first value
Y     RM 1                      ; second value

DEBUT ENT 01                    ; ACC <- keyboard
      RGM X                     ; X   <- ACC
      ENT 01                    ; ACC <- keyboard
      RGM Y                     ; Y   <- ACC

      CHM X                     ; ACC <- X
      ADM Y                     ; ACC <- ACC + Y   (sets the flags)
      RGM SOM                   ; SOM <- ACC

      SOR 02                    ; screen <- ACC
      STOP
END   DEBUT