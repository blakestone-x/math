# Verification

**Status:** complete internal analytic review by two independent nonauthor reviewers. No computational experiments or formal proof-assistant claims. Not externally peer reviewed.

## Mathematical checks

- The positive one-moment variational infimum is finite and strictly positive for every p > 0; weak spectral compactness and Fatou preserve the limiting product only at exact normalization. A probability of zero moment would yield the nonintegrable constant correlation and is excluded.
- Nonnegative symmetric time translations yield the same variational inequality as the source's p = 1, 2 argument, now for arbitrary p. Integration with fractional cosine kernels bootstraps finite spectral moments until order two is reached, including p < 1. Fatou at order two and Lyapunov's inequality give the claimed uniform (p + 2)-moment bound. The source's translation argument is explicitly credited.
- A positive quantitative separation of v0 from one follows by testing the nonnegative correlation at π and applying a strictly convex Jensen deficit. No sharp general threshold is claimed.
- The relaxed problem has an actual minimizer for every finite feasible ratio. Exact recovery of the q-moment uses a vanishing mixture of an explicit two-scale family with divergent q-moment and bounded integral. This does not require exact q-moment preservation in the spectral weak limit.
- Continuity at a feasible lower endpoint and divergence at an infeasible one both follow from the same compactness argument.
- Uniform control of the (p + 2)-moment gives continuity of the q-moment on the compact one-moment optimizer set only when q < p + 2. The proof deliberately stays in this range.
- Moment image, plateau and exact attainment follow from convexity and mixing. The supporting inequality for strict convexity has derivative (q + 1)d(v − w) at unit dilation; this factor was independently checked and corrected before the final text.
- All integrals above the lower bound at v > v0 are attained by convex mixtures with exact-moment two-scale trials of unbounded integral. No such upper range is asserted at v0.
- For exact-moment minimizing sequences, Fatou and exact relaxation enforce convergence of time integrals. Strong L1 convergence then follows by nonnegative pointwise convergence, and uniform convergence of spectral densities follows by inversion. Truncated q-moments converge because the limiting spectral measure has a continuous density, giving the precise escaped-moment formula. Each possible defect is constructively realized.

## Source and novelty boundary

[Hankyul Koh and Wonho Jhe, Spectral moment constraints and optimal bounds on correlation times, arXiv:2612.48498v1](https://arxiv.org/html/2612.48498v1), Theorems 7 and 8, Lemma 10, Lemma A.1, Theorems A.2 and A.3, directly establish the p = 1, q = 2 version, including the triangular lower endpoint, the one-moment perturbation for p = 1, 2, compact plateau image, exact restoration, strict pre-plateau convexity and moment-loss mechanism. These ingredients are not claimed as new. The new statements extend the moment bootstrap and exact optimization profile to all p > 0 and p < q < p + 2.

Targeted recent and older prior searches located the source and adjacent positive-positive-definite function literature, but no equivalent all-order theorem in the screened scope. This is provisional, not an absolute originality guarantee.

**Explicit unanswered source question:** equality of the plateau endpoints remains unresolved, even for (p,q) = (1,2). There is no claim of a sharp explicit generic lower endpoint, of the same moment continuity for q ≥ p+2, or of a physical viscosity extremizer.

Root compiled final LaTeX twice and visually reviewed all 6 PDF pages. PDF SHA256 `8373ae04647cccafd49266b613885a06d0bda545b965e92cafe17a46d3e0a734`.
