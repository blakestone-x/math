# The exact-six larger-four-step / third-distance coincidence

In the 15-hull one-ten-edge-tree isolated-path case for Erdős #132, reverse the chain if needed so \(u>v\). Let \(A=\lambda a\) be the larger four-step length, \(B=\lambda b\) the smaller, \(a=2\sin(u/2)>b=2\sin(v/2)\), and \(\lambda=2\cos(p/2)\) with \(p=u+v\). The endpoint chord \(C\) is fourth-largest, the three-step length \(t\) third, and \(d=1\) second. **If the chain has precisely six distinct lengths, \(A=t\) is impossible.** This test does not label intersections where the palette drops to five as solved.

## One-parameter cover

Use the concentric parity-triple radius formulas of the [angular-cap note](../seven-label-812/angle-facet.md). Let \(q=b/a\). After dividing all squared lengths by the squared radius of the larger parity triple, the short two-step square becomes \(4-\lambda^2\) and the larger four-step square becomes \(P=\lambda^2(4-\lambda^2)=4\sin^2p\). Since \(A=t\),
\[
 q^2+(\lambda^3-3\lambda)q+1-P=0.
\]
The upper angular facet for this branch is \(p<2\pi/7\): at or above that angle the larger four-step must be \(d\). Thus \(\lambda^3-3\lambda=2\cos(3p/2)>0\), and the positive \(q\) implies \(P>1\), or \(p>\pi/6\). Consequently
\[
 57/32 < 2\cos(\pi/7)<\lambda<2\cos(\pi/12)<62/32.
\]
The outer rational comparisons follow e.g. from \(\cos z\ge1-z^2/2,\ \pi<22/7\) at the left and \((2\cos(\pi/12))^2=2+\sqrt3\) at the right. For any cell of \(\lambda\), take the positive quadratic-root enclosure for \(q\), obtained by outward integer square roots of the discriminant. The half-angle variables used in the anchor checker are
\[
 x=\tan(u/2)=\frac{\sqrt{4-\lambda^2}}{2q+\lambda},
 \qquad y=\tan(v/2)=\frac{q\sqrt{4-\lambda^2}}{2+q\lambda}.
\]
Indeed \(q=\sin(v/2)/\sin(u/2)=\sin(p/2)\cot(u/2)-\cos(p/2)\).

The six known nondiameter lengths are \(1,a,b,t,B,C\), and at most one additional such length is allowed. Use the ranked-gap bounds from the seven-label compactness argument, with \(L_1<\dots<L_7\) the nondiameter lengths. There are at most three lengths below \(\min(a,C)\): \(b,B\), and the extra length. Therefore \(\min(a,C)\le L_4\le 7L_3\le35L_2\le35B\). This strict-rejection screen is applied to the interval enclosures. In particular we may take \(q\ge1/256\): if smaller, the cosine formulas give \(C\ge(1-q)/(1+q)>0.99\) in the \(d=1\) normalization, \(a=t/\lambda>C/2\), whereas \(35B=35qt<35/256\). This gap proof remains valid on intervals whose formal old labels happen to overlap; the rejection is claimed only when the actual six known lengths are distinct.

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

**Certified arithmetic.** All interval endpoints are signed integers in units of \(2^{-30}\). Additions and signs are exact with safe-integer guards. For product or quotient endpoints, binary64 multiplication or division is a single correctly rounded normal operation on the exact scaled integers, followed by an exact power-of-two rescaling. Each such endpoint quotient is guarded to have absolute rounded value below \(2^{42}\), where the roundoff is less than one integer unit. The lower bound subtracts a full unit after floor, and the upper bound adds a full unit after ceiling. Zero is a safe lower bound for a nonnegative square crossing zero. This deliberately outward padding also covers exact integer boundaries. There are no transcendental evaluations. For the two parameter square roots, the code computes integer floor square roots by BigInt Newton iteration and adds one unit to the upper end. It clips a partially negative radicand at zero on the lower end, and rejects an entirely negative discriminant.



The five initial cells of width \(1/32\) span \([57/32,62/32]\). Adaptive subdivision visited 22,349 intervals and left zero unresolved. This is an exact-six exclusion only.

[Checker](verify_R_equals_t.cjs) · [Replay](R-equals-t.out).
