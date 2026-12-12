# Fathom proof batch 1110: a recurrence for Hardin's four-row arrays

[Kauers and Koutschan (2023), §3.4](https://cs.uwaterloo.ca/journals/JIS/VOL26/Koutschan/kout4.pdf#page=15) proved D-finiteness of [A264947](https://oeis.org/A264947) and asked for a provably correct recurrence. This packet gives a nonzero scalar polynomial recurrence for every positive width. Its coefficients are specified by finite determinants and its order is at most 49,365. The large determinants specifying the final recurrence have not been expanded.

- [Theorem and coefficient formula](../A264947/determinant-recurrence-1110/theorem.md)
- [Audit and replay directions](../A264947/determinant-recurrence-1110/replay.md)
- [128 exact terms](../A264947/determinant-recurrence-1110/terms.txt), matching the original 80 and independently extending the file by 48 with two different coefficient engines.

The proof uses a spectral change of variables, deformation of the integration density, and a direct reduction of shifts. The three concrete tangency minors are nonzero in the modular check. The term generators are practical independently of the recurrence. This is the four-row case, not the conjectured three-row recurrence proved in batch 1108.
