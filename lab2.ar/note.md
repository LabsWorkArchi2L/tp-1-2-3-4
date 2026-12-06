name : founes ahmed yacine , othmane abbasi
group : 5

# Lab Notes

## What each program does

- Exercise 1 reads two values from the keyboard and stores them in X and Y, then prints them in the same order they were entered (X, then Y).
- Exercise 2 differs from Exercise 1 because it prints the two values in reversed order (Y, then X) without swapping them in memory.
- Exercise 3 reads one value into X and prints it by using P as a pointer: P holds X's address, and the program loads X indirectly with `CHM *P`.
- Exercise 4 reads three values (A, B, C) and prints them in the order C, A, B because it loads and outputs C first, then A, then B.

## Indirect addressing in my own words

`CHM P` puts the value stored in P (the address of X, 100h) in ACC because `CHM` loads the contents of P directly.

`CHM *P` puts the value of X in ACC. The machine first reads P to get the address stored there (100h), then reads the word at that address (X).

A pointer is useful when you want to access a memory location through an address stored in another word (for example, P points to X, so `CHM *P` reads X without naming X directly).

## What I found difficult

The part I found hardest was understanding indirect addressing in Exercise 3. It was confusing that `P` stores the address of `X` (not the value itself), so `CHM P` loads the address while `CHM *P` loads the value stored at that address. Tracing the instructions step by step helped me understand the two memory accesses involved.
