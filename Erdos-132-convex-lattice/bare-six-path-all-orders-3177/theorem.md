# A missing outer arm on a bare six-vertex diameter path (3177)

Use the same normalization and notation as [3175][3175]. In particular the diameter graph apart from isolates is precisely the path $P_0,\dots,P_5$, $B$ consists of isolates with a unit partner, a cut is a unit pair of isolates with endpoints in $C\subset B$, and a pin is an isolate with no unit partner. The greatest two distances are $D>1$ and one, and a distance is rare if it occurs on at most $n$ unordered pairs. Write $(b,g,f)$ for the counts of selectors, connected cut components and actual outer arms from [3172][3172].

**Theorem.** For $n\ge19$, two rare distances exist if there are exactly two pins and $(b,g,f)=(4,1,3)$. The number of distinct distances is unrestricted.

## 1. The missing side and its actual neighboring sites

Assume failure. By the small-order implication cited in [3160, §1][3160], $n\ge25$, so $|B|=n-8\ge17$ and [3172][3172] applies. At the affected terminal diameter write its two ends as $U,L$. Write $V,Z$ for the two endpoints of the terminal cut so named that $UZ$ is the missing arm and $LV=1$ is the present arm at that end. In the reference labels of [3171, §1][3171], an example is $U=P_4,L=P_5,V=G_1,Z=H_1$. The same definitions work for the other arm at that end and, using the last cut, at the other end; we do not require $U$ to be the internal vertex rather than the leaf. Up to reflecting the two orders the missing side of $T=A\cup C$ is directed $U\to V$: all four seams and all internal cut advances are claimed, and each present arm gives the corresponding exterior side by the actual first or last cut. Since there is exactly one unclaimed side of $T$ by [3172][3172], that is the one.

In the notation of [3173][3173] the reciprocal unclaimed $B$-side is $Y\to Z$. Indeed $V$ has only cut partners in $B$; its first contact after the gap must be the endpoint of the terminal cut on the opposite list, namely $Z$. In detail, the row of the terminal endpoint in the monotone cut cells consists of a consecutive block starting at the extreme on the other list (ending there at a terminal with the orders reversed). The $V$-circle traces the cut partners in their order on the $B$ boundary and cannot pass through $V$ itself. Thus it meets the extreme one first when following the gap toward the cut path. On the other side $Y$ has $U$ as partner, and $Y$ lies in $E=B\setminus C$ since the absent arm is the only possible $U$–$C$ contact. This last fact is precisely the outer-slot rule in [1960, §2][1960], with the other extreme active ends being distinct from $U$. The corner $Q$ between $Y$ and $Z$ lies on the unit circles at $U,V$ and belongs to $K=\bigcap_{X\in T}\overline B(X,1)$.

## 2. The lost arm supplies a virtual cut of controlled length

In fact $Q$ lies on the **open minor arc from $Z$ to $L$** on the $V$ unit circle. The endpoints $Z,L$ have mutual distance at most one (one is an isolate). Their distances to $U$ are respectively less than one (the missing arm), and $D>1$. Thus some point $J$ on the open minor arc is on the unit circle at $U$. Both $J$ and $Q$ are in the two unit disks centered at $Z,L$: for $Q$ this follows from $Z,L\in T$, for $J$ from the minor arc and the endpoint chord bound. The $V$ unit circle intersected with those two disks has one arc of width $120^\circ-\angle ZVL<120^\circ$; each disk clips that circle to within $60^\circ$ of its defining ray and the defining rays are distinct at angular distance at most $60^\circ$. But the two intersections of the $U,V$ unit circles have separation $\sqrt{4-|UV|^2}\ge\sqrt{3}$, since $V$ is a cut endpoint. Both cannot lie in an arc of width less than $120^\circ$ on the unit circle. Hence $J=Q$.

For every $X\in K$ we have $QX\le1$: $Z,L$ are inside the unit disk at $X$; when $X\ne V$, its intersection with the $V$ unit circle is a short arc (or point), hence includes the entire minor arc between $Z,L$. For $X=V$ the distance is one. As $Q$ is the only extra corner of $K$, the above-unit diameter conclusion of [3172][3172] now gives $\operatorname{diam}K=1$ (there is an actual cut).

Set $a=2\arcsin(|UV|/2)$, $b_*=2\arcsin(|LZ|/2)$ and $\theta=\angle ZVQ$, with $0<\theta<b_*$. The angle $a$ is the actual normal jump at $Q$. The angle $b_*$ is the claimed exterior step of $T$ on the other side of the affected diameter, because $LV=ZV=1$. For the virtual unit pair $VQ$ the two active endpoints $U,L$ are inside its lens: $UQ=LV=1$ and $UV,LQ\le1$. They are on opposite sides of its line, since $UL=D>1$ and the same-side unit lens inequality of [1960, §1][1960] holds for arbitrary points of the lens. Consequently the direct local calculation of [3171, (6)][3171] for the two opposite unit arms gives
$$
 p:=D^2-1=8\sin(a/2)\sin((b_*-\theta)/2)\cos((a-b_*+\theta)/2).
$$
Here $b_*-\theta=\angle LVQ=2\arcsin(|LQ|/2)$. Hence $a+(b_*-\theta)\ge4\arcsin\bigl(\sqrt{p/2}/2\bigr)\ge2\sqrt{p/2}$ by the sine-product bound in [3171][3171]. In particular the two angles actually available to charge, $a$ at the virtual corner and $b_*$ on the other exterior step, sum to at least $2\sqrt{p/2}$. We have not counted $Q$ as an original site or claimed side.

## 3. Scales, corner charges and pairs not in the walk

As in [3172][3172] all switches are actual units; all four pivots are selected. Thus the equal-turn identities of [3171, §2][3171] hold with common span $z$ and angle $\phi=2\arcsin(z/2)$. All four seams and three exterior steps are claimed. Apart from them there are $|B|+c-3\ge16$ claimed steps (where $c=|C|\ge2$); each has angle at least $2\arcsin(m/2)\ge m$. Add the charged virtual turn of §2 and use the usual terminal formula at the intact end. The exact budget of [3173][3173] now gives the same lower bound $16m+4z+z^3/6+4\sqrt{p/2}$ for $2\pi$ as in [3171, §2][3171]. In particular $D<1.17$, $z<.446$ and $m<.174$.

The proof of [3171, §3][3171] requires the scales, equal turns, four selectors and [3145][3145], not saturation of the cut: the active short chords exceed $5m/4$, each active has at most one isolate partner at $m$, the minimum $B$-pairs are sides, and the pins contribute at most six minimum pairs to the isolates. The number of nonminimum $B$-sides is therefore $H\le3$. The argument for the second minimum (no nonsides in $B$ within the tested radius, at most four supported targets per pin, none at the pivots, at most two per terminal active) also carries over, giving $\lambda>5m/4$. The local calculation using $S_1$ and the switch $P_1P_4$ in [3171, §4][3171] gives $d>2-D>.83$ for the third-largest distance $d$ and excludes active–active pairs at $d$.

Because $\operatorname{diam}K=1$, the pin argument of [3171, §4][3171] excludes both pin–pin and pin–$E$ pairs at $d$, and [1908][1908] bounds the remaining pin pairs by four. Selector–selector pairs at $d$ are absent by the strict contraction relative to pivots and the exact adjacent-selector formula of [3171, §4][3171]. As in [3176][3176], every smooth $E$-site participating in an $E$–$E$ pair at $d$ must border the unclaimed side (otherwise clip its original unit circle between its two original neighbors by the radius-$d$ disk at the other $E$-site). Only $Y$ is a possible such $E$-site. If it is smooth, strict contraction forces a selector paired with it at $d$ to have its pivot at the unique supporting center of $Y$, allowing at most one choice. Thus there is at most one $E$–$E$ pair at $d$.

The no-subunit-maximum result and adjacency conclusion of [3175, §3][3175] apply exactly as in [3176][3176] and depend only on [3172][3172]–[3173][3173] and the actual mate exposures in $\operatorname{conv}(T\cup K)$. Thus every other pair at $d$ is represented by a claimed unlike-step corner obeying [3171, §5][3171], or by a third-distance incidence across $Y Z$. There are at most four of the latter: at most two actual centers can have distance one from $Y$ and $d$ from $Z$, by intersecting two circles with distinct centers, and at most two with $Y,Z$ interchanged.

## 4. Counting the remaining incidences

In the cut walk of [3171, §6][3171] the only absent exterior step is $UV$; the connected internal cut path and its exchanged copy are unchanged. At most eight seam slots, three active-side exterior slots and two cut-side exterior slots can contribute; the internal cut corners furnish at most $(c-3)_+$ unordered slots as before. If no seam slot attains $d$,
$$
 \mu(d)\le3+2+(c-3)_++4+4+1\le n
$$
using $n=6+c+|E|+2,\ |E|\ge4$ (and $n\ge25$). The right side of the upper-bound expression is at most $c+11$ if $c\ge3$, and at most 14 if $c=2$.

Otherwise a seam slot attains $d$. At least five distinct **claimed** $\beta$ steps border the eight nominal seam slots: at worst one seam-side neighbor is lost (the sole active run bounded by the virtual gap), and at worst two duplications are due to the two internal active runs between consecutive seams. All other runs have two distinct original endpoints. Since $H\le3$, a minimum step calibrates the seam as in [3171, §6][3171], giving $1-d^2=F(\phi,2\arcsin(m/2))$. The intact terminal diameter gives the full local saving of [3171, §6][3171]: at most one of its two active-side exterior slots contributes, and one nonminimum side is outside the internal cut walk. At the affected end allow its one actual active-side exterior slot. A cut-path switch with two minimum advances is impossible by the same claimed corner inequality at the calibrated value; its two angles are smaller than the seam angle in the appropriate sense ($m<z$). Thus at most $2(H-1)$ internal corners are eligible, since each advance is an actual $B$-side in one of the two exchanged orders and the intact end spent a nonminimum side outside the path. Count each unordered cut-internal slot only once. The total is
$$
 \mu(d)\le8+2+2+2(H-1)+4+4+1\le25\le n .
$$
Both bounds contradict the assumed richness of $d$, completing the proof. $\square$

## Corollary: all bare six-paths with a cut

For every $n\ge19$, if the entire nontrivial diameter graph is the six-vertex path and there is at least one cut, there are two distinct rare distances. There is no restriction on the number of pins or lengths.

Indeed a failure has $i+g+e\le b\le4$ by the original ledger quoted in [3160, (2)][3160], since there are no omitted mates. As $g\ge1$, $i\le3$. For $i=0$ use [3167][3167]; for $i=1$ use [3160][3160]. For $i=3$, the ledger forces one cut component, four selections and no missing arms; apply [3171][3171]. For $i=2$, the saturated case is also [3171][3171], and [3172][3172] lists exactly three unsaturated triples. The proofs for them are [3175][3175] for $(4,2,4)$, [3176][3176] for $(3,1,4)$, and the theorem above for $(4,1,3)$. Combining the cut corollary with [2293, Corollary][2293] for no cuts proves: **For every $n\ge19$, if the entire nontrivial diameter graph is the six-vertex path, there are two distinct rare distances.** There is no cut, pin, minimum-gap or palette hypothesis. This does not cover a six-path accompanied by other diameter components, or a six-vertex path obtained by deleting true diameter leaves.


[1908]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/golden-ratio-middle-contact-1908/theorem.md
[1960]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[3145]: https://github.com/blakestone-x/math/blob/fbaca48d6d2ee5d8c589f61be3e9009dd8c17238/Erdos-132-convex-lattice/three-pins-short-six-3145/theorem.md
[3171]: https://github.com/blakestone-x/math/blob/fdabe9670018335377afa253710650f8c76e0e87/Erdos-132-convex-lattice/saturated-unit-grid-six-3171/theorem.md
[3172]: https://github.com/blakestone-x/math/blob/845bfa161f50c0c8a15928ac9a2046753a731966/Erdos-132-convex-lattice/defective-unit-grid-six-3172/theorem.md
[3173]: https://github.com/blakestone-x/math/blob/b2a6ebc32ef43812235210b3dc83a7794c0b9021/Erdos-132-convex-lattice/paired-gap-angles-six-3173/theorem.md
[3175]: https://github.com/blakestone-x/math/blob/c62cc6e54da224cffb22c17d9f5c5b65035dc126/Erdos-132-convex-lattice/two-cut-components-six-3175/theorem.md
[3176]: https://github.com/blakestone-x/math/blob/201a2aa6cfc1085a0cdc107e9ea95433cfd5dd6d/Erdos-132-convex-lattice/missing-seam-six-3176/theorem.md
[3160]: https://github.com/blakestone-x/math/blob/3354ae1621b9fe7cb14187eb230886da39352daf/Erdos-132-convex-lattice/second-shortest-cut-six-3160/theorem.md
[3167]: https://github.com/blakestone-x/math/blob/07c778ccad9916ad3aef03a54cd1c486b772dfa8/Erdos-132-convex-lattice/matched-sibling-breaks-3167/theorem.md

[2293]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/bare-six-vertex-diameter-path-strict-no-cuts-all-orders-2293/theorem.md
