# Two unit legs and selected ordinary junctions on branched six-paths (3180)

Let $n\ge19$ distinct planar sites have greatest two distances $D>1$ and one. A realized distance is rare if at most $n$ unordered pairs realize it. Suppose the diameter graph apart from isolates is one tree retaining $P_0,\ldots,P_5$ after suppressing only true leaves strictly between the two extreme mates of their pivot. Let $u$ count those leaves, $i$ count isolates with no unit partner (pins), and $b$ count actual selectors (isolates unit from a pivot's two retained extreme mates). Assume **no pair of isolates is unit**.

**Theorem.** Two distinct distances are rare in each of the following cases:
1. $(u,i)\in\{(1,2),(1,3),(2,2),(3,1)\}$, with no further assumptions.
2. $(u,i)\in\{(1,1),(2,1)\}$, provided $b=4$, both legs $P_0P_4,P_1P_5$ are unit, and the two ordinary junctions (supported on $P_0,P_5$ and on $P_1,P_4$, respectively) are actual isolates.

The number of distinct distances is unrestricted.

## 1. Original counts and the two legs

Suppose failure. By [3145][3145] every actual selector has displacement $m>D-1$ from its pivot, where $m$ is the original minimum. Thus selected turns have a common value $t$ by strict increase of the near-displacement formula of [2265, §2][2265]. By [3136, §2][3136], the **original** rich-unit ledger is
$$
                       u+i+L+G+O\le b\le4,
$$
where $L$ counts missing original switches, $G$ missing unit legs and $O$ unselected ordinary junctions. The four retained turns lie in $(0,\pi/3)$ by [2265, §§1–2][2265].

If $(u,i)=(1,2)$ and $b=3$, the ledger requires all original switches, both unit legs and both ordinary junctions. We show that equality of the two legs with three selected turns forces all four turns equal. In the signed four-edge sum an end-position exceptional turn $x$ in a triple with the other two turns equal to $t$ gives squared length divided by $D^2$
$$
          1+(2\cos t-1)^2-2(2\cos t-1)\cos(t+x).
$$
This is strictly increasing in $x\in(0,\pi/3)$, since $2\cos t-1>0$. Reversal of the three turns preserves the length, by reversing the four-edge chain. A middle exceptional turn in $(t,x,t)$ gives length divided by $D$ equal to $4\sin(t/2)\cos((t+x)/2)$, strictly decreasing in $x$. These formulas follow by factoring the alternating sum of four successive oriented vectors: for $(t,t,x)$ the first three sum to $(2\cos t-1)e^{it}$; for $(t,x,t)$ the sum is $(1-e^{it})(1+e^{i(t+x)})$. If the missing turn is an end turn of the five-edge path, only one of the legs is affected, strictly monotonically; if it is internal, one leg increases in its value while the other decreases. The legs agree at $x=t$, so their equality forces $x=t$.

With all four turns equal, an untouched unit switch and a touched original switch cannot coexist: the touched switch uses a smaller positive subturn and is therefore longer than one by the strict three-edge formula of [3178, §1][3178], yet it cannot be a diameter (the switch endpoints are already linked in the diameter tree). Call a switch touched when a fan at either adjoining pivot has an omitted spoke. One omitted leaf affects at most two switches, so the $b=3$ row just considered is impossible. The same argument excludes $(1,3)$, for which $b=4$ and no marks are missing.

In $(1,2)$ with $b=4$, a missing untouched switch is necessary and the ledger permits at most one missing mark. Therefore both legs and both ordinary junctions occur, the omitted pivot is internal, and the two touched switches are unit. For $(2,2)$ and $(3,1)$ the ledger forces $b=4$ and all marks. The remaining cases stated directly require $b=4$ and both kinds of ordinary marks. Hence from now on **all four turns equal $t$, both legs are unit and both ordinary junctions occur**.

When $u=1$ at least one original switch is unit, and when $u=2$ at least two are unit, by $L\le4-u-i$ and $i\ge1$. Every actual unit switch is touched, by the common-turn obstruction. For $u=1$, any such switch uses a split turn against a full turn at the other pivot. For $u=2$, at most one switch is touched at both pivots, and there are at least two actual switches. For $u=3,i=1$, all switches are unit and touched, but at least one pivot has no omitted leaf, so its unit switch against a neighboring omitted fan again uses a split turn $q$ against a full selected turn $t$. Thus in every remaining row such a **split-versus-full unit switch** exists. In the case with two leaves at the same pivot, $q$ is the effective subturn to the adjacent original spoke, so we use the omitted leaf on that spoke.

## 2. Scale and a missing-diagonal bound

Put $z=2D\sin(t/2)$ and $p=D^2-1$. The unit legs in the all-equal-turn path have length $2z\cos t=1$, by factoring the alternating four-vector sum. For $x=\sin(t/2)\in(0,1/2)$ this is $4Dx(1-2x^2)=1$. Since $D>1$, factoring $4x(1-2x^2)-1$ at its positive roots $(\sqrt5-1)/4$ and $1/2$ shows $x<(\sqrt5-1)/4<.31$. Hence $\cos t>.8078$, $1/2<z<.619$, and
$$
        p=D^2 F(q,t)<D^2F(t,t)=2z^2\cos t=z
$$
from the actual split unit switch and [3178, §1][3178], where $F(a,b)=8\sin(a/2)\sin(b/2)\cos((a+b)/2)$. In particular $D<1.273$ and $m<2(D-1)/\sqrt3<.316$ by the near displacement bound of [3136, (3)][3136].

Let $d$ denote the third-largest original length. The split-versus-full unit-switch calculation [3178, §2][3178] uses only the actual selector and that actual unit, not the existence of a cut. Explicitly, the omitted leaf on the split spoke has distance $LY<1$ to its selector $Y$ and
$$
       1-LY^2=4Dm\sin(q/2)\sin((t-q)/2).
$$
Divide by $p=D^2F(q,t)$ and use strict decrease of $\sin((t-q)/2)/\cos((t+q)/2)$ in $q$ to get $(1-LY^2)/p<m/(2D\cos(t/2))$. Since $p=2Dm\cos(t/2)-m^2$, this proves
$$
                         1-d^2<m^2.                         \tag{1}
$$
The same farthest-selector comparison in [3178, §2][3178] applies to each omitted leaf, even when the fan contains several: its selector is strictly farther than every other point in the unit lens of its retained extremes. Thus that leaf gives at most one $d$-pair with an isolate, and its unit disk is strictly redundant throughout that lens. We keep every original pair for multiplicity counts.

## 3. No third-length incidences from the retained centers to supported isolates

Write $T=\{P_0,\ldots,P_5\}$ and $B$ for the supported isolates. The convex intersection $K$ of the unit disks about $T$ is unchanged if omitted constraints are added. By [2265, §§1–2][2265] all six circles have positive arcs in the retained hull order and have no triple junction. All six junctions are actual $B$-sites, because both ordinary junctions and the four seams were selected. In particular every $T$-site has a partner in $B$, every $B$-site is supported in $T$, and every consecutive side of $B$ is claimed (its endpoints share a center). The body has interior by the strict box-radius argument in [2265][2265]. It has diameter at most one: a smooth endpoint of a diameter above one would have its unit-circle center strictly between the maximizing endpoints, by the circle stationarity argument of [3171, §4][3171]. Every center instead lies outside $K$ by its retained diameter mate. Two nonsmooth endpoints would both be original supported isolates and have distance less than one.

Every $T$-site is strictly exposed in $\operatorname{conv}(T\cup K)$ by a retained diameter mate. The local-maximum argument in [3175, §3][3175] at actual corners and on arcs uses this exposure and consecutive tight centers. All corners here are actual, so there is no local maximum below one for distance from a retained center around $\partial K$. Therefore any $UZ=d$ with $U\in T,Z\in B$ must have an adjacent $B$-site $Y$ with $UY=1$: otherwise the closed arc between its two original neighbors has an interior subunit maximum (unit attainment forces an original contact since all arcs are claimed).

For a claimed adjacency $YZ$, let $W$ be its shared center. The two turns in the three-unit-cell comparison of [3171, §5][3171] are $a=\angle UYW$ and $b'=\angle YWZ$, reversing traversal if necessary. They are positive since $UZ<1$, and the exact comparison is $1-UZ^2=F(a,b')$. We do not need the skipped-center part of that proof: put $\ell_a=UW=2\sin(a/2)$, $\ell_b=YZ=2\sin(b'/2)$, both at least $m$. We have $b'\le\pi/3$ since $YZ<1$, and $a<\pi/2$ since $UW\le D<\sqrt2$. If $\ell_a\le1$, then $a\le\pi/3$ and
$$
           F(a,b')=2\ell_a\ell_b\cos((a+b')/2)\ge m^2 .
$$
If $\ell_a>1$, then $\cos((a+b')/2)>\cos75^\circ>1/4$ and $F(a,b')>m/2>m^2$. Both contradict (1). Thus there are no $d$-pairs between retained centers and $B$.

The pins are in $K$ and the radius-$(1-d)$ disk about each pin is contained in $K$. The erosion argument in [3171, §4][3171] (diameter at most one suffices) excludes pin–pin contacts and pin–$B$ contacts at $d$: in the latter case the extended endpoint at unit distance must be tight at an original retained center, forcing that center to be the supported isolate itself, which is not active. Each pin has at most two $d$-partners in $T$, by [1908][1908] since $D/d<3/2$ follows from $D<1.273$, (1), $m<.316$, and every retained active has a unit mate in $B$. Pairs involving omitted leaves have been allowed already.

For a $B$–$B$ pair at $d$ both sites must be double-supported, since the radius-$d$ disk at either contains the two neighbors of a singly supported other site, and hence strictly contains its open intervening unit arc. No two actual selectors give $d$: strict contraction of each selector relative to its own pivot on $K$ forces adjacent pivots, and their common-turn distance is $(1-m^2)/D<2-D<d$ by [3171, §4][3171] (also $d\ge LY\ge D-m>2-D$). A selector $S_j$ can be at $d$ from an ordinary double only if that ordinary isolate is unit from $P_j$, again by contraction. The ordinary supports $P_0,P_5$ are not pivots and the other ordinary pair allows at most two such slots (at 1 or 4). Including the ordinary–ordinary pair gives at most three $B$–$B$ pairs at $d$.

## 4. Original pair totals

For $u=1$, at most $\binom72-6-2=13$ active pairs can give $d$ (discard at least the tree's diameters and both legs). The remaining contributions are at most $u+2i+3$, giving at most 21 pairs since $i\le2$ in these rows. For $u=2,i=1$, there are at least two unit switches and two distinct unit legs, so at most $\binom82-7-4=17$ active pairs; adding $2+2+3$ gives 24. For $u=2,i=2$, all three switches are unit, giving at most 16 active pairs, plus $2+4+3$, total 25.

For $u=3,i=1$, an internal fan must have an omitted mate because all three switches are touched. The two effective partial turns of that fan sum to at most $t$ (the near spoke on each side need not be the same omitted mate). One is at most $t/2$. Its unit switch gives
$$
       p\le D^2F(t,t/2)=z^2(2\cos(t/2)-1)<z^2 .
$$
Thus $D<1.177$ and $x>1/(4D)>.212$, so $.8078<\cos t<.911$. There is no retained active–active pair at $d$: the five diameter edges and two unit legs do not count; the lag-two spans are $z<.619$; each lag-three chord has square $1+p-z<1-m^2$ because $z-p>z(1-z)>.23>m^2$; and the signed alternating lag-five chord is $D(4\cos^2t-2\cos t-1)$, of absolute value less than $.61$ by this cosine interval and $D<1.177$. At an omitted leaf $L$, a retained site $V$ at $d$ would have a flank at one or $D$ (a radius-$d$ disk covering both extremes strictly covers their intervening open fan arc). The pivot itself is a diameter mate of $L$, and the only retained units are the legs since the three retained lag-three chords are strictly below one. Hence only the other diameter partners of either extreme or its leg partner are candidates. At pivot 1 these are $P_3,P_4$; at pivot 2 they are $P_0,P_4,P_5$; the remaining two sets are their reversals. Allow at most three retained partners per leaf and at most three omitted–omitted pairs. The full total is then at most $9+3+3+2+3=20$, including omitted-to-isolate, pin-to-$T$ and supported-isolate counts.

The small-order corollary of [3136][3136] gives $n\ge25$ under failure, so each of the above bounds gives $\mu(d)\le n$. The diameter is already rare, a contradiction. $\square$

[1908]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/golden-ratio-middle-contact-1908/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[3136]: https://github.com/blakestone-x/math/blob/3607729f1e6d57afb2cc3a8403487da30f3e1146/Erdos-132-convex-lattice/connected-six-full-rarity-3136/theorem.md
[3145]: https://github.com/blakestone-x/math/blob/fbaca48d6d2ee5d8c589f61be3e9009dd8c17238/Erdos-132-convex-lattice/three-pins-short-six-3145/theorem.md
[3171]: https://github.com/blakestone-x/math/blob/fdabe9670018335377afa253710650f8c76e0e87/Erdos-132-convex-lattice/saturated-unit-grid-six-3171/theorem.md
[3175]: https://github.com/blakestone-x/math/blob/c62cc6e54da224cffb22c17d9f5c5b65035dc126/Erdos-132-convex-lattice/two-cut-components-six-3175/theorem.md
[3178]: https://github.com/blakestone-x/math/blob/c702796ddba409c0a8241344ee6bb8fc68c4bb80/Erdos-132-convex-lattice/branched-six-original-switches-3178/theorem.md
