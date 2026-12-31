# Minimum largest eigenvalue of Hermitian tournaments

An exact solution in every order, completing the case of orders divisible by four left open in Section 6 of [Sahoo (2026)](https://arxiv.org/abs/2612.48747).

For a tournament skew adjacency matrix S and a >= b > 0, the smallest possible largest eigenvalue of a(J-I)+ibS is b times the top eigenvalue of a real tridiagonal matrix, minus a. Write n=mk with k odd and m the largest power of two dividing n. The tridiagonal matrix has dimension m, diagonal ((a/b)n,0,...,0), and successive off-diagonal entries

    1, 2, 1, 4, 1, 2, 1, 8, ...

Equality is classified by a signed-Walsh tournament template on m groups of equal odd size. Within groups the tournament is regular, with exact prescribed row sums between groups. In particular, for powers of two there is a unique minimizer up to relabeling.

- [Six-page manuscript](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Reproducible checks](check.py)
- [Technical verification record](VERIFICATION.md)

The odd-order and twice-odd-order formulas, and the previously known order-four and computational order-eight cases, are credited to Sahoo. The all-order formula and equality classification here are based on dyadic Lanczos rigidity and a recursive signed-Walsh construction. The range a<b is not asserted.
