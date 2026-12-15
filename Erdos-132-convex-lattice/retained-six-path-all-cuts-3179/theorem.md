# Every retained six-vertex diameter path with a cut (3179)

Let $S$ consist of $n\ge19$ distinct planar sites with its two greatest distances scaled to $D>1$ and one. A distance is rare if at most $n$ unordered pairs realize it. Suppose that the diameter graph apart from isolates is one tree whose retained path is $P_0,\ldots,P_5$: only true leaves strictly between two extreme mates are suppressed. A cut is a unit pair of isolates.

**Theorem.** If there is a cut, there are two distinct rare distances. This has no restriction on the number of distances, omitted leaves or pins. For trees with omitted leaves and no cut this theorem makes no claim.

## 1. The remaining geometry

Assume a failure. By [3178][3178], there is exactly one omitted leaf $L$, exactly one pin (an isolate with no unit partner), and three actual selectors (isolates unit from the two retained mates of a pivot). The omitted fan is the only unselected pivot, say $r$. Write $C$ for the cut endpoints, $B$ for the isolates with a unit partner, $E=B\setminus C$, and $T=\{P_0,\ldots,P_5\}\cup C$. The original ledger from [3160][3160] forces a connected cut graph and all switches and outer arms actual units. By [3160][3160] also $n\ge25$; hence $|B|=n-8\ge17$. The common displacement of the three actual selectors is the minimum $m>D-1$ by [3145][3145]. Their three turns are equal, say $t$, with common span $z=2D\sin(t/2)$. Let $p=D^2-1$.

Up to reversal, $r=1$ or $2$. Use the original switches and strictly increasing deficiency $F(x,y)=8\sin(x/2)\sin(y/2)\cos((x+y)/2)$ of [3178, §1][3178]. If $r=1$, the three original unit switches imply that the split turn at $P_1$ toward $P_2$ is $t$; the other is positive, so the full turn at $r$ exceeds $t$. If $r=2$, the three switch equations are $F(t,x)=F(y,t)=F(t,t)$ for the two partial turns at $r$, so $x=y=t$ and the full turn at $r$ is $2t$. Either way an untouched switch gives $p=2z^2\cos t$. Thus $2\cos t-1=1/D$ and $z^2=D(D-1)$, as in [3171, §2][3171].

The disk at $L$ is strictly redundant in the lens of its two retained mates $U,V$. In fact with the pivot as origin, $L=\alpha U+\beta V$ for $\alpha,\beta>0$ and $\alpha+\beta>1$, since all three have norm $D$ on the short fan arc. For any $X$ with both $XU,XV\le\rho<D$, their dot products with $X$ are at least $(|X|^2+D^2-\rho^2)/2>0$. Therefore $X\cdot L$ is strictly greater than their minimum and $XL<\max(XU,XV)$. Apply this at $\rho=1$. In particular no omitted center supports an isolate.

Put $K=\bigcap_{W\in T}\overline B(W,1)$. As in the one-gap construction in [3178, §3][3178], its actual $T$–$B$ unit incidences are $|T|+|B|-1$; all $T$-sites have actual support since the four arms and three seams occur. The sole unclaimed $T$-side is the omitted seam $UV$. The short-arc count of [3172][3172] and pairing argument of [3173][3173], on these exact retained centers and supported sites, give a unique extra corner $Q$ on the paired missing $B$ interval. Its circles are centered at $U,V$. The apex $Q$ is on the side of their chord toward the missing pivot $P_r$. As in [3176][3176] it strictly contracts distance to every point of $K$ relative to that pivot, since the two extreme disks bound the height toward the pivot by the height of $Q$. The local maximum argument of [3178, §3][3178] now gives $\operatorname{diam}K=1$, and every $d$-incidence from $T$ to $B$ is an adjacent unlike-step corner across a claimed side or an exceptional incidence across the sole unclaimed side. Here $d$ is the third-largest original distance; the quantitative height threshold for the claimed-corner argument is established next.

## 2. Scales and the length gap

The virtual jump for $UV$ contributes at least $\phi=2\arcsin(z/2)$, since its full fan turn is greater than $t$. Together with the three actual seam angles it supplies at least $4\phi$. The four exterior steps have both pairs of actual outer arms, so their total angle is at least $4\sqrt{p/2}$ as in [3171, §2][3171]. There are $|B|+|C|-3\ge16$ other claimed steps by the incidence total, each of angle at least $\beta_0=2\arcsin(m/2)\ge m$. Thus precisely the same angular budget as [3171, §2][3171] gives
$$
         D<1.17,\qquad z<.446,\qquad m<.174 .
$$
With $H$ the number of nonminimum $B$-sides, [3160, §1][3160] bounds active minimum pairs by one, each active's isolate minimum degree by one, and the minimum pairs within $B$ by its sides. The pin has at most three supported minimum neighbors by [3160, §2][3160]. Thus $n+1\le |B|-H+1+7+3$, giving $H\le2$.

At least four distinct claimed $\beta$-steps neighbor the three actual seams: three on the intact two-seam chain, and one at the untouched end of the other chain, exactly as in [3176, §4][3176]. One of them is minimum. The three unit cells of its seam corner imply $1-d^2\le F(\phi,\beta_0)\le 2zm$, whether or not a seam slot attains $d$: the remaining chord has positive deficiency by the exact $F$ formula and is shorter than one, so is at most $d$. This implication does not require a prior lower bound on $d$. Using $m<2(D-1)/\sqrt3<1.155(D-1)$ from [3160][3160], we have $2zm<1.04(D-1)$ and
$$
 d>2-D>.83,\qquad 2z<D-m .
 \tag{1}
$$
Indeed $1-(2-D)^2=(D-1)(3-D)>1.83(D-1)$, and $D-m>1-.155(D-1)>.973>2z$. The claims on corner occurrences and skipped centers from [3171, §5][3171] hence apply on every claimed side, as justified on the retained grid in [3178, §3][3178]. At most four exceptional incidences can cross the single gap by intersecting the one-circle and $d$-circle about its distinct endpoints in both orientations.

We also have $\lambda>5m/4$ for the second-shortest distance $\lambda$. If not, the local estimates of [3160, §§2,4][3160] and [3171, §3][3171] give no nonside $\lambda$-pair in $B$ (the short-normal projection), and at most $H$ such sides. The pin has at most four targets in $B$. At the three selected pivots there are no isolate targets, by the mate-cone and distance-to-selector calculation of [3171, §3][3171]. Each other retained active has at most two by the single-mate cone: the cosine bound $.77$ yields sector width below $\pi/2$ while two successive gaps among three targets would exceed $1.6$. The bound depends on $D$, on $m\le\lambda\le5m/4$, and on the near-displacement identity for an actual selector, not on the unselected turn. Pairs touching $L$ contribute at most four: this leaf is strictly exposed among the original sites by the diameter disk about its pivot, so all rays lie in an open semicircle; at radius $\lambda$ consecutive rays are separated by more than $.8$ radians. Finally there are at most ten retained nondiameter pairs among the six actives. Thus
$$
                  \mu(\lambda)\le H+4+6+4+10\le26 .
$$
For the needed strict bound, the untouched original switch is an actual unit retained pair, ineligible at $\lambda$, and the other untouched switch is also unit when $r=1$. In addition the three **selected retained spans** are all $z$, and $z>5m/4$ follows from $z^2=D(D-1)$ and $m<1.155(D-1)$ with $D<1.17$. These three distinct retained pairs are not diameter or unit and have already been included in the allowance of ten. Subtracting at least four leaves $\mu(\lambda)\le22<n+1$. This proves the gap.

## 3. Pairs not governed by the retained unit walk

The pin has at most two $d$-partners in $T$ and none in $E$, by [1908][1908] and the unit-diameter erosion argument of [3171, §4][3171]. For any isolate $X$ with $LX=d$, the strict fan inequality in §1 at radius $d$ forces $XU=1$ or $XV=1$. On the unit circle at $U$, every such $X$ lies within angular distance $\arccos(D/2)<60^\circ$ of the pivot ray $UP_r$, since $P_rX\le1$ and $UP_r=D$. The angle between $UP_r$ and the ray $UL$ is half the supplement of the positive fan subturn, and is in $(60^\circ,90^\circ)$. Therefore these target rays lie strictly on one side of the line $UL$ (their signed separation from $UL$, with the orientation toward the pivot ray, is in $(0,150^\circ)$). On this open semicircle the distance to $L$ is strictly monotone in the signed angle. There is at most one target from that extreme, and also at most one from $V$. Thus at most two pairs from $L$ to isolates can attain $d$.

There are no $E$–$E$ pairs at $d$. For any selector $S_j$ at pivot $P_j$, contraction in $K$ excludes $S_jX=d$ unless $P_jX=1$. If $P_jX=1$, the two mate constraints give projection of the ray $P_jX$ onto the bisector at least $D/2$, and therefore
$$
        S_jX^2\le 1+m^2-Dm<1-2zm\le d^2
$$
by (1). This excludes all selector pairs into $E$. A smooth $E$-site can occur only at a gap endpoint, by the radius-$d$ clipping between its actual neighbors as in [3176, §3][3176]. If both endpoints $Y,Z$ of the gap are smooth, they have unique respective centers $U,V$, neither the unselected pivot $P_r$. In particular $P_rZ\le d$ and $QZ<P_rZ$. The radius-$d$ disk about $Z$ thus contains $Q$, and contains the original $B$-neighbor preceding $Y$ (all distances from an $E$-site into $B$ are at most $d$). The short unit arc from that neighbor to $Q$ through $Y$ lies on the flank circle centered at $U$ and its open part is strictly inside the radius-$d$ disk. Hence $YZ<d$, a contradiction.

At most four $d$-pairs are among all seven original active sites. For $r=1$, the path $L,P_1,\ldots,P_5$ has all turns $t$ and all three lag-three chords actual units, so the active short lengths $z,2z\cos t,1+1/D-D$ of [3171, (8)][3171] are below $2-D<d$. The other original point $P_0$ has diameter to $P_1$, and $P_0L<P_0P_2<1$ (strict subarc and the retained seam shorter than one); hence $P_0L<d$, leaving at most four.

For $r=2$ put $w=\exp(it)$ and choose the successive edge vectors of $P_0,\ldots,P_5$ to be $D(1,-w,w^3,-w^4,w^5)$; then $P_2L=Dw^2$. In addition to the six diameters, $P_0L,LP_4,P_2P_5$ are actual units, and $P_1L,P_3L,P_0P_2,P_2P_4,P_3P_5$ have length $z<d$. Both $P_0P_3$ and $P_1P_4$ have squared length $1-p\cos(2t)/\cos t$, since $F(t,2t)/F(t,t)=1+\cos(2t)/\cos t$. Here $\cos t=(1+1/D)/2>.92$, so
$$
        p\cos(2t)/\cos t > .69p>1.38(D-1)>2zm .
$$
Both lengths are therefore below $d$. Direct vector addition gives $P_0P_4=2z\cos(3t/2)$ and $LP_5=2z\cos t$, both below $.83$ by the same numerical comparison as [3171, §4][3171] (square the latter to get $(D+1)^2(D-1)/D$). Only $P_1P_3,P_1P_5,P_0P_5$ remain, at most three. This yields the claimed uniform four.

## 4. Counting actual third-length slots

As in [3176, §4][3176], at most six seam slots and six exterior slots contribute, and at most $(c-3)_+$ unordered internal slots, with $c=|C|$. The restored leaf is not used in this walk; all pairs touching it are covered in §3. At an intact terminal diameter the local exterior comparison and the two $B$-runs are exactly those of [3171, §6][3171].

If a seam slot attains $d$, the common seam angle and the actual minimum neighbor from §2 give $1-d^2=F(\phi,\beta_0)$. At the intact terminal, at most one of its two active-side exterior slots is eligible and one nonminimum $B$-side is forced strictly outside the internal cut walk by [3171, §6][3171], using $p=2z^2\cos t$ and $\lambda>5m/4$. Thus use at most five exterior slots including the two cut-side ones. An internal corner cannot have two minimum advances, because its deficiency would be below $F(\phi,\beta_0)$ and violate the genuine missing-diagonal inequality. Each advance along the cut path is a $B$-side in one of the two exchanged walks; only $H-1$ internal advances can be nonminimum and each borders at most two eligible corners. Thus
$$
           \mu(d)\le 6+5+2(H-1)+2+2+4+4\le25\le n
$$
where the last four terms allow the pin, omitted-leaf isolate pairs, exceptional gap incidences, and original active pairs.

If no seam slot attains $d$ and $1-d^2> F(\beta_0,\beta_0)$, again no internal corner can have two minimum advances. So $\mu(d)\le6+2H+2+2+4+4\le22$. If $1-d^2\le F(\beta_0,\beta_0)$, no exterior slot is eligible. Indeed at either terminal the actual arm formula gives $p\le2\ell$ for either exterior chord $\ell$, since the other has length at most one. But $p=m^2+2m\sqrt{1-z^2/4}>2m$ because $z^2=D(D-1)<Dm<4m-m^2$. Thus each exterior angle exceeds $\beta_0$ and its corner deficiency is strictly above $F(\beta_0,\beta_0)$. The remaining bound is $(c-3)_++2+2+4+4\le n$ since $n=c+8+|E|$, $|E|\ge3$, and $n\ge25$.

Each case contradicts richness of $d$. This disposes of the last cut case from [3178][3178] and proves the theorem. $\square$

[1908]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/golden-ratio-middle-contact-1908/theorem.md
[3145]: https://github.com/blakestone-x/math/blob/fbaca48d6d2ee5d8c589f61be3e9009dd8c17238/Erdos-132-convex-lattice/three-pins-short-six-3145/theorem.md
[3160]: https://github.com/blakestone-x/math/blob/3354ae1621b9fe7cb14187eb230886da39352daf/Erdos-132-convex-lattice/second-shortest-cut-six-3160/theorem.md
[3171]: https://github.com/blakestone-x/math/blob/fdabe9670018335377afa253710650f8c76e0e87/Erdos-132-convex-lattice/saturated-unit-grid-six-3171/theorem.md
[3172]: https://github.com/blakestone-x/math/blob/845bfa161f50c0c8a15928ac9a2046753a731966/Erdos-132-convex-lattice/defective-unit-grid-six-3172/theorem.md
[3173]: https://github.com/blakestone-x/math/blob/b2a6ebc32ef43812235210b3dc83a7794c0b9021/Erdos-132-convex-lattice/paired-gap-angles-six-3173/theorem.md
[3176]: https://github.com/blakestone-x/math/blob/201a2aa6cfc1085a0cdc107e9ea95433cfd5dd6d/Erdos-132-convex-lattice/missing-seam-six-3176/theorem.md
[3178]: https://github.com/blakestone-x/math/blob/c702796ddba409c0a8241344ee6bb8fc68c4bb80/Erdos-132-convex-lattice/branched-six-original-switches-3178/theorem.md
