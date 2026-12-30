# Exact above-optimum and gap-Pareto algorithms for projected linear delta-matroid intersection

The weighted intersection of explicitly represented projected linear delta-matroids admits randomized exact above-optimum algorithms polynomial in input size and numerical gap, including fixed bounded public label conditions and private projection witnesses. Original-weight rounding then gives a gap FPTAS, and a sum-objective residue normalization yields fixed-dimensional approximate Pareto sets relative to the individual unconstrained optima, with exact zero gaps.

The ordinary weighted solver is the prior [Matoya, Weighted Linear Delta-Matroid Intersection in Lean (Hexagon 2612.04675v1)](https://hexagonmath.org/pdf/2612.04675v1), Theorem 1.1. The present paper works from its actual terminal ordinary state: a nonnegative deficit identity for every support matching of a principal test. Adding independent mate-edge variables and summing all compressed Pfaffian coefficients in each decoded gap bucket exactly preserves singular-principal cancellation. It applies the general gap lifting from the preceding linear parity paper.

[Manuscript PDF](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md)

This is not a first ordinary weighted delta-matroid optimizer; the existing deterministic ordinary solver and Koana–Wahlström's earlier weighted work are credited. The new labeled exact-gap and approximation algorithms are randomized and require explicit linear representations. No abstract delta-matroid oracle claim is made.
