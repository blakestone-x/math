# Real gap-ratio exclusions for four symmetric collinear anchors

**Theorem (computer-assisted).** Suppose that a planar set has at least 17 points, at most eight distinct positive distances, and four collinear points with consecutive gaps proportional to \(1:t:1\). Its ratio \(t>0\) must satisfy
\[
\boxed{\quad \frac{1}{43}<t<14.\quad}
\]
Both ruled-out tails include their finite endpoints. The result applies to arbitrary real ratios and is not a finite-ratio search. The theorem does not settle the displayed middle interval.

If the anchor line already contains at least five points, the [five-collinear classification](https://github.com/blakestone-x/math/blob/d62e84dc1ce5da0a9e2be4696a512b706ee52b88/Erdos-132-grid/five-collinear-classification.md) implies that it contains exactly five equally spaced points. The only symmetric four-point subsets of those five have ratios \(t=1\) or \(2\), both in the displayed open interval. It therefore suffices to consider exactly four points on the anchor line, and to rule out at least 13 points off it.

## 1. Symbolic affine reduction

Normalize the anchors to \(0,1,1+t,2+t\). The four squared distances used on the anchor line are \(1,t^2,(1+t)^2,(2+t)^2\); they are distinct on both proposed tails. Pad the squared-distance palette to eight increasing positive entries if fewer are used. The four known entries have 70 possible placements in that list; the other entries are real variables.

For an off-line point let \(r_0,r_1,r_2,r_3\) be the squared distances to the anchors. They obey
\[
 r_0+r_3-r_1-r_2=2(1+t),\qquad
 t(r_0-r_3)=(t+2)(r_1-r_2).
\]
Conversely these equations recover the profile \(x=(r_0-r_1+1)/2,\ h=r_0-x^2\). If \(h>0\) the profile gives \((x,\pm\sqrt h)\). The equations are linear in the palette coordinates, with coefficients in \(\mathbb Q(t)\).

For \(x\ge (2+t)/2\), the ranks of the four radii are the following six, with ties given equal ranks:
\[
(1,0,0,1),\ (3,1,0,2),\ (2,1,0,1),\
(3,2,0,1),\ (2,1,0,0),\ (3,2,1,0).
\]
Indeed the only thresholds in this half-line are its left endpoint, \((3+t)/2\), and \((3+2t)/2\); the ranks can be read at each threshold and between consecutive thresholds. Reflecting across the midpoint of the anchor segment reverses the tuple. Thus a representative with four distinct or partially tied radii contributes at most four signed vertices under the two reflections, or at most two if \(r_0=r_3\). For each rank tuple the verifier substitutes every increasing choice of palette indices.

Each profile defines an affine flat in four variables. The verifier searches intersections with exact polynomial rows, reduced over \(\mathbb Q(t)\), and tests strict palette ordering by Fourier–Motzkin elimination. At any intersection an eligible tuple either holds identically or cuts out a proper child flat. For an actual 13-point choice follow a proper child whenever some necessary profile is inactive. Rank increases at most four times. A branch is pruned only when all compatible profiles together have weight less than 13, so some visited flat has active weight at least 13.

## 2. Distance obstruction on critical flats

For a critical flat, call a profile stationary when both \(x\) and \(r_0\) are constant in the remaining palette variables; these constants are rational functions of \(t\). Keep every stationary signed vertex with \(h>0\), and grant every moving profile its full weight. The target number of stationary vertices is 13 minus this granted weight.

For stationary vertices \(p,q\) of signs \(e,f\), write \(A=(x_p-x_q)^2+h_p+h_q\), \(B=4h_ph_q\). A stationary edge can use a constant palette color \(c\) only when \((A-c)^2=B\) and \(\operatorname{sgn}(A-c)=ef\); when \(B=0\) just the equality suffices. Each remaining edge requires a nonconstant palette color. The verifier enumerates stationary subsets, permitting at most as many distinct additional squared lengths as there are nonconstant palette entries. Stationary distances to the anchors are already guaranteed by the active radius tuples. Allowing all moving vertices and placing no restrictions on their incident edges only overcounts.

Squared lengths are handled as \(A\), or \(A\pm\sqrt B\), with canonical rational functions for \(A,B\). The verifier extracts exact polynomial square roots when possible. Distinct nonsquare expressions cannot agree identically unless the rational parts and signed radical parts agree: if the rational parts differ, one can isolate and square to express a supposedly irrational square root rationally. To avoid missing accidental equalities at individual real \(t\), it also guards the numerator of the appropriate necessary equality: a rational difference, \((A-C)^2-B\) for a single radical, or \(\big((A-C)^2-B-D\big)^2-4BD\) for two radicals. If the last expression vanishes identically, either the two radicands are equal and the rational parts agree, or both radicals would be rational. In the equal-radicand case positive radicands preserve the distinction between opposite signs. This justifies the edge and palette pruning uniformly on the guarded intervals.

## 3. Certifying continuum scope rather than sampling

Use the ordering on \(\mathbb Q(t)\) at \(t\to0^+\) for the small tail and at \(t\to+\infty\) for the large tail. Signs come from the first or last nonzero coefficient, respectively. The verifier records every nonzero polynomial needed to preserve a rank, a canceled divisor, an inequality sign or a forbidden distance equality. Identically zero polynomial relations persist for all real \(t\) at which the guarded denominators and pivots do not vanish. Specializing outside zeros of the recorded polynomials preserves all pruning decisions; symbolic moving profiles becoming stationary can only reduce the upper bound used before pruning.

For any nonzero recorded polynomial \(P\), use \(P(u)\) in the large case and \(u^{\deg P}P(1/u)\) in the small case, removing any leading zero coefficients after reversal. Multiply by a sign so that the leading coefficient is positive. The verifier finds an integer \(T\) such that every resulting polynomial either has all nonnegative coefficients or has all nonnegative coefficients and strictly positive constant after the exact shift \(u=T+v\). In either case it cannot vanish for \(u\ge T>0\). For the second case this follows by evaluating a polynomial with nonnegative coefficients and positive constant at \(v\ge0\). Thus all symbolic decisions hold throughout the claimed closed tails.

| Real range excluded | Visited flats | Critical flats | Positive-dimensional critical flats | Guard polynomials | Stationary-test survivors |
|---|---:|---:|---:|---:|---:|
| \(0<t\le1/43\) | 12,036 | 125 | 49 | 8,177 | 0 |
| \(t\ge14\) | 14,833 | 145 | 50 | 10,832 | 0 |

The guard polynomials have degree at most 8. The lack of survivors excludes all 13-point off-line choices throughout each real tail.

**Replay:** [verify_symmetric_four_real_tails.js](verify_symmetric_four_real_tails.js) runs on Node.js 18 or newer, without dependencies or floating-point arithmetic in the proof. It checks the counts, the interval certificates, and absence of survivors. A real-algebraic decomposition of the middle interval is future work. The previous [small-ratio certificate](https://github.com/blakestone-x/math/blob/a51be32f81f76705ea09768b00d0631257b7f600/Erdos-132-grid/symmetric-four-small-gaps.md) covers only its explicitly listed discrete ratios.
