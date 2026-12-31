# Reconstructing Ferrers diagrams from one rectangular context

**Theorem.** For any upper bound (N\geq1) on the number of cells of an unknown Ferrers diagram, prepend (p=N+3N^4) rows each of length (N). The single global antichain polynomial of the enlarged ordinary Ferrers diagram uniquely determines the original diagram with orientation. The padding has (O(N^5)) cells; exact integer decoding takes polynomial time.

The decoder subtracts the known rectangular term and contributions from each previously recovered column prefix, then takes an integer quotient. All remaining nonsingleton contributions together are less than one after normalization.

This is a contextual inverse with a modified Ferrers diagram, not a solution of [Tony Lee's original unmodified rowmotion question](https://mathoverflow.net/questions/519995/can-one-hear-the-shape-of-a-young-diagram-from-rowmotion). Prior contextual probes use disjoint unions and richer orbit-polynomial multisets. No minimal-size or absolute novelty claim.

- `manuscript.tex`: full proof and polynomial bit complexity.
- `checker.js`: exact author tests.
- `independent-column-dp.js`: independent opposite-direction dynamic programming checks.
- `VERIFICATION.md`: exact test counts and review scope.

- `independent-literal-padding.py`: second independent literal padded-row DP checker.

[Read the manuscript PDF](manuscript.pdf).
