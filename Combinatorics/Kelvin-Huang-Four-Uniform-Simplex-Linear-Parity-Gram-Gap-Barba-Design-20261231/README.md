# A linear isolation gap for odd square sign matrices, with a simplex Turán application

For every odd integer r ≥ 9 and every r × r sign matrix, the sum over unordered row pairs of (squared inner product − 1) is either zero or at least r/3. This is an unconditional linear separation from the parity-optimal Gram energy, not a determinant estimate and not a claim about the number of defective pairs.

The proof uses simultaneous row and column parity normalization, the Gram identity G M = M H, and a sum over the nonzero columns of the Gram defect. It gives the same linear isolation of the classical upper bound for the number of odd 2 × 2 submatrices.

**Extremal hypergraph application.** Using the eventual Giraud reduction in [Yang Huang, arXiv:2612.47403v1](https://arxiv.org/abs/2612.47403v1), for all sufficiently large even n = 2r with r odd, the refined parity upper bound B_n is either attained by both the maximum simplicial cocycle and four-uniform simplex Turán problem, or misses their common maximum by at least n/24. In the previously missing n ≡ 2 mod 8 residue, attainment is equivalent to the classical Barba-optimal sign matrix / symmetric-design existence condition. Brouwer's known design construction gives infinitely many sharp orders n = 4q² + 4q + 2 for odd prime powers q; if n−1 is nonsquare then the linear gap applies.

- [Paper](paper.pdf)
- [TeX source](paper.tex)
- [Verification](VERIFICATION.md)

## Scope and prior

The matrix theorem is self-contained. The hypergraph consequence takes Huang's eventual extremal reduction as an input; its proof is not repeated or independently certified here. The classical matrix-design equivalences and design constructions are explicitly prior; no new classical determinant construction is claimed. The earlier identical odd-square matrix objective was studied by [Marks–Norwood–Poole, ELA 2003](https://doi.org/10.13001/1081-3810.1109), with the order 4k+1 case left between upper and lower bounds in their Theorem 4.5. The new contribution is the unconditional linear isolation lemma and its source-relative Turán transfer and equality-order characterization, not a sharp numerical constant, a complete determination of all finite Turán numbers, or a formal Lean proof.

