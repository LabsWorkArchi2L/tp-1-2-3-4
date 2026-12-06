name : founes ahmed yacine , othmane abbasi 
group : 5

# Lab 4 Notes

## What each program does

- **ex1.asm — Max of two (traced):** Reads two values `A` and `B`. It computes `A - B` and uses the negative flag (`BCV,4`) to decide which value is larger. If `A < B`, it stores `B` in `MAX`; otherwise it stores `A` in `MAX`. Then it displays `MAX`.
- **ex2.asm — Positive or negative:** Reads one value `VAL` and compares it to 0 (`SI 0`). If the value is negative (`BCV,4`), it stores/prints `1`. If the value is zero or positive, it stores/prints `0`.
- **ex3.asm:** The file currently in this folder has the same content as `ex2.asm` (positive/negative test). Based on the lab heading, Exercise 3 was intended to adapt a loop to use a user-entered limit.
- **ex4.asm — Capstone: Largest of three:** Reads three values `A`, `B`, and `C`. It initializes `MAX = A`, compares `MAX` with `B` and replaces `MAX` if `B` is larger, then compares `MAX` with `C` and replaces `MAX` if `C` is larger. Finally it prints `MAX`.

## Exercise 3 — adapting the loop to a user-entered limit

To adapt a fixed loop to a user-entered limit, the program reads a value `N` from input and stores it in memory as the loop bound. The loop counter is initialized (for example at 0 or 1), and on each iteration the program updates the counter and compares it against `N` instead of a hard-coded constant. This comparison is done with subtraction and a conditional branch (`BCV`) based on the result/flags: if the limit has not been reached, the program jumps back to the start of the loop; if it has, execution continues past the loop. This makes the same loop structure work for any limit entered by the user.

## Closing reflection (Labs 1–4)

Across Labs 1–4, the work moved from basic data transfer and arithmetic to decision-making with condition flags and branches. Learning how instructions affect flags, and how to use `BCV` for if/else logic, made it possible to combine comparisons into larger programs. The max-of-two and max-of-three exercises showed how the same simple patterns (compare, branch, store result) can be reused to solve more complex problems.

## What I found difficult

- Understanding exactly how condition flags are set by instructions like subtraction/comparison and choosing the correct `BCV` condition.
- Tracing the accumulator and memory values step by step to confirm each branch was taken correctly.
- Organizing multiple comparisons cleanly (especially in the largest-of-three program) without mixing up labels or jump targets.
