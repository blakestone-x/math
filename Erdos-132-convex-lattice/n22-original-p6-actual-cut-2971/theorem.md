# The original connected retained six-path with an actual cut at order 22 (2971)

**Theorem.** Let \(S\) be 22 distinct Euclidean planar points. Normalize its largest two distinct realized distances to \(D>1\) and one. Suppose that the original diameter graph apart from its isolated vertices is one tree, and that suppressing its strictly intermediate diameter mates leaves the six-vertex path \(P_0P_1\cdots P_5\). If there is an actual unit pair of diameter-isolates, then two distinct realized distances each occur on at most 22 unordered pairs of \(S\).

A suppressed mate is an original true leaf strictly between the two extreme incident diameter mates in a fan, not an endpoint of the retained path or of that fan. A **cut** here is an actual unit pair of diameter-isolates. No site is removed from the problem, and no smaller-order rarity or richness is used. The result covers the bare and every decorated retained six-path with a cut, not the no-cut case, other retained orders, or unrestricted order 22.

## 1. Population, actual cut ledger and angular scale

Suppose the conclusion fails. For an original realized length \(r\) let \(\mu(r)\) count its unordered pairs. The diameter is rare by the planar diameter bound (also the assumed tree has at most 21 edges), and every other realized length occurs at least 23 times. There are at least five diameter edges, so eleven or more ranks would require
\[
  5+10\cdot23=235>\binom{22}{2}=231
\]
pairs. There are at most ten actual ranks, without padding. By [2199], the third-largest distance \(d\) satisfies \(d^2>1-p\), where \(p=D^2-1\). Write \(m\) for the actual minimum and put
\[
 \sigma=D-1,\qquad w=\sqrt{D^2-\tfrac14}-\tfrac{\sqrt3}{2},
 \qquad p=w^2+\sqrt3w .
\]

Let \(u\) count the suppressed original leaves. The four strictly positive retained turns are the four alternating fan groups, in the lifted diameter word of [1867] and [1960]. A group of size \(s\) comprises \(s\) original positive turns and contributes \(s-1\) intermediate true leaves. There are \(6+u\) actives, \(16-u\) original isolates, three unlike-group switch marks, and one closing ordinary jump occupied by cuts. The lone jump supplies no ordinary active unit legs. The switch candidates are the actual original three-diameter endpoint pairs across the last turn of one group and the first of the next; no mark is transplanted to a retained endpoint.

On its pivot's \(D\)-circle an intermediate leaf lies strictly inside the short arc between the extremes. For any point in the intersection of the six retained unit disks, its own unit disk contains both extremes of that fan. On the pivot's diameter circle it cuts out one short arc containing the whole shorter intervening arc, so the intermediate mate is strictly inside its unit disk. Equivalently, the omitted mate's unit disk contains the entire reduced six-disk intersection strictly. In particular omitted mates do not supply isolate unit contacts. All six retained active disks have positive exposed arcs in their intersection by the order-neutral outside-witness argument of [2249, §1]; the intersection has interior since the midpoint of two distinct isolates is strictly inside each disk. The arcs run in retained center order. A two-support isolate without an incident cut therefore uses consecutive retained boundary centers by [1867] and [1960]. Neither ordinary shore supplies one: an actual cut has the two ends of that active gap on opposite sides, and both disjoint unit contacts would have to cross the cut. The four remaining spots are exactly the internal retained pivot seams, using the two retained diameter mates.

For a pivot \(P_i\) the two extreme mates have distance \(z_i<1\), since they lie in the same side-chain of an actual cut's unit lens ([1960, §1]); the same applies to every original splitting turn chord. Its only possible selecting isolate \(Y_i\) is the near intersection of the two unit circles, with displacement
\[
 q_i=\lvert P_iY_i\rvert
 =\sqrt{D^2-z_i^2/4}-\sqrt{1-z_i^2/4}\in(\sigma,w).
\]
The far intersection is farther than one from \(P_i\). The near point is strictly inside the angular wedge between the two spokes. A segment from a point inside this wedge cannot cross both of its boundary rays in their interiors, so \(Y_i\) cannot be an endpoint of an actual cut, which would cross both spokes. Distinct selected pivots have different support pairs; a merger would give a noncut isolate three active unit supports, forbidden by [1867] and [1960]. Thus the \(j\le4\) selected sites are exactly the noncut doubles, and are distinct original sites.

Let \(i\) count pins (isolates without any unit contact), \(g\ge1\) count actual cut-graph components, and \(k\) count missing original active switch marks and missing occupied-jump outer arms. The original [1960, (1)] identity, with one occupied jump and one nonstar component, is
\[
 \mu(1)-22=j+1-g-i-u-k .
\]
In failure,
\[
                    j\ge g+i+u+k,\qquad i+u\le3.            \tag{1}
\]
In particular an actual selected seam exists and \(m<w\). By the original connected transfer [2946], all ten ranks actually occur and every selected displacement strictly exceeds \(1/13\). Below we justify that they have one common value, the original minimum, independently of the 21-site short counts.

Fix any actual cut. The cut order of [1960, §1] puts all retained angular turns and the two end turns to this cut in a common half-period. In each of the first and last two-turn retained windows the first and third directed diameter vectors exchange heads into one true middle diameter and one length at most one. Their sum thus has norm at most \(D+1\), so each window costs at least \(2\tau\), where \(\tau=\arccos((D+1)/(2D))\). At each end, the exchanged heads of the terminal diameter and the chosen cut give lengths at most one because the cut endpoints are isolates. The sum has norm at most two, so each of these turns costs at least \(\gamma=\arccos((3-D^2)/(2D))\). The retained order preserves the terminal spokes and takes a subsequence of the original directed word. Thus
\[
 4\tau+2\gamma\le\pi,\qquad D<1.172,\qquad w<.195.          \tag{2}
\]
Both angle functions increase with \(D\) in this range and any physically possible \(D\) has their cosine arguments in range. At \(D=1.172\), the lower bounds \(\tau>.385,\gamma>.803\) give \(4\tau+2\gamma>22/7\); the rational comparisons in [scales.py](scales.py) prove these and the subsequent decimal bounds. The actual total of the four retained turns, denoted \(\Theta\), satisfies \(\Theta+2\gamma\le\pi\).

In the bare case [2106, Theorem 1] applies: \(D<5/4\), \(m<w\), no two leaves share a mate, and supports include cut-only partners. Thus \(i=0\) would already yield the second rare length \(m\). With \(u=0\) we therefore have \(1\le i\le3\); \(j=2\) forces \(g=i=1,k=0\).

## 2. The original minimum and the special cycle branch

The pointwise comparisons in [2106, §1] imply that the only active pairs of length at most \(w\) are sibling leaves. A minimum sibling pair must be consecutive on its pivot circle: the whole fan is in a short arc (all pairs of mates have distance at most one on a circle of radius \(D>1\)). Intervening mates therefore give smaller gaps. Each retained pivot has at most one retained leaf mate and every other leaf at that pivot is counted in \(u\). There are at most \(u\) minimum sibling pairs, and with \(u=1\) a sibling pair needs a terminal split.

Suppose first \(m<\sigma\). No minimum pair is mixed, since an isolate at distance \(m\) from an active would be farther than one from its diameter mate. The \(B=16-u-i\) supported isolates are in strict convex position, even if some are supported only by another isolate. Indeed if \(R\) is a unit partner of \(Z\), all isolates lie in the unit disk at \(R\), so the outward unit normal \(N_Z=Z-R\) satisfies
\[
       N_Z\cdot(Z-W)\ge \lvert Z-W\rvert^2/2>0
\]
for every other isolate \(W\). By (2), \(D+3m<1.688<\sqrt3\); the local normal arguments of [2249, §2] therefore apply verbatim before its own order-specific counts. Supported minimum pairs are boundary edges, a pin has at most three supported minimum contacts, and the pins attaining three are independent in the pin minimum graph. For \(i\le2\) this gives
\[
 \mu(m)\le u+(16-u-i)+3i+\binom i2
          =16+2i+\binom i2\le21.
\]

For \(i=3\), (1) gives \(u=0\) and \(B=13\). A full minimum boundary cycle would contain the ends of any actual cut. At every cycle vertex, the directions to both adjacent minimum neighbors lie within angle \(\arccos(m/2)\) of its unit-support direction, by the containing unit disk. Thus every exterior turn is at least \(\alpha=2\arcsin(m/2)\). Follow the shorter cycle path between the selected cut ends; it uses \(s\le6\) edges. Any two of its edge directions \(r\) steps apart have smaller angular separation at least \(r\alpha\): both arcs in the cyclic list of all directions contain at least \(r\) turns. As in [2267, §4], summing scalar products bounds the squared endpoint distance by
\[
 m^2\left(s+2\sum_{r=1}^{s-1}(s-r)\cos(r\alpha)\right)
 =4\sin^2(s\alpha/2).
\]
The identity is the finite geometric sum using \(m=2\sin(\alpha/2)\). Since \(m<.172<2\sin(\pi/36)\), the bound is strictly below one for \(s\le6\). Hence there are at most twelve minimum pairs in \(B\). If the minimum graph on the three pins has \(e\) edges, its vertices with fewer than three supported contacts cover those edges, and at least \(\max(0,e-1)\) such vertices are needed (for \(e=2,3\), at least one or two respectively). Therefore all pairs involving pins number at most \(9+e-\max(0,e-1)\le10\). We obtain \(\mu(m)\le12+10=22\), again a contradiction. This excludes \(m<\sigma\) without importing the twelve-vertex case's population bound.

It follows that \(m\ge\sigma\). The identity \(p=\sigma^2+2\sigma=w^2+\sqrt3w\) gives \(w<2\sigma/\sqrt3<\sqrt2\,\sigma\), so the common-minimum part of [2946] applies: all \(q_i=m>\sigma\), strictly; the original boundary case \(m=\sigma\) cannot fail. Alternatively, the original short count gives the same conclusion directly. The graph on \(16-u\) isolates with lengths at most \(w<2m/\sqrt3\) is straight-line planar (intervening points on edges or crossing diagonals force length at least \(2m\) or \(\sqrt2m\)); at least \(16-u-i\) of its vertices are exposed. It has at most \(29-2u+i\) short edges. Each active has at most two short isolate neighbors by the open \(30^\circ\) cone of [2106, §1] and the comparison
\[
 (w-m)^2+4w^2\sin^2(15^\circ)<m^2 .
\]
At most \(u\) short sibling pairs occur: a skipped mate would give an endpoint chord at least \(2m\sqrt{1-m^2/(4D^2)}>w\). The total is at most \(41+u+i\le44<46\), so there cannot be two distinct short rich ranks. The displacement is strictly increasing in \(z_i>0\); therefore all selected turns are equal. The bounds \(1/13<m=q<w<.195\) also give \(D>1.0673\) by the exact scale comparisons.

Two original minimum guards are needed in the decorated charts:

* For \(u=1,i=0\), no pin terms occur. Each of the seven actives has at most one mixed minimum contact by the open cone. The supported-isolate minimum graph has at most fifteen edges, all boundary edges: the boundary normal argument of [2249, §2] only requires \(D+m<\sqrt3\), valid from (2). Since the sole possible sibling pair adds at most one, richness \(\mu(m)\ge23\) forces that actual sibling pair, all seven mixed contacts, and the full fifteen-edge boundary cycle. Thus the split is terminal. Its shorter path between the true ends of a cut has at most seven edges, not eight. The preceding angular argument with \(s\le7\) now yields \(m\ge2\sin(\pi/42)>.149\). These are exactly the membership guards for the cycle-tagged rows of [2729, §§2–4]; rows without the tag are only enlargements of their source cases.
* For \(u\in\{2,3\},i=0\), without an actual minimum sibling pair there are at most \(16-u\) supported minimum boundary edges and \(6+u\) mixed minimum pairs, totaling at most 22. Thus an actual consecutive pair of leaf mates has chord \(q=m\). Eligible raw gap indices are precisely those of [2733, §3], lying between two intermediate leaves or between an intermediate leaf and an actual terminal retained leaf.

These guards refer to the original active and inactive vertices, not a retained subset or a new short rank.

## 3. Exact chart coverage and changed population tests

The four pinned predecessor manuscripts give the local coordinate and chart derivations named below. We use those derivations, not their conclusions at smaller order. All inputs to their chart construction have been established above at order 22. An original switch across the two bordering raw full-angle turns \(x,y\), last of its first group and first of its next group (entire retained turns only for unsplit groups), has chord square \(D^2-H(x,y)\), with
\[
 H(x,y)=8D^2\sin(x/2)\sin(y/2)\cos((x+y)/2)\ge p.
\]
It is marked exactly when \(H=p\), and the physical turns lie in \((0,\pi/3)\), where \(H\) increases in either variable. Its complementary-turn quadratic uses the smaller physical root, with outward enclosures and no additional equalities. All angular roots and box caps are as in the pinned scripts.

* **Bare, \(j\ge3\).** By (1), \(i\ge1\) and there is at most one missing original mark for \(j=3\). Reversal and equality of the three selected turns give the \((x,y,x,x)\) and \((x,x,x,y)\) words with respective \(H(x,y)=p,\ y\le x\) and \(H(x,x)=p,\ y\ge x\); in each, the two repeated hinges must both be marked. Four selections give all \(x\) and \(H(x,x)=p\). These are exactly the three rows of [2720, §§3–4].
* **Bare, \(j=2\).** Here all three marks occur. Strict hinge monotonicity gives alternating \(x,y,x,y\). The equal case allows all six possible selected pairs; the unequal case is one parity, represented by pivots 1 and 3 up to reversal. These are the seven rows of [2724, §§2–4]. The original two selected points are both noncut.
* **Exactly one omission.** There are two possible split positions up to reversal (a terminal or an inner group). For \(j=2\), (1) forces \(i=k=0\) and the true cycle constraints above; for \(j=3\) at least two switch marks occur and a missing mark requires \(i=0\); for \(j=4\) there are at most two missing marks with the same original inequalities. Consequently the terminal/interior, first/middle/last mark and sibling roles are literally the 15 rows of [2729, §3], with their original cycle flags and true closing supports. That classification's proof only uses these flags, hinge monotonicity, original three-switch mark equations and the actual equal selected turns.
* **Two or three omissions.** By (1), \(u=2,j=3\) and \(u=3,j=4\) force all three marks and \(i=0\). In \(u=2,j=4\) at least two marks occur, and if one misses then \(i=0\). The compositions of \(4+u\) positive raw turns into four groups, the selected rows, the three mark bits and the real sibling gap when forced are therefore exactly those of [2733, §3]. Reversing the path reverses the four groups and three mark bits and maps a one-based sibling index \(r\) to \(5+u-r\). The checked 68 rows are this same complete roster; when the all-three-mark \(u=2,j=4\) row does not force a sibling, no sibling hypothesis is imposed.

In each box only actual forced low pairs are counted as low; all other pairs may contribute a low interval only if strictly below one. Nine disjoint low intervals are impossible. Eight pin the full eight-label original low palette. Among the true low ranks and one, the next-rank bound of [1319] uses only richness of the current rank; it applies here with floor 23, and the outward constants \(3.7321>2+\sqrt3\) and \(1.932>\sqrt{2+\sqrt3}\) are unchanged. No approximate equality merges distinct ranks.

Let \(P\) be the list of measured original vertices (retained vertices, all omitted true leaves, and the selected sites). All \(N=22-|P|\) remaining sites are isolates. With first true selected pair \(U,Y\), the exact radial identity of [2695, §1] is local: for any other unmeasured site \(W\), \(UW>YW\) and \(UW-YW\le q\). Indeed the unit contacts \(WL,WR\le1\) to the two mates suffice for the first displayed case of the squared-difference identity in that section. No order-21 radial word or population bound is used. Also \(YW<1\) since \(Y\) is noncut. With all eight low ranks pinned, each remaining site is a true ordered radius pair and a sign of a circle intersection. This is an injective choice of candidate slots for distinct actual points, including tangencies (duplicates only overcount). Actual unmeasured sites form an \(N\)-clique in the compatibility graph and contain an actual cut. Degree pruning and proper greedy coloring only overestimate that clique. At each candidate and each rank, the doubled score counts up to twice the eligible measured contacts plus its eligible independent color classes, capped by \(N-1\). The largest \(N\) class maxima give an upper bound on the doubled contribution of unmeasured pairs, to which all possible measured pair contributions are added in the original manner. Every nondiameter rank must reach 23 on the full 22-site set.

In the bare two-selection script the incomplete palette atlas of [2724, §3] remains valid without selecting any subset. If five to seven low lengths are pinned, each site has either two known-radius contacts among the six or eight measured anchors specified there, or one unknown radius witnessed by three distinct, necessarily noncollinear anchors. Two-circle and signed circumcenter slots cover these cases. The latter determinant has magnitude at least \(m^3/2\), since the triangle's side lengths are at least \(m\) and its circumradius is at most one. Equal coordinate intervals are merged only when their diameter is strictly below \(m\); each survives or fails the same membership tests by its coordinates and can represent at most one actual site. The allowable unknown-label interval stabbing and the possible-cut check still are relaxations, but now fourteen unmeasured sites rather than thirteen must fit, so degree pruning preserves every vertex of an actual fourteen-clique. This partial atlas uses no rank multiplicity and retains an over-budget witness list instead of rejecting it.

## 4. Frozen replay, limits, and antecedents

The four checked sources are exact public earlier geometry sources with only these functional changes: the full and partial populations use \(22-|P|\) in place of \(21-|P|\), and the pinned-rank floor is 23 in place of 22. Each source has an additional order-22 header note. The complete [source delta](source-delta.diff), immutable public sources in [antecedents.tsv](antecedents.tsv), and [summary](summary.txt) give exact provenance. No geometric test, chart roster, root interval, cutoff, role, or arithmetic primitive was otherwise altered. Each unresolved interval splits into both closed children. A depth, size, or resource cutoff is reported open, never treated as rejection. The exact replays have 3, 7, 15 and 68 charts (93 total), 102,293 visited boxes and zero open leaves.

Run the standard Node checkers in a directory containing their corresponding replay files:
~~~sh
set -o pipefail
python3 -B scales.py | diff -u scales.txt -
for case in bare-many bare-two one-omission multiple-omissions; do
  node "verify-$case.js" | diff -u "replay-$case.txt" - || exit
done
~~~
This establishes precisely the stated actual-cut original connected retained six-path sector at 22 points. It neither imports a no-cut result nor advertises an unchecked closure for another order or another original geometry.

[1319]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[1867]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/second-distance-occupancy-defect-1867/theorem.md
[1960]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[1960, §1]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[1960, (1)]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[2106, Theorem 1]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md
[2106, §1]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md
[2199]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[2249, §1]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[2249, §2]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[2267, §4]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/n20-bare-six-vertex-diameter-path-all-cuts-2267/theorem.md
[2695, §1]: https://github.com/blakestone-x/math/blob/1df88bc60e5b94d3b36742e90f04faf3f7e1d1c0/Erdos-132-convex-lattice/twentyone-selected-seam-radial-gap-2695/theorem.md
[2720, §§3–4]: https://github.com/blakestone-x/math/blob/8258beef217c57cadfe59caebcceb329e076ad2f/Erdos-132-convex-lattice/bare-p6-cut-three-selected-seams-2720/theorem.md
[2724, §3]: https://github.com/blakestone-x/math/blob/c9c5c0d7e0fd4a586bb316deabd3a2a38eee8834/Erdos-132-convex-lattice/bare-p6-cut-two-selected-seams-2724/theorem.md
[2724, §§2–4]: https://github.com/blakestone-x/math/blob/c9c5c0d7e0fd4a586bb316deabd3a2a38eee8834/Erdos-132-convex-lattice/bare-p6-cut-two-selected-seams-2724/theorem.md
[2729, §3]: https://github.com/blakestone-x/math/blob/f01859ecdb887ff89ea415b69c01d58930c34210/Erdos-132-convex-lattice/one-omitted-leaf-p6-cut-2729/theorem.md
[2729, §§2–4]: https://github.com/blakestone-x/math/blob/f01859ecdb887ff89ea415b69c01d58930c34210/Erdos-132-convex-lattice/one-omitted-leaf-p6-cut-2729/theorem.md
[2733, §3]: https://github.com/blakestone-x/math/blob/b633bf13edde9de9f2676d7559d3222e90693b94/Erdos-132-convex-lattice/multiple-omitted-leaves-p6-cut-2733/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/4542eb9ce520bd9e2eaee64645f421f5c3096495/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
