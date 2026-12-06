; Exercise 3 - Indirect addressing
; Reads a value into memory word X. P holds X's address, so P acts as a
; pointer to X. The value is then loaded INDIRECTLY through P and printed.
;

ORG   X'100'
X     RM 1                      ; holds the value we read (address 100h)
P     RC X'100'                 ; pointer: holds the ADDRESS of X

DEBUT ENT 01                    ; ACC <- keyboard
      RGM X                     ; X <- ACC
      CHM *P                    ; ACC <- mem[mem[P]] = X
      SOR 02                    ; screen <- ACC
      STOP
END   DEBUT