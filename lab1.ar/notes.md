name : founes ahmed yacine , abbasi othmane 
group : 5 

# Lab Notes

## What each program does

**Trial 1 (registers, EMU8086):** Loads 5 into AX and 3 into BX, adds them (AX = 8), copies AX into CX, then subtracts BX from CX (CX = 5). It shows how data moves between registers and how arithmetic affects the flags.

**Trial 2 (message, EMU8086):** Prints a string stored in the data segment. DS is set up first, then INT 21h function 09h prints the text at the address in DX, up to the `$` terminator.

**Trial 3 (NASM):** Uses the same printing technique as Trial 2, but written in NASM syntax as a 16-bit .com file (`ORG 0x100`) and assembled from the command line with `nasm -f bin`. It prints a different message (`Hello from NASM!`) to prove the same idea works in NASM.

**Trial 4 (Irvine32):** Reads three integers with `ReadInt` inside a `loop` controlled by ECX, accumulates them in EBX, stores the result in `total`, and displays it with `WriteInt`.

## Flag observations (Trial 1)

- After `ADD AX, BX` (5 + 3 = 8): ZF = 0, SF = 0, CF = 0, OF = 0 (result is non-zero, positive, no carry, no overflow). PF = 0 because 8 (`00001000`) has an odd number of 1 bits.
- After `SUB CX, BX` (8 - 3 = 5): ZF, SF, CF, OF stay 0 (no borrow, no overflow). PF = 1 because 5 (`00000101`) has an even number of 1 bits.

## What I found difficult

The biggest adjustment was switching between two assemblers. EMU8086 uses MASM-style directives (`.MODEL SMALL`, `PROC`/`ENDP`) and needs `DS` loaded by hand with `mov ax, @DATA`, while NASM uses `BITS 16` and relies on `ORG 0x100` so that `DS` already equals `CS` in a `.com` file. Forgetting which rules applied to which program caused most of my mistakes. I also found the flags confusing at first — working out parity by counting the 1 bits in the result, rather than just checking zero and sign, took practice.

## What I would do differently next time

I would single-step every program with F8 from the start instead of only running it, so I could watch each register and flag change as it happens. I would also check the flags against EMU8086's window as I go rather than trying to reconstruct them afterwards, and I would test the Trial 4 extension (reading five integers) earlier so the loop count is clearly understood before moving on.