# Factorial Minami estimates for continuum alloys

**27 December 2026 · Proposed proofs for independent evaluation**

[Manuscript](paper.pdf) · [Editable source](paper.tex) · [Prior results](reviews/prior.md) · [Reviews](reviews) · [Lean](formal/README.md) · [Exact checks](checks.txt) · [Handoff](HANDOFF.md)

## The question

A quantum particle moves through a solid containing impurities of random strengths. In a box of volume $V$, how likely are two or more energy levels to land in the same very short interval? A single impurity can influence infinitely many independent wave functions. There is no general rule that shifting one impurity can push only one level through an energy.

For a cube with Dirichlet walls in any dimension consider

$$
-\Delta+\sum_{i\in\mathbb Z^d}\omega_i u(\cdot-i).
$$

Take a bounded nonnegative nonzero integrable site $u$ with bounded support and independent nonnegative finite amplitudes with uniformly bounded densities. Write $N(I)$ for the number of levels in $I$, counting multiplicity.

**Theorem 1.** There is $a>0$ so that for every integer $k\ge1$, every cube of side at least one and every interval $I\subset[0,a]$,

$$
\mathbb E\left[N(I)(N(I)-1)\cdots(N(I)-k+1)\right]
\le C_k(V|I|)^k .
$$

In particular the two-level probability has a quadratic upper bound, even at widths far below the typical spacing. One interval works for all orders. The constants are uniform in the side and width. In the usual identically distributed example with zero in the support, zero is the true spectral bottom.

## Why this would matter

* [Combes, Germinet and Klein, Theorem 2.2](https://doi.org/10.2140/apde.2010.3.49) stated such a quadratic bound for a class of covering alloys. Their [2014 erratum](https://doi.org/10.2140/apde.2014.7.1235) explains a sign error that left the claim unproved. [Corollary 4](torus.tex) addresses their periodic convention. We obtain existence on a low interval without asserting their particular constants or threshold.
* [Dietlein and Elgart, Theorem 2.4](https://arxiv.org/abs/1712.03925v3) obtained $C_K V^4 h|\log h|^{-K}$ for two hits in a window of radius $h$ under covering and regularity hypotheses. They proved Poisson statistics with that estimate. Their limit theorem on the common subclass shows why the powers in Theorem 1 cannot individually be improved.
* [Herschenfeld and Hislop, §1.4(4)](https://arxiv.org/pdf/2208.03598v1#page=7) ask about dropping covering for a continuum Minami estimate. The result here allows sites even with support of empty interior. The magnetic version addresses their question (2) for weak constant fields at the bottom.

## Main ideas

1. A state of low energy is nearly constant on small boxes after a ground-state transform. [Test complex squares](forms.tex), retaining phase information. Several compressed site measurements cannot span too few directions, since too few complex quadrics always have a common zero. [Lean checks](formal/README.md) the orthogonal zero and quantitative residual lemmas.
2. The curvature of a convex spectral trace sees all matrix elements within a band, including between different states at a repeated eigenvalue. Integrate its Hessian determinant by using the gradient as a change of variables.
3. A direct use of all possible sites loses an extra volume per level. [Choose a largest minor](select.tex) and control its cost by [local tests](local.tex) that avoid exactly the variables of integration. [Localize exterior powers](volume.tex) on separated groups of cells for larger cubes.
4. A magnetic field makes the eigenfunctions genuinely complex. [Use two columns](complex-pairs.tex) and four rotations instead. This uses the mechanism of [Liu's rank-two scalar compression theorem](https://arxiv.org/abs/2612.14414v1). The quantitative frame bound needed for the determinants comes from iterating on invariant real subspaces.

## Extensions and limitations

* [Theorem 2](paper.tex) allows dependence with uniform one-site conditional concentration $S(h)$, giving $C_k(V S(h))^k$. The [logarithmic extension](superlog.tex) requires decay faster than each fixed inverse log power. Irregular sites and signed sites of positive weighted integral at small disorder are permitted. A deterministic reference bottom need not lie in the random spectrum.
* [Theorem 5](space.tex) gives exponential decay of eigenfunctions and a stretched exponential bound for expected trace norms of spectral multipliers under the main concentration rate. [Theorem 10](atomless.tex) gives low-band simplicity, including embedded point eigenvalues, under conditional atomlessness alone.
* [The deterministic threshold](threshold.tex) separates the observation estimate from localization. For disjoint unit cells the optimal threshold **for that criterion** is $\pi^2/2$ at unit kinetic coefficient. [Theorem 6 and Corollary 7](higher.tex) give finite multiplicity bounds at arbitrary energies and, under fractional-moment localization, finite jump bounds for microscopic compound Poisson limits. General high-energy simplicity remains open here.
* [Theorem 8](magnetic.tex) gives the same all-order bound for a deterministic magnetic vector potential. It uses energy measured from the nonmagnetic bottom, so the result is nonvacuous for sufficiently weak constant fields in the standard planar case. It does not reach arbitrary Landau levels.
* [Theorem 11](poisson.tex) gives marked Poisson limits for periodic independent samples with Hölder concentration exponent $\alpha>1/2$ at positive finite derivatives of the integrated density of states. The physical Dirichlet boundary has a separate correction. [Corollary 12](unfolded.tex) gives unit intensity in the integrated density coordinate almost everywhere for both boundary conventions, with a Hausdorff dimension bound on exceptional coordinates.

The [internal reviews](reviews) were performed by collaborating agents. They include a corrected initial scale inequality. The spectral results remain research proposals. Neither external specialist confirmation nor global priority has been established.
