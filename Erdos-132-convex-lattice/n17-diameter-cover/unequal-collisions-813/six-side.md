# The six-label side-collision curve cannot extend to 17 points

Use the notation of [the seven-label compactness and exclusion](../seven-label-812/proof.md). In the fifteen-hull, ten-diameter-edge, one-tree isolated-path case, suppose that the chain realizes precisely **six** distinct nondiametral lengths and, after reversal to \(u>v\), its larger two-step side length \(a\) equals the smaller four-step side length \(\lambda b\). This entire stratum is impossible. Intersections where *fewer* than six chain lengths remain are not claimed here.

As before \(a=2\sin(u/2), b=2\sin(v/2), \lambda=2\cos((u+v)/2)\), and the three- and five-step lengths are \(t,f\). On writing \(x=\tan(u/2),y=\tan(v/2)\), the collision \(a=\lambda b\) is equivalent to \(\sin(u/2+v)=2\sin(u/2)\). Hence
\[
                         x={2y\over1+3y^2}.
\]
The six olds (normalized second distance 1) are \(1,a,b,t,\lambda a,f\). At most one additional nondiametral value is possible. In a counterexample there are in fact exactly eight distinct distances by [the maximum 16-point seven-distance theorem](https://hexagonmath.org/pdf/2610.00534v3), so we can include one extra nondiametral squared length \(U\) in the ranked gap tests.

The endpoint bounds do not use the previous seven-distinct angular facet. We have \(\lambda>1,\ t\ge b\) since \(b<1\) and \(t\) is the third-largest globally. If \(y\ge1/2\), then \(b^2=4y^2/(1+y^2)\ge4/5\), contradicting \(t^2=1-\lambda ab<1-b^2\). If \(y\le1/1024\), then \(x\le2y,\ b\le2y,\ a\le4y,\ \lambda a\le8y,\ ab\le8y^2\). The identities of the compactness note give \(f^2\ge1-48y^2>1/4\) and \(t>1/2\). Thus \(L_5>1/2\) (at most four nondiametral labels including the extra can be below \(1/2\)), while \(L_3\le8y\). The multiscale inequalities \(L_5\le9 L_4,\ L_4\le7 L_3\) give \(L_5\le504/1024<1/2\), impossible. The computation covers \(1/1024\le y\le1/2\).

There must be seven different safe outsiders, each seeing only the six old squared lengths or \(U\) at the six chain sites. Let \(m\) be the minimum old squared length divided by nine. Even if the new length is the smallest, \(L_2\le3L_1\) implies every squared distance is at least \(m\). The total admissible range for \(U\) is contained in \([m,1]\); for any interval of tentative values apply the sorted multiscale tests to the six old intervals plus that seventh interval. Only necessarily violated inequalities can discard a candidate.

**Candidate sites on a parameter interval.** Use exactly the six anchored Cartesian vertices of the seven-label proof: \(P_0=1,\ P_1=0,\ P_2=z=e^{iu}\), and the three further steps are \(-zw,z^2w,-z^2w^2\), \(w=e^{iv}\). If at most two anchor slots of a safe point use \(U\), some old-only triple is contained in the list
\[
012,\ 013,\ 045,\ 145,\ 234,\ 235.
\]
Indeed for every possible pair of omitted indices there is a listed triple disjoint from that pair (the checker tests all 15). For each such triple \(i,j,k\) and each of the \(6^3\) assignments \(A,B,C\) from the old palette, solve the linear equations \(2(P_j-P_i)\cdot X=A-B+|P_j|^2-|P_i|^2\) and its \(k,C\) analogue by Cramer's rule. If an interval determinant can contain zero the interval is simply subdivided. Intersect each resulting Cartesian coordinate with \([-1,1]\): an actual safe site is within unit distance of the origin \(P_1\).

If at least three of the slots use \(U\), take the circumcenter of each possible triple. For mixed-parity triples the same two linear equations with zero squared-length differences apply. For an all-even or all-odd triple the center of the two-step rotation is explicit:
\[
 O={z(1-w)\over1-zw}={y\over x+y}+i{xy\over x+y}.
\]
Both parity triples are orbits of this rotation, hence this is their circumcenter. The equality of the chosen three distances to \(U\) is also enforced. In particular every site using at most two old slots has at least four slots using the extra length and is captured here. We do not assume that its fourth equal distance occurs at a prescribed index.

For each candidate box enclose its six anchor squared distances, clipping each to \([m,1]\). Require every prescribed old distance to meet the specified label interval. Intersect the tentative interval for \(U\) with each distance that cannot match an old label and with each distance prescribed equal in a circumcenter case; then recheck the sorted scale gaps. A true site on the interval must survive these relaxed tests. Separately generated descriptions of the same site are not deduplicated.

A compatible pair of descriptions must have overlapping \(U\)-intervals. Its mutual squared-distance enclosure must reach \(m\), and must either meet an old label or meet both allowable \(U\)-intervals simultaneously, or may exceed 1. This last relaxation does not demand a numerical upper bound on the diameter. Seven distinct true sites give a clique on seven descriptions: each description identifies at most one site at fixed angles (old triple or circumcenter), and the pair criteria include every true adjacency. Overlaps between boxes, wider \(U\)-intervals, and separately feasible but mutually impossible angle choices can only enlarge this graph. More than 160 surviving descriptions is treated as undecided and triggers subdivision.

**Certified arithmetic.** All interval endpoints are signed integers in units of \(2^{-30}\). Additions and signs are exact with safe-integer guards. For product or quotient endpoints, binary64 multiplication or division is a single correctly rounded normal operation on the exact scaled integers, followed by an exact power-of-two rescaling. Each such endpoint quotient is guarded to have absolute rounded value below \(2^{42}\), where the roundoff is less than one integer unit. The lower bound subtracts a full unit after floor, and the upper bound adds a full unit after ceiling. Zero is a safe lower bound for a nonnegative square crossing zero. This deliberately outward padding also covers exact integer boundaries. There are no transcendental evaluations. The only square root implicit in the proof is in interpreting ranked squared lengths; the checker uses only their squared, integer-coefficient comparisons.

The finite interval recursion never prunes an ambiguous clique or determinant. It checks all 16 initial intervals of width \(1/32\) up to \(1/2\); the deepest still-undecided intervals have subdivision level 17. None reaches the allowed undecided limit at level 19. The run aborts on unexpected totals or any unresolved interval. This eliminates this one six-label collision curve only.

[Exact curve checker](verify_six_side_curve.cjs) · [Replay](curve-replay.txt).
