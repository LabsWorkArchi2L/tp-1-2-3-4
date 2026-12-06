name : founes ahmed yacine , othmane abbasi 
group : 5

# Lab 3 — Notes

## Exercise 1 — why Flag 4 turned on

Program computes A <- (B + C) - 123. Traced with B = 40 and C = 30.

| Step | Instruction | ACC | Comment |
|------|-------------|-----|---------|
| 1 | `CHM B`  | 40  (X'28') | ACC <- B |
| 2 | `ADM C`  | 70  (X'46') | 40 + 30 = 70 |
| 3 | `SI 123` | -53 (X'CB') | X'46' - X'7B' = X'CB' |
| 4 | `RGM A`  | -53 (X'CB') | result saved |

The machine uses 8-bit two's-complement words, so the representable range
is -128 to +127. After step 2 ACC holds 70 = X'46' = 0100 0110, whose
MSB (bit 7) is 0, so the value reads as positive.

`SI 123` subtracts X'7B' from X'46'. The unsigned subtraction borrows, and
the byte left in ACC is X'CB' = 1100 1011. In two's complement that byte
is -53 (203 - 256), which is the correct value of 70 - 123.

Flag 4 is the sign (negative) flag. It mirrors bit 7 of the result: because
X'CB' has its MSB set to 1, Flag 4 turns on at the `SI` instruction.

This is a genuine negative result, not an overflow. Both operands and the
result all fit in the -128..+127 range, so the arithmetic is valid — only
the sign flag changes. That's why the program stores a correct -53 in A
even though a flag fired, whereas an overflow would mean the stored value
is wrong.

## What I found difficult

- Separating "negative result" from "overflow". In both cases ACC holds a
  bit pattern that doesn't look like the decimal answer I expected, so at
  first I assumed the subtraction had gone wrong when it hadn't.
- Reading ACC as two's complement instead of unsigned. X'CB' looks like
  203 until you subtract 256; getting into the habit of checking bit 7
  first made the traces much faster.
- Remembering *which* instruction sets the flags. `CHM`/`RGM` just move
  data — the flags I care about are the ones latched by `ADM` and `SI`, so
  I had to look at them before the `RGM A`, not after.
- Doing the hand trace in hex: converting 70 and 123 to bytes and doing a
  borrow by hand without a calculator.
