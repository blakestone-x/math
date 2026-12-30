# Gapless two-eigenvalue multiplicity spectra for split graphs

Let G be a connected split graph with independent side of size s and clique side of size t. An uncovered pair is a pair of clique vertices with no common neighbor on the independent side.

We give a complete algebraic criterion for q(G)=2 using an orthonormal cross frame with the exact edge pattern, together with positive complementary leverage at endpoints of uncovered pairs. Whenever q(G)=2, the possible multiplicity pairs are exactly:

- (p,s+t−p), s≤p≤t, if every clique pair is covered;
- (p,s+t−p), s+1≤p≤t−1, otherwise.

All intermediate multiplicities follow from a single admissible frame by varying a symmetric involution on its orthogonal complement. Two prescribed distinct real eigenvalues are allowed. This is a gapless spectrum theorem and frame-based criterion, not an efficient combinatorial algorithm for frame existence.

**Prior and scope.** [Allem–Fallat–Grippo–Parenteau–Sibemberg, arXiv:2612.45569v1](https://arxiv.org/abs/2612.45569v1), Thm3.2 already gives threshold graph feasibility by creation-sequence suffix capacities. [Fallat–Mojallal](https://arxiv.org/abs/2110.10143), Thm4.1 already gives the threshold orthogonal-cross-block criterion and endpoint Gram construction. We extend the matrix characterization and exact interval to all connected split graphs. [Adm et al.](https://doi.org/10.1515/spma-2019-0022) and [Levene–Oblak–Šmigoc](https://arxiv.org/abs/2012.12694) supply prior multiplicity and related orthogonal methods. No three-/four-eigenvalue or nonsplit-graph classification is claimed. Priority is provisional.

**Verification.** Two independent analytical reviews passed. The exact rational checker verifies four illustrative normalized matrices, including the uncovered-pair phase. See VERIFICATION.md.

Build `manuscript.tex` with a standard LaTeX installation (two runs of pdflatex).
