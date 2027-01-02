# Exact actual-order realization for coupled cyclic Brauer classes in every characteristic

**Status:** independently internally audited mathematical proof; external expert review and priority remain provisional.

This extends the [published split-inertial one-level companion, immutable revision 05b7cf14](https://github.com/blakestone-x/math/commit/05b7cf14b6519d934bacf194eea4aa50a1f08ae7) and [stable signed realization theorem, c0c92f27](https://github.com/blakestone-x/math/commit/c0c92f2729ad707dce94c752e673c2b90b6d5738). No separate intermediate tame extension is needed.

**Exact actual criterion.** In the specified coupled cyclic class with arbitrary pulled-back inertial Azumaya algebra satisfying the local actual split conditions, an actual prime order of the requested original degree realizes the completed grids (or prescribed finite-depth unital suborders thereof) if and only if there is a signed integer base-and-orbit table inducing their normalized marginals after the allowed full cyclic rotations. All cyclic degrees e_i and base-level counts l_i, and hence periods r_i=e_i l_i, are allowed even if divisible by the field characteristic. Empty joint cells are allowed.

The advance is an exact graded Morita comparison of two root-lifted Azumaya orders. A refined literal skew-polynomial reference provides the complete base-orbit residue-vector image. Reflexive crossed products handle missing cells; a finite-length lattice patch handles finite-depth modifications; a graded reflexive Morita lattice and direct degree-zero descent replace tame Galois actions or averaging. Neither globally split inertia nor reduced root group schemes are required.

**Genuinely wild necessary actual amplification.** In characteristic p, explicit connected Artin–Schreier simplex torsors, with all periods p, yield individually feasible, coherent grids whose exact minimum uniform actual amplification is p^(d−1), unbounded at fixed p. The binary characteristic-two diagonal three-pair example cannot be realized at degree four, but factor two suffices.

**Scope:** this is the exact specified framework of coupled cyclic Brauer classes with pulled-back inertia, local split tiled grids, common level counts and their finite-depth orders, not a classification of arbitrary unrelated Brauer classes or non-grid local models. Coherence by itself is not sufficient at original degree.

[Proof PDF](paper.pdf) · [LaTeX source](paper.tex) · [Verification](VERIFICATION.md) · [Refined-order diagnostic](check-refined.py) · [Wild grading diagnostic](check-wild-grading.py) · [Hashes](MANIFEST.sha256)
