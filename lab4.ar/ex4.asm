; Exercise 4 - Capstone: Largest of three
; Reads three values and prints the largest one. Combines data
; transfer (Lab 2), subtraction (Lab 3), and the if/else pattern
; (this lab), applied twice: once to find the larger of the first two
; values, and once more to compare that result with the third.
;
; Trace your program for the inputs 7, 12, 9 and confirm it prints 12.
;

ORG   X'100'
A     RM 1
B     RM 1
C     RM 1
MAX   RM 1                      

DEBUT
      ENT A
      ENT B
      ENT C

      CHM A
      RGM MAX

      CHM MAX
      SM B
      BCV,4 SET_B
      BCV,0 CHK_C

SET_B
      CHM B
      RGM MAX

CHK_C
      CHM MAX
      SM C
      BCV,4 SET_C
      BCV,0 PRINT

SET_C
      CHM C
      RGM MAX

PRINT
      CHM MAX
      SOR 02
      STOP
    END DEBUT