TITLE Display a Message                  (Trial2.asm)
; Prints a single line of text using DOS interrupt 21h, function 09h.

.MODEL SMALL
.STACK 100h
.DATA
    message  DB 'Hello, Computer Architecture!$'   ; $ ends the string for INT 21h/09h

.CODE
main PROC
    mov  ax, @DATA                       ; load the data segment address
    mov  ds, ax                          ; DS must point at our data

    mov  ah, 09h                         ; DOS print-string function
    lea  dx, message                     ; DX = offset of the message
    int  21h                             ; print until the $ terminator

    mov  ah, 4Ch                         ; terminate program
    int  21h
main ENDP
END main