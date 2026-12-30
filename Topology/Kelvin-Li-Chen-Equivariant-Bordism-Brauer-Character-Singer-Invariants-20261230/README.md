# Brauer characters and Singer invariants of codimension-one equivariant bordism

This note computes the Brauer character on every odd-order element of the GL(k,2)-module of unoriented equivariant bordism classes of closed effective elementary abelian two-group manifolds of dimension k+1.

The character is a finite arithmetic expression involving the rational elementary-divisor type, semisimple equivariant injection counts, and cycle-type sums. A simplified formula applies to fixed-point-free elements; averaging over a Singer subgroup gives a closed formula for its invariant dimension. The same method gives the character and Singer invariants of the isolated-fixed-point subspace by subtracting the known circle-data module.

## Source and scope

[Li–Chen, Equivariant bordism of closed connected (k+1)-manifolds with effective elementary abelian two-group actions](https://arxiv.org/abs/2612.45846), Theorems A–C, Corollary 3.6, Proposition 4.1, and Sections 3–5, supplies the completed equivariant dual complex, top homology identification, dimension computation, circle-data splitting, and geometric Bott basis. The point complex and independence-complex antecedents of Chen–Li–Lü and Chen–Lü–Tan are expressly credited. This work derives the arithmetic character and invariant formulas, not a new geometric basis, module decomposition, or extension classification. Brauer characters describe the semisimplification over a splitting field, not indecomposable structure.

## Reproduce the diagnostics

- `node checker-author.js`: 12 odd-order representatives, 135 exact coefficient comparisons.
- `node checker-independent-near.js`: 15 rational types, 175 exact comparisons.
- `node checker-independent-referee.js`: 12 representatives, 135 exact comparisons.
- `python checker-singer-table.py`: exact invariant dimension table for ranks 1–6 using the source's dimension formula.

The three count checkers compare direct finite enumeration with arithmetic injection counts. They do not numerically evaluate complex lifts or claim exhaustive verification for arbitrary rank. The proof of the character identity is analytic.

