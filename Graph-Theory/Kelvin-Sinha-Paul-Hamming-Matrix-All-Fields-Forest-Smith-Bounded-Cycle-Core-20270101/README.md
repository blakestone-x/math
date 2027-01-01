# Hamming matrices of graphs: exact arithmetic structure

For Hamming distances between unsigned incidence rows (not ordinary graph distances):

- Exact rank over every field, including finite-characteristic degeneracies.
- Full integral Smith normal form for forests reduces to a core of order at most five, with scalar 2 and zero factors.
- Explicit odd-primary formula for forests using three scalar gcds.
- For arbitrary graph cycle rank b, integral reduction to a core of size at most 3b+5, independent of vertex count at fixed b.

Source: Sinha–Paul, arXiv:2612.49721v1. Their real rank/kernel argument and real determinant and inverse formulas are explicitly prior. The integer reduction is exact at prime 2 as well; the closed three-gcd formula is only asserted at odd primes. No unrestricted constant-size core or invariance determined by cycle rank alone is asserted.

- paper.tex: complete mathematical proof.
- checker.py: exact Python diagnostic (SymPy 1.14.0).
- checker-output.txt: recorded literal output.
- VERIFICATION.md: proof and prior-check scope.

Two independent nonauthors gave full mathematical pass. External priority and acceptance remain provisional.

[Six-page proof (PDF)](paper.pdf) · [LaTeX](paper.tex)
