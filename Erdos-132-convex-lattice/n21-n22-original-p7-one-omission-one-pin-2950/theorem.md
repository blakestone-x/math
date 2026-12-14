# A retained seven-vertex diameter tree with one omitted mate and one pin

Let \(S\) be \(n\ge21\) distinct planar sites. Call a realized distance rare if it occurs on at most \(n\) original unordered pairs. Normalize the largest two distances to \(D>1\) and one. Suppose the original diameter graph apart from isolates is one tree whose extreme-mate reduction retains the seven-vertex path \(P_0,\ldots,P_6\). Suppression is descriptive only; there is exactly one original suppressed strictly intermediate mate, a true diameter leaf. Assume that there is no original unit pair between diameter-isolates (no cut), and exactly one diameter-isolate lacks an original unit partner (one pin).

**Theorem.** If at most ten positive distances are realized, there are two distinct rare lengths. No omitted or pin sites are discarded from the geometry or pair budget.

**Order-21 and order-22 consequences.** At each of \(n=21\) and \(n=22\) the same conclusion holds without a palette hypothesis in this original no-cut \((u,i)=(1,1)\) stratum. These are not unrestricted theorems at either order.

## 1. Original ledger

The original tree makes \(D\) rare. In a hypothetical failure every remaining realized distance, including one and the minimum \(m\), occurs at least \(n+1\) times. There are exactly eight original actives, \(n-9\) supported isolates and one pin. Let \(e\) count original active unit pairs, \(b\) actual selected internal pivots, and \(J\) actual double-supported isolates. The original rolling support incidence [2265 §§1–2][word] and [2900 §1][small] give
\[
 n+1\le\mu(1)=e+n-9+J,\qquad e\le 6,\qquad J\le b+2.
\]
The six original active marks are four actual original switches and the two closing legs \(P_0P_6,\ P_1P_5\). The two ordinary double roles have support pairs \(P_0,P_5\) and \(P_1,P_6\). They are in addition to the five internal positions. The omitted mate never adds a unit-support slot. Each slot contains at most one isolate; naming several actual sites names different original sites. Thus \(e+J\ge10,\ J\ge4,\ b\ge2\). In particular actual internal seams exist.

Put \(\sigma=D-1\) and \(w=\sqrt{D^2-1/4}-\sqrt3/2\). Since \(w^2+\sqrt3w=\sigma^2+2\sigma\), comparing the increasing quadratic at \(2\sigma/\sqrt3\) gives \(w<2\sigma/\sqrt3\). At \(m\le w/\sqrt2\) we therefore have \(m<\sigma\); [2900][small] covers \(r=7,i=1\) at all orders. In the complementary band the public order-free at-most-ten corollary [2902][normal] applies to the original no-cut connected set, with actual selections, \(n\ge21\) and \(r=7\). It gives a common displacement \(q=m>1/13\) at every actual selected pivot. A selector is the actual supported isolate unit from both retained extreme mates of that pivot. The actual two-circle formula is
\[
 q=D\cos a-\sqrt{1-D^2\sin^2 a},\qquad a\in(0,\pi/6)
\]
where \(2a\) is the full positive turn between consecutive oriented retained diameters. The strict original span \(2D\sin a<1\) is [2265 §1][word]. The displacement is strictly increasing with the full mate span at fixed \(D\), so the actual selected turns are equal. It is also below \(w\). Since \(D^2=1+q^2+2q\sqrt{1-D^2\sin^2a}\), this gives \(D>16/15\). The positive-turn argument of [2854 §1][scale] gives \(D<1.194,\ w<.219\) with no separate gap condition. The appendix checks the needed rational bounds.

By [2835][fourrun], four consecutive actual equal-displacement selected pivots with this palette and \(q>1/13\) would force the entire set to have at most fourteen sites, contrary to \(n\ge21\). Hence \(b\le4\) and no four-consecutive mask occurs. The following finite local certificates suffice:

|Actual selectors \(b\)|Actual additional incidence used|Verifier|
|---|---|---|
|4|No closing, switch or ordinary role required|\(\texttt{four.js}\)|
|3|Both original closing legs and at least one ordinary double|\(\texttt{three-both.js}\)|
|3|One original closing leg, all four original switches, at least one ordinary double|\(\texttt{three-one.js}\)|
|2|Both original closing legs, all four original switches, both ordinary doubles|\(\texttt{two.js}\), \(\texttt{two-outer.js}\) and §4|

Indeed when \(b=3,J=4\), necessarily \(e=6\), so both closings and at least one ordinary double occur. When \(b=3,J=5\), both ordinary doubles occur and \(e\ge5\). If both closings occur use the second row; otherwise exactly one closing and all four actual switches occur. When \(b=2\), necessarily \(J=4,e=6\), so the last row is precisely valid. No numerical filter identifies a nominal missing slot with a realized contact.

## 2. Actual geometry for the closed parameter boxes

Use complex coordinates divided by \(D\), beginning \(P_0=0\), and let oriented unit directions \(E_0,\ldots,E_5\) begin with \(E_0=1\). Let \(a_1,\ldots,a_5\) be the positive retained half-turns, each below \(\pi/6\), and let \(T=\sum_j a_j<\pi/2\). The original rolling order [2265 §§1–2][word] gives
\[
 E_k=\exp(2\mathrm i(a_1+\cdots+a_k)),\qquad
 P_{k+1}-P_k=(-1)^kE_k.
\]
The coordinates \(P_j\) here and in the rest of this proof are divided by \(D\). Write \(d=D^{-2}\). The original unit squared length in these coordinates is \(d\). If \(a\) is the common half-turn, the normalized minimum is
\[
 \bar q=q/D=\cos a-\sqrt{d-\sin^2 a}.
\]
Every retained mate span has normalized square \(4\sin^2 a_j\), between \(\bar q^2\) and \(d\), strict at the upper endpoint. At each named actual selected pivot \(j\) the original inward point is
\[
 P_j+\frac{\bar q}{2\cos a}(P_{j-1}+P_{j+1}-2P_j)
 =P_j+(-1)^j\bar q e^{\mathrm i a}E_{j-1}.
\]
Both enclosures are intersected. No outward root is available there: it lies outside the actual pivot's unit disk. At a named ordinary double, both possible circle-intersection signs are kept until the pair tests; the actual site chooses one, not both. For support pair \(P_j,P_k\) with \(v=P_k-P_j\), its positions are
\[
 \frac{P_j+P_k}{2}\ \pm\ \sqrt{d/|v|^2-1/4}\,(\mathrm i v).
\]
The support chord is strictly positive because the actual support sites are distinct; a possibly zero lower interval bound is not reason to reject it. Both ordinary choices are independent outer-enclosure branches when both are named.

For the first row the possible actual masks modulo reversal are 1245 and 1345. With respective half-turn lists \((a,a,b',a,a)\) and \((a,b',a,a,a)\), put \(U=e^{-\mathrm iT}(P_5-P_1)\). Direct expansion of the signed directions gives
\[
 U=4\mathrm i\sin a\cos(a+b'),\quad\text{or}\quad
 U=2\mathrm i\{\sin(2a+b')-\sin a\, e^{\mathrm i(b'-a)}\}.
\]
The other closing vector in this frame is \(U-2\mathrm i\sin T\). Both normalized squared norms are at most \(d\), without requiring equality. The independent parameters are \(d,\sin a,\sin b'\).

For either exactly-three-selector row, reversal gives masks \(123,124,125,134,135,234\). For the exactly-two-selector row the masks are \(12,13,14,15,23,24\). Under reversal each closing pair is preserved as an unordered pair, while the two ordinary roles are interchanged. The calculations allow both actual closing choices when one is named, and both ordinary choices when one is named. When only one closing unit is required, set the normalized squared norm of that actual closing to \(d\); the other is at most \(d\). The independent parameters are the common sine and the two unselected half-turn sines.

If both closing legs are unit, their equality
\[
 |P_5-E_0|^2=|P_5-E_5|^2
\]
is equivalent to \(\operatorname{Im}(e^{-\mathrm iT}P_5)=0\), because \(1-e^{-2\mathrm iT}=2\mathrm i e^{-\mathrm iT}\sin T\) and \(T>0\). Let \(c\) be the latest unselected half-turn. In each named orientation its position is four or five. Remove its \(e^{2\mathrm i c}\) from the terms after that turn and write \(P_5=P+e^{2\mathrm i c}Q\). Set \(T_0=T-c,\ P'=e^{-\mathrm iT_0}P,\ Q'=e^{-\mathrm iT_0}Q\). Then
\[
 A\cos c+B\sin c=0,\qquad A=\Im(P'+Q'),\quad B=\Re(Q'-P').
\]
In position five, \(Q=0,\ |P|=|P_5-P_0|\ge q/D\). In position four, \(|Q|=1,\ |P|=|P_4-P_0|\le1/D\), since \(P_0P_4\) is a true original nondiameter. Therefore
\[
 \sqrt{A^2+B^2}=|Q'-\overline{P'}|\ge \min(q/D,1-1/D).
\]
At an actual solution its \(B\) coordinate has absolute value equal to this norm times \(\cos c>\sqrt3/2\). This proves \(|B|>1/20\) from the original scale bounds and \(q>1/13\). Both signs are included with the respective lower bound before taking the tangent and positive cosine branch. In the both-closing three-selector row the two fourth-position masks use the tighter signed identities from [2934 §3][same]:
\[
 B=(1+4s^2)\cos(a+b')>0,\qquad
 A=-(1-4s^2)\sin(a+b')\ \ (125),\quad
 A=-s(3-4s^2)\cos b'+\cos a(1+4s^2)\sin b'\ \ (135),
\]
where \(s=\sin a\) and \(b'\) is the earlier unselected half-turn. The negative-sign boxes for those two masks are empty. The two-closing, two-selector row instead uses the general signed formula throughout. In either row \(d\) lies in the intersection of the two reconstructed squared closing intervals.

## 3. Paying exactly the original switch constraint

Only the third and fourth verifier rows use the four actual switch marks. Number the actual omitted mate's pivot \(h+1\) for \(h\in\{0,\ldots,4\}\). In the original ordered diameter word, group \(h+1\) has its two consecutive moves on the same side of the word (the true omitted leaf splits one full fan turn into two adjacent genuine turns). The other four groups have one move each. The switch index \(k\in\{0,\ldots,3\}\) is the transition between full fan turns \(k+1\) and \(k+2\). If neither transition fan is \(h+1\), the original unit switch is exactly the retained chord \(P_kP_{k+3}\): the three edge cells immediately involved in the switch have no omitted letter in those two groups. If a transition fan is \(h+1\), its switch may use the omitted leaf and this proof imposes **no** equality on the retained chord. This is a necessary projection of actual perfect switch occupancy, not a condition on a manufactured omission.

For an untouched switch the exact normalized squared chord is also
\[
 |E_k-E_{k+1}+E_{k+2}|^2
 =1-8\sin(a_{k+1})\sin(a_{k+2})\cos(a_{k+1}+a_{k+2}).
\]
The appendix verifies the equivalent Laurent identity. At each box, intersect this enclosure and the coordinate enclosure for the same chord. For each of the five possible \(h\), intersect \(d\) with the untouched switch boxes \(k\ne h,\ k+1\ne h\). Keep the interval hull of all nonempty results, not their intersection over different \(h\). At least two untouched switches exist for each \(h\), and if the true original configuration survives, its true \(h\) preserves its exact \(d\). No extra information is needed about an actual omitted leaf's specific split or any distance to it.


## 4. The two-outer-selector mask

It remains to specify mask 15 in the last row, where the selected half-turns at positions 1 and 5 both equal \(a\). At a fixed \(d\), an untouched switch determines the adjacent half-turn from the previous one by a decreasing involution: \(8\sin x\sin y\cos(x+y)=1-d\) is symmetric and strictly increasing in each argument on \(0<x,y<\pi/6\), because the derivative in \(y\) has the sign of \(\cos(x+2y)>0\). Thus the endpoints of every two consecutive present switches have equal full half-turns. If the unique omission fan is not central (\(h\ne2\)), the untouched switch list of §3 contains two consecutive switches linking position 3 to one of positions 1 and 5. The middle half-turn must equal \(a\). The separate literal two-parameter checker \(\texttt{two-outer.js}\) uses independent sine variables for positions 1 and 2, feeds the former also at position 3, and recovers position 4 as in §2. This also covers any central geometric realization whose middle turn happens to equal \(a\).

Otherwise we may assume the original omitted fan is central and use a different analytic argument. For \(h=2\) the two untouched endpoint switches, together with equal turns at positions 1 and 5, force equal half-turns at positions 2 and 4. The turn list is palindromic \((a,b,c,b,a)\). In divided coordinates its oriented directions obey \(E_{5-j}=e^{2\mathrm iT}\overline E_j\), or equivalently the map \(z\mapsto e^{2\mathrm iT}\overline z+P_6\) sends \(P_j\) to \(P_{6-j}\): compare the reversed signed step vectors, not just the unordered lengths. The map fixes \(P_3\) and is the line reflection exchanging the pairs.

For the rest of this section return to original coordinates. The actual closing \(P_1P_5\) is unit. Set \(P_1=(-1/2,0), P_5=(1/2,0)\). The omitted true leaf \(L\) at \(P_3\) is unit from both \(P_1,P_5\) by the two actual touching switches, and is diameter from \(P_3\). The symmetric \(P_3\) lies on the vertical bisector and its distance to \(P_1\) is the true mate span at \(P_2\), below one. As \(D>1\), \(L\) and \(P_3\) must be on opposite sides of the baseline. After reflection take \(L=(0,-\sqrt3/2)\) and \(P_3=(0,D-\sqrt3/2)\). The other actual closing is unit, so \(P_0,P_6\) are a reflected pair whose first coordinates are opposite signs of \(1/2\). If the first coordinate of \(P_0\) were \(-1/2\), the true \(P_0P_1=D\) would make \(P_0P_5>D\), impossible. Hence \(P_0=(1/2,y)\) with \(|y|=\sqrt{D^2-1}\). The untouched true unit switch \(P_0P_3\) gives \(y=D\) or \(y=D-\sqrt3\), the former impossible since \(|y|<D\). Since \(D<\sqrt3\), this gives \(D+\sqrt{D^2-1}=\sqrt3\) and \(D=2/\sqrt3\).

The original sites \(P_2,P_4\) are reflected, with \(P_2\) the intersection at distance \(D\) from both \(P_1,P_3\). The other intersection has positive height \((1+3\sqrt5)/(4\sqrt3)\), already farther than one vertically from \(P_0\) and thus impossible for the original nondiameter \(P_0P_2\). The actual point is
\[
 P_2=\left(\frac{\sqrt5-1}{4},\frac{1-3\sqrt5}{4\sqrt3}\right),\qquad P_4=(-P_{2,x},P_{2,y}).
\]
The actual ordinary double \(X\) on \(P_0,P_5\) is at their common unit intersection \((1/2-\sqrt{11/12},-1/(2\sqrt3))\), since the opposite horizontal sign is more than \(D\) from \(P_1\). The other actual ordinary double \(Y\) is its reflection by the same uniqueness argument. These physical sites alone give eleven different realized squared distances. In increasing order, disjoint open rational enclosures (all endpoints divided by \(1000\)) are:
\[
\begin{array}{c|rrrrrrrrrrr}
\text{pair}&XP_1&P_0P_2&XP_4&P_0P_5&P_2P_4&XP_3&P_0P_4&XY&XP_2&P_0P_3&P_0P_1\\
\text{lower}&85&97&308&333&381&542&715&836&873&999&1333\\
\text{upper}&86&98&309&334&382&543&716&837&874&1001&1334.
\end{array}
\]
The exact fraction square-root enclosure in the appendix verifies all entries. Thus the central mask is impossible, without making an additional assumption on the pin or asking a virtual seam to be selected.

## 5. Directed finite certificate

Every parameter coordinate begins in a closed outward interval containing its original range. The implementation uses outward \(2^{-23}\) arithmetic with signed integer quotient correction, exact integer/BigInt products where needed and integer-corrected square roots. The boxes retain \(T<\pi/2\), the true span bounds and \(q\in(1/13,.219)\) through directed enclosures. Bracket tests on the original measured pairs use the direct positions and, where implemented, the same squared lengths in a common signed-spoke relative frame. In that frame factoring out one common unit direction leaves only the partial spoke sum and any actual selected offset. Original square labels \(1,d,\bar q^2\) realized as diameter, unit and minimum are placed in the measured pool once. Any other measured pair not explicitly known to realize one of those labels is an original nondiameter, between \(\bar q^2\) and \(d\): both moving sites are original diameter-isolates, or both are nonadjacent retained path vertices. The omitted site and lone pin are not needed as measured anchors.

If necessary a chart includes the ordinary role(s) from §2. For one ordinary named only, either original ordinary support pair and either sign must be allowed. For both named, all four simultaneous sign ways are checked. If the support-chord denominator is unresolved, subdivisions retain the box. A realization of a sign case is impossible if an original pair violates a necessary bound or if eleven measured squared-distance intervals are pairwise strictly disjoint. Ordering by upper endpoints yields a valid disjoint collection; endpoints that tie do not separate labels. The same conclusion is a valid contradiction even though not every pair of the original set is measured.

Children are closed and together cover the parent; hitting any depth, visit or width limit is unresolved, never proof. The five exact JS transcripts and the rational analytic guard are frozen separately. Counts are 56,972, 108,520, 510,364, 979,184 and 150,484 exact visited boxes respectively (38 charts in total, maximum depth 30), all with zero unresolved. The separate central mask uses only the analytic argument and exact rational brackets above.
The appendix verifies the original occupancy and reversal rosters, the switch identity and exact scalar inequalities. Run:

    sha256sum -c 2950.sha256
    python3 -IB roster.py | diff -u roster.replay.txt -
    for s in four three-both three-one two two-outer; do
      node "$s.js" | diff -u "$s.replay.txt" - || exit 1
    done

## 6. Original order-21 and order-22 pair budgets

For \(n=21\) or \(22\), a hypothetical failure in this stratum has exactly seven diameter pairs, since its original nontrivial component is a tree on eight active sites. Every other realized label appears at least \(n+1\) times. At \(n=21\) a palette of at least eleven labels would therefore require \(7+10\cdot22=227>210\) pairs; at \(n=22\) it would require \(7+10\cdot23=237>231\). Thus the main theorem's at-most-ten hypothesis is automatic in both failure cases. No transfer by deleting a point is used.

[small]: https://github.com/blakestone-x/math/blob/c3e151c6abeda471e4cb31aa399d1c5aa4e96733/Erdos-132-convex-lattice/all-order-connected-no-cut-short-minimum-2900/theorem.md
[normal]: https://github.com/blakestone-x/math/blob/b88b63d5ce8a9d035decf96a989c4870a6224158/Erdos-132-convex-lattice/order-free-selected-seam-common-minimum-2902/theorem.md
[word]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[scale]: https://github.com/blakestone-x/math/blob/c72fd2815176a9f6bae9c9adba82248e8411e675/Erdos-132-convex-lattice/retained-seven-mixed-matching-2854/theorem.md
[fourrun]: https://github.com/blakestone-x/math/blob/7d9ad96abf334997b3dcfe7ca163d3053887ac63/Erdos-132-convex-lattice/four-seam-run-sharp-fourteen-synthesis-2835/theorem.md
[same]: https://github.com/blakestone-x/math/blob/bbbe264e8916577351585a0ba95b418d83cd8f40/Erdos-132-convex-lattice/retained-p7-three-omission-and-selector-rosters-2934/theorem.md
