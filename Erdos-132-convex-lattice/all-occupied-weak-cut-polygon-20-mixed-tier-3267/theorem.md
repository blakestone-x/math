# The mixed marked tier eliminates the all-occupied weak 20-site cut polygon (3267)

Let \(S\) have \(n=25\) or \(26\) distinct original planar sites with greatest two distances \(D>1\) and one. A distance is rare if at most \(n\) original unordered pairs attain it. Write \(A\) for the original diameter endpoints and \(C\) for all endpoints of actual unit pairs of diameter isolates (cuts). Write \(m,\ell,\tau\) for the three smallest actual lengths, and \(d\) for the third-largest.

**Theorem.** Suppose \(m\ge\sqrt{D^2-1/4}-\sqrt3/2\), \(|A\cup C|=20\), there are at least three original edge-bearing diameter components, one has a retained path of order at least eight, and every original component jump is occupied by a cut. Retention suppresses only strictly intermediate original true fan leaves in the description. Then there are two distinct rare distances. Shared cuts are allowed.

## 1. Mixed marks force every true switch to be a unit

Assume failure. Use [3238][3238]: exactly twelve original ranks, diameter rare and every other rank rich, \(h=q=3\) (edge-bearing components and occupied jumps), and an actual bare diameter \(1\)--\(11\) with both bordering true extreme cuts at \(0\)--\(10\), \(2\)--\(12\) in original order. Both terminal charts through that bare have their two real arms. The original intervals \([2,\ldots,10]\) and \([12,\ldots,19,0]\) are strict original span-eight interval tapes of rank nine; each genuine original active–active side is \(m\) or \(\ell\). No cut mate at the included boundary endpoint obstructs strict nesting in either tape. [3238][3238] obtains these conclusions also for actual shared cuts.

Let \(p=D^2-1,\ \delta=1-d^2\). The low-deficit corollary of [3221][3221] applies without assuming a vacant jump or rank-two sides: here at least one cut is real, \(h\ge3\), the long retained order is at least eight, and \(n-|A\cup C|\le6\). Hence \(\delta>2p/3\). By [3266][3266], the original genuine marked switches have the mixed type \(m,\ell\); a real mark exists. All switch side labels here are actual same-shore fan sides in the original word. The two-coordinate advance is a jump, not such a switch [1960][1960]. The real marked identity of [3207 §2][3207] is
\[
 p=2m\ell v,\qquad v=\cos\left(\arcsin\frac{m}{2D}+\arcsin\frac{\ell}{2D}\right)>1/2 .
\]
Three induced edges of the long retained path and one from each other component give \(p/D^2\le\sin^2(\pi/10)<1/10\) by [3207 §1][3207]. For \(t=\ell/m<2\) from the rich minimum [1319][1319], sine addition gives
\[
 v(1-v^2)\le (t+2+t^{-1})p/(8D^2)<9/160 .
\]
Concavity and the two endpoint values at \(1/2\) and \(97/100\) give \(v>97/100\).

At an actually completed cut terminal its two true near side lengths \(a,s<1\) obey the centered formula \(p=2as\cos(\arcsin(a/2)-\arcsin(s/2))\) from [3238 §2][3238]. It increases strictly in either side on \((0,1)\), as is immediate from the equivalent expression
\(a^2s^2/2+2a\sqrt{1-a^2/4}\,s\sqrt{1-s^2/4}\).
At the side pair \(m,\ell\), this completed-cut expression is strictly greater than the actual marked \(p\). Indeed its absolute angle difference is at most \((\ell-m)/\sqrt3<(\ell+m)/(3\sqrt3)\), since \(\ell/m<2\), below the switch angle sum at least \((\ell+m)/(2D)\), since \(D^2<10/9\). If either true near side at a completed terminal were at least \(\ell\), the sorted pair would dominate \(m,\ell\) coordinatewise because both sides are at least the original minimum. This is impossible. By the immediate next actual rank property both sides are \(m\). At least one such completed terminal is genuine as above, so
\[
                       p=2m^2,\qquad \ell/m=1/v<100/97 .
\]

For any actual original switch, marked or not, its two true active fan sides \(x,y\) are original consecutive same-shore sides inside the component's advancing lists, and so each is \(m\) or \(\ell\). Its true corner chord is the nondiameter of its real three-edge path (a diameter there would make a cycle). The literal switch formula gives its square at least \(D^2-2\ell^2\). This is greater than \(1-2p/3\), since \((100/97)^2-1<2/3\) and \(p=2m^2\). Thus that real corner chord is greater than \(d\), and, being nondiameter, it must be unit. This proves that no genuine switch flag is missing. Because every jump is occupied, there are also no vacant-jump flag slots. In the notation of [3238 §1][3238] we have \(b=0\).

## 2. The one actual omitted leaf is impossible

The no-omission case with \(b=0\) is already excluded by [3266][3266]. The exact original ledger of [3238][3238] is
\[
   1\le6-g-\beta-u-b-w-i,\qquad g\ge3,\ \beta\ge1 .
\]
It gives \(u=1,\ \beta=1,\ g=3,\ w=i=0\). Thus the sole omitted leaf is originally in the only multiedge component, the long one, and the other two are true bare edges. There are \(c=6\) or \(7\) cut endpoints: \(c\ge6\), and the actual active population \(20-c\) must include the retained long path, the one original omitted leaf and four bare endpoints. The long retained path has \(R=15-c\in\{8,9\}\). No discarded site is removed from any count.

Let the affected original fan be at retained pivot \(P_j\), with \(1\le j\le R-2\), along the true retained path from \(P_0\) to \(P_{R-1}\). This is the only affected fan. Its two retained extremes and its genuine intermediate omitted mate are consecutive on the same original active row. Indeed three true diameter edges sharing the pivot are consecutive in its actual original single-coordinate run with two advances, and no cut lies within a component block. That whole original row lies inside one of the two strict rank-nine bridge intervals of [3238][3238]: the only active vertices not in either interval are the chosen external bare ends, and no original component block is split by an external occupied cut. The affected fan's adjacent side lengths \(x,y\) therefore lie in \(\{m,\ell\}\).

Suppose one of \(x,y\) is \(\ell\). The literal two-step interval joining the two true extreme mates then has rank three: the \(\ell\)-side can be extended through the enclosing span-eight rank-nine interval as in [3266 §1][3266]. Its actual extreme chord has length \(\tau\). On the other hand, the three original rays from the pivot lie in an open semicircle, since any exterior bare diameter crosses all three original spokes, leaving their mate endpoints on the side opposite the pivot. Their original angular order agrees with their fan order, with the middle mate strictly between the two extremes. Hence their genuine extreme chord has length
\[
 2D\sin\left(\arcsin\frac{x}{2D}+\arcsin\frac{y}{2D}\right).
\]
The sum is less than \(\pi/2\), because it is half their genuine open-semicircle angular span. It is at least the sum with side lengths \(m,\ell\), so monotonic sine and the addition identity give a lower bound on the true extreme chord divided by \(\ell\) of
\[
 \frac m\ell\sqrt{1-\ell^2/(4D^2)}+\sqrt{1-m^2/(4D^2)}
 > (97/100+1)(99/100) > \sqrt{2+\sqrt3}.
\]
The strict square-root bounds follow from \(m/D<1/\sqrt{20}\), using \(p=2m^2\) and \(p/D^2<1/10\), and \(\ell/m<100/97\); either squared half-angle denominator correction is below \(1-(99/100)^2\). The final scalar inequality follows by squaring and \(\sqrt3<7/4\). This contradicts \(\tau/\ell\le\sqrt{2+\sqrt3}\) from [1319][1319] (use both rich gaps, as in [3266 §1][3266]). This handles one or both atoms equal to \(\ell\).

It remains \(x=y=m\). Every original switch is marked, as proved in §1. Consider the untouched fans before and after \(P_j\) along the long path. For an immediate neighbor \(P_{j-1}\) or \(P_{j+1}\) when present, its true full mate side must be \(\ell\), since the adjacent true mixed switch uses one of the affected end atoms \(m\). Every farther adjacent pair of untouched fans shares a real mixed marked switch, and hence their side labels alternate. For every retained pivot index of parity opposite \(j\) its full side is consequently \(\ell\), by propagation on either side, with only one initial neighbor needed at a terminal \(j\). These opposite-parity full sides belong to the original row opposite the omitted leaf, since the true diameter path alternates shores and the two true mates of each pivot lie on its opposite shore. That row has no omission and contains at least four retained actives, so its successive adjacent sides are original full sides \(\ell\), at least three consecutive. This untouched row lies wholly in a bridge interval for the same original advancing-order reason above. The three-side obstruction of [3266 §1][3266] contradicts it.

Both genuine possibilities for the affected fan fail. This proves the theorem. No virtual site, regrouped arm or shortened component was counted. \(\square\)

The proof is analytic. The [separate scope join](coverage.md) combines it with the public vacancy sector; the [immutable inputs](antecedents.tsv) pin both arguments.

[1319]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[1960]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[3207]: https://github.com/blakestone-x/math/blob/fe2397f45dd11f61a0b3d7bd1dd8974bed48110a/Erdos-132-convex-lattice/saturated-weak-cut-polygon-with-vacancy-3207/theorem.md
[3221]: https://github.com/blakestone-x/math/blob/fa6222660285ff071729502f41e448b6bd8e11a3/Erdos-132-convex-lattice/rank-two-cut-polygon-20-orders25-and26-3221/theorem.md
[3238]: https://github.com/blakestone-x/math/blob/c004a52ff1095605060a01f1ae5e7efbbb969d4a/Erdos-132-convex-lattice/armed-bare-reduction-all-occupied-weak-cut-polygon-20-3238/theorem.md
[3266]: https://github.com/blakestone-x/math/blob/f2db05bb6e20b774925707e2e698292e4726985a/Erdos-132-convex-lattice/all-occupied-weak-cut-polygon-20-marked-tier-3266/theorem.md
