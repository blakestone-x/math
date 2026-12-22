# A graph whose DP color function is not eventually polynomial

An exact negative answer to Kaul–Mudrock’s original Question 7 (2019/2021), reiterated as Question 2 by Kaul–Mudrock–Sharma–Ullyot (2026). The explicit simple connected 25-vertex graph is the one-skeleton of a projective-plane triangulation. For all sufficiently large positive integers q, the minimizing correspondence covers are flat and the DP color function equals distinct polynomials on even and odd q. Their difference has leading term 3q^21. An exact graph/word-elimination certificate verifies three essential four-cycles and a concrete sufficient threshold q>1662·2^72. This is an eventual theorem, not a claim that the explicit threshold is optimal.

- [Manuscript (PDF)](DP-Color-Function-Eventually-Nonpolynomial-Projective-Plane-Review-2226.pdf)
- [LaTeX source](DP-Color-Function-Eventually-Nonpolynomial-Projective-Plane-Review-2226.tex)
- [Integer certificate](dp-parity-projective-plane-certificate-2226.py): run with standard Python 3. [Independent graph checker](dp-projective-plane-quotient-exact-checker-geometry-2227.js): run with Node.js.

Sources: [Kaul–Mudrock, arXiv:1904.07697](https://arxiv.org/abs/1904.07697) Question 7; [Kaul et al., arXiv:2608.02335](https://arxiv.org/abs/2608.02335) Question 2 (affirmative for bipartite graphs; this graph has triangles). Independent mathematical and exact checker audits passed, not external peer review.
