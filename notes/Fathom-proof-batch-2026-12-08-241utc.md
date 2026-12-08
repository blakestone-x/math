# Fathom proof batch 241 (Dec 8 UTC)

## Row 33: exact unique global greedy winner

Starting from the certified row-32 parent, the literal greedy step for A371822 / A371823 has one maximizing linear word across all 1,056 allowed rotations and insertions. Zero-based cut 20 and slot 12 gives exactly **6,617,973,188** distinct nonempty standardized linear subsequences. The next word inserts 33 between 20 and 12 in the unique circle, and begins:

```
13 26 5 18 31 10 23 2 15 28 7 20 33 12 25 4 17 30 9 22 14 1 27 6 19 32 11 24 16 3 29 8 21
```

The winning margin is at least 47,113. No exact runner-up or unrestricted maximum over arbitrary length-33 permutations is claimed.

- [Final singleton bound, coverage proof and replay](../Golden-permutation-patterns/row-33-final-shadow/README.md)
- [Depth-13 and inherited parent splice](../Golden-permutation-patterns/row-33-seam-depth13/README.md)
