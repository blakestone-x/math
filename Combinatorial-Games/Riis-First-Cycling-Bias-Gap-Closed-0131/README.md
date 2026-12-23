# Closing Riis's first uncovered cycling-bias gap

**Result:** Closed the entire specific interval [0.0905365,0.0905404] cited in [Riis §14 Question 3](https://arxiv.org/html/2612.33153v1#S14). Two explicitly certified triangles, with coverage intervals meeting at 0.0905393, bridge the gap. Combining the source's adjacent certified intervals yields (0,0.1054198]⊂S; continuity gives a strictly greater supremum. This is progress toward the exact initial-interval supremum, not a solution of that endpoint or the equal-length bias-set questions.

- [Full proof PDF](Riis-First-Cycling-Bias-Gap-Closed-Review-0131.pdf)
- [LaTeX](Riis-First-Cycling-Bias-Gap-Closed-Review-0131.tex)
- [Exact rational residual checker](riis-first-gap-certificate-0131.py) (Python 3, NumPy and SciPy; floating sparse solve is only a seed, exact rational residual verifies signs).
- [Fresh independent cold audit](Riis-First-Cycling-Bias-Gap-Closed-Cold-Audit-0131.md)
- [Root independent replay](independent-root-replay.txt), all six edges passed. 
- [Portfolio status](../Riis-Research-Status/README.md).

Internally audited proof; external review and priority provisional, no complete Lean formalization.

