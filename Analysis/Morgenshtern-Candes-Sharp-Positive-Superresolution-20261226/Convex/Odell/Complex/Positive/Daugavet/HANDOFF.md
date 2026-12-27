# Research continuation · 27 December 2026

**27 December 2026** · [Real polynomial domination](Powers/Domination/real-near.tex) gives a quadratic upper bound up to a squared logarithm, with a [quadratic lower bound](Powers/Domination/real.tex). [Noncommuting rotations](Powers/Domination/Constants/odometer-sparse.tex) attain the Little Grothendieck endpoint for the whole twisted test family. The general endpoint is open here.

**27 December 2026** · [An inherited L₁ example](Powers/rs-Lone-strong.tex) has the Daugavet property with strongly exposed points in every ordinary and symmetric injective power of degree at least two. The [paper](Powers/paper.pdf#page=50) also gives failures for both iterated natural symmetric associates. [Audit](Powers/reviews/rs-iterated-analysis.md).

**27 December 2026** · [Quadratic domination](Powers/Domination/README.md) gives sharp degree and rank bounds on complex triples, joint continuity for nets, an absolute continuity threshold and both Daugavet equations in Problem 4.3. [Manuscript](Powers/Domination/paper.pdf) · [Partial Lean verification](Powers/Domination/formal/README.md).

**27 December 2026** · [Little Grothendieck bounds](Powers/Domination/Constants/README.md). We propose solutions of Kalenda, Peralta and Pfitzner Questions 8.1, 8.7, 1.1 and 7.4. The single-functional infimum is √2, attained for atomic triples, while the one-state minimum on algebras is 2. The general single-functional endpoint remains open here. [Manuscript](Powers/Domination/Constants/paper.pdf) · [Partial Lean proof](Powers/Domination/Constants/formal/README.md).

**27 December 2026** · [A second tensor construction](Powers/rs-double.tex) gives simultaneous projective smoothness and injective strong exposure. [Theorem 30](Powers/rs-assoc-double.tex) adds two real symmetric associates on the same space in every degree. [Manuscript](Powers/paper.pdf) · [Partial Lean check](Powers/formal/README.md).

**27 December 2026** · [Simultaneous failure of the Daugavet property for every ordinary and symmetric projective and injective power of degree at least two](Powers/README.md) over both fields. [Paper](Powers/paper.pdf) and [internal reports](Powers/reviews).

Read the [summary](README.md), [paper](paper.pdf) and [reviews](reviews). Rebuild with `latexmk -pdf -halt-on-error paper.tex` and check `python3 -B rs-dp-verify.py | diff -u checks.txt -`. The [Lean replay](formal/README.md) is independent of the Python and TeX.

## Main dependencies and prior work

The precise targets come from [2007.05288v1, pp. 15–17](https://arxiv.org/abs/2007.05288v1), DOI [10.1007/s13398-020-00940-1](https://doi.org/10.1007/s13398-020-00940-1). Theorems 3.1 and 4.1 there give sufficient conditions through the Cunningham algebra and almost square dual. Their Proposition 5.2 handles positive vectors under the predual hypothesis. They explain that single generators need not generate the ball by closed convex hull. Their finite-dimensional Proposition 5.5 gives a strictly positive lower bound on diameters, leaving the value two open. Their results already include octahedrality for infinite-dimensional L₁ generators. The solid hull used here follows from [Oikhberg, Proposition 2.4](https://arxiv.org/abs/2303.05209v3). The main additional step is simultaneous interpolation on perturbed rays with weakly null errors. The [WODP results](https://arxiv.org/abs/2010.15936v1) explain other positive cases. Compare the finite subspace construction to [Hamad, Lemma 4.1 and Propositions 7.2 and 8.1](https://arxiv.org/abs/2611.02060v1) on projective tensors.

Searches of arXiv combinations of Daugavet, octahedral, free Banach lattices and diameter two properties, plus the seven citation records returned for the DOI by Semantic Scholar, located no theorem giving these answers. The records include two versions of a single work. The citation index is incomplete. This is a priority screen, with no claim of worldwide novelty.

## How to attack the claims

1. Verify that all sign changes in Section 2 can be performed on a single common finite-dimensional restriction. Spikes are disjoint across the whole sequence. No weak-star uniformity of a family of arbitrary dual coordinates is needed. In Theorem 5 use the inequality for every translate along the distinguished vector before identifying the quotient norm. This step was made explicit after review.
2. The [blind compact-space argument](reviews/rs-octahedral-blind.md) supplies another obstruction. For arbitrary preduals one cannot simply split off the isolated dual atoms in the generator. In [the first proof](twelve.tex) check the lower tuple targets using separation before grouping. In [the second](isolated.tex) keep the moving evaluations as extra coordinates in a compact product. Joint convergence of the pairings would be unjustified. See the [five-row and diameter review](reviews/rs-five-review.md), [twelve-row review](reviews/rs-twelve-audit.md), [main audit](reviews/rs-dp-review.md) and [nine-cube check](reviews/rs-hamad-audit.md). These are internal mathematical checks including self-reviews where noted. The numerical configurations have exact rational checks. The full Lₚ and mixed-block arguments, and the exact lower bound in Theorem 8, merit separate review.
3. The Lₚ argument concerns the generator in the ordinary free norm. The number p is unrelated to the exponent of a free p-convex lattice. Decomposing into disjoint bands avoids assuming a particular representation for the dual over a nonlocalizable measure space.

## Next operation

The obvious extension of Proposition 16 to infinite blocks fails by Proposition 17. A single ℓ₁ block with fresh coordinates can accept all new readings while its two-dimensional counterpart obstructs octahedrality. Two such blocks are incompatible by Theorem 18. Determine whether the subset criterion on the complementary dual at q=2 forces a known local convexity inequality. For each list maximize the simultaneous inequalities by separation from the probability simplex. Write the dual certificate as a fractional cover and test whether all covers reduce to partitions, or whether intersecting families of constraints are essential. A separate problem is whether the generator test for the Daugavet property has a purely operator-theoretic characterization.

Direct mathematical publication to main is authorized under the repository [instructions](../../../../../../../AGENTS.md). Preserve concurrent contributions, refresh before pushing, and verify the commit and files on main. No external submission or correspondence.
