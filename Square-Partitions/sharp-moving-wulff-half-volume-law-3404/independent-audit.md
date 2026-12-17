# Independent proof audit: moving-axis Wulff estimate and half-volume error

**December 17, 2026 · PASS on the exact manuscript.** Internal
adversarial mathematical review, not external peer review, formal
verification or a claim of priority.

Reviewed: *A moving-axis Wulff inequality and the optimal error in
the half-volume law*, SHA-256
e5e140af5dbb8848be2f14314b00907f00aa7938dc7c2155ac94e89b6f8af408.

I checked the [H] and [N] manuscripts at the precise GitHub commits
in the references. Their SHA-256 digests were respectively
f18960a224f08cd8a99fb8760c773e9e0765a382068f578c62411848048d7a18
and ea1b5a5d3a67852d5ad0903b32db43f279adb38816472eb3439c17a4665fd168.
The review treats the cited results as inputs; it checks the joins
rather than re-proving all of geometric measure theory.

## 1. Transport and traces

The lens contains the concentric ball of radius \(1-c\); its support
function is bounded above by either signed density
\(1\pm c\,e\cdot\nu\). This comparison, not convexity of the
absolute-value density, licenses Wulff and the perimeter bound.

I read [FMP, Theorems 1.1 and 2.3, (2.15)–(2.18), (2.24)–(2.28)]
in the original paper. The divergence mass belongs on \(F^{(1)}\);
using \(F\) only modulo Lebesgue-null sets there could incorrectly
include or omit singular mass. The proof uses exactly the correct
representative. Local BV of the bounded transport field suffices:
a smooth cutoff equal to one on a neighborhood of \(\overline B_R\)
allows the whole-space trace and coarea formulas, with all positivity
and matrix inequalities applied only inside the neighborhood.
The inner trace lies in the closed target. In particular
\[
 |\nu-c\zeta e-T_*|^2\le
             2(1-c\zeta e\cdot\nu-T_*\cdot\nu).
\]
The singular variation is bounded by the excess \(D\); for the
absolutely continuous variation, determinant one gives
\(\sum\sqrt{\lambda_i}\ge n\), so the squared square-root errors
sum to at most \(\sum\lambda_i-n\). Cauchy–Schwarz uses only
\(\int_F\sum(\sqrt{\lambda_i}+1)^2\le 4nk+2D\).
This verifies (6)–(8).

For \(G\subset F\), almost every reduced boundary point of \(G\)
is in \(F^{(1)}\) or is an aligned contact on \(\partial^*F\).
The inside cost is paid by both pieces since the lens is symmetric.
With \(\xi=|G|/k\le 1/2\) the key absorption factor is indeed
\(2^{\alpha-1}<1\), from
\(1-(1-\xi)^\alpha\le\xi\le 2^{\alpha-1}\xi^\alpha\).
This proves (9), including \(|G|\) by Wulff on \(G\).
For the level sets the trace half-ball limit, away from the
level of the trace, gives either full or zero contact; exceptional
pairs are null by Fubini. Coarea inside \(F^{(1)}\) and integration
over the bounded range control both boundary and bulk deviations
from the median. Mean zero by transport converts that median to
an \(O(\sqrt D)\) constant. Thus (10) does not presume connectedness
or a uniform ordinary trace inequality.

## 2. Moving the axis

With \(w=\nu-c\zeta e\) one has
\(2w\cdot\nu=1+|w|^2-c^2\), with the denominator bounded below by
\(1-c^2\). Thus the proposed \(Z(w)\) exactly converts surface area
to flux before the \(O(\sqrt D)\) substitution \(w\mapsto x\).
The sign identity \(c\zeta=\nu\cdot e-w\cdot e\) and
\(e\cdot(b+Qx)=0\) give the two terms with precisely the displayed
minus sign. The resulting divergence integrand is Lipschitz on the
fixed ball, so (10) and pushforward compare its integral to that on
the lens. For \(g=x\cdot Qx\), \(g\) is even and the integrand is
odd under central inversion. For \(g=x\cdot b\), reflection normal
to \(e\) preserves \(g\) and reverses the integrand. This proves the
cancellation for arbitrary measurable signs, not just the minimizing
sign. The \(D>1\) case follows separately since \(nk+D\le(nk+1)D\).
No normal regularity at the rim is required.

## 3. Profile, shape and uniformity

Before the absolute value in [H, (7)–(8)], the identity contains
the exact signed term, positive sign on \(EB\), negative on \(EA\).
The subsequent tangential-divergence volume bound and absorption
are sign independent. Normal-coordinate distortion is \(O(r^2)\)
on the support from [N]; (3) there bounds the scaled perimeter.
Barycentric recentering and the scaling to volume \(k\) give a
bounded set and a derivative matrix with range in \(e^\perp\)
by Euclidean unit normalization. This verifies (12)–(13), including
the coefficient \(nk\,k^{-(n-1)/n}=\sigma_t\).
The upper comparison then bounds \(r^{n-1}D+\tau\) by \(Cr^{n+1}\).

The sharp quantitative Wulff theorem applies to this convex lens.
Bounded supports and equal barycenters remove the comparison
translation at cost \(O(r)\). The symmetric difference bound then
gives precisely the stated \(O(r^{1/n})\) Hausdorff rate for the
closed supports using [N, (7)] and the lens interior ball condition,
not a stronger graphical conclusion. The adjustment to a unit-volume
lens costs only \(O(r^2)\). For the pressure support inequality the
range of \(d\) and the quadratic coefficient are fixed first as in
[H, §4]; any putative unbounded normalized residual then contradicts
the extracted estimates. The smoothness hypothesis at limiting
volumes in dimensions at least eight is retained.

## 4. Fixed-volume flat sharpness

I checked [NP, Theorem A and its introduction] for one finite label:
the small-volume diameter bound applies on a flat compact torus.
It yields an embedded Euclidean ball regime for \(J\), after which
the base volume is held fixed. The graph shear has determinant one
and splits the inserted volume exactly in half. On each cap its
cofactor sends \((x,\pm u)\) to \((x\mp ug,\pm u)\). Adding both
norm expansions with area element \(dx/u\) leaves the quadratic
term \(u(|g|^2-(x\cdot g)^2)\); the disk subtraction removes
\(|g|^2/2\). At leading order \(g=-\ell x/R_v\), giving exactly
(15). The secant slope is \(-7/6\), and the radial average of
\(|x|^2\) with the extra weight \(|x|^2\) in dimension \(n-1\)
is \(3(n+1)/(4(n+3))\). The upper bound on the weighted mean
of the bracket is at most \(-1/40\) already at \(n=2\) and
decreases with \(n\).

This is a strictly improving competitor at the claimed order,
not a claim that its coefficient is optimal. The matching order
from the general lower bound suffices for sharpness of the exponent.
