TITLE Sum of Three Integers              (Trial4.asm)
; Reads three integers from the keyboard and displays their sum.
; Demonstrates the Irvine32 library procedures and a counted loop.
;

INCLUDE Irvine32.inc

.data
prompt   BYTE "Enter an integer: ",0
result   BYTE "The sum is: ",0
total    SDWORD ?

.code
main PROC
    mov  ecx, 3                          ; how many numbers to read
    mov  ebx, 0                          ; running total starts at zero

ReadLoop:
    mov  edx, OFFSET prompt              ; EDX = address of the prompt string
    call WriteString                     ; ask the user for a number
    call ReadInt                         ; signed value arrives in EAX
    add  ebx, eax                        ; accumulate into the running total
    loop ReadLoop                        ; ECX--, repeat until ECX = 0

    mov  total, ebx                      ; store the final sum in memory
    mov  edx, OFFSET result              ; EDX = address of the result label
    call WriteString                     ; print "The sum is: "
    mov  eax, total                      ; WriteInt prints the value in EAX
    call WriteInt                        ; print the signed total
    call Crlf                            ; move to the next line

    exit
main ENDP
END main

; Extension: change a single line so the program reads five integers
; instead of three, then run it again.