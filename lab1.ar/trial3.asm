; trial3_hello_nasm.asm - prints a message, assembled with NASM into a 16-bit .com file
;
; Assemble with:  nasm -f bin src/trial3_hello_nasm.asm -o hello.com
;

BITS 16
ORG  0x100                               ; .com files load at offset 100h

section .text
    mov  ah, 09h                         ; DOS print-string function
    mov  dx, message                     ; DX = address of the message (DS = CS in a .com)
    int  21h                             ; print until the $ terminator

    mov  ah, 4Ch                         ; terminate program
    int  21h

section .data
    message db 'Hello from NASM!$'       ; $ ends the string for INT 21h/09h