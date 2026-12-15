# Every connected retained six-vertex diameter path (3182)

Let $S$ be a set of $n\ge19$ distinct planar points. Normalize the two largest distinct distances to $D>1$ and one. A realized distance is rare when it occurs on at most $n$ unordered pairs. Assume the diameter graph apart from isolates is one tree and that suppressing only its true leaves strictly intermediate between two extreme diameter mates gives a six-vertex path.

**Theorem.** There are two distinct rare distances. There is no distance-count, cut, or pin restriction. The theorem is about this retained diameter graph, not unrestricted point sets.

The cut cases are [3179][3179]; the case with no omitted leaves is [3177][3177]; and the pin-free cases are [3181][3181]. We prove precisely the remaining no-cut cases with both an omitted leaf and a pin. A cut means a unit pair of isolates, and a pin means an isolate with no unit partner.

## 1. Remaining original unit counts

Assume failure. The small-order corollary of [3136][3136] gives $n\ge25$. Denote the retained vertices by $P_0,\dots,P_5$ and the omitted-leaf and pin counts by $u,i$. Write $b$ for the actual selector count; a selector is an original isolate unit from both retained extreme mates of a pivot. The no-cut ledger of [3136, §2][3136] gives
$$
               u+i+L+G+O\le b\le4 ,
$$
where $L$ counts missing original switches, $G$ missing legs $P_0P_4,P_1P_5$, and $O$ missing ordinary doubles (supported on $P_0,P_5$ and $P_1,P_4$). By [3180][3180] the possible pairs are $(u,i)=(1,1),(2,1)$, and the rows with four selectors and both legs and both ordinary doubles present are already covered. Every actual selector has common displacement $m>D-1$, the original minimum, by [3145][3145], so all selected pivots have the same retained turn by [2265, §2][2265]. We continue to distinguish original switch cells from retained lag-three chords as in [3178, §1][3178].

A touched switch uses an adjacent omitted spoke in the original word and therefore a strictly smaller fan subturn. If all four retained turns equal $t$, an untouched unit switch and a touched switch cannot coexist: the latter would be longer than one by the strict three-edge deficiency formula, yet its endpoints are not diameter mates. When at least three turns are equal and both legs actual units, all four turns are equal by the increasing/decreasing leg formulas in [3180, §1][3180].

Split the remaining rows as follows.

* **One leaf, one pin, $b=2$ or $3$.** At most one mark is missing; if $b=2$ none is missing. At least one leg is unit. Both ordinary doubles must be actual: otherwise $b=3$, with both legs and all switches unit. The two equal legs force equal retained turns, and a single omitted leaf cannot touch all three switches, contradicting the untouched unit. There are at least two actual retained active unit pairs: both legs if present, or the single leg plus an untouched original unit switch (if a leg is missing, all original switches are unit).
* **Four selectors, one or two leaves and one pin.** The legs have equal length, so they are both present or both missing. For one leaf at least one untouched switch must be missing, while the ledger permits at most two missing marks; for two leaves at most one mark is missing. Thus both legs are present. If both ordinary doubles are present, [3180][3180] applies. Otherwise exactly one is missing. One omitted leaf must then be internal with both touched switches unit and the untouched switch missing. For two omitted leaves all three original switches are unit and touched.
* **Two leaves, one pin, three selectors.** All marks are present. Equality of the legs makes all four turns equal, all three switches are touched, and both ordinary doubles occur. In particular this row has just one missing junction, a seam.

We treat the first row by retaining both actual ordinary witnesses, and the last two by counting the single unclaimed boundary interval.

## 2. Both ordinary witnesses, with two or three selectors and one omitted leaf

Write $T=\{P_0,\ldots,P_5\}$ and $K=\bigcap_{X\in T}\overline B(X,1)$. The omitted leaf's disk is strictly redundant in the lens of its two retained extreme mates by the strict fan comparison in [3179, §1][3179], which does not require a cut or an actual selector. Thus the original unit arcs and all isolate supports are exactly those of the retained disk intersection; [2265, §§1–2][2265] gives the six positive arcs and their six ordered junctions. No original length or pair is discarded.

We use the **local marked-leg calculations** in [2293, §§1,3–5][2293], not its conclusion about rarity on a different point set. Here are the inputs and what transfers. The retained six-path has the same strict convex order and strict seam spans as there, at least one leg is unit, the two ordinary junctions $X,Y$ are actual original isolates, and all original isolates are in $K$. All their mutual distances are at most the actual original third-largest distance $d$, since there is no cut. The two terminal head swaps and adjacent spans give the geometric bound $D<1.2605$ in [2293, (3)][2293] on the retained path. The marked-leg quadrilateral calculation in its §3 uses just the actual $XY$ and these six centers to give
$$
                         D+d>2,\qquad D/d<(1+\sqrt5)/2.
$$
In §4 the diagonal-exchange comparisons exclude every retained active pair at $d$ except unmarked legs and switches; the two ordinary support comparisons used there are valid because the actual witnesses are present. Of the five potential retained pairs at most three are unmarked by §1. Finally in §5 the adjacent virtual-selector inequality uses the retained turns, whether or not a seam is selected; together with the terminal comparison to the actual ordinary witness, it puts every seam junction strictly within $d$ of each original isolate. Both ordinary junctions are within $d$ of every original isolate. Radius-$d$ clipping on all open arcs therefore puts the original isolates strictly within this radius except for the possible ordinary pair $XY$. In particular at most one original isolate–isolate pair is at $d$. None of these uses the unsupported count, the bare unit ledger, or any rarity inferred after deletion.

Every original active site, including the omitted leaf, has at most two $d$-partners in the supported isolates. Indeed apply the middle-target theorem [1908][1908] with the active site as center (its geometric proof requires no unsupported-center hypothesis): a unit witness of the middle supported target would have to have a diameter to one of the other isolate targets, impossible. For the one pin there are at most two $d$-partners among retained actives with an isolate unit witness, again by [1908][1908]. With at least four actual junctions among the six, at most one retained active lacks such a witness (both of its incident junctions would have to be absent). Allow that active and the omitted leaf as additional pin targets. Thus the mixed count is at most $14+4$.

There are at most three $d$-pairs between the omitted leaf and retained sites. A radius-$d$ disk covering both extreme retained mates strictly covers their intervening open fan arc, so any retained site at $d$ from the omitted leaf must meet one of those flanks at original length one or $D$. Enumerate these from the retained diameters and the only possible retained unit legs and switches, excluding the actual pivot (which is at $D$ from the leaf). At pivot 1 the possible sites are $P_3,P_4,P_5$ and at pivot 2 they are $P_0,P_4,P_5$; the last two sets are their respective reversals. The total is at most $3+3+14+4+1=25$, including the sole possible isolate–isolate pair. This proves rarity of $d$ in this row.

## 3. Common retained turn with one missing junction

We are in one of the last two rows of §1. Write $B$ for the supported isolates. All four turns equal $t$, both legs are unit, and precisely five junctions are actual. Let $z=2D\sin(t/2)$, and $p=D^2-1$. When there is one omitted leaf it is internal and both its touched switches are unit. With two leaves all three original switches are touched units, forcing distinct omitted pivots at $\{1,3\},\{2,3\}$ or $\{2,4\}$ as in [3178, §1][3178]. In both cases some internal fan is omitted and at least one of its two actual partial turns is at most $t/2$; equality is not necessary. Thus
$$
 p\le D^2 F(t,t/2)=z^2(2\cos(t/2)-1)<z^2,
 \qquad 2z\cos t=1 .
$$
The leg estimate of [3180, §2][3180] gives $1/2<z<.619$, $D<1.177$, and $\sin(t/2)>.212$. We have a split-versus-full actual unit switch at a **selected** omitted fan: with four selectors this is immediate for one leaf, or for two by using a neighboring full fan; with three selectors and two leaves, at least one omitted fan is selected and each of the three listed pairs of omitted pivots allows either omitted fan to use an adjacent unsplit neighbor. A full turn here need only equal $t$ geometrically; it need not have an actual selector at that neighbor. The calculation [3178, §2][3178], also used in [3180][3180], gives
$$
                          1-d^2<m^2.
 \tag{1}
$$
Also $m<2(D-1)/\sqrt3<.205$, so $d>.97$, and $D/d<3/2$.

Again the omitted disks are redundant by [3179, §1][3179]. The retained $K$ has exactly the six arcs in retained center order and no triple junction, as in [2265][2265]. Five of their junctions are original supported sites. Thus all six retained centers have actual unit partners, and there is one unclaimed interval of the supported polygon, namely the one containing the sole virtual junction. The no-subunit-maximum comparison [3175, §3][3175] applies: all retained centers are strictly exposed in $\operatorname{conv}(T\cup K)$ by an actual retained mate, and the two centers at the virtual junction are consecutive in the retained order. Each retained-active to supported-isolate pair at $d$ must have a neighboring actual unit contact. The direct three-unit-cell deficiency calculation in [3180, §3][3180] excludes $d$ through any claimed adjacency: $F(a,b')\ge m^2$ if the first chord is at most one, and $F(a,b')>m/2>m^2$ otherwise, using $D<\sqrt2$ and the isolate side length below one. These arguments do **not** require $\operatorname{diam}K\le1$. Across the sole unclaimed gap there are at most four possible incidences, by intersecting circles at unit and $d$ radii about the two endpoints in both orientations. The pin has at most two retained-active partners at $d$ by [1908][1908] since every retained active has a supported isolate as unit witness.

Among all isolates, a singly supported $B$-site can enter a $d$-pair only as an endpoint of the unclaimed interval. Otherwise both its adjacent sides follow its own unit circle, and the radius-$d$ disk of the other isolate traps the open intervening arc strictly (every pair of isolates has length at most $d$, including pairs with the pin). Hence the isolate $d$-graph lives on at most five actual double contacts, two gap endpoints and the one pin. If it has any edge, $d$ is the diameter of that subset. The diameter-edge bound of Hopf and Pannowitz (see [Erdős, Theorem 3][Erdos1946]) gives at most eight such pairs.

No retained active pair has length $d$. The two legs are unit, lag-two spans have length $z<.619$, lag-three squared lengths are $1+p-z<1-m^2$ since $z-p>z(1-z)>.23$, and the signed lag-five expression $D(4\cos^2t-2\cos t-1)$ has absolute value below $.61$, exactly as in [3180, §4][3180]. The five diameter pairs do not count. The retained active unit pairs are therefore just the two legs (each lag-three length is strictly below one). The strict fan comparison and the eligible flank partners of [3180, §4][3180] allow at most three retained $d$-partners per omitted leaf; allow one more for the only possible omitted–omitted pair. For omitted–isolate pairs, a selected omitted fan contributes at most one by [3178, §2][3178]; an unselected omitted fan contributes at most two by the semicircle comparison of [3179, §3][3179]: a $d$-partner must be unit from one of its retained extreme mates, and on each corresponding unit circle the pivot constraint confines the relevant rays strictly to one side of the line from that extreme to the omitted leaf. At most one such fan is unselected, so at most three omitted–isolate pairs occur.

Adding the most permissive allowances gives $7+3+4+2+8=24$ pairs at $d$ (active pairs with an omitted leaf, omitted–isolate, unclaimed-gap exceptions, pin–retained, and isolate–isolate pairs respectively). The diameter is already rare because the original nontrivial graph is a tree. Both rows now give a second rare distance, completing the theorem. $\square$

[Erdos1946]: https://users.renyi.hu/~p_erdos/1946-03.pdf
[1908]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/golden-ratio-middle-contact-1908/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2293]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/bare-six-vertex-diameter-path-strict-no-cuts-all-orders-2293/theorem.md
[3136]: https://github.com/blakestone-x/math/blob/3607729f1e6d57afb2cc3a8403487da30f3e1146/Erdos-132-convex-lattice/connected-six-full-rarity-3136/theorem.md
[3145]: https://github.com/blakestone-x/math/blob/fbaca48d6d2ee5d8c589f61be3e9009dd8c17238/Erdos-132-convex-lattice/three-pins-short-six-3145/theorem.md
[3175]: https://github.com/blakestone-x/math/blob/c62cc6e54da224cffb22c17d9f5c5b65035dc126/Erdos-132-convex-lattice/two-cut-components-six-3175/theorem.md
[3177]: https://github.com/blakestone-x/math/blob/55151a5f0fb54400d6a728257436bf90b2fd8986/Erdos-132-convex-lattice/bare-six-path-all-orders-3177/theorem.md
[3178]: https://github.com/blakestone-x/math/blob/c702796ddba409c0a8241344ee6bb8fc68c4bb80/Erdos-132-convex-lattice/branched-six-original-switches-3178/theorem.md
[3179]: https://github.com/blakestone-x/math/blob/4f46389709c37880ae3aa5e4390f5696c4ade400/Erdos-132-convex-lattice/retained-six-path-all-cuts-3179/theorem.md
[3180]: https://github.com/blakestone-x/math/blob/69600e4339c48f24c9be9a2d1dacb5b46e96f4f0/Erdos-132-convex-lattice/branched-six-no-cut-unit-legs-3180/theorem.md
[3181]: https://github.com/blakestone-x/math/blob/a0cb4750a060b7a2bb03f12d323d1ac269e51c88/Erdos-132-convex-lattice/retained-six-pin-free-3181/theorem.md
