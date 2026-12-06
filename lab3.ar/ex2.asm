; Exercise 2 - A small bit-manipulation chain
; (0F AND 3C) OR C0 -> RESU. Expected final value: X'CC'.
;

ORG   0
DON   RC X'3C'                  ; the constant we combine with
RESU  RM 1                      ; final result lands here

DEBUT CHI X'0F'                 ; ACC  <- 0F
      ET  DON                   ; ACC  <- ACC AND DON
      RGM RESU                  ; RESU <- ACC   (partial result)

      CHI X'C0'                 ; ACC  <- C0
      OU  RESU                  ; ACC  <- ACC OR RESU
      RGM RESU                  ; RESU <- ACC   (final result)

      CHM RESU                  ; ACC  <- RESU
      SOR 02                    ; screen <- ACC
      STOP
END   DEBUT