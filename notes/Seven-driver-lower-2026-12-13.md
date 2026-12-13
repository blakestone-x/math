# Seven drivers are necessary for the certified five-shell frame · 13 December 2026

[Proof and exact replay](../stochastic-wall-transport/sharp/driver-support/seven-driver-lower/README.md) · [Manuscript](../stochastic-wall-transport/sharp/driver-support/seven-driver-lower/Completion.pdf) · [Independent reconstruction](../stochastic-wall-transport/sharp/driver-support/seven-driver-lower/independent-reconstruction.md) · [Hostile review](../stochastic-wall-transport/sharp/driver-support/seven-driver-lower/hostile-review.md)

**Status.** Internally reviewed theorem proposal. Two independent reconstructions, a hostile objection review and exact arithmetic replays passed. External specialist review, formal proof-assistant verification and priority confirmation remain pending.

For real pointwise orthonormal pure-shell eigenmaps
\[
F_s:\mathbb T^3\to\mathbb R^M,\qquad s\in\{32,33,441,2466,2467\},
\]
the new theorem proves \(\boxed{M\ge7}\).

The result has no Fourier-support-size assumption. It closes the gap left by earlier exact enumerations, which excluded only bounded total supports. It does not prove seven drivers suffice; the elementary five-plane construction gives only \(M\le10\).

The central structural statement is that the oriented cofactor of a codimension-one pointwise orthonormal frame of distinct pure torus eigenmaps is itself a pure eigenmap on the largest shell. The second-largest column must then use at least four real coefficient directions. For top shells 2466 and 2467, its frequencies must be signed permutations of \((0,21,45)\). Their spacing forces enough coefficient-space orthogonality to contradict a six-coordinate frame.

The finite replay verifies the five shell sizes, every allowable midpoint displacement, the 24 surviving shell-2466 modes, minimum squared separation 882, and both numerical proof margins. Universal steps are analytic and are not inferred from enumeration.

For wall transport, the rank conclusion inherits the existing finite-budget reduction from the certified \(B=100\) optimizer to these five pointwise orthonormal pure-shell covariance columns. The new theorem is independent of that reduction. No statement about rank at \(B=1000\), uniqueness, or existence at rank seven is made.

The closest located prior work concerns single-shell flat-torus eigenmaps and polynomial matrix completion; no direct mixed-shell theorem was located. This is not a priority determination.
