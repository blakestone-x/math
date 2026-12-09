# Nine cocircular points: the aperiodic case

**Proposition.** Let B consist of nine points on a circle in a planar set with at most eight distinct distances. Let \(A\subset\mathbb R/\mathbb Z\) be their normalized angle set. If the stabilizer of \(A-A\) is trivial, the center is the only possible point off the original circle.

Together with the [regular-polygon exclusion](../nine-circle-regular/README.md), the [periodic-coset exclusion](../nine-circle-periodic/README.md), and the [ten-point exclusion](https://github.com/blakestone-x/math/tree/b2ce69e96c9fe169b58814c0dff11a13d6f0faaa/Erdos-132-convex-lattice/n17-diameter-cover), this proves that **a 17-point counterexample to Erdős–Pach #132 has at most eight points on any circle.** It does not decide the full 17-point case. Our aperiodic proposition is an independent one-point obstruction; it does not need the earlier circle exclusions.

## 1. Critical-pair structure from Kemperman's theorem

A squared chord determines the angle difference up to sign. Thus \(|A-A|\le17\), and aperiodicity and Kneser's theorem give equality
\[
              |A-A|=2|A|-1=17.
\]
Use [Kemperman's theorem as formulated by Lev, Theorem C](https://arxiv.org/pdf/math/0508179#page=6), for the pair \((A,-A)\) in \(\mathbb R/\mathbb Z\). The small-sumset bound and Kemperman's condition both hold, the latter because the difference set is aperiodic.

The theorem gives a nonzero subgroup K and nonempty \(A_0\subseteq A,\ B_0\subseteq-A\), each lying in one K-coset, with an elementary residual pair \((A_0,B_0)\). The complements are unions of full K-cosets, and the projected sum of the two residual cosets is uniquely represented by two occupied cosets. If K is infinite, the finite complements must be empty. If K is finite, the coset containing \(A_0\) is not full in A: if it were, the complement condition and nonempty \(A_0\) would force \(A_0\) to equal the whole coset, so A and \(A-A\) would be K-periodic. Thus it is the unique nonempty incomplete K-coset of A; the one for \(-A\) is its negative and contains \(B_0\). The distinguished projected sum is therefore zero. For the occupied coset set \(\bar A\), zero has exactly \(|\bar A|\) representations in \(\bar A+(-\bar A)\). Uniqueness gives \(|\bar A|=1\), so the complements are again empty. In either case the elementary residual pair is \((A,-A)\) itself.

Of the elementary types:
- Type I would have a singleton summand, impossible.
- Type III has an entire subgroup coset as sumset, impossible for an aperiodic set of size 17.
- Type II gives a nine-term angular arithmetic progression with step of order at least 17. Order 17 would make \(A-A\) the whole order-17 subgroup, again periodic. The order is therefore at least 18 or infinite.
- Type IV puts A in a coset of a subgroup H of order \(|A|+|-A|=18\), and gives \(A-A=g+(H\setminus\{0\})\). Since \(0\in A-A\), \(g\in H\). The unique missing \(g\in H\) is nonzero and, by symmetry of \(A-A\), equals \(-g\). Therefore it is the antipodal element of the order-18 subgroup. In this case B consists of one vertex from each of the nine antipodal pairs of a regular eighteen-gon.

The definitions, including the stated sumsets of types III and IV, are on [the preceding page of the same source](https://arxiv.org/pdf/math/0508179#page=6). We now treat the two possibilities separately.

## 2. Antipodal transversal in a regular eighteen-gon

All eight nonantipodal polygon chord lengths occur, by the exact difference set in Type IV. Thus every distance from a new off-circle point to the nine anchors must be one of those old lengths. If the point is not the center, two of the nine incidences have the same length (there are only eight lengths), so it is on the perpendicular bisector of two polygon vertices and hence on a polygon reflection axis. Up to rotation the axis has angle \(a\pi/18\), \(a=0,1\). For signed radius t and projections \(s_i=2\cos((2i-a)\pi/18)\), the squared-distance levels are \(1+t^2-ts_i\).

Each level hits at most two anchors and thus at least two distinct old levels are present. Prescribe distinct \(u,v\) on distinct projections \(s_i,s_j\), and put \(\alpha=v-u,\ \beta=s_i-s_j\ne0\). Then \(t=\alpha/\beta\), and at any projection s an old squared length w is present exactly when
\[
       \beta^2w=\beta^2+\alpha^2-\alpha\beta s.
\]
The verifier checks this identity using exact arithmetic modulo \(\Phi_{36}\) with \(Z=\exp(i\pi/18)\). There are respectively 10 and 9 projection levels on the two axes and therefore 2,520 and 2,016 ordered old-value assignments to increasing projection pairs. Discard \(t=\pm1\) since the point is off the circle. No remaining candidate has nine old incidences even on the full eighteen-gon, before imposing the antipodal-transversal requirement. Thus this case cannot have a noncentral off-circle extension.

## 3. Angular arithmetic progression

Rotate and reflect so the nine angles are \(r\theta\) for \(r=-4,\ldots,4\), with \(0<\theta<\pi\). The step has order at least 18 or infinite. The eight old squared chord lengths are \(2-2\cos(j\theta)\), \(1\le j\le8\), and exhaust the possible lengths. A noncentral off-circle point again lies on a bisector of two anchors. The sum of two distinct indices is an integer from \(-7\) through 7, so by reflection the relevant axes have angles \(a\theta/2\) for \(a=0,\ldots,7\).

Put \(X=2\cos(\theta/2)\) and let \(F_j\in\mathbb Z[X]\) be defined by \(F_0=2,\ F_1=X,\ F_{j+1}=XF_j-F_{j-1}\). At the chosen phase, \(F_j(X)=2\cos(j\theta/2)\). The projection levels of the nine anchors are
\[
             s_r=F_{|2r-a|}(X).
\]
They are identical only when the absolute-value indices coincide. In fact, equality of cosines requires that the difference or sum of the angles be a multiple of \(2\pi\), and for unequal absolute-value indices this would give \(k\theta=0\bmod 2\pi\) with \(0<|k|\le15\), violating the order bound. There are respectively \(5,5,6,6,7,7,8,8\) levels on the eight axes. The old squared lengths are \(2-F_{2j}(X)\) for \(1\le j\le8\). Every level from a permissible point is old; since t is nonzero and the projections are distinct, these assignments are injective.

For the first two assignments \(s_i\mapsto u,\ s_j\mapsto v\), put \(\alpha=v-u,\beta=s_i-s_j\). They give the signed radius \(t=\alpha/\beta\), with nonzero denominator. The first assignment needs the polynomial equality
\[
     \beta^2(1-u)+\alpha^2-\alpha\beta s_i=0 .
\]
Each further assignment \(s_k\mapsto w\) needs
\[
     \alpha(s_i-s_k)-\beta(w-u)=0.
\]
The second assignment itself follows from the first and the formula for t. The verifier enumerates injective assignments, maintaining the polynomial gcd of these equations over \(\mathbb Q[X]\) using integer fraction-free operations. A constant gcd excludes a branch. It drops all factors common with \(F_{2d}(X)-2\) for \(1\le d\le17\): at a genuine phase such a root would give \(d\theta=0\bmod2\pi\), an excluded step order. Finally, if the resulting gcd divides \(\alpha^2-\beta^2\), every possible phase of that branch forces \(t=\pm1\). An identically zero numerator for \(t^2-1\) also rules that branch out. None of these exclusions needs an approximate phase or finite-prime test.

For an excluded prefix, the checker credits all of its injective completions; the table counts complete labeled assignments. All 215,040 assignments are accounted for.

| Axis index | Projection levels | Complete assignments | Constant gcd | Forbidden phase only | Forces on-circle | Unresolved |
|---:|---:|---:|---:|---:|---:|---:|
| 0 | 5 | 6,720 | 5,740 | 600 | 380 | 0 |
| 1 | 5 | 6,720 | 6,220 | 360 | 140 | 0 |
| 2 | 6 | 20,160 | 17,580 | 1,080 | 1,500 | 0 |
| 3 | 6 | 20,160 | 19,260 | 720 | 180 | 0 |
| 4 | 7 | 40,320 | 36,600 | 720 | 3,000 | 0 |
| 5 | 7 | 40,320 | 39,120 | 720 | 480 | 0 |
| 6 | 8 | 40,320 | 36,360 | 720 | 3,240 | 0 |
| 7 | 8 | 40,320 | 39,720 | 0 | 600 | 0 |

This eliminates every noncentral off-circle point in the other elementary case as well.

## Replay and consequence

The two companion Node.js 16+ scripts are erdos132-n17-nine-cocircular-antipodal.js and erdos132-n17-nine-cocircular-angular-ap.js. They use no external packages. Their corresponding replay text files hold the exact counts. The aperiodic proof closes the \(h=1\) Kneser case. In the 17-point problem the planar diameter bound and pair counting give at most eight lengths; the prior ten-cocircular result then means that a circle containing nine anchors would leave eight points off it. The prior regular and periodic packets and this proposition exclude all such configurations.
