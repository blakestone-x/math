# Exact congruence rank in Han's Stern class

Complete symbolic answer to Guo-Niu Han's Part E, Section 3, Conjecture 3.7 of [arXiv:2612.42464v1](https://arxiv.org/abs/2612.42464), also stated in the author's current [M5 companion](https://github.com/GuoniuHan/m5sternclass/blob/34075e4775131ed09cf8fdc02cd49a2e1fc2e13e/m5sternclass.tex#L495-L502). The rank of the first (8q) congruence polynomials is exactly (3q-2) for every positive integer (q), and we obtain the rank at every cutoff, not merely multiples of eight. This gives exactly (2^{5q+2}) modulo-eight Stern-class polynomials of the indicated degree satisfying Han's specified valuation law.

[Standalone proof (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification record](VERIFICATION.md)

Han supplies the underlying Hankel criterion and recurrence, and checked the rank conjecture through (q=128). The new deduction uses an exact bivariate generating series and distinct first nonzero column positions. No finite extrapolation, other Mahler conjecture, or external peer-review claim is made. AI-assisted research.


[Actual Lean rank theorem](lean/README.md): 49 declarations, independent module/importer98 reports, exact 3q−2 row rank for all q≥1 and finite cutoff rank. Hankel valuation step remains prose.
