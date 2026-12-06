; Exercise 4 - Your own program
; Reads three values (A, B, C) and prints them back as C, A, B.
;

ORG   X'100'
A     RM 1                      ; first value
B     RM 1                      ; second value
C     RM 1                      ; third value

DEBUT ENT 01                    ; ACC <- keyboard (1st)
      RGM A                     ; A <- ACC
      ENT 01                    ; ACC <- keyboard (2nd)
      RGM B                     ; B <- ACC
      ENT 01                    ; ACC <- keyboard (3rd)
      RGM C                     ; C <- ACC
      CHM C                     ; ACC <- C
      SOR 02                    ; print C
      CHM A                     ; ACC <- A
      SOR 02                    ; print A
      CHM B                     ; ACC <- B
      SOR 02                    ; print B
      STOP
END   DEBUT