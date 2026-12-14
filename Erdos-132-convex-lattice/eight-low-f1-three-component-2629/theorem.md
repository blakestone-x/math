# An eight-low obstruction at a full jump beside a marked terminal run

**Theorem.** Let \(S\) consist of at least 21 distinct planar sites, with largest distance \(D>1\) and second distance \(1\). Suppose its diameter graph is a forest, there are at most eight realized lengths below one, successive lengths from the minimum through one have ratio at most two, and the minimum \(m\) satisfies
\[
 m\ge w=\sqrt{D^2-1/4}-\sqrt3/2 .
\]
Let six active sites \(W,N,V,R,S_0,Z\) occur in that strict convex cyclic order up to reflection, and let \(X\) be a diameter isolate. Suppose
\[
 WR=RZ=ZV=NS_0=D,\qquad WS_0=NR=WV=1,
\]
and either \(XW=XN=1\) (mode 0) or \(XR=XS_0=1\) (mode 1), with **all other pairs among these seven sites strictly below one**. Suppose also that the two displayed diameter components are distinct, and that a diameter in a third component has its endpoints in the strict active cyclic gaps \(N\to V\) and \(S_0\to Z\), one in each, with both endpoints strictly below one from \(X\). Then this configuration is impossible in both modes.

The degree of \(X\) at length one outside the six measured actives is not otherwise constrained. In particular the theorem does not require zero unit cuts, unit richness, a no-pin assumption, or exact ambient order 21. The eight-low/factor-two and weak-gap assumptions are explicit. This is a local exclusion, not an unrestricted order-21 theorem or a resolution of Erdős–Pach #132.

## 1. Coordinates and useful strict comparisons

Use the coordinate chart and notation of [2309, §1][F1]. Write \(x=WN,y=RS_0,z=WZ\), \(F(s)=\sqrt{1-s^2/4}\), \(h=F(x-y),f=F(x),g=F(y)\). Thus \(D^2=1+xy\),
\[
 W,N=(\mp x/2,0),\quad R,S_0=(\pm y/2,h),\quad
 X=(0,f)\text{ or }(0,h-g).
\]
Writing \(a=(x+y)/2,\ k=z/(2D^2),\ s=F(z/D)/D,\ e=(ak-hs,hk+as)\), the remaining sites are
\[
 Z=W+ze,\qquad
 V=W+q e-\sqrt{1-q^2}\,Je,\qquad
 q=\frac{z^2-xy}{2z},
\]
where \(J\) is a positive quarter-turn. These are the two-circle and orientation identities in 2309. Its eleven measured low squared slots are used in the same order in both engines.

With three diameter components \(D\le 2/\sqrt3\): take one diameter from each component. For any projective direction gap \(\theta\) between two of the three lines, exchange the heads of vectors oriented with that gap. The sum of the two intervening cross distances is at least the norm of their vector sum, \(2D\cos(\theta/2)\), and is at most two because they are cross-component. The three successive projective gaps sum to \(\pi\); one is at most \(\pi/3\). Thus \(xy\le1/3\). The factor-two premise gives \(x,y,z\ge 1/256\). The half-angle variable \(u\) satisfies
\[
 |q|=(1-u^2)/(1+u^2),\qquad \sqrt{1-q^2}=2u/(1+u^2),
 \qquad z=q+\sqrt{q^2+xy}.
\]
Since \(q\le z/2\le1/2\), the nonnegative branch has \(u\ge1/2\). On the nonpositive branch \(z\ge w\) and \(w(w+\sqrt3)=xy\) give \(q\ge-\sqrt3/2\). Hence \(u\ge2-\sqrt3>1/4\) there. The tests rationalize the last formula on the negative branch.

If \((v_x,v_y)=V-W\), then \(VN<1\) gives \(v_x>x/2\), strict cyclic order gives \(0<v_y<h\), and \(v_x>x/2\) on the unit circle gives \(v_y<f\). Both engines safely intersect these interval conditions. The stable engine also uses the exact identities
\[
 h-f=\frac{y(2x-y)}{4(h+f)},\quad h-g=\frac{x(2y-x)}{4(h+g)},\quad
 v_y-h=\frac{(x-y)^2/4-v_x^2}{v_y+h},\quad
 v_y-f=\frac{x^2/4-v_x^2}{v_y+f}.
\]
Direct coordinate squares and squared-distance differences, including subtracting their known unit constants first, give additional enclosing intervals and strict comparisons.

Two strict differences used by both engines are
\[
\begin{aligned}
 XZ^2-S_0Z^2
 &= yz\left[-e_x+\frac{(2x-y)e_y}{2(h+f)}\right] > yz/36
 &&(\text{mode 0}),\\
 NZ^2-XZ^2
 &=3x^2/4-(h-g)^2+xz\left[-e_x+\frac{(2y-x)e_y}{2(h+g)}\right]
 > 2x^2/3+xz/36
 &&(\text{mode 1}).
\end{aligned}
\]
Indeed \(a\le(1+xy)/2\le2/3\), \(k\le1/2\), \(h\ge\sqrt3/2>19/22\), and
\(s^2=1/D^2-z^2/(4D^4)\ge39/64>(19/25)^2\). For the latter, \(v^{-1}-1/(4v^2)\) decreases on \(1\le v=D^2\le4/3\). Since \(0<e_y\le1\), both brackets are at least \(361/550-1/3-7/24>1/36\), using \(h+f,h+g\ge\sqrt3>12/7\). Also \(|h-g|\le x/(2\sqrt3)\) by the derivative of \(F\) between \(-y\) and \(x-y\). All displayed gap bounds are strict, so their outward lower intervals are valid even near box boundaries.

### Three optional rank-band exclusions

The stable negative branch additionally checks three strict-band implications. A strict gap by a factor greater than \(2^j\) requires a rank jump of at least \(j+1\), so each of the following patterns uses all eight possible ranks and forces the indicated ties.

* **Mode 0.** The bottom band \(\{x,z,XR,VR\}\) lies strictly below \(\{y,XV,ZN\}\), which lies below \(VS_0\), and \(S_0Z>8VS_0\). Since \(XZ>S_0Z\), the rank steps are at least \(1+1+4+1\). Hence \(x=z=XR\) and \(y=ZN\). But \(XR=x\) requires \(y=2x\): for \(y>2x\) the horizontal displacement already exceeds \(x\); for \(k_0=2x-y>0\) the difference \(x^2-XR^2=k_0(2x+y)/4-y^2k_0^2/[16(h+f)^2]\) is positive. Then \(ZN=y=2x=WN+WZ\), contrary to the strict triangle.
* **Mode 1, first pattern.** The lower band \(\{XW,VR\}\) is strictly below \(x\), then \(S_0Z>2x\), then every value of \(\{y,z,XZ,VS_0\}\) exceeds \(4S_0Z\), and the upper band \(\{XV,ZN,VN\}\) is strictly above that band. The rank steps total at least \(1+2+3+1\), forcing \(y=z=VS_0\). With \(z=y\) we have \(q=(y-x)/2\) and \((V-W)\cdot(S_0-W)=-e_x\). Thus \(VS_0=y\) implies \(e_x=y^2/2-1,e_y=yF(y)\), while \(RZ=WR\) gives \(ae_x+h e_y=y/2\). Substituting and subtracting squares gives \(h^2y^2F(y)^2-(y/2-ae_x)^2=-x[x+y(y^2-1)(y^2-4)]/4<0\), impossible.
* **Mode 1, second pattern.** For \(x<2y\), suppose the seven bands \(\{z,XW\},\{x,XZ\},\{ZN\},\{y,VR\},\{VN,VS_0\},\{XV\},\{ZS_0\}\) are in strict increasing order and at least one adjacent entire-band ratio exceeds two. Their rank steps force \(WZ=WX=z<x\) and \(XZ=WN=x\). Translate \(W\) to zero, so \(N=(x,0)\) and \(X=(x/2,\tau)\), \(\tau=h-g>0\). The two swapped-distance circle intersections for \(Z\) are \(X-N\) and \(N+(1-x^2/z^2)X\), which are obtained by the half-turn and by reflection in the perpendicular bisector of \(WX\), respectively. The latter lies below \(WN\), impossible. The former gives \(RZ^2=(x+y/2)^2+g^2=1+xy+x^2>D^2\).

The checker requires strict interval separation before any of these band rejections. All numerical rank differences operate on squared lengths, with factor four replacing two.

## 2. Finite population

Choose 14 additional sites, retaining the endpoints of the third-component diameter. This is possible at every ambient order at least 21. If the actual palette has fewer than eight lows, pad it with unused labels between existing lengths below one, keeping the original minimum and factor-two inequalities. The diameter and unit are also always known labels in what follows.

For a parameter box, greedy disjoint measured squared intervals give distinct **known** low values. Denote their number by \(K\); these are selected measured radii, not merely labels that might occur. Permit \(8-K\) additional *missing* low values. The lower bound for the \(j\)-th selected known squared interval, with \(j=0\) first, is \(4^{-(8-j)}\), not \(4^{-(K-j)}\). Cumulative interval comparisons and the factor-four relations give enclosing positional rank profiles for all possible placements of missing labels.

A candidate additional site is generated from a fixed subset of the seven anchors. If two radii are known, the two circles have at most two intersections. If precisely one is known, a repeated missing pair gives a perpendicular bisector and its intersection with that known circle. With \(r\le3\) missing values, \(2r+1\) selected anchors suffice: in the all-missing case one label occurs three times, so the candidate is the circumcenter of those three noncollinear anchors. The stable engine also deals with four missing values using all seven anchors. If there is no known radius and no triple, there are exactly three repeated pairs and one singleton. If a common point is on their bisectors and no two are nonparallel, the three bisectors must coincide. Reflection then permutes six of the seven measured roles in three transpositions, preserving the \(D/1/\text{low}\) categories on those six. The independent finite check in [controls.py](controls.py) evaluates all \(7\cdot15=105\) possible pairings in each mode and finds none. Thus two nonparallel bisectors determine the site. The one-known case works since six missing contacts among four labels contain a repeated pair.

All generator formulas use outward interval bounds in the parameter box. Positive or zero radicands keep both signs, negative upper bounds discard. A formula needing a sufficiently well-separated base is otherwise deferred. Singular interval boxes for a circumcenter are either conservatively reserved or enclosed by testing the bounded linear equations before safely narrowing them; the exact intended circumcenter/bisector intersection is unique when its normals are nonparallel. True additional sites lie in the coordinate square \([-2,2]^2\) since \(D\le2/\sqrt3\) and \(W=(-x/2,0)\). Reject a prospective site with two forced diameter contacts to one already connected measured diameter component, which would create a cycle. Otherwise every unassigned anchor distance may intersect any allowed label. Forced repetitions share one missing interval. The missing-rank profiles and the common-cell sweep only overcount options: closed endpoints are checked, and the one-missing case also uses the intervals between consecutive endpoints. Spatial candidate boxes are united only when their containing rectangle has squared diagonal strictly below the applicable lower bound for the minimum squared separation; such a rectangle has capacity one. The one-missing procedure's extra pair-color bound groups only pairs that cannot coexist at a common allowed missing label. None of these steps treats a missing label as a fixed number chosen from floating arithmetic, and none assumes any non-diameter label to be rich.

Finally the true third diameter must have its two endpoints among the 14 actual auxiliary sites. It crosses all four disjoint measured diameter chords by [2199, §1][forest]. Its endpoints have no diameter contact to the other two components and are strictly below unit from \(X\). The engines require a possible pair of candidate rectangles at distance \(D\) with strict crossing witnesses for all four chords, except when an explicit unresolved reserve makes this filter inapplicable. The stable engine also checks the two prescribed insertion slots by all oriented anchor-pair comparisons; the earlier nonnegative mode-0 engine uses only the four-crossing requirement, a safe relaxation. The exact positive control in [controls.py](controls.py) realizes those insertion and crossing conditions in a geometric sample; it is not a palette-valid 21-site example.

## 3. Exact exhaustion and scope

Both engines use fixed-point BigInt endpoints in units of \(2^{-34}\), outward products and reciprocals, and square roots computed by correcting an initial seed using integer comparisons. Dyadic subdivisions of the three parameter intervals use closed children. Start \(x,y\) on \([1/256,1]\), \(u\) on \([1/2,1]\) or \([1/4,1]\) according to sign of \(q\). There are no triangular or square lattice assumptions. An unresolved box always subdivides or is recorded open at the depth cap; no open terminal box occurs.

| Mode | Sign of \(q\) | Exact checker | Visits | Last depth |
| --- | --- | --- | ---: | ---: |
| 0 | nonnegative | earlier relaxation, single root | 1,634,345 | 13 |
| 0 | nonpositive | stable, eight first sectors | 2,554,840 | 14 |
| 1 | nonnegative | stable, eight first sectors | 1,245,408 | 13 |
| 1 | nonpositive | stable, eight first sectors | 1,711,192 | 13 |

The chosen depth cap is 15. The 25 replay rows total 7,145,785 visits including repeated first roots. Subtract seven for the repeated root of each of the three eight-sector charts to give 7,145,764 counted visits after that correction. The overlap of the closed domains at sign equality and at subdivision faces is intentional. Zero open boxes prove the local theorem.

Run **`node verify.js | diff -u replay.txt -`**. For one branch pass mode and sign (0/1 and \(+1/-1\)); for one stable sector add the sector index 0–7. Row format is mode, sign, sector (8 for the standalone root), total visits, last depth, the indexed terminal counts. They are ordered as open, geometric-domain, disjoint-rank, weighted-rank, population, unused. The driver asserts zero open leaves. Run **`python3 -IB controls.py | diff -u controls-replay.txt -`** for the independent insertion/three-pair-reflection diagnostics.

### Rolling-list interpretation

In an at-least-21 forest satisfying the weak minimum and explicit eight-low hypothesis, take an actual vacant jump at an end of a diameter tree as in [2309, §2][F1]: the terminal leaf's neighbor has degree two and the first inward change of single-step type is marked. Use [1867][marks] and [1964][matching] with the actual half-period. The local cells read \((Z,V),(Z,R),(W,R),(N,S_0)\), up to reversal and exchange. If the jump has both unit crossed legs and one selected ordinary side, its actual double gives the corresponding \(X\) by [2255, §2][visibility], including exactly the two active unit neighbors. The lower-than-unit slots and six-site cyclic order are precisely those of 2309's local reading. If there is a third nontrivial diameter component, take any diameter from it. The gaps \(Z\to W, W\to N, V\to R, R\to S_0\) have no other actives because their respective coordinate changes advance by exactly one site. Crossing \(WR\) thus forces the two endpoints into the two remaining gaps \(N\to V,S_0\to Z\), one each. Its endpoints are strictly low from \(X\) by the same two-tight-centers visibility. All hypotheses of the local theorem hold.

In particular, in the one-single-edge saturation with no cuts at the indicated jump, a vacant jump with two unit legs and one selected side cannot touch a path of at least three diameter edges whose first switch is marked. This conclusion says nothing about a tree with no such switch, a nonfull jump, failure of the weak minimum or of the explicit ratio/palette premise, or all remaining geometric configurations.

[F1]: https://github.com/blakestone-x/math/blob/4ba43d218ab959f451637c7467a541904fa6ef4a/Erdos-132-convex-lattice/three-diameter-one-selected-full-jump-obstruction-2309/theorem.md
[forest]: https://github.com/blakestone-x/math/blob/e80d9bd73253161fc32b6d43a1a3beda772fa968/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[marks]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/second-distance-occupancy-defect-1867/theorem.md
[matching]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[visibility]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
