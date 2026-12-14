# Two selections cannot share a retained six-window at order 21 (2928)

Let 21 distinct planar sites have greatest and second greatest distances $D>1$ and $1$ after scaling. A realized positive length is **rare** if it occurs on at most 21 unordered pairs. A diameter endpoint is active; other sites are isolates. A supported isolate has a unit partner, a pin has none, and a cut is a unit pair of isolates. A pivot is **selected** if an isolate is unit from two distinct diameter mates of that pivot.

Suppose exactly two components of the diameter graph contain edges. When this graph is a forest, retain each component by suppressing only true degree-one leaves strictly intermediate in their original pivot fan, keeping all extreme spokes. The resulting nontrivial components are paths by [1964]. Orders below count **vertices**.

**Six-window theorem.** If fewer than two lengths are rare, the diameter graph is a forest, and in every consecutive six-vertex segment of either retained path at most **one** of the four internal pivots is selected.

This needs neither a switch hypothesis nor a bound on the number of suppressed leaves, pins or cuts. In particular the other diameter component need not be a star. The proof uses an actual edge of that component when the local distances exhaust the possible labels.

**No-cut corollary.** Suppose in addition that there are no cuts and exactly one of the two original nontrivial components is a nonstar (an edge counts as a star). If the nonstar has retained order six then two lengths are rare. More generally, in a failure with its retained order $t\ge6$ the only possibilities left here are

| $t$ | selected indices on the retained path numbered from $0$ |
|---:|:---|
| 7 | $\{1,5\}$ |
| 8 | $\{1,5\},\{2,6\},\{1,6\}$ |

Each listed row has $i+e+u+L_0\le2$ in the notation of §4. These are necessary conditions only. All span regimes, including $x^2=D(D-1)$, are covered. This is not a full order-21 result.

## 1. Original lengths and turns

Assume failure. Use [2788, §1][2788] before its equality specialization, [2795], [2803] and the pin-independent scale in [2812, §1][2812]. Put
$$
 p=D^2-1,\qquad w=\sqrt{D^2-1/4}-\sqrt3/2.
$$
The graph is a forest. There are ten actual lengths; each nondiameter length has at least 22 pairs. The minimum $m$ is the sole length at most $w$, and
$$
 16/15<D<7/6,\qquad 1/13<m<w<1/5.
$$
By the rich-minimum bound [1319] the second smallest squared length is at most
$$
 (2+\sqrt3)m^2 < C:=37321m^2/10000.
$$
Each selection uses the two original extreme mates: all mates must lie in the unit disk at the selecting isolate, and the two boundary intersections are the ends of its covered arc on the diameter circle. All selections have common span $x>w$ and displacement
$$
 m=\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}                              \tag{1}
$$
inward from the pivot along the bisector. By [2797, parts 1–2][2797] the supported mixed minimum pairs form a matching; each unit partner of the isolate in such a pair is a diameter mate of its matched active.

Fix a retained segment $P_0,\ldots,P_5$. Write $\theta_j$ for the full fan turn at $P_j$ and $t_j=P_{j-1}P_{j+1}=2D\sin(\theta_j/2)$ for $1\le j\le4$, writing juxtaposition for Euclidean distance. Any two active sites at distance at most $w$ must be true leaves at a common pivot by [2787 A][2787]. This cannot happen among these six vertices: the path between true siblings has length two with both ends leaves, so cannot be contained in this longer path in a forest. Every mate chord is $<2-D$: an exterior diameter properly crosses both corresponding spokes, so the chord and the exterior diameter are opposite sides of a strict convex quadrilateral, whose cross-component diagonals have lengths at most one (as in [2788, §1][2788]). Thus
$$
 w<t_j<2-D,\qquad 0<\theta_j<\pi/3,\qquad
 t_jt_{j+1}\ge D(D-1)\quad (1\le j<4).                       \tag{2}
$$
The product inequality follows by Ptolemy on the three consecutive retained edges: the first and third cross, and the end chord is at most one since an extra diameter would close a cycle.

In the original rotating half-turn word of [1964] the retained turns use disjoint open fan intervals. Each of the two component gaps costs at least $2\psi$ with $\psi=\arccos(1/D)$: the sum of its two oriented diameters equals the sum of the exchanged-head vectors, each at most one. This is [2870, §1][2870], whether the gaps contain cuts or not. Hence for $L=\sum_{j=1}^4\theta_j$,
$$
 L+4\psi\le\pi,\qquad p\le D^2(1-\sin(L/2))/2,                 \tag{3}
$$
the latter by $\sin(L/2)\le\cos(2\psi)=2/D^2-1$. These full turns need not be turns between consecutive **original** diameter cells.

## 2. Two designated selections

Choose any two selected internal pivots if available. Up to path reversal their indices are $12,13,14,23$. Set both corresponding chords to $x$ and leave the other two free, including equality with $x$. Write $Y_i$ for the actual inward isolate at each designated index. They are distinct by the matching.

Normalize $P_2=(0,0)$ and $P_3=(D,0)$. Up to reflection, the five oriented diameter bearings are
$$
 -\theta_1-\theta_2,\ -\theta_2,\ 0,\ \theta_3,\ \theta_3+\theta_4.
$$
Indeed the retained spokes follow the original increasing list after choosing its direction; the path traverses them with alternating signs, positive at the central edge. The following formula uses outer and inner angles $\chi,\phi$, and $u=2D\sin(\chi/2)$, $s=\sin(\phi+\chi/2)$, $c=\cos(\phi+\chi/2)$:
$$
 A=(us,uc),\quad B=(D\cos\phi,-D\sin\phi),\quad
 Y=B+m(-c,s),\quad Z=m(\cos(\phi/2),-\sin(\phi/2)).              \tag{4}
$$
For $\chi=\theta_1,\phi=\theta_2$ these give $P_0,P_1,Y_1,Y_2$ respectively. For $\chi=\theta_4,\phi=\theta_3$ reflect the four results by $(z,h)\mapsto(D-z,h)$ to get $P_5,P_4,Y_4,Y_3$. Only designated isolates are used. Formula (4) follows by subtracting consecutive diameter vectors and taking the two inward bisectors.

The squared label list starts with $m^2,1,D^2$ and the four $t_j^2$. These include all active pairs one or two steps apart and each designated isolate's distances to its pivot and the two retained mates. Add all remaining pairs among the eight sites. For those meeting an active require lengths in $[w,1]$: the active-active case follows from the forest and sibling argument; for a selected isolate, its sole possible active contact at most $w$ is its own pivot by the unique short rank and the matching. For the isolate-isolate pair use $[m,1]$.

For closed squared-length intervals, greedily choose a family of disjoint members by increasing right endpoint, accepting a new one only when its left endpoint strictly exceeds the last accepted right endpoint. Reject if eleven are chosen, or if nine are chosen among those certainly above $C$ (lower endpoint greater than an upper bound for $C$). There are two distinct actual ranks at or below $C$.

## 3. The exterior edge test

If ten disjoint intervals are chosen, their sorted positions enclose all ten actual squared ranks in order: each chosen interval contains a realized value. Alternatively, if eight disjoint intervals certainly above $C$ are chosen they enclose the top eight in order; prepend $m^2$ and $[w^2,C]$ for the two smallest. Either assignment may be used when both tests saturate. Set the known first, ninth and tenth enclosures to those of $m^2,1,D^2$.

Every endpoint $T$ of any actual diameter of the other component must be at distance **strictly greater than $w$** from every one of the eight sites, and at most one. For the six actives this uses different components and [2787 A][2787]; for the selected isolates it uses the original matching. Thus only squared slots two through nine, intersected with $[w^2,1]$, may be used. When saturation is available enumerate every ordered pair $b,c$ of these slots, with repetition, for $TP_2^2,TP_3^2$. The complete candidates are enclosed by
$$
 T=(z,\pm\sqrt{h}),\qquad z=\frac{D^2+b-c}{2D},\qquad
 h=b-z^2=c-(D-z)^2\ge0.                                      \tag{5}
$$
Intersect the two expressions for $h$, retaining zero. Against each of the other six named sites require overlap of its squared distance with at least one permitted slot. Finally two feasible candidates must have squared separation meeting the $D^2$ enclosure. The same candidate box is allowed twice. This tests a **necessary** exterior diameter, not the sufficiency of an exterior completion; it does not guess which edge of the other component faces either gap.

The four searches of §§1–3 in §5 exclude all designated pairs. This proves the six-window theorem.

## 4. Why the no-cut corollary also excludes just one selection

Here assume no cuts, one original nonstar of retained order $t\ge6$, and an exterior star. Let $b=0$ for an exterior edge and $b=1$ for a larger star. Write $s$ for the number of selected home pivots, $b-e$ for the number of exterior selections, $u$ for the total omitted leaves in both components, and $i$ for the number of pins. Let $L_0$ count unmarked internal switches in the original diameter word: a switch between runs of different coordinate steps is marked when the end chord across its three consecutive original diameter cells is unit. Write $J$ for the number of noncut doubles on ordinary vacant sides and $M$ for the missing crossed active legs there. Both jumps are vacant. By [2819], $i\ge1$. For the number $N$ of unit pairs [2788, §1][2788] gives
$$
 1\le N-21=s-e-1-u-i-L_0+(J-M),\qquad J-M\le2.                \tag{6}
$$
Here the number of multiedge components is $1+b$, and each vacancy contributes at most one net. Thus $s\ge i+e+u+L_0$.

Suppose $s=1$. Then $i=1$ and $e=u=L_0=0$. The home path is bare, and the other component is an edge or a selected three-path. Let $a$ count actives and $B=20-a$ supported isolates. There is no active minimum pair by [2787 A][2787], since the only possible true siblings are the ends of the three-path, with separation $x>w$. The pin has at most one active minimum neighbor by [2809]: $2m<D$, and neither bare path has a three-edge subpath whose ends are both true leaves.

Under exactly these local conditions the normal argument in [2919, §2, test M][2919] gives at most $B$ supported-supported minimum pairs and at most three minimum neighbors in total at the unique pin. To make its applicability explicit:

* For each supported isolate $Z$ choose a unit partner $R_Z$. The normal $n_Z=Z-R_Z$ strictly exposes it among the isolates and $|n_Z-n_W|\le D+ZW$. A supported minimum chord must be a side of their convex polygon: a third site on either side sees the chord under at most $60^\circ$, so the endpoint normals along that side are separated by more than the base-angle sum, at least $120^\circ$. Sites on both sides are impossible since $D+m<\sqrt3$.
* Without an active neighbor at $m$, four supported minimum neighbors of the pin $Q$ would have normals in an arc shorter than $120^\circ$ by $D+2m<\sqrt3$. Yet each normal belongs to the open angular cell of its own ray from $Q$ among the minimum rays, by strict exposure. Four such cells force two full intervening cells of at least $60^\circ$ each.
* With an active neighbor $X$ at $m$, let $T$ be any diameter mate of $X$, $r=QT\in[D-m,1]$, $v=(T-Q)/r$. For each isolate minimum ray $d$ from $Q$ its unit vector satisfies $v\cdot d\ge(r^2+m^2-1)/(2rm)>-1/6$, since $p>m^2+\sqrt3 m$, $D<1+m$ and $D-m>13/15$. For its site $Z$, $|rv+n_Z|\le D+m$, hence $v\cdot n_Z\le(4Dm-1)/(2r)<0$. Three isolate rays within $105^\circ$ each side of $v$ would force the middle normal within $75^\circ$ of $v$ by the adjacent cell boundaries. No other pin exists.

These estimates do not use order five or a lower bound on the selected span beyond §1. The rich minimum therefore has at least $22-B-3=a-1$ supported mixed pairs, a matching by [2797]. At most one active is unmatched by them.

Take a six-window containing the sole home selection internally, at index $j=1$ or $2$ after reversal. Put $\alpha=2\arcsin(x/(2D))$. Each consecutive pair of turns $z,y$ in this window satisfies
$$
 p=F(z,y):=8D^2\sin(z/2)\sin(y/2)\cos((z+y)/2).                 \tag{7}
$$
This is the squared end-chord identity for an alternating sum of three diameter vectors with unit end chord; here **all** switches are marked and there is no hidden spoke. As in [2919, §3][2919], the derivative in $z$ has sign $\cos(z+y/2)>0$ and likewise in $y$. Thus the four turns alternate between $\alpha$ at the selected parity and a uniquely determined $\eta$ at the opposite parity. With $A=\sin(\alpha/2)$ and $V=A+p/(2Dx)$ we get $\sin(\eta+\alpha/2)=V$ by (7), and the cosine is positive as $\eta+\alpha/2<\pi/2$. This determines the opposite span $2D\sin(\eta/2)$.

The other pivot of the selected parity is unselected but has span $x$, so cannot have an isolate at $m$ by [2803]. It uses the sole possible unmatched active. Both opposite-parity internal pivots must then have actual supported minimum partners. For either such pivot $X$, one of its two adjacent path mates $R$ is a unit partner of that isolate by [2797]. The complete list of candidates is
$$
                X+m\,\operatorname{Rot}_{\pm\alpha/2}((R-X)/D),             \tag{8}
$$
since $(p+m^2)/(2Dm)=\cos(\alpha/2)$ by (1). Try both mates and both rotations at each pivot. Each candidate adds the distances to all previously named sites other than the pivot and chosen support, whose labels are already known. Use $[w,1]$ to other actives and $[m,1]$ to isolates including the mutual pair of the two new partners. Apply the same disjoint-rank tests. The two single-selector searches in §5 exclude all choices. Neither the two-selector test nor this one assumes a strict sign of $x^2-D(D-1)$.

We now have $s\ge2$. Any two selected home pivots must differ in index by at least four: otherwise they fit among the four internal pivots of some six-window, since $t\ge6$. By the order-21 corollary of [2870] we have $t\le8$. This excludes $t=6$ and leaves exactly the index alternatives in the statement as an upper list for $t=7,8$, with $s=2$. Apply (6) for the budget claimed there.

## 5. Reproducible exhaustion

[verify.js](verify.js) takes $16/15\le D\le7/6$ and $1/13\le x\le14/15$, and in the pair modes the same span range independently for each of the two unrestricted positions. These contain every feasible tuple by (1)–(2). The letters of a mode refer in order to $P_1,\ldots,P_4$, with x denoting the designated pair and o an unrestricted pivot. The numeric modes are the index $j$ of §4.

Use closed integer intervals scaled by $2^{24}$. Endpoints in products and directed divisions are checked safe integers or computed by integer fallback. Quotient estimates are corrected by integer comparisons; square roots by checking consecutive squares (using large integers as needed). An interval square crossing zero has lower endpoint zero. Negative lower endpoints of radicands may be clipped to zero, but strictly negative upper endpoints are impossible. A rejected arithmetic assertion aborts rather than certifies the search. All geometric strict bounds may be weakened to closed bounds. Interval intersections use simultaneous necessary conditions, notably (2) in both directions and the two half-angle formulas for $\sin(\eta/2)$, namely $\sqrt{(1-\cos\eta)/2}$ and $\sin\eta/\sqrt{2(1+\cos\eta)}$.

After testing each box, bisect a longest weighted coordinate at its integer midpoint, including that midpoint on both sides. The $D$ weight is three in the pair search and four in the numeric search; span weights are one. In the pair search (5) is tried only at depths $22,26,30,\ldots$ with saturation; skipping it elsewhere merely permits further subdivision. Unresolved terminals cause failure, and each binary tree is checked to have one fewer node than twice its rejected-leaf count.

| mode | boxes | maximum depth | unresolved |
|:---|---:|---:|---:|
| xxoo | 58,617 | 30 | 0 |
| xoxo | 63,877 | 26 | 0 |
| xoox | 80,211 | 30 | 0 |
| oxxo | 81,191 | 34 | 0 |
| 1 | 1,947 | 15 | 0 |
| 2 | 2,127 | 14 | 0 |

See [sources.md](sources.md) and [replay.txt](replay.txt) for pinned inputs, controls and exact reproduction.

[1319]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[1964]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[2787]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[2788]: https://github.com/blakestone-x/math/blob/239f3e92f8ecc31b805578251a19e1e6aa647dee/Erdos-132-convex-lattice/n21-two-components-equality-minimum-2788/theorem.md
[2795]: https://github.com/blakestone-x/math/blob/a3f9f7f66dd0ee1778478050e1f09e79d44301da/Erdos-132-convex-lattice/n21-minimum-selected-seams-2795/theorem.md
[2797]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md
[2803]: https://github.com/blakestone-x/math/blob/1201dabdd607625fed3483c662698a384b2a9db7/Erdos-132-convex-lattice/n21-common-seam-beyond-short-band-2803/theorem.md
[2809]: https://github.com/blakestone-x/math/blob/e5d1c0af1c9e3343d59a7c9e1ac34e1c38b07d87/Erdos-132-convex-lattice/shared-mixed-minimum-p4-2809/theorem.md
[2812]: https://github.com/blakestone-x/math/blob/700db6b6f14f28a4f1b43dacb7d8b77e82ed13fc/Erdos-132-convex-lattice/n21-no-pins-short-sibling-runs-2812/theorem.md
[2819]: https://github.com/blakestone-x/math/blob/3169cb40ffa95cb904057528ec8fa966844a0dfe/Erdos-132-convex-lattice/n21-no-pins-all-sibling-runs-2819/theorem.md
[2870]: https://github.com/blakestone-x/math/blob/7e180dc7081df9d7015630e2a62d7f4369d04b6b/Erdos-132-convex-lattice/two-component-retained-order-ceiling-2870/theorem.md
[2919]: https://github.com/blakestone-x/math/blob/a4837a5dccafa030fe1e34e8c0dd5ae52faf30c5/Erdos-132-convex-lattice/n21-one-pin-no-cut-wide-five-2919/theorem.md
[2858js]: https://github.com/blakestone-x/math/blob/5bcf0c033999f3d74821b9d2e77a3e5ba0df7348/Erdos-132-convex-lattice/p5-two-pins-one-occupied-small-span-2858/verify.js
[2919js]: https://github.com/blakestone-x/math/blob/a4837a5dccafa030fe1e34e8c0dd5ae52faf30c5/Erdos-132-convex-lattice/n21-one-pin-no-cut-wide-five-2919/verify.js
