; Exercise 2 - Positive or negative
; Reads one value and prints 1 if it is negative, or 0 if it is zero
; or positive. Uses a single branch on Flag 4 - the same if/else shape
; as the worked example, but with only one condition to test.
;

    ORG   X'100'
VAL RM 1
RES RM 1
DEBUT
     ENT VAL
     CHM VAL
     SI 0
     BCV,4 IS_NEG
     CHI 0
     RGM RES
     BCV,0 PRINT
IS_NEG
     CHI 1
     RGM RES
PRINT
     CHM RES
     SOR 02
     STOP
     END DEBUT