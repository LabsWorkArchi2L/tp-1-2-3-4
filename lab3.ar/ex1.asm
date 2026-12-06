; Exercise 1 - Repeat with your own numbers
; Computes A <- (B + C) - 123. Traced with B = 40, C = 30,
; which makes Flag 4 (negative) turn on at the subtraction.
;

ORG   X'100'                    ; program origin
A     RM 1                      ; result
B     RM 1                      ; first operand
C     RM 1                      ; second operand

DEBUT ENT 01                    ; ACC <- keyboard
      RGM B                     ; B   <- ACC
      ENT 01                    ; ACC <- keyboard
      RGM C                     ; C   <- ACC

      CHM B                     ; ACC <- B
      ADM C                     ; ACC <- ACC + C
      SI  123                   ; ACC <- ACC - 123
      RGM A                     ; A   <- ACC (save the result)

      SOR 02                    ; screen <- ACC
      STOP
END   DEBUT