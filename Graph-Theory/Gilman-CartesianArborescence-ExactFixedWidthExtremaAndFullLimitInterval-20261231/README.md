# Exact arborescence limit interval at every fixed width

For Eulerian orientations of the Cartesian product of complete graphs, this resolves the limiting minimum, maximum and every attainable intermediate normalized count at each fixed width.

The complete interval is

**[cosh(1)^m, e^(m/2) M_m]**

where the rational M_m is computed exactly by maximizing det(I-C/m) over balanced ternary skew matrices whose zero entries form a forest. Its first six values are 1, 1, 4/3, 5/4, 176/125 and 49/36. Every point of the interval is attained along all sufficiently large graph orders of the appropriate parity.

The proof improves the fixed-width bounds in [Gilman, Ratios of Bounds on Arborescences (2026), Section 2](https://arxiv.org/html/2612.00800v1) and introduces a prescribed-score interpolation using directed paths of length at most three, plus a finite circulation-polytope characterization. It complements the repository's earlier growing-width and product-only results.

- [Manuscript (PDF)](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Exact checker](check.py)
- [Technical verification](VERIFICATION.md)

The theorem concerns every fixed width; it does not claim a balanced-aspect limiting constant or a closed elementary expression for M_m for arbitrary m.
