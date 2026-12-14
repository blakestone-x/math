# Retained eight, no cut and at least two pins at order 22: every normal span and decoration (3038)

Let \(S\) consist of 22 distinct planar sites. A length is **rare** if at most 22 unordered pairs realize it. Normalize the largest two lengths to \(D>1\) and one. Suppose the diameter graph apart from isolates is one tree. Keep only the two extreme mates in each original diameter fan, obtaining the retained path \(P_0,\ldots,P_7\). The \(u\) suppressed strictly intermediate mates are true leaves; all original sites and pairs, including these leaves, are counted. A cut is a unit pair of diameter-isolates. A pin is an isolate with no unit partner.

**Theorem.** Suppose there is no cut, there are at least two pins, and
\[
        m:=\min_{X\ne Y}|X-Y|\ \ge\ w/\sqrt2,\qquad
        w:=\sqrt{D^2-1/4}-\sqrt3/2 .
\]
Then there are two different rare lengths. This includes \(m=D-1\) and all of \(m>D-1\), without any assumption on the original omitted leaves or selected spans.

The short band \(m<w/\sqrt2\), zero or one pin, and cut cases are not assertions of this packet. The exact proof below counts the 22 original sites. The geometry and directed interval engine are adapted from [2933] and [2891], **not** their order-21 conclusions. No result on a subset of 21 sites is used.

## 1. Exact original scale and occupancy

Assume failure. The diameter is rare; every other original label has at least 23 pairs. Eleven or more labels would require \(7+10\cdot23>231\) pairs. By [2949] there is an actual selected seam: an original isolate unit from the two extreme diameter mates of an internal pivot. By [2946, §§2,5][2946] there are exactly ten labels and every such selecting displacement is
\[
          q=m>1/13,\qquad D-1<m<w,\qquad D>1.0673>16/15 .
\]
Thus \(w/\sqrt2\le m\le D-1\) is excluded before the chart, including both endpoints; \(w<2(D-1)/\sqrt3\) follows from \(w^2+\sqrt3 w=D^2-1\). By [2199] the third largest label \(d\) satisfies \(d^2>2-D^2\).

Use the original order and positive disk arcs of [2265, §§1–2][2265], before that paper's separate minimum hypothesis. An intermediate true leaf cannot support an isolate: the isolate's unit disk covers both extreme mates on the short fan arc of their common \(D\)-circle, and a strictly intermediate point lies strictly inside that disk. The retained extreme mates survive unchanged. There are six internal double junctions with support pairs \((P_{j-1},P_{j+1})\), \(1\le j\le6\), and two ordinary double junctions with support pairs \((P_0,P_7),(P_1,P_6)\). These eight seats exhaust all double-supported isolates, one actual site at most per seat, and there are no triple supports. Five original switches and the two closing legs \((P_0,P_6),(P_1,P_7)\) exhaust the active unit candidates. Switches at split fans use the actual raw spokes.

Write \(i\) for the true pin count, \(B=14-u-i\) for supported isolates, \(b\) for the number of internal selections, \(J\) for all actual doubles, and \(e\) for the actual active units. Since no isolate supports another,
\[
 \begin{split}
 23&\le\mu(1)=e+B+J,\qquad e\le7,\qquad J\le\min(B,b+2),\\
 2&\le i\le I:=\min(5,e+J-9-u,14-u-J),\\
 u+i&\le b\le5,\qquad 0\le u\le3,\qquad J\ge4+u .
 \end{split}                                                     \tag{1}
\]
Here the upper bound on \(b\) follows because a four-run of actual selected internal pivots is impossible by [2835] with the original ten labels and common \(q>1/13\); in particular all six cannot occur. Formula (1) includes the bare case \(u=0\), all split arrangements, and all pin counts compatible with the original masks.

## 2. The signed angle roster

Write \(V_j=(-1)^j(P_{j+1}-P_j)/D\) as a complex unit direction, \(V_0=1\) by rotation. The successive bearing turns are \(2a_1,\ldots,2a_6>0\) after reflection. Put \(\tau=\arccos((D+1)/(2D))\), \(\psi=\arccos(1/D)\). The adjacent Ptolemy products and closing-leg debit [2849, §1][2849] give \(a_ja_{j+1}\ge(\tau/2)^2\) and \(2\sum a_j+2\psi\le\pi\). Thus \(6\tau+2\psi\le\pi\), so \(D<1.143,\ m<w<.162,\ D+3m<\sqrt3\). Each retained and raw half-turn lies strictly between \(.032\) and \(.49\) by its span being at least \(m>1/13\) and below one. The companion roster checks these scalar guards.

Use all positive compositions of \(6+u\) raw half-turns into six groups; each retained half-turn is the sum in its group. This includes multiple omissions at one pivot and omissions at either end. For the five actual switches the two raw half-turns \(s,t\) are the last of the preceding group and the first of the following. The opposite chord has square
\[
                  D^2-8D^2\sin s\sin t\cos(s+t).
\]
The product increases strictly in both angles on the physical band, by the signs of \(\cos(2s+t)\) and \(\cos(s+2t)\). Equality to a unit chord defines the decreasing complementary involution. As in [2832, §2][2832], with \(z=\sin s,\ K=(1-D^{-2})/(8z),\ H=1-z^2-2Kz\), the smaller-root formula for the complementary \(\sin^2t\) is \(2K^2/(H+\sqrt{H^2-4K^2})\). It increases with \(D\) and decreases with \(s\). Use the two outward corners, leaving an unavailable end broad. If a nonexistent upper root has discriminant enclosure straddling zero, either the lower denominator is nonpositive and the end is left broad, or its upper enclosure reaches beyond the physical cap as in [2832]: then \(K>(1-z)/2,\ H<1-z,\ 2K^2/H>(1-z)/2\) with \(z<.48\) at clipped corners. Unmarked switches keep the necessary at-most-unit inequality and the original nonunit role.

The near circle intersection gives \(m=\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}\) for selected span \(x\). This is strictly increasing in \(x\), so the selected full groups have a common half-turn \(T\); \(x=2D\sin T\). The checker imposes **no lower bound \(T\ge\tau/2\)**. It includes \(x^2<D(D-1)\), equality and \(x^2>D(D-1)\). A marked switch is an odd signed edge, a selected singleton an even tie to \(T\). A parity conflict fixes the component at the unique complementary fixed point \(\tau/2\). An absent switch is impossible if its ends are opposite signs in one component or both fixed. A selected split obeys its full sum equation, not a singleton tie. Eliminate a representative from the splitting list only if it occurs once in one remaining selected sum, is absent from the other remaining selected sums, and is not the common representative. The omitted variable is recoverable in reverse elimination order; all interval contractions still retain the original variables and constraints.

When both closing legs are unit, set \(R=V_1-V_2+V_3-V_4+V_5\). Then \(|1-R|=|V_6-R|=1/D\), \(V_6\ne1\), whence \(V_6=R^2/|R|^2\) by reflection. Here \(0<R_x\le1\) by \(|1-R|<1\) and \(P_1P_6\le1\); \(0<R_y<1\) follows from \(\arg V_6\in(0,\pi)\) and the first norm. This contracts the last retained angle via \(V_6/V_5\) only when division is certified. No bare or all-marked regularity is assumed.

Path reversal reverses all six groups including their raw orders, the six internal bits and the five switch bits. It keeps both ordinary bits fixed and interchanges the two closing bits. Retain the smaller chart name. The Python two-sheet enumeration independently checks the graph roster against the Node traversal. Pre-parity counts by \(u=0,1,2,3\) are \(525,696,339,56\); \(314,196,33,0\) are impossible absent switches. The remaining 1,073 charts consist of \(211,500,306,56\) by omission count, \(583,454,35,1\) in dimensions one to four including \(D\), and \(913,142,17,1\) at caps \(I=2,3,4,5\). Both enumerations give the same sorted-name digest.

## 3. Original contact and boundary tests

By [2787 A][2787] there are at most \(u\) active minima: each is a consecutive true sibling pair and no pivot in this tree retains two true leaves. By [2849] the active–isolate minima form a matching, including those at pins and omitted leaves. By the local normal and boundary facts of [2249, §2][2249] at \(D+3m<\sqrt3\), minima between supported isolates lie on their strict convex hull cycle, and any pin has at most three supported minimum neighbors. Use the conservative bounds
\[
 G_i=3i+\binom i2=(0,3,7,12,18,25)_i
\]
for isolate–isolate minima touching a pin; this needs no assumption that two pins cannot meet. Let \(M\) be the number of mixed minima and \(f\) the number of nonminimum supported hull sides. Then
\[
 23\le u+M+B-f+G_i,\qquad M\ge9+i-G_i,\qquad
 f\le u+G_i-i-1 .
\]
The last bound uses \(M\le8+u\). The mixed minimum lower bound decreases in \(i\); substituting \(I\) only weakens it. Subtract the \(2+u\) true leaves for the necessary number of internal partners. A nonselected internal pivot is available only if its half-turn is strictly below \(T\): the two extreme unit disks constrain an isolate at radius \(m\) to a cone of half-angle \(T\) about each mate ray. Equality would force a genuine selected seam. Each selected pivot already has its own match. If \(T<\tau/2\), adjacent eligible pivots cannot both pay by the product bound, so a path independent-set count respecting actual selections is valid. Inconclusive comparisons are allowed.

Measure all \(8+u\) original actives and the \(J\) actual double junctions. Consecutive measured junctions in supported cyclic order partition the supported hull cycle into disjoint intervals by the positive disk arc order [2265, §2][2265]. A fully minimum interval with endpoints \(Y,Y'\) requires at least \(\lceil |Y-Y'|/m\rceil-1\) intermediate sites. There must be at least \(J-f\) such intervals when this is positive. Charge only the cheapest necessary ones against \(22-(8+u)-i-J\) unmeasured supported sites. Allowing all \(0\le i\le I\) in this test is a relaxation. The inherited optional minimum-component subtest with allowance at most three is inactive: \(u-I+G_I-1\ge4\) for \(I\ge2\).

## 4. Rank and completion proof

The coordinate and interval procedures here are the local ones of [2891, §§2–4][2891] and [2933, §§2–3][2933] applied on the original raw groups. Compute path positions by alternating sums of \(DV_j\). At a split pivot accumulate the raw angle rotations around its actual center to place each true leaf. For each internal selection shift its pivot by \(q\) on the mate-ray bisector. In the two ordinary gaps the named center pairs \((0,7),(1,6)\) are oriented opposite their counterclockwise boundary sides; use the inward unit-circle root from the actual positive disk arcs [2265]. Global differences and rotated relative-frame sums both enclose the same distance, so their intersection retains it. Every diameter and unit incidence among measured sites has been named, and every other measured pair is at least \(m\) and strictly below one. A known selecting displacement is already included as \(q\).

There are exactly eight labels below one. Use squared-distance brackets, greedily taking disjoint brackets in increasing upper-end order. More than eight are impossible. Eight from measured pairs locate all eight labels in order. With seven, a strict factor-two length gap between consecutive disjoint brackets forces the missing rank into that gap, by [1319] applied to original rich lengths; two such gaps are impossible. The first-rank squared factor \(2+\sqrt3<3.7321\) is used there only when the forced gap places the missing rank after the first observed one. If the missing rank is still unlocated, the optional insertion test tries **all eight** ordered positions, including the ends; skipping this test retains the box. No unseen position is assumed to be populated on the basis of a subsystem. Successive original squared labels obey \(L^2\le\max((2+\sqrt3)\lambda^2,4\lambda^2-m^2)\) by [1319]; the checker rounds the first constant upward and uses \(1.932>\sqrt{2+\sqrt3}\) for the initial length ratio. It retains the strict third-rank guard of §1.

There remain \(N=22-(8+u)-J\) unmeasured isolates. For each of the first up to three genuine selected pairs separately, put \(Y=0,\ U=-qv\), where \(Y\) is the measured isolate and \(U\) its pivot. The two actual unit-support disks give the radial condition [2695, §§1–2][2695]
\[
 H=(D^2-1-q^2)/(2q)>0,\quad 2H(W\cdot v)\ge |W|^2,\quad
 WU^2\ge q^2+(1+q/H)WY^2 .
\]
In particular \(WU>WY\). Each unmeasured isolate has an ordered pair of original nondiameter ranks and one of the two signed circle intersections, allowing tangency. Distinct actual sites cannot occupy the same signed slot. All such compatible slots are retained. The isolate anchor in each pass has index \(\mathrm{active}+\mathrm{which}\), following the same selected list as the pivot.

Optional sites have at most one active unit support, since all doubles are already measured. They have no isolate unit partner and no hidden-leaf unit partner. Each has at most one mixed minimum by the original matching. Enforce a forced slot only if its eligible rank mask is a singleton. The optional graph joins any two slots whose outward distance mask permits a subunit length. Every genuine completion supplies a clique of size \(N\); degree cores, greedy independent classes and the bounded clique recursion preserve it. Running out of clique fuel returns inconclusive, not an exclusion.

Each independent class supplies at most one site, so at least \(N-I\) classes must allow active support. To bound mixed minima optimistically count all actives with a possible measured match, then match independent classes to still-uncounted actives via possible optional minimum masks. The genuine matching cannot exceed this bound. For each of the nine nondiameter labels, count all eligible measured pairs and score an optional site by twice its eligible measured degree (at most one for unit) plus the eligible optional degree capped by \(N-1\) and the number of compatible independent classes. Take maxima within classes, sum the best \(N\), divide by two and round down. Adding the measured count gives an upper bound for the original multiplicity, because optional–optional pairs of any actual completion contribute twice before division. Require at least **23** pairs for each nondiameter label. No smaller population quota is used.

## 5. Replay and scope

The exact public kernel is [2933/verify-normal.js][kernel]. The full line changes are in `source-delta.diff`: altered header and pin table, true supported and optional counts, original rich threshold 23, deletion of the wide-span floor, all four raw composition sizes, actual mask filters and caps, and the two roster assertions/digests. The companion Python enumeration adapts the [two-sheet roster][priorroster] to independent literal pin counts before evaluating the cap formula. These source pins, together with the geometric inputs, are in `antecedents.tsv`.

The grid is \(2^{-23}\); integer products use exact shifts including BigInt for large operands, division and square root have corrected integer bounds, sine uses the alternating series through degree eleven with one grid unit upper remainder through \(1.572\), and inverse sine is checked against directed sine on the clipped physical band. Floating inverse-sine guesses only seed checked bounds. Interval comparisons discard a box only by a necessary condition. Both closed children are searched when splitting. A width stop, depth limit or per-chart visit cap reached on an undecided box is a recorded blocker and fails the replay.

    sha256sum -c 3038.sha256
    python3 -IB roster.py | diff -u roster.replay.txt -
    env -u NODE_OPTIONS -u NODE_PATH node --max-old-space-size=192 verify-normal.js | diff -u normal.replay.txt -

The full traversal visits **234,761 boxes**, maximum depth 22, with **zero unresolved** across all 1,073 charts. The transcript includes the SHA-256 of the ordered per-chart traversal records. This is an original order-22, no-cut, multipin exclusion in the stated minimum band, not an unrestricted order-22 theorem.

[1319]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[2199]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[2249]: https://github.com/blakestone-x/math/blob/142b8a38a600782577065ec4c939a86139518692/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2695]: https://github.com/blakestone-x/math/blob/1df88bc60e5b94d3b36742e90f04faf3f7e1d1c0/Erdos-132-convex-lattice/twentyone-selected-seam-radial-gap-2695/theorem.md
[2787]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[2832]: https://github.com/blakestone-x/math/blob/073b39ab8612faa8204886a46186bca286defa75/Erdos-132-convex-lattice/n21-bare-p8-no-cut-2832/theorem.md
[2835]: https://github.com/blakestone-x/math/blob/7d9ad96abf334997b3dcfe7ca163d3053887ac63/Erdos-132-convex-lattice/four-seam-run-sharp-fourteen-synthesis-2835/theorem.md
[2849]: https://github.com/blakestone-x/math/blob/21566dda63a1ea2a9e77cf4dfeb414da819c5d4a/Erdos-132-convex-lattice/connected-long-mixed-matching-2849/theorem.md
[2891]: https://github.com/blakestone-x/math/blob/6b48a1d0bafad6cb2b70f9f85acac71386c218b8/Erdos-132-convex-lattice/n21-retained-p8-three-omissions-no-cut-2891/theorem.md
[2933]: https://github.com/blakestone-x/math/blob/2dd3445316b40dc6e360c12e63b28a81c0371f99/Erdos-132-convex-lattice/retained-p8-two-omissions-one-pin-2933/theorem.md
[kernel]: https://github.com/blakestone-x/math/blob/2dd3445316b40dc6e360c12e63b28a81c0371f99/Erdos-132-convex-lattice/retained-p8-two-omissions-one-pin-2933/verify-normal.js
[priorroster]: https://github.com/blakestone-x/math/blob/2dd3445316b40dc6e360c12e63b28a81c0371f99/Erdos-132-convex-lattice/retained-p8-two-omissions-one-pin-2933/roster.py
[2946]: https://github.com/blakestone-x/math/blob/4542eb9ce520bd9e2eaee64645f421f5c3096495/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[2949]: https://github.com/blakestone-x/math/blob/585a942ac7d5a92ca35e6b0deb41fb8307b18a1c/Erdos-132-convex-lattice/beyond-order-21-original-seam-presence-2949/theorem.md
