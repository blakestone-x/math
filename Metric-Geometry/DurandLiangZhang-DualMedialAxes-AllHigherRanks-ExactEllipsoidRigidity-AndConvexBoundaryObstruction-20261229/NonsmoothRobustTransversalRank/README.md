# A transversal-exclusion rank for nonsmooth dual medial axes

**Answer to Question 4** of Durand–Liang–Zhang, arXiv:2610.30878v1, §7: a robust directional rank for multivalued contact covectors that gives an exact analogue of their smooth rectifiability theorem for every finite-dimensional norm and every nonempty closed set.

The robust rank is the largest dimension of a linear subspace V such that no nonzero normal h in V admits an affine hyperplane meeting every contact's norming-covector face. The rank ≥k−1 stratum is countably Lipschitz-graph-covered in dimension n−k+1, with no exceptional set, and is Borel (relative Fσ). It agrees exactly with the original dual rank for smooth norms. Singleton contacts and shared covectors contribute zero robust rank. An explicit infinity-norm example shows why the affine dimension of the naive union cannot satisfy the theorem.

- [Manuscript (PDF)](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Verification and scope](VERIFICATION.md)
- [Original question](https://arxiv.org/abs/2610.30878)

AI-assisted proof with separate internal hard mathematical audits; not externally peer reviewed. No uniqueness or maximality assertion among alternative nonsmooth rank notions.


[Lean 4 contact inequality and smooth singleton rank core](lean/README.md) independently compiled; global countable cover remains prose.
