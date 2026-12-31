# Exact CP rank of pair-interaction tensors with a triangle core and attached trees

For every infinite field of characteristic other than two, a pair-only tensor supported on a connected unicyclic graph with an invertible symmetrizable triangle core, and at least one attached nonzero tree edge, has exact ordinary CP rank

**R(T) = b_T + d_T + 2q.**

Here each core mode has active dimension q, b_T is the sum of the tree-edge matrix ranks, and d_T counts noncore vertices whose singleton is outside the sum of its incident matrix image spaces. Tree-edge matrices may be singular and rectangular. The scalar defect of a bare triangle disappears for every genuine attachment, even over arbitrary infinite non-algebraically-closed fields.

For Putievskiy's block-recursive arrays, provided the mixed radix product N is nonzero in the field and higher contrasts vanish, the exact rank at level r is **r(b_T + 2q) + d_T**.

This is a complete formula for the stated class, not the rank of arbitrary cyclic interaction graphs, arbitrary tensors, or singular triangle cores. Prior forest and bare-triangle formulas and classical exact rank-one slice substitution are credited. The new mechanism makes the minimum leaf-elimination cost simultaneous and then uses a free root-child shift to solve the signed-star scalar equation.

- `paper.tex`, `paper.pdf`: self-contained analytic theorem and proof.
- `checker.py`, `checker.out`: exact rational construction test. Requires Python 3 and SymPy; run `python checker.py`.
- `VERIFICATION.md`: audit evidence and scope.

Source: [Putievskiy arXiv:2612.48704v1](https://arxiv.org/abs/2612.48704), Remark 7.10 and Conclusion.

[Proof PDF](paper.pdf) · [Verification](VERIFICATION.md)
