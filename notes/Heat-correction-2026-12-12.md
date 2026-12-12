# A narrower interval for the heat transport constant · 12 December 2026

[New argument and exact checks](../transport-correction/README.md) · [Earlier limit argument](../transport-extensions/asymptotics/limit.md) · [Ten investigations](Resolution-and-testing-2026-12-12.md)

The limit proposed in the [stochastic slab model](../stochastic-wall-transport/README.md) has the revised conditional enclosure

$$
 -2.581853<c_*<-2.4249.
$$

This supersedes the numerical endpoints of the earlier enclosure. It retains the same model, limit argument and normalization. The interval width falls from 0.370465 to 0.156953. The endpoint checks do not imply a convergence rate at finite budget.

**Lower bound.** Pair the two inward versions of the square identity with complementary weights. A sign error in an exploratory cubic formula fails on an explicit degree-four polynomial, as detailed in the new argument. With the corrected identity a piecewise affine weight gives the simple bound −2.58187. A variational argument improves this to −2.581853 and proves [optimality for the stated weight class](../transport-correction/weight.md). Strict concavity, a one-dimensional sign change and a vanishing moment handle the comparison with competing weights. The class has a ceiling below −2.581852. Further adjustment of the weight alone cannot bridge the gap. A separate referee calculation checked the signs, curvature, matching and strict interval tests.

**Upper bound.** Omit the first seven frequencies of the consecutive family, use a linear correction to the clamped envelope, retune the center and set the molecular floor to $9/(16n)$. Two directed rational calculations use different factorizations of the series tail and prove upper bounds of −2.4246 and −2.4249. A symbolic integration check and independent numerical comparison agree on the trial expression. The numerical estimate −2.42545127 describes this trial alone.

**Open work.** Start with the nonnegative derivative and point-mass terms in the weighted identity. Seek a frequency-dependent lower estimate for this discarded cost under near equality. In the upper construction, optimize profiles with frequencies comparable to the cutoff while retaining a controlled inner limit. An independent proof of the companion insertion lemma would strengthen both endpoints. The computations and referee analyses are internal. No peer review, formal verification or priority is claimed.
