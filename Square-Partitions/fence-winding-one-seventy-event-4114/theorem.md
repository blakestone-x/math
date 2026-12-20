# Winding-one seventy-event rigidity by closed-word folded support contraction

**Theorem.** Under the assumptions of [batch 4112](https://github.com/blakestone-x/math/blob/c47dfdb009aafe1d605350b2f49577d721d66928/Square-Partitions/corrected-exact-five-fence-rigidity-4112/theorem.md), the winding-one case \(k=7\) is impossible for a noncircular wall. Thus a hypothetical noncircular winding-one exact-five proper successor on a strictly convex \(C^2\) arclength oval has exactly 20 repeat events (\(k=2\)); the 70-event case is excluded. No claim is made about the 20-event case, nonexact returns, or the global fence conjecture.

## Geometric constraints

Batch 4112 gives a commuting physical rotation of order \(7\), through \(D=2\pi/7\). In the strictly increasing normal-mean coordinate, the successor is addition of \(2\pi/5\) and this rotation is addition of \(D\). Since \(D<2\pi/5<2D\), the original normal angles are strictly ordered between the shifts \(D\) and \(2D\) as well. Thus \(u_i=D(1+x_i)\), \(0<x_i<1\), \(\sum_i x_i=2\). Put \(y_0=0,\ y_j=\sum_{i<j}x_i\); the normal angles relative to the base are \(\theta_j=D(j+y_j)\). Because the five actual chord vectors sum to zero, the chord identity \(X_{i+1}-X_i=L A(u_i)(n(\theta_{i+1})-n(\theta_i))\) gives
\[
 F(y)=\sum_{i=0}^4 A(u_i)[n(\theta_{i+1})-n(\theta_i)]=0,\qquad
 A(u)=\tan((\pi-u)/2)/(\pi-u).
\]
This uses geometric closure, not just the rank or conjugacy constraints.

## Folded odd projection bound

By the support projection identity in 4112, the odd alternating sum gives
\[
 2h'(\theta_{\rm base})=
   \sum_{j=0}^4 (-1)^j c_{j+\mathrm{base}}
         [h(\theta_{j+\mathrm{base}+1})-h(\theta_{j+\mathrm{base}})],
 \qquad c_i=\cot(u_i/2).
\]
The support derivative \(h'\) is continuous and \(D\)-periodic by the physical symmetry. Hence the \(h\)-difference on each step can be computed by dropping one full period \(D\) from its integration length. In the scaled support coordinate \((\theta-\theta_0)/D\bmod1\), the remaining intervals are precisely \([y_i,y_{i+1}]\) projected modulo 1. The weights are \(\sigma_i c_i\), where \(\sigma_i=(-1)^{(i-\mathrm{base})\bmod5}\) uses residues \(0,\dots,4\). If the cyclic base is varied, the same intervals can be used: integer shifts of the endpoints from the full turns vanish modulo 1. Almost everywhere exactly two intervals cover each point after folding, because the original intervals partition \([0,2]\) and each length is at most 1. For \(i<j\), their overlap has length
\[
 O_{ij}=\max(0,\min(y_{i+1}+1,y_{j+1})-\max(y_i+1,y_j)).
\]
Any interior coincidence must involve the second unfolded representative exactly 1 ahead of the first. At each overlap of opposite signs, replace \(c_i+c_j\) by \(|c_i-c_j|\); same signs give no change. Thus half the folded \(L^1\) norm in physical units is exactly
\[
 J_{\rm base}=
 D\left[\frac12\sum_i x_i c_i-
          \sum_{i<j:\sigma_i\ne\sigma_j} O_{ij}\min(c_i,c_j)\right].
\]
In particular \(|h'(\theta_{\rm base})|\le J_{\rm base}\|h'\|_\infty\).

## Exact compact certificate

[The companion checker](check.cjs) uses BigInt intervals with common denominator \(2^{65}\), exact dyadic box endpoints, outward-directed arithmetic and sine/cosine evaluations with certified remainder. It covers \((y_1,y_2,y_3,y_4)\) in \([0,1]\times[0,2]^2\times[1,2]\), subject to \(0\le y_{i+1}-y_i\le1\) with \(y_0=0\) and \(y_5=2\). This includes equal and boundary words. The two monotone propagation passes retain every feasible point and make the midpoint feasible. Indeed after the forward pass the lower bounds are nondecreasing and upper bounds increase by at most 1; the backward pass enforces the reciprocal constraints while retaining both properties. Each bisection is along a widest coordinate and its two closed children cover the parent. A box is discarded only if infeasible, if all five norm bounds are below \(99999/100000\), or if one exact closure coordinate cannot vanish.

For the norm test \(g(x)=x\cot(D(1+x)/2)\) is increasing on \([0,1]\): the concavity calculation in 4112 gives \(g''<0\), and positivity of \(g'(1)\) is checked via \(\sin D\cos D-D/2>0\). So \(\sum_i g(x_i)\) is bounded by the sum of its coordinatewise upper endpoint evaluations, or by the Jensen bound \(2\cot(\pi/5)\), whichever is smaller. Each \(O_{ij}\) is bounded below by taking lower bounds of the right endpoints and upper bounds of the left endpoints. Since cotangent decreases, each \(\min(c_i,c_j)\) is bounded below from the upper turn bounds. The checker loops over the five bases, using their smallest cancellation lower bound; this certifies all five upper bounds simultaneously.

For the closure test use central angles \(\bar\theta_j\) at the box midpoint with deviations at most \(\rho_j=D(h_j-l_j)/2\), where \(h_j,l_j\) denote box bounds in \(y_j\) units. The feasible intersection is convex; the segment to its feasible center stays in this intersection. The exact derivative along the normal-angle coordinates for \(j=1,2,3,4\) is
\[
 \partial_j F=A'(u_{j-1})(n_j-n_{j-1})-A'(u_j)(n_{j+1}-n_j)
    +(A(u_{j-1})-A(u_j))T_j.
\]
Here \(A\) decreases and \(A'\) increases. This follows from the positive odd coefficients of the Taylor series of \(\tan z\): \((\tan z)'=1+\tan^2 z\) with \(\tan 0=0\) gives the coefficients recursively, and the series converges for \(|z|<\pi/2\). Thus extrema of both functions occur at the known turn-range endpoints.

Relative to the midpoint value, an \(A'\)-weighted normal difference on adjacent indices \(j-1,j\) has coordinatewise error at most
\[
 (|A'_{\rm mid}|+\Delta A')(\rho_j+\rho_{j-1})
       +\Delta A'|(n_{j,\rm mid}-n_{j-1,\rm mid})_{\rm coord}|,
\]
and similarly on indices \(j,j+1\). The last tangent term has coordinatewise error at most \(\Delta A_{j-1}+\Delta A_j+|A_{j-1,\rm mid}-A_{j,\rm mid}|\rho_j\). These bounds use the unit coordinate Lipschitz constants for sine and cosine and the indicated endpoint bounds for the absolute deviations \(\Delta A,\Delta A'\). Summing the absolute bound on each derivative times \(\rho_j\) bounds possible deviation from the certified midpoint value in that coordinate.

The sine and cosine checker sums 26 terms and adds the first omitted absolute term in both directions (angles are nonnegative and at most \(2\pi<7\), and the tails decrease in absolute value starting at the omitted term). Pi is enclosed by Machin's formula and alternating arctangent series. A passing run visits 22,969 nodes total, with 4,116 norm leaves and 7,369 closure exclusions, maximum depth 26; no unresolved box. The checker does not use floating point trigonometry. JS ordinary numbers are confined to exact integral dyadic grid indices, signs and counts, all within safe integer range. Any nonintegral midpoint reaching interval conversion would throw (and this replay has none).

Therefore \(|h'|\le(99999/100000)\|h'\|_\infty\) everywhere, so \(h'\equiv0\). The support function is constant and the wall a circle, contradicting the noncircular branch. Batch 4112 already rules out all \(k\ge12\) and handles winding two. This proof depends on the corrected commuting rotational symmetry from 4112, not the invalid order-\(5k\) inference from 3966.

Replay with `node check.cjs`. Two independent cold audits reconstructed the support and closure bounds and reproduced the exact certificate, including a separate run instrumented to test feasibility of propagated bounds and midpoints. Background literature for the shortest-fence problem is credited in 4112 and the original notes; this is an internally derived conditional rigidity result with no external review or priority claim.
