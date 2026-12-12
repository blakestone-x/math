# Stochastic heat transport and multiple coverings · 12 December 2026

**Status.** Three new AI-generated manuscripts and a revised main paper for mathematical review. Internal reconstruction, adversarial checks and exact arithmetic are described below. There has been no external peer review, proof-assistant verification of these manuscripts, or independent determination of priority.

## Bounds for two recent preprint models

The starting point is a pair of November 2026 preprints. These are models of stirring that is white in time and spatially correlated. They give deterministic equations for the mean temperature. We use those mean equations. All constants in the comparisons below are independent of the forcing parameters within the stated classes.

- [Stokes paper, Theorems 1 and 4](../stochastic-wall-transport/stokes/Stokes.pdf). For Case 2 of [Flandoli, Lange and Nobili, Theorem 1.1](https://arxiv.org/pdf/2611.41098), the supremal excess above conduction is comparable to $\min\{(\mathrm{Ra}\eta)^2,\sqrt{\mathrm{Ra}\eta}\}$. Thus thinner fluctuation layers can reduce the optimal flux below the earlier upper estimate. We obtain a separate formula when the bulk amplitude is free. With no bulk fluctuations the total flux supremum is comparable to $1+\min\{\sqrt{\mathrm{Ra}\eta},\mathrm{Ra}^2\eta^{10}\}$.
- [Passive model, Section 2](../stochastic-wall-transport/paper/Heat-Transport.pdf). The fixed-shape upper bound in [Corollary 1.1](https://arxiv.org/pdf/2611.41078) improves to square-root order with mixed covariance under the stated derivative summability. The paper also gives the exact supremum for the trace cost alone, with shapes allowed to vary.

A physical interpretation of the first result is that suppressing fluctuations in the interior can change the maximum transport even with the same bound at each plate. This is a statement about prescribed covariances. No physical experiment or fully coupled fluid calculation is involved.

## Separate design problem

[Project index, manuscripts and verification](../stochastic-wall-transport/README.md) · [Source comparison](../stochastic-wall-transport/prior-art.md)

1. **Variational reduction.** A temperature trial depending only on height bounds heat flux by an inverse resistance. Solenoidal sine and cosine pairs attain equality for any finite clamped profile list. The Fourier cost gives a convex scalar problem with a unique optimal variance and a dual test over all horizontal radii.
2. **Sharp law.** A localized two-wall estimate from the Whitehead–Doering half-line identity and a family of exponentially decaying profiles give $\max\mathrm{Nu}\sim B^2/(256\log^2 B)$ for the covariance gradient budget. This extension of the passive model asks a different question from the original fixed-shape estimate. The paper also locates the resolution transition and counts distinct radii to two orders at the stated tolerance.
3. **Convergent remainder.** The [parallel investigation](../transport-extensions/Scales-and-limits.pdf) gave an existence proof with numerical bounds. Its open question about a rate prompted a comparison of the independently developed arguments. [Splicing](../stochastic-wall-transport/paper/Splicing.pdf) compares the penalized energy and resistance at any two comparable logarithmic lengths. A partition with squared weights removes first-order cutoff costs. Replacing the middle interval and moving the innermost profiles in either direction gives a summable comparison error. The new result is a two-sided inverse-logarithmic error in the stated variable. Its numerical value remains unknown.
4. **Independent drivers.** The parallel [rank manuscript](../transport-extensions/rank/Noise-Rank.tex) already gives this result. Our reconstruction agrees. [Classification](../transport-extensions/rank/Noise-Rank.pdf) uses continuation past the plate and a pole of a rational Laplace density to separate tied frequencies. Exact optimizers determine a pointwise orthonormal family of horizontal eigenmaps. For $N$ active radii, the exact minimum is $2N$ for one horizontal dimension or $N\le2$. In general it lies between $N+1$ and $2N$.
5. **Finite budgets.** [Exact verification](../transport-extensions/finite/README.md) bounds the maximum between 11.050157 and 11.061708 at $B=100$ and between 271.652662 and 271.871430 at $B=1000$. The enclosures concern all admissible shapes in the mathematical model.

## Independent checks and failed approaches

Six research roles covered theory, alternative formulations, numerical discovery, literature, attempted disproof and independent reconstruction. These checks share a model family. A blind derivation of the gradient law used a two-wall Green operator estimate. The later Stokes scaling was reconstructed without access to the proposed proof. A separate check used the variation of the clamped Green kernel with domain height. For the published argument here, the kernel is bounded by comparison of positive weighted determinants. The two numerical Green formulas agreed within $7\cdot10^{-68}$ relative error across 96 cases at 100-digit working precision. This tests the implementation only.

- Simply charging the entire cost at both walls gives the wrong constant. Cutting at the nearer wall without a taper also fails. The localized proof avoids both losses.
- A fixed two-band wall construction need not bound the resistance at intermediate heights. A single covariance with a broad spectrum supplies the needed band at every height. Trace normalization without derivative control does not justify a quartic normal variance bound.
- Rounding a very small rescaled radius by relative error fails. Thin spatial support controls the absolute mass error. A molecular correction must also be controlled when returning to the exact budget after the splice.
- Leading real-axis exponentials alone can tie in the driver argument. The transformed correction has a pole that survives even partial cancellation of its numerator. A separate two-dimensional argument checked the signs of the outward decaying branch.
- A raw log grid lost to a tuned consecutive family at the displayed finite budgets. Reweighting improved the design. The exact enclosures use optimized cubic profiles plus a continuum dual proof. Our first independent enclosures were wider. Replaying the four tighter [parallel certificates](../transport-extensions/finite/README.md) gave matching lower and upper endpoints, with 575 and 955 spectral nodes for the two budgets. Both integer implementations of the separate resolution constant reproduced $2.335736\le J\le2.336675$.

## Multiple coverings

[Multiple coverings](../twofold-cube-coverings/README.md) · [Weighted proof](../twofold-cube-coverings/weighted/Weighted.pdf) · [Search limits](../twofold-cube-coverings/weighted/prior-art.md)

The [earlier checkpoint](Wall-transport-and-coverings-2026-12-12.md) introduced an antipodal test. Reducing the weights of codewords near highly overcovered sites before that test improves the guaranteed gain over Yang's real-valued formula for every fixed even multiplicity at sufficiently large even lengths. At multiplicity two the new coefficients in units of $2^n/n^3$ are $4$ and $16/3$ for lengths congruent to zero and two modulo four respectively. The earlier coefficients were $8/3$ and $32/9$.

The finite inequality improves 14 of the 17 earlier bounds at lengths 8 through 40. The previous certificates remain stronger at lengths 8 and 12. The two calculations agree at 10. The exact new margins for 54 length and multiplicity pairs were reproduced using a separate integer recurrence with the original odd and even charges. These checks establish numerical consequences conditional on the proof. The length-eight gap remains.

## Next questions

1. Can the renormalized limit be written as two independent variational constants for the wall and the macroscopic slab? Derive explicit finite-window errors before numerical extrapolation.
2. For three or more distinct positive torus eigenvalues, can a pointwise orthonormal system take values in fewer than twice as many real coordinates? Look for finite Fourier witnesses and test the spectral patterns compatible with the actual optimizer.
3. Find an effective dual certificate for the sharp Stokes coefficient at a fixed geometry. The current result identifies orders. Any sharp constant needs fixed covariance exponents and a fixed normalization.
4. For the covering inequality, can the local weight and nonconstant Walsh-level estimates approach equality on the same family? Test modest lengths exactly before claiming an asymptotic obstruction.
