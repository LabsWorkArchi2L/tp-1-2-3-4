TITLE Register Warm-Up                   (Trial1.asm)
; Demonstrates data transfer and arithmetic between 16-bit registers.
; Run under EMU8086 and single-step with F8 to watch each change.
;

.MODEL SMALL
.STACK 100h
.CODE
main PROC
    mov  ax, 0005h                       ; first operand: AX = 5
    mov  bx, 0003h                       ; second operand: BX = 3
    add  ax, bx                          ; AX = 5 + 3 = 8
    mov  cx, ax                          ; keep a copy of the sum in CX
    sub  cx, bx                          ; CX = 8 - 3 = 5 (back to the original)

    mov  ah, 4Ch                         ; DOS terminate-program function
    int  21h                             ; return control to the OS
main ENDP
END main