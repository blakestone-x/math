# A missing seam on a bare six-vertex diameter path (3176)

Use the notation of [3175][3175]: a planar set has $n\ge19$ sites, the greatest two distances are $D>1$ and one, and the diameter graph apart from isolates is precisely the path $P_0,\ldots,P_5$. A rare distance occurs on at most $n$ unordered pairs. The supported isolates are $B$, the cut endpoints are $C\subset B$, and $E=B\setminus C$. A cut is a unit pair of isolates. A pin is an isolate with no unit neighbor. A selector at $P_j$ is a site unit from both $P_{j-1},P_{j+1}$, and the supported side across these two centers is the seam at $P_j$. Let $(b,g,f)$ count selectors, nonempty cut components, and actual outer arm units as in [3172][3172].

**Theorem.** If there are exactly two pins and $(b,g,f)=(3,1,4)$, there are two distinct rare distances. There is no upper bound on the number of distinct distances. In particular this closes the missing-seam case left by [3172][3172], but not its missing-arm case.

## 1. The single virtual selector and the size bounds

Assume failure; then $n\ge25$ by [3172][3172]. All switches and all outer arms are unit by its ledger ($b=3,g=1,e=0$). There is only one missing seam, at $P_j$. The three active switch equations say that the same value $D^2-1$ is attained by
$$
 8D^2\sin(t_i/2)\sin(t_{i+1}/2)\cos((t_i+t_{i+1})/2),
 \quad i=1,2,3,
$$
where $t_i$ are the turns of the alternating diameter vectors, all in $(0,\pi/3)$. This is the alternating-vector formula of [3160][3160] and [3171][3171] with the turns not presumed equal: for three diameter edges, expand the squared norm of the first minus second plus third alternating vector. The expression is symmetric and strictly increasing in each argument on that range (the derivative in its first argument has the sign of $\cos(t_i+t_{i+1}/2)$). Matching consecutive equations forces $t_1=t_3$ and $t_2=t_4$. Each actual selector has displacement $m$, the minimum, and hence the same turn by [3160, §1][3160]. The three actual selections meet both parities, so all four turns are equal to $t$. Consequently as in [3171, §2][3171], the four support spans are all $z$ and
$$
   z^2=D(D-1),\qquad D^2-1=2z^2\cos t,\qquad
   m=\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}.
$$

In the strictly convex polygon $T=A\cup C$, where $A$ is the six path vertices, the first and last cuts and four actual arms supply all four exterior sides, and the connected monotone cut path supplies every internal cut side (see [3171, §§1 and 6][3171]). Three seams are claimed by actual selectors, so the one unclaimed side of $T$ is the missing seam $UV=P_{j-1}P_{j+1}$. Let $K=\bigcap_{X\in T}\overline B(X,1)$. Its paired missing $B$-side is $YZ$, and its virtual corner $Q$ is the intersection of the $U,V$ unit circles on the side of the line $UV$ containing $P_j$: see the orientation and cap in [3173, §1][3173]. Thus $Q$ is exactly the absent selector on the pivot side of its support chord. The comparison in [3171, §4][3171] applies to this point whether or not original: for every $X\in K$ we have $QX<P_jX\le1$, since the height of $X$ above the chord toward the pivot is at most the height of $Q$, and the pivot and $Q$ lie on the same bisector with the pivot higher. By [3172][3172] any pair attaining a diameter of $K$ above one has an extra corner as an endpoint; there is just $Q$, now impossible. The genuine cut gives $\operatorname{diam}K=1$.

The actual three seam angles plus the jump at $Q$ contribute at least four copies of $\phi=2\arcsin(z/2)$ to the budget of [3173][3173]. The four exterior angles still obey the two local equations in [3171, (6)][3171], as both arms at each end are present. Besides these seven claimed steps there are $|B|+c-3$ other claimed steps, where $c=|C|$. This is at least 16 since $|B|=n-8\ge17$ and $c\ge2$. Their angles are each at least $\beta_0=2\arcsin(m/2)$. We recover [3171, §2][3171]'s budget and scales,
$$
 2\pi\ge16m+4z+z^3/6+4\sqrt{(D^2-1)/2},\qquad
 D<1.17,\quad z<.446,\quad m<.174 .
$$
The active chord lengths below one are (8) of [3171][3171] since all turns are equal, hence each exceeds $5m/4$. Each active has at most one isolate partner at $m$, all minimum pairs in $B$ are polygon sides, and the two pins contribute at most six minimum pairs to the isolates by [3145][3145]. Thus the number $H$ of nonminimum $B$-sides is at most three as in [3171, (9)][3171].

To exclude $\lambda\le5m/4$ for the second minimum, use the entire local argument of [3171, §3][3171]: no nonside in $B$, at most four targets in $B$ for each pin, and no isolate target at a pivot with an actual selector. At the unselected pivot we use only the single-mate cone, just as at a terminal active: cosine $>.77$ puts rays in a sector of width less than $\pi/2$ and their consecutive gaps would exceed $.8$ radians, allowing at most two targets. Thus $\mu(\lambda)\le H+8+6+1\le18<n+1$, and $\lambda>5m/4$. Finally $d>2-D>.83$ and there are no active–active pairs at $d$ by [3171, §4][3171]: its calculation only needs $S_1$, the switch $P_1P_4$ and equal turns. If $S_1$ is the absent selector, reverse the path and use $S_4$.

## 2. Only two possible third-length incidences across the missing seam

Use the no-subunit-maximum and adjacent-unit conclusions of [3175, §3][3175]. Their proofs do not use $g=2$: every center of $T$ is strictly exposed in $\operatorname{conv}(T\cup K)$ by its diameter or cut mate in $T$, and at each virtual corner the two tight circles have consecutive centers by [3173][3173]. This proves the same conclusions for the present single gap. A claimed adjacency therefore gives an unlike-step corner and satisfies the $F$ rule in [3171, §5][3171], just as in [3175][3175]. We next bound the exceptional incidences from the single unclaimed side without using the semicircle argument of [3175][3175], since $Y,Z$ need not be in $T$.

The directed normal turn $\eta$ on the open $YZ$ interval is at most $\pi$. Indeed the two sites of any actual cut give two antipodal outward supporting normals of $K$ at those actual sites. Neither direction occurs in the open interval of normals of the gap: a strictly convex body has a unique support point in each direction, and the open normal interval excludes all normal cones at the two actual endpoints. An open interval of directions avoiding two antipodes has length at most $\pi$.

In the coordinates $Y=0,\ Z=\ell>0$ (complex notation, with the original counterclockwise orientation), write the centers of its incoming and outgoing flanks as $U=e^{i\gamma}$ and $V=\ell-e^{-i\beta}$. All $T$-partners of $Y$ are at distance at most $d$ from $Z$, since there is no common unit partner and all $T$–$B$ distances are at most one; likewise with $Y,Z$ reversed. In particular
$$
 |\gamma|,|\beta|\le\alpha,\qquad
 \alpha=\arccos\!\left(\frac{1+\ell^2-d^2}{2\ell}\right)<\pi/2 .
$$
The outward normals $Y-U,\ Z-V$ have directed turn $\eta=\pi-\gamma-\beta$ (the displayed value is in the open interval $(0,2\pi)$). Thus $\gamma+\beta\ge0$.

Suppose an actual $Y$-partner $R$ other than the last center $U$ has $RZ=d$. In the short incident order at $Y$, measured about the ray $YZ$, its argument is strictly less than $\gamma$. The only possibility is then $-\alpha$, because its distance $d$ fixes its unsigned angle at $\alpha$. Its chord to $U$ is at most $D$, so $0\le\gamma+\beta\le\gamma+\alpha\le2\arcsin(D/2)$. But
$$
 z=|U-V|=|e^{i\gamma}+e^{-i\beta}-\ell|
 \ \ge\ 2\cos((\gamma+\beta)/2)-\ell
 \ \ge\ \sqrt{4-D^2}-1>.62 ,
$$
using $\ell\le1,\ D<1.17$. This contradicts $z<.446$. Hence only the flank center $U$ can furnish such an incidence from $Y$; reversal gives only $V$ from $Z$. The unclaimed side accounts for at most two third-length incidences.

## 3. Pins and sites of $E$

The pin exclusion in [3171, §4][3171] now applies in full since $\operatorname{diam}K=1$: the radius-$1-d$ disks about pins exclude both pin–pin and pin–$E$ pairs at $d$, and [1908][1908] allows at most two partners in $T$ per pin. Thus at most four pairs are incident to pins. There are no active–active pairs at $d$ by §1.

Selector–selector pairs at $d$ are excluded by the same strict contraction of selectors compared with their pivots in $K$, and the adjacent-selector value $(1-m^2)/D<2-D$, as in [3171, §4][3171]. A site of $E$ that is not a selector has exactly one unit partner and is smooth in $K$. If it is not one of $Y,Z$, a pair at $d$ to any other $E$-site is impossible: clip its unit circle by the radius-$d$ disk at the other $E$-site, which contains both original neighbors along the two claimed arcs but then strictly contains the intervening open minor arc. If a smooth $E$-site has a selector partner at $d$, strict contraction implies that selector's pivot is unit from the smooth site; since the latter has just one actual unit partner, there is at most one such selector. Put $k=|E|-3$ and $k_0=\min(k,2)$. At most $k_0$ smooth $E$-sites (the gap endpoints) can enter the count, each with at most one selector, plus at most $\binom{k_0}{2}$ pairs amongst these smooth sites. Thus the $E$–$E$ contribution is at most $k_0+\binom{k_0}{2}\le3$.

## 4. Step counts with the missing seam

All actual $d$-pairs not yet counted give $T$–$B$ incidences. By §2 charge each to an unclaimed adjacency (at most two total) or a claimed unlike-step corner. The six active runs of [3171, §6][3171] are unchanged except that their end at the missing selector is now bounded by the open gap. The remaining three seam steps give at most six slots. There are at most four exterior slots on the active-run side and two on the cut side. The one internal cut walk and its exchanged copy give at most $(c-3)_+$ unordered slots, as before. If no seam slot attains $d$, then
$$
 \mu(d)\le 6+(c-3)_+ +2+4+k_0+\binom{k_0}{2}\le n .
$$
Indeed for $c=2$ the right side of the upper-bound expression is at most 15; for $c\ge3$ it is $c+9+k_0+\binom{k_0}{2}\le c+11+k=n$.

Suppose a seam slot attains $d$. At least four distinct claimed $\beta$ steps border the three surviving seams. On the unaffected two-seam chain there are at least three distinct steps (there are three active runs with both original endpoints, and only the internal run could contribute the same step at both ends). On the chain with one missing seam, the surviving seam still borders at least the run from its selector to the outer arm at its untouched end, giving a fourth distinct step. Since $H\le3$, one is minimum, and the seam corner inequality and occurrence give $1-d^2=F(\phi,\beta_0)$.

There is one terminal diameter with both exterior active runs unaffected: the missing seam lies between one internal and one terminal active, and touches only one terminal diameter. At the intact terminal the original [3171, §6][3171] argument applies unchanged: at most one of its two active-side exterior slots gives $d$, and at least one nonminimum $\beta$ step is strictly outside the internal cut path. At the other terminal allow both slots, even if an adjacent $\beta$ step does not exist. Thus at most three active-side exterior slots in all contribute. A pair of minimum internal advances at a switch would contradict the corner inequality since $m<z$ and $F(\beta_0,\beta_0)<F(\phi,\beta_0)$. Each internal advance is an actual $B$-side (the two cut paths are the exchanged walks). Only $H-1$ can be nonminimum after the intact-terminal charge, and each is incident to at most two internal corners. Counting once in the unordered cut pairs gives
$$
 \mu(d)\le6+2+3+2(H-1)+2+4+3\le24<n+1 .
$$
No virtual site has been counted as an original pair. The contradiction proves the theorem. $\square$

[1908]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/golden-ratio-middle-contact-1908/theorem.md
[3145]: https://github.com/blakestone-x/math/blob/fbaca48d6d2ee5d8c589f61be3e9009dd8c17238/Erdos-132-convex-lattice/three-pins-short-six-3145/theorem.md
[3160]: https://github.com/blakestone-x/math/blob/3354ae1621b9fe7cb14187eb230886da39352daf/Erdos-132-convex-lattice/second-shortest-cut-six-3160/theorem.md
[3171]: https://github.com/blakestone-x/math/blob/fdabe9670018335377afa253710650f8c76e0e87/Erdos-132-convex-lattice/saturated-unit-grid-six-3171/theorem.md
[3172]: https://github.com/blakestone-x/math/blob/845bfa161f50c0c8a15928ac9a2046753a731966/Erdos-132-convex-lattice/defective-unit-grid-six-3172/theorem.md
[3173]: https://github.com/blakestone-x/math/blob/b2a6ebc32ef43812235210b3dc83a7794c0b9021/Erdos-132-convex-lattice/paired-gap-angles-six-3173/theorem.md
[3175]: https://github.com/blakestone-x/math/blob/c62cc6e54da224cffb22c17d9f5c5b65035dc126/Erdos-132-convex-lattice/two-cut-components-six-3175/theorem.md
