# The disk extremum of the ball-convex Sylvester problem

A resolution of Bakó-Szabó–Besau–Fodor's [Conjecture 7.3](https://arxiv.org/abs/2608.29975): the equal-area disk uniquely maximizes the probability that the radius-R ball-convex hull of four independent uniform points has four vertices, among all planar r-ball-convex bodies, for every R≥r>0.

The proof uses their exact four-point decomposition and threshold lemma, and replaces the nonmonotone combined distance kernel with a capped monotone envelope. The endpoint comparison is proved analytically near zero and full area, and by exact integer interval arithmetic on the middle range. Groemer's classical triangle-area inequality and Pfiefer's distance rearrangement then imply the full strict extremum, without the source's area–diameter restriction.

- [Manuscript (PDF)](manuscript.pdf)
- [Complete proof notes](freeze.md)
- [Exact scalar certificate](certificate.py) (Python 3; standard library only)
- [Replay details](VERIFICATION.md)

This answers the maximizing-disk conjecture, not the separate ball-segment minimization problem.

Source: Alexandra Bakó-Szabó, Florian Besau, Ferenc Fodor, *Sylvester's four point problem for ball-convex bodies*, arXiv:2608.29975v1, Conjecture 7.3 and Proposition 7.6.
