# The third distance on decorated six-paths without cuts, above the diameter gap (3152)

**Abstract.** In a proposed one-tree failure with a retained six-vertex path, the original unit ledger forces a selected fan to have either a hidden mate or an incident active unit. This gives a strict lower bound on the third length. At a selected fan, every hidden mate has at most one third-distance contact with an isolate. That saving closes the masks missed by a uniform two-contact estimate. Together with the virtual junctions of the six retained disks we obtain an absolute multiplicity bound of 25 in the remaining argument.

Let \(S\) consist of \(n\ge25\) distinct planar sites. Normalize its three largest distinct distances to \(D>1>d\), and put \(m=\min_{X\ne Y}XY,\ \sigma=D-1,\ p=D^2-1\). A realized positive distance is **rare** if at most \(n\) unordered pairs realize it. Active sites have diameter mates; all other sites are isolates. A cut is a unit pair of isolates. A pin is an isolate without a unit partner. In a diameter tree retain the extreme mates at each pivot, suppressing only the strictly intermediate true leaves. These suppressed sites are called hidden mates below. Suppression is for notation only.

**Theorem.** Suppose the original diameter graph apart from isolates is one tree with retained path \(P_0,\ldots,P_5\). Suppose there are no cuts and \(m>\sigma\). Then two distinct distances are rare. There is no restriction on the number of distinct distances, hidden mates or pins.

The retained path itself supplies a distance below one, so the third length exists. The large-order argument is separate from [3136][3136] at \(19\le n\le24\) and the short-minimum theorem [3145][3145]. We do not establish the large-order case with cuts here.

## 1. Original roles and a diameter bound

Suppose a failure. The diameter is rare and every other length is rich, with at least \(n+1\) pairs. Apply [2293, corollary][2293] if the tree is **bare**, meaning \(u=0\) hidden mates. From now on \(u\ge1\). Write \(i\) for the number of pins and let \(o_j\) count the hidden mates of \(P_j\), \(1\le j\le4\), so that \(\sum o_j=u\). Label the retained path vertices
\[
                     A,B,C,H,E,F
\]
in path order. Their strict cyclic order is \(A,C,E,B,H,F\), up to reflection. In the original order, between the extremes \(P_{j-1},P_{j+1}\) of each seam insert the \(o_j\) actual hidden mates in their fan order.

The original geometry and unit ledger of [2265, §§1–2][2265] and [2946, §1][2946], before their separate size or gap assumptions, give the following facts.

* For \(1\le j\le4\) let \(W_j\) be the list consisting of \(P_{j-1}\), then those \(o_j\) hidden mates, then \(P_{j+1}\). The three possible switch units, for \(1\le j\le3\), join the penultimate entry of \(W_j\) to the second entry of \(W_{j+1}\). These are the outside corners of the three consecutive original diameter cells at the change of advancing row. Together with the two closing legs \(AE,BF\) they are the only active unit candidates. Let \(e\) count those actually unit. In particular a switch is **not** replaced by a retained lag-three chord when an intervening mate is present.
* Write \(K\) for the intersection of the six retained unit disks. The omitted disks hold strictly throughout \(K\): the unit disk about a point of \(K\) cuts the pivot's diameter circle in a short arc containing the two extreme mates, strictly containing each intervening mate. All isolates lie in \(K\). It has one positive arc per retained center and no triple junction. An isolate with two active unit supports is a junction; conversely a junction which occurs as an isolate is a double. The four seam junctions \(S_B,S_C,S_H,S_E\) have supports the two retained neighbors of the indicated pivot. The ordinary junctions \(X,Y\) have supports \(A,F\) and \(B,E\), respectively. We call a seam pivot selected if its junction is an actual isolate. We sometimes use a junction not present in the set, explicitly as a geometric comparison point.
* With \(b\) selected pivots and \(J=b+\mathbf 1_X+\mathbf 1_Y\) actual doubles, the no-cut count is
\[
  n+1\le\mu(1)=e+(n-6-u-i)+J,\qquad
               e+J\ge7+u+i,\qquad u+i\le b\le4 .                 \tag{1}
\]
Here the indicators mean that the ordinary junctions are actual. In particular a selection exists, and at least \(n-10\) isolates are supported.

Write \(z_j=P_{j-1}P_{j+1}<1\) and \(t_j=2\arcsin(z_j/(2D))\). The common-minimum conclusion of [3145][3145] applies at \(m>\sigma\), including every original fan size. Every selected displacement is
\[
   P_jS_{P_j}=\sqrt{D^2-z_j^2/4}-\sqrt{1-z_j^2/4}=m
                <w:=\sqrt{D^2-1/4}-\sqrt3/2<2\sigma/\sqrt3.       \tag{2}
\]
We use no small-order palette conclusion. Strict increase of the expression in \(z_j\) gives equality of all selected turns. Also, if \(i=0\), some pivot has at least two true leaf mates. Indeed supported minimum pairs are hull sides by the local argument of [3136, §2][3136] when \(D+m<\sqrt3\), as verified just below. At most one mixed minimum occurs per active site, by the mate cone of width \(2\arcsin(1/(2D))<60^\circ\) for distances at most \(w\). Without an active minimum this gives at most \(n\) minimum pairs. By [2787, Theorem A][2787] an active minimum consists of true sibling leaves. The four true leaf counts are
\[
                       (o_1+1,o_2,o_3,o_4+1).                   \tag{3}
\]

For the scale, the active and supported-isolate hull perimeters sum to at most \(2\pi\): their widths in each direction sum to at most two since all cross distances are at most one; integrate over a half-circle as in [3145, §5][3145]. The supported isolates are strictly exposed by their unit disks and contribute at least \((n-10)m\). The active perimeter is at least that of the retained polygon by width monotonicity. Its two ordinary sides have product at least \(p\) by Ptolemy on the crossing terminal diameters and the closing legs of length at most one. Each adjacent span product is at least \(D\sigma\) by Ptolemy on three consecutive diameter edges. Thus
\[
           4\sqrt{D\sigma}+2\sqrt p+15\sigma<2\pi .
\]
This gives \(D<6/5\): the increasing left side at \(6/5\) exceeds \(44/7\), checked by [verify.py](verify.py). Now \(D+m<\sqrt3\) by (2).

## 2. A strict third-length lower bound

We show that
\[
                    D+d>2,\qquad D/d<3/2.                        \tag{4}
\]
In every mask satisfying (1) and the pin-free sibling requirement (3), a selected pivot either has a hidden mate or is incident to an active unit. The census in §6 checks this before applying any equal-turn exclusions. There is also a direct count. Suppose no selected fan is split, so \(b\le3\). With one or two selected pivots, and \(u+i=b\), no unit slot may be missing. A selected terminal pivot \(B\) or \(E\) is incident to a closing leg; if both inner pivots \(C,H\) are selected, their mutual absence of splits leaves both incident to switches. For \(b=1\) or for \(b=2\) with \(u+i=1\), the single omission is terminal by (3), so each selected inner pivot has a distinct incident switch candidate and each selected terminal pivot has its own leg candidate. At most \(b-1\) slots can be missing. With three selected pivots all omissions lie in the one unselected fan. If it is terminal, the other terminal leg and both inner-pivot switch candidates are incident to selections; if it is internal, the two terminal legs are incident and \(u+i\ge2\) by (3). In both cases the missing budget \(b-u-i\) is too small.

Take such a pivot \(U\), and write \(Z\) for its actual selector. For a hidden mate \(V\), we have \(VZ<1\), so \(d\ge VZ\ge D-m>2-D\) by (2). Otherwise let \(UW=1\) be an active unit. The ray \(UW\) lies outside the open angular sector between the extreme mate rays: in the strict convex order the only intervening actives are diameter mates. The ray \(UZ\) bisects that sector. Writing \(t\) for the selected turn gives
\[
\begin{aligned}
 2Dm\cos(t/2)&=D^2-1+m^2,\\
 WZ^2-(2-D)^2&\ge 1+m^2-2m\cos(t/2)-(2-D)^2
                         =\sigma(m^2-\sigma^2)/D>0 .
\end{aligned}
\]
The isolate \(Z\) has just its two indicated unit supports, not \(W\), so \(WZ\le d\). This proves the first bound in (4); \(D<6/5\) gives the second. In particular \(d>4/5\).

## 3. Active contacts

Hereafter a contact means a pair at **third** distance \(d\). For an unmarked nondiameter active pair to be a contact, compare it to each disjoint diameter not crossing it in the strict original polygon. The two exchange diagonals have sum strictly greater than \(D+d>2\); one must be a diameter and the other strictly longer than \(d\), hence a unit or diameter. Count all candidate pairs surviving this necessary test. Neither crossing diameters nor pairs sharing an endpoint impose this test.

Two more filters apply when either all four pivots are selected, or at least three are selected and both closing legs are unit. In either event all four **retained** turns are equal. For the second case, the reflection calculation in [2293, §2][2293] uses just the retained polygon. Equal legs and equal terminal diameters reflect \(A,F\) and \(B,E\) across the perpendicular bisector of \(AF\). For alternating oriented vectors \(v_k=(-1)^{k-1}(P_k-P_{k-1})\), project \(F-A=v_1-v_2+v_3-v_4+v_5\) perpendicular to the mean direction of \(v_1,v_5\). Reflection makes the projection zero, so
\[
 \sin((t_1+t_2-t_3-t_4)/2)
 =2\sin((t_1-t_4)/2)\cos((t_2+t_3)/2).
\]
If only one inner turn differs, the right side vanishes. If only one outer turn differs, the same nonzero sine on the two sides has a multiplier strictly greater than one on the right. Thus equality of three implies equality of all four.

With common turn \(t\), both legs have length \(2z\cos t\), where \(z=2D\sin(t/2)\) is the common span. Since the four turns sum to less than \(\pi\), \(t<\pi/4\), so \(z<1/\sqrt2<d\). In particular remove \(BH,CE\) from the candidate contacts. The leg markings must agree. Also **every clean switch must be unmarked**, where clean means that neither adjoining fan has a hidden mate. Indeed, at a clean marked switch we would have
\[
 8D^2\sin(t/2)^2\cos t=p .
\]
For actual adjacent raw turns \(r,s\) at a switch, the expression is \(8D^2\sin(r/2)\sin(s/2)\cos((r+s)/2)\) and is at least \(p\), by the squared three-step chord formula. It increases strictly in either turn below \(\pi/3\). Since a split exists, at least one original switch has both raw turns at most \(t\) and one strictly smaller, contradicting that equality. This uses the true outside corner at the split. Denote the surviving active contact count upper bound by \(N_A\).

## 4. Mixed contacts and a hidden-mate saving

By [1908, main theorem][1908] and (4), at a site with three contacts considered in angular order, any unit partner of the middle target must be a diameter mate of one extreme. Consequently an active site has at most two **supported isolate** contacts: neither extreme isolate can have a diameter mate. Conversely, at each pin, at most two contact targets can be actives with an isolate unit witness. In particular this applies to the union of the support pairs of the \(J\) actual junctions; let \(c_0\) be the cardinality of that union, counting a repeated support only once.

No hidden mate can contact a pin \(T\). A pin is an isolate, so distances to both extremes of any fan are at most \(d\): neither a diameter nor a unit is possible. The radius-\(d\) disk about \(T\) cuts the fan's radius-\(D\) circle in an arc shorter than a semicircle, since \(d<D\). Both extremes are in this arc, so every strictly intermediate true mate has distance strictly below \(d\) from \(T\). Thus even allowing all other retained actives, each pin costs at most \(2+6-c_0\) mixed contacts.

**Hidden-mate lemma.** Suppose a fan at \(U\) with extremes \(L,R\) is selected by \(Z\). For each strictly intermediate mate \(V\), the only possible isolate at distance \(d\) from \(V\) is \(Z\) itself.

Indeed \(VZ<1\) by strict containment, so \(VZ\le d\). Take any other isolate \(W\). No distance from \(W\) to an extreme can be a diameter, since \(W\) is an isolate. If both are below one, both are at most \(d\), and the same disk-clipping argument gives \(VW<d\). This covers pins, sites supported elsewhere and even a site supported only by another isolate if such cuts were allowed. If both are unit, the near intersection is unique because the other lies farther than one from \(U\); thus \(W=Z\), not a second site.

It remains to treat \(LW=1,\ RW<1\); the opposite case is symmetric. Set \(U=0,\ L=D,\ R=De^{it},\ V=De^{iv}\) in complex coordinates, \(0<v<t<\pi/3\). The ray \(LR\) has direction \(\pi/2+t/2\), and \(LV\) has smaller direction \(\pi/2+v/2\). On the unit circle about \(L\), the open disk at \(R\) of radius one cuts out the open angular interval centered at the ray \(LR\) with half-width \(h=\arccos(LR/2)\). The upper endpoint is the ray \(LZ\), since \(Z\) is on the pivot side of \(LR\). The angular distance from \(LV\) is therefore strictly greatest at \(LZ\), with value \(h+(t-v)/2<\pi\). It follows that \(VW<VZ\le d\). This proves the lemma. The same selector may be charged separately at several mates: each charge is one distinct unordered pair, and no injectivity between different hidden mates is assumed.

Let \(u_*\) be the number of hidden mates whose own pivots are selected. All selectors are supported isolates. The two estimates and the lemma give
\[
                N_{\rm mixed}\le 2(6+u)-u_*+i(8-c_0).            \tag{5}
\]
The saving is per hidden mate, not per selection, and requires no assumption that \(VZ=d\).

## 5. Isolate contacts and the virtual junctions

Every pair of isolates has length at most \(d\) by the no-cut assumption. Write \(t_*\) for the number of actual **terminal** seam selections \(S_B,S_E\). The isolate contact bound used in the census is
\[
\begin{array}{c|c|c}
 X\text{ actual}&Y\text{ actual}&N_{\rm iso}\ \text{at most}\\ \hline
 \text{yes}&\text{yes}&1\\
 \text{yes}&\text{no}&3+i\\
 \text{no}&\text{yes}&7-2t_*+i\\
 \text{no}&\text{no}&8-t_*+i .
\end{array}                                                       \tag{6}
\]
We give the local transfer from [2293, §5][2293] in detail. It uses the six-disk geometry, not the original tree being bare. No change is made to the set of actual isolates, their mutual bound \(d\), or the value of \(d\). In particular no isolate contact multiplicity is inherited from a subset.

**Central comparisons.** The seam junction \(S_U\) is strictly closer to any point of \(K\) than is \(U\). In the unit lens of the two mates, all heights toward the pivot above the mate chord are at most the near junction height, strictly below the pivot height. For neighboring pivots \(U,V\),
\[
                            S_U S_V<2-D<d .                        \tag{7}
\]
For completeness write \(r,s\) for the sines of their half-turns and \(a,b'\) for their inward displacements, even when not selected. Write \(c=\sqrt{1-r^2}, f=\sqrt{1-s^2}\). Their inward bisectors are on the same side of \(UV\) by the crossing of the outer diameters. Expanding with \(2Dac=p+a^2,\ 2Db'f=p+(b')^2\) gives
\[
       (S_US_V)^2=1-p+2ab'(cf-rs).
\]
Now \(c-\sigma/a=\sigma r^2/(c+\sqrt{1-D^2r^2})\le\sigma r^2/\sqrt3\), with the analogous identity for \(f\). The three-step inequality gives \(rs\ge p/(8D^2)\), and \(r,s<1/(2D)\), so \(\sigma(r/s+s/r)\le\sigma(2/p+1)<\sqrt3\). Subtracting products gives \(cf-\sigma^2/(ab')<rs\), proving (7).

In particular \(S_C\) is strictly within \(d\) of every isolate. It suffices to check an isolate supported at \(C\), by the pivot comparison; such an isolate lies on the closed \(C\)-arc of \(K\) bounded by \(S_B,S_H\). Both endpoints are strictly within \(d\) of \(S_C\) by (7). The radius-\(d\) disk clips a unit circle in a short arc, so the whole intervening arc satisfies the strict bound. The same holds for \(S_H\) by reversal.

**Terminal comparisons.** Put \(AB\) horizontal from left to right, with \(C,E\) above and \(H,F\) below. The ordinary junction \(X\) lies strictly above \(AB\), and \(Y\) below. For the first assertion, the cosine of the deviation of \(AF\) from \(AB\) exceeds \(AF/2\), using \(BF\le1\) and \(p>\sigma AF^2\). The corresponding cosine for \(AX\) is at least \(D/2>AF/2\) by \(BX\le1\). If \(AX\) lay on the \(F\)-side or on the line, its angular separation from \(AF\) would then be too small for \(FX=1\). The same argument from \(B\) with \(E\) gives the assertion for \(Y\). At \(A\) the ray \(AS_B\) lies strictly between \(AB\) and \(AX\): it is inside triangle \(ABC\), the angle of \(AX\) is below \(\pi/3<\angle BAC\), and \(CX<1=CS_B\) puts \(AX\) closer in angle to \(AC\). All rays from \(A\) into \(K\) have signed angles in \((-\pi/2,\pi/2)\) by the disk at \(B\).

If \(X\) is actual, \(S_B\) is strictly within \(d\) of every isolate. By the pivot comparison only an isolate \(T\) on the \(B\)-arc from \(Y\) to \(S_C\) needs checking. When \(AT\) has angle no larger than \(AS_B\), the ray order yields \(S_BT<XT\le d\), since \(X\) is actual and is not supported by \(B\). The part with larger angle is bounded by intersections with the ray \(AS_B\) or by \(S_C\), since \(Y\) is below the line. At each such intersection \(W\), \(BW=1\) gives \(AW>\sigma\) by strict triangle inequality, and \(AW\le1\), so \(S_BW=1-AW<2-D\). At \(S_C\) use (7); short-arc clipping proves the assertion throughout. Reversal fixes \(X\) and does the same for \(S_E\).

If \(Y\) is actual and \(X\) missing, an actual \(S_B\) can contact only \(Y\): its partner must be on the \(B\)-arc, with \(S_C\) strictly closer than \(d\) and \(Y\) at distance at most \(d\). Moreover \(S_BY=d\) precludes a single on the open \(A\)-arc between \(S_B\) and \(X\). Its direction at \(A\) would be farther from the negative-angle ray \(AY\) than \(AS_B\) is, giving a distance above \(d\) from \(Y\). Here the \(A\)-arc is the minor unit-circle arc, by intersection of the constraining short arcs. Reversal gives the same restriction at \(F\) for \(S_E\). This argument does not require any other seam to be actual.

**Counting.** Call an arc end controlled if it is an actual isolate or if the comparisons just proved place it inside every isolate's closed \(d\)-disk. For each isolate these disks contain every actual single as well. On an open unit arc with both ends controlled, no single can be an isolate contact endpoint by strict short-arc clipping. With one uncontrolled end only the single nearest that end can be a contact endpoint; with two uncontrolled ends at most the two outermost singles can be endpoints. This follows by clipping between the other known points of the same arc. The two central seam junctions are always controlled and never contact endpoints.

* If both \(X,Y\) are actual, the four seam junctions are strictly within \(d\) of every isolate. Every isolate's closed \(d\)-disk contains all boundary arcs of \(K\) and hence all of \(K\), strictly at interior points. The only possible contact is \(XY\).
* If only \(X\) is actual, every seam is strictly controlled. Allow \(X\), two singles near \(Y\), and the \(i\) pins.
* If only \(Y\) is actual, allow \(Y\) and two places at the two sides of the missing \(X\). At each actual terminal seam, charge the seam and the possible single on its adjacent \(A\)- or \(F\)-arc together to that one place, by the terminal comparison. Each missing terminal adds at most two singles. Include the pins, giving \(1+2+2(2-t_*)+i\) endpoints.
* With both ordinary junctions missing, allow four singles for their ends, the \(t_*\) terminal seams, two singles per missing terminal, and the pins.

In each endpoint count, the number of contacts is at most the number of candidate endpoints by the planar diameter bound (see [1319][1319]); all these distances are among isolates with mutual distances at most \(d\). This proves (6).

## 6. Finite incidence count

The [first checker](verify.py) visits every weak composition \((o_1,o_2,o_3,o_4)\) of \(1\le u\le4\), every choice of \(b\ge u\) selected pivots, and all missing slots among the three switches, two legs and two ordinary junctions. If \(h\) slots are missing, (1) is exactly \(0\le i\le b-u-h\). After the pin-free sibling test the checker verifies the witness disjunction of §2 for **every** surviving mask. It then applies only the common-turn restrictions of §3 before counting. No quotient by reflection or assumption of realizability of a retained mask is needed.

As a separate cardinality check, for each omission vector, \(b,i\) with \(0\le i\le b-u\), put \(s=b-u-i\). Initially the contribution is \(\binom4b\sum_{h=0}^s\binom7h\). Exclude \(i=0\) if (3) has no entry at least two. To count the common-turn filter, sum over the number \(f\) of missing legs, dropping \(f=1\) when \(b=4\). Let \(c\) be the number of clean switches if \(b=4\) or \(b=3,f=0\), and zero otherwise. The remaining contribution per \(f\) is
\[
             \binom4b\binom2f\sum_{k=0}^{s-f-c}\binom{5-c}{k},
\]
with an empty sum zero. These three population counts are **2,343**, **1,812**, and **735**. The masks overcount possible actual configurations, which is harmless for an upper bound.

The active label order starts with \(P_0,\ldots,P_5\) numbered 0 through 5; hidden mates get labels from 6 upward in increasing fan index, then in fan order. Each canonical row lists the omission vector, five-bit active mask (three switches followed by the legs \(AE,BF\)), six-bit junction mask (four pivots followed by \(X,Y\)), pin count, total upper bound, active candidate pairs, pin allowance \(8-c_0\), and isolate bound. Bits start at the least significant and a set bit denotes presence. The [second checker](crosscheck.py) instead traverses all vectors and binary masks before applying (1), constructs the cyclic order separately, and computes the exchange diagonals by sorting four vertices. A disjoint diameter crossing the tested pair imposes **no** condition, whichever diagonal is first in the sorted order.

For each retained mask the sum of the §3 bound and (5), (6) is as follows; the right column is the maximum in the indicated group, not an assertion of attainment.

| Hidden mates | Pins | Masks | Upper bound |
|---:|---:|---:|---:|
| 1 | 0 | 224 | 24 |
| 1 | 1 | 76 | 22 |
| 1 | 2 | 2 | 21 |
| 2 | 0 | 255 | 24 |
| 2 | 1 | 35 | 24 |
| 2 | 2 | 3 | 23 |
| 3 | 0 | 108 | 24 |
| 3 | 1 | 10 | 24 |
| 4 | 0 | 22 | 25 |

The [regression transcript](regression.txt) includes all 33 masks where replacing (5) by the weaker estimate with no \(u_*\) saving would leave an upper bound above 25. For example the mask with one hidden mate per fan, all units and all junctions, and no pins has eight active candidates, mixed allowance \(20-4=16\), and one isolate allowance. Its corrected bound is 25 instead of 29. A weak upper bound is not a realization.

Thus \(\mu(d)\le25\le n\), contradicting \(\mu(d)\ge n+1\). In particular the endpoint \(n=25\) is included. This proves the theorem. \(\square\)

**Reproduction.** Python standard library, assertions enabled. The [replay](replay.txt) includes the histogram and row digest. The two outputs with the rows option must agree byte for byte. The [source roster](sources.tsv) pins the references.

    sha256sum -c 3152.sha256
    python3 -IB verify.py | diff -u replay.txt -
    python3 -IB crosscheck.py | diff -u regression.txt -
    python3 -IB verify.py --rows > direct.txt
    python3 -IB crosscheck.py --rows | cmp - direct.txt

[1319]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[1908]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/golden-ratio-middle-contact-1908/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2293]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/bare-six-vertex-diameter-path-strict-no-cuts-all-orders-2293/theorem.md
[2787]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[3136]: https://github.com/blakestone-x/math/blob/3607729f1e6d57afb2cc3a8403487da30f3e1146/Erdos-132-convex-lattice/connected-six-full-rarity-3136/theorem.md
[3145]: https://github.com/blakestone-x/math/blob/fbaca48d6d2ee5d8c589f61be3e9009dd8c17238/Erdos-132-convex-lattice/three-pins-short-six-3145/theorem.md
