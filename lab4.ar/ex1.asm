; Exercise 1 - Max of two, traced
; If A > B then MAX <- A else MAX <- B, implemented by testing the
; sign of (A - B). Complete the program, then trace it for two pairs
; of your own choosing - one where A wins, one where B wins.
;

ORG   X'100'
A     RM 1
B     RM 1
MAX   RM 1

DEBUT ENT A             ; read A
      ENT B             ; read B
      CHM A             ; ACC <- A
      SM  B             ; ACC <- A - B (Flag 4 set if negative)
      BCV,4 ELSE        ; A < B, take the else branch
      CHM A             ; then: MAX <- A
      RGM MAX
      BCV,0 SUITE       ; jump past else
ELSE  CHM B             ; else: MAX <- B
      RGM MAX
SUITE CHM MAX           ; reload MAX and display it
      SOR 02
      STOP
END   DEBUT