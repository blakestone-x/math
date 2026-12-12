# A sharper heat-transport correction endpoint · 12 December 2026

[Parent correction](../transport-correction/README.md) · [Degree-five construction](../transport-correction/degree5/README.md) · [Exact certificate](../transport-correction/degree5/certify_degree5.py) · [Fresh audit](../transport-correction/degree5/degree5-fresh-audit.md) · [Second objection review](../transport-correction/degree5/degree5-objection-review.md)

**Status.** Internally reconstructed proof supplement, conditional on the existing existence and limiting-reduction argument. No external peer review or proof-assistant verification has occurred.

For the enstrophy-constrained stochastic wall-transport problem, write

$$
c_* = \lim_{B\to\infty}\left[
\frac{B}{16\sqrt{S(B)}}-\log B+\frac12\log\log B\right].
$$

The new explicit degree-five envelope improves the upper endpoint in the internally proposed enclosure to

$$
\boxed{-2.581853<c_*<-2.445.}
$$

The previous upper endpoint was $-2.4249$. The construction uses reflected profiles

$$
2kz^2(1-z)^2P(z)e^{-kz},\qquad k\ge5,
$$

where

$$
P(z)=1+\frac{11}{4}z-16z^2+136z^3-321z^4+330z^5,
$$

together with one central profile $2\sqrt6\,z^2(1-z)^2$ at radius five and molecular scale $9/(16n)$.

The standard-library rational checker proves an outward-rounded diagnostic endpoint of $-2.445492758\ldots$ and finishes with an exact rational comparison against $-2.445$. A separate symbolic integration and high-precision quadrature give $-2.4457937219886\ldots$ as a diagnostic. Two independent reviews reconstructed the modal energy, all thirty Laurent/exponential coefficients, the central normalization, inner/outer resistance matching, every monotonic endpoint choice and all directed tail bounds. Both found no defect.

The inherited weak link is the analytic existence and insertion theorem identifying this explicit trial with an upper bound on the limiting correction. The finite rational certificate does not independently prove that limit. The lower endpoint is unchanged, and the remaining gap has width below $0.137$.
