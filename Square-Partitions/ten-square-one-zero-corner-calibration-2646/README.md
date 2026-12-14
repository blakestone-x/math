# Exactly one zero interface is excluded in the signed ten-square Cox class (2646)

## Scope and exact statement

Use the unit-square closed signed stationary Cox geometry and the labeled counterclockwise \(I,J,H,K\) walks of [2587](https://github.com/blakestone-x/math/blob/717ae36667fb34ce0a8b3968aa1d138ce9aee23a/Square-Partitions/ten-square-seven-zero-three-turn-2587/README.md) and [2606](https://github.com/blakestone-x/math/blob/918734e6fd54049270f73a8079699caf9a64ec7f/Square-Partitions/ten-square-six-zero-four-turn-2606/README.md). There are ten prescribed signed Green areas \(1/10\). The constant-curvature or straight interfaces have real signed turns given by pressure differences times length, with the signed face defects \(0,0,\pi/3,-\pi/6\) by type. Wall-normal tangent phases and virtual \(120^\circ\) triple phases are retained even at collapsed named edges. Tips on each wall are weakly ordered, giving one total counterclockwise wall traversal, and arcs lie inside the closed square. The signed walks need not be embedded after contraction. These are geometric hypotheses; the turn defects are not inferred for arbitrary self-crossing curves. Let \(L\) count each interior edge length once and no wall length.

**Theorem.** There is no such signed configuration with \(L\le106/25\) and exactly one zero-length interface. Combining this with the public [2642 result](https://github.com/blakestone-x/math/blob/5e158d1c170bba23f64fbc7f1bf3c1f56142d288/Square-Partitions/ten-square-two-zero-pure-wulff-2642/README.md) and its pinned exclusions for three or more zeros gives **all nineteen lengths positive** in this same named signed class at this budget. This is not a lower bound on all partitions, an optimizing topology claim, a claim of embeddedness of arbitrary signed data, or a uniqueness result.

## Complete one-zero support and five orientations without a new corner calibration

Use the public ordering \(AA\), quadrant groups \((AB,BD,BS,DT)\) in order \((++),(+-),(-+),(--)\), then top and bottom \(DD\). A set bit denotes a zero interface. Starting with all 19 single-bit masks, the public signed support predicates leave all 19, in six exact axis-reflection orbits with representatives
\[
                    1,\ 2,\ 4,\ 8,\ 16,\ 131072.
\]
The checker verifies their exact coverage and the reflected membership. It uses the signed cut length floors of [2618](https://github.com/blakestone-x/math/blob/4e5b3d06b3a59c1a618f1ec679f68ad82733eb84/Square-Partitions/ten-square-five-zero-component-cuts-2618/README.md), which themselves use the [one-wall-traversal signed cut theorem](https://github.com/blakestone-x/math/blob/265818666028b388ebe713c6e9c32ae335ab0211/Square-Partitions/ten-square-signed-wall-chain-cut-2599/README.md). A normalized integer cut weight certificate excludes 131072. The rational bodies in \(\texttt{hulls.json}\) exclude representatives \(1,2,8,16\) by the exact signed anisotropic perimeter inequality of public [2634 §§2–3](https://github.com/blakestone-x/math/blob/b93a6f29c9be4ef1848d31d450d5a4bf98768cc9/Square-Partitions/ten-square-three-zero-asymmetric-wulff-2634/README.md). Each live interface body difference is contained in the closed unit disk, checked with all hull vertex pairs, and each wall cost is bounded by the maximum support among its incident labels. A single exact inequality beyond the cap follows per mask. These five orientations use no new corner analysis.

For completeness, that signed perimeter inequality decomposes circular and straight closed walks into directed simple cycles after finite subdivision at intersections and coincident arc endpoints, retaining multiplicities. Brunn–Minkowski (with reflection of the body for a negative traversal and translation harmless on closed walks) gives \(2\sqrt{|C|\times|\text{cycle area}|}\) on each. Their costs and signed areas add, and the sum of square roots of absolute areas is at least the square root of absolute signed total area. Reentrant corners, repeated arcs and collapsed segments are covered. This yields \(2\sqrt{|C_f|/10}\) for each abstract face walk here.

## The exceptional upper-right \(BD\)-zero corner

Representative \(4\) has \(B_{++}D_{++}=0\), and its other eighteen lengths are positive. Write \(q\) for the signed turn in radians along \(B_{++}\!\to S_{++}\), and \(w\) along \(D_{++}\!\to T_{++}\), both directed from the common physical vertex toward the wall. The \(K_{++}\) face uses the former with positive orientation and the latter with negative orientation, hence \(w=q+\pi/6\). Arrivals are outward east and north, so the chord bearings are \(-q/2\) and \(\pi/2-w/2\). The public pressure-threshold turn bound gives \(|q|,|w|\le2\pi/3\); combining both inequalities gives precisely \(Q=6q/\pi\in[-4,3]\) as the initial closed range. No uniqueness of a pressure maximizer or nonzero turn is assumed. Axis reflection takes every other \(BD\)-zero representative to this orientation.

Both chord lengths are positive: their arc lengths are positive and their \(\operatorname{sinc}(\tau/2)\) factors are strictly positive throughout the turn range. Normalize their sum to one; let \(r\in(0,1)\) be the right chord proportion and \(s=1-r\). This is a unique positive normalization. Put \(\phi=q/2\), \(\psi=w/2\). The chord vectors have normalized coordinates \((m,-u)\) and \((v,n)\), where
\[
 m=r\cos\phi,\quad u=r\sin\phi,\quad v=s\sin\psi,\quad n=s\cos\psi.
\]
The corner spans along the right and top walls are \(g=n+u\), \(h=m-v\); weak wall order ensures \(m,n,g,h\ge0\). With the corner at the origin the common source is \((-m,-n)\), the right tip \((0,-g)\), and the top tip \((-h,0)\). Thus the signed shoelace area is \((mg+nh)/2=mn+(mu-nv)/2\). Adding the two signed circular-segment terms gives
\[
 a=mn+(mu-nv)/2+r^2B(q)-s^2B(w),\qquad
 B(x)=\frac{x-\sin x}{4(1-\cos x)},\quad B(0)=0.
\]
No inference about the simplicity of this walk is used. The normalized lengths are \(b_R=r/\operatorname{sinc}\phi\), \(b_T=s/\operatorname{sinc}\psi\). Since the actual signed area is exactly \(1/10\), \(a>0\), and the actual two lengths and two wall spans are \((b_R,b_T,g,h)/\sqrt{10a}\). Interval coverage includes the limiting endpoints \(r=0,1\) conservatively; no real configuration is lost at a zero turn or coalesced wall tip.

Two exact weighted certificates from the 2618 component-cut rows force each actual corner leg below \(693/1000\): their cuts omit the selected edge and their total load on every other edge is at most one, so the lower bound on the other lengths is subtracted from \(106/25\). The public [2625 pressure theorem](https://github.com/blakestone-x/math/blob/4ed436b739ffb76fb85f46d9f41f1d2d5fa5a913/Square-Partitions/ten-square-component-cut-pressure-2625/README.md), applied to the two signed left/right label pairs, gives the outward implications
\[
 -13.843\,\ell_R\le Q\le10.836\,\ell_R,\qquad
 -3.174\,\ell_T\le Q+1\le18.514\,\ell_T.
\]
For the right leg the left/right labels are \(K,J\); for the top leg they are \(H,K\). The stated bounds are for pressures scaled by \(6/\pi\). Thus the comparisons are in normalized turn units \(Q\), not radians. They are valid at ties; the code never divides by a turn.

## Coupling the corner profile to a signed Wulff certificate

For one \(Q\)-interval choose ten rational convex bodies, one per label. For every live edge other than the two corner legs, check all differences of incident body vertices are in the closed unit disk. This bounds the summed support cost of its two oppositely oriented face occurrences by the actual arc length. On the two corner legs let \(\eta_R,\eta_T\) be the outward rounded maximum Euclidean norms of the corresponding body differences; the two costs are at most \(\eta_R\ell_R,\eta_T\ell_T\). The collapsed \(BD\) contributes zero. No restriction on the directions of live curves or on their intersections is required in this calibration.

Let \(M_R,M_T\) be the respective right/top-wall maxima over their non-\(K_{++}\) labels, and \(h_R,h_T\) the \(K_{++}\) supports for those same exterior normals. The right wall has exactly \(K_{++}\)-length \(G\) and remaining length \(1-G\), so its signed support cost is at most \(M_R+(h_R-M_R)G\); on the top wall it is at most \(M_T+(h_T-M_T)H\). The complementary \(M\)'s for left/bottom use all their incident labels. Signs of supports and of these differences are retained. Here \(G=g/\sqrt{10a}\) and \(H=h/\sqrt{10a}\).

For the chosen interval let \(U\) be an upper bound on the combined excess
\[
  (\eta_R-1)\ell_R+(\eta_T-1)\ell_T+(h_R-M_R)G+(h_T-M_T)H.
\]
If \(U\) satisfies this for every feasible corner profile, summing the ten face inequalities gives the certified length comparison
\[
 L\ \ge\ \sum_f 2\sqrt{|C_f|/10}-\sum_{\text{walls}}M-U.
\]
The coupled inequality does not require separate uniform extrema of the four profile quantities. The proof permits \(U<0\). All coefficients except \(\pi\)-dependent geometric profile functions are rational and computed by the checker from candidate vertices on the \(10^9\) grid. Vertex differences are checked by exact squares; norms on the two exceptional edges round upward and the ten isoperimetric area contributions round downward by integer square root.

## Exact interval cover and diagnostics

The exact corner verifier starts from the full signed normalized domain. It excludes \(Q\in[-4,-11/4]\) using only the area/ceiling/pressure feasibility tests, and the profiles in the two JSON leaves cover \([-3,3]\) with consecutive closed intervals. This is exhaustive, including the endpoints \(Q=-4,3\), \(Q=0\), and every branch seam. Each profile box uses \(Q\) normalized as above and \(r\in[0,1]\). It rejects a box only for a directed proof of impossible signed area, sign of a required wall projection, arc ceiling, or side of a pressure inequality. For the latter, only when a turn has a strict sign does it square a sign-correct cap test. All feasible boxes instead pass the directed lower test for \(U\sqrt{10a}\) minus the normalized joint excess. Zero-turn area expressions use their analytic values; only sinc factors bounded away from zero are divided into. The directed trigonometric kernel is the rational interval kernel of 2606. To reduce enclosure loss, normalized signed area is written as the quadratic in \(r\)
\[
 \bigl(B(q)+\tfrac12\cos\phi\sin\phi\bigr)r^2
 +\cos\phi\cos\psi\,r(1-r)
 +\bigl(-B(w)-\tfrac12\cos\psi\sin\psi\bigr)(1-r)^2
\]
and bounded by its three Bernstein ordinates on the current \(r\) interval. The normalized joint excess is affine in \(r\) for fixed \(Q\); the checker bounds it in that form. Every accepted interval has a strictly positive directed margin. Numerical fitting only suggested body data, not accepted intervals or proof conclusions.

The static and pure-hull lane minima are respectively \(437049477995088919/99999990000000000\) (mask \(131072\)) and \(849433037/200000000\) (mask \(2\)); their respective margins are \(13049520395088919/99999990000000000\) and \(1433037/200000000\). The six coupled corner floors, in \(Q\)-interval order, are
\[
 4.294670718,\quad 4.242955593,\quad 4.244379948,\quad
 4.244939583,\quad 4.246549841,\quad 4.329076552.
\]
The overall weakest certified floor is exactly \(4242955593/10^9\), with strict margin \(2955593/10^9\) over \(106/25\). The 41 leaves in the outer absent interval are all infeasible. The core interval \([0,1]\) alone has 1,599 accepted boxes and two infeasible ones, at maximum depth 18.

As a guard, the exact public [2544 positive reference](https://github.com/blakestone-x/math/blob/f6fe5f51a93f36440f939bb8e3c7853792a5ead6/Square-Partitions/ten-square-stationary-circular-competitor-2544/README.md) has interior length \(<4.24\), \(BD\) length \(>.1195\), and its directed right/top turn difference in normalized units is \(<.86\), not 1. These exact checks use the public center and radius \(10^{-31}\). Its \(B,D\) are distinct and the signed three-interface \(K\) defect equation retains the \(BD\) term. The zero-corner profile must not apply to this reference. A rounded all-positive necessary-cut length control is checked separately and does not claim another feasible geometry.

Run \(\texttt{sha256sum -c SHA256SUMS}\), then \(\texttt{python3 -IB verify.py}\) with all listed leaves present and compare stdout to \(\texttt{replay.txt}\). No optimizer or nonstandard package runs during replay. The result is restricted to the stated signed stationary Cox incidence; no external peer-review or priority claim.
