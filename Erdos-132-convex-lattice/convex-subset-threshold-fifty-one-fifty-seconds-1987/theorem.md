# A weighted three-anchor bound for convex subsets: the 51/52 exponent

Let $S$ consist of $n$ distinct points in the Euclidean plane and let $D$ be its number of distinct positive distances. A distance is rare when attained on at least one and at most $n$ unordered pairs; let $\mathcal R$ count the rare distances. A subset in strict convex position means the vertices of its own convex hull.

**Theorem.** Fix $C\ge1$ and $0<\epsilon<1/52$. Suppose $D\le Cn$ and $S$ has a subset in strict convex position of size at least $n^{51/52+\epsilon}$. For all sufficiently large $n$ in terms of $C,\epsilon$, some circle contains at least $n^{3/4+6\epsilon}$ sites. In consequence, except possibly for the center, the **whole set** lies on $k=O_C(1)$ concentric circles about that center. Writing $n'$ for the number of noncentral sites, one has
$$
    D-\mathcal R=O_C(n^{2/3}),\qquad
    \mathcal R\ge (k+1)n'/4-O_C(n^{2/3}).                            \tag{1}
$$
Without any hypothesis on $D$, the same convex-subset condition implies $\mathcal R\ge n/2-O(1)$ for sufficiently large $n$: for $D>n$ subtract fewer than $n/2$ nonrare distances, and otherwise apply (1) with $C=1$ if $k\ge2$. For $k=1$, one pin on the circle gives at least $(n'-1)/2$ chord lengths, each occurring at most $n'$ times within the circle; a possible center changes only one length.

**Attribution and scope.** [Cinna Davis, *The regular-polygon threshold for intervertex distances*, inverse theorem and §§1–2](https://itsdavis.com/solved-conjectures/results/fishburn-polygon-rigidity/proof/) gives boundedly many concentric shells at convex subset size $n^{1-1/4096}$. The three-anchor profile and conjugation setup used here comes from that proof; see also its [sources and earlier credits](https://itsdavis.com/solved-conjectures/results/fishburn-polygon-rigidity/sources/). We retain the total profile weight, control the total of the conjugate domains before taking any large fibers, and use the images of a *common anchor* to bound the fibers. This gives a $q^{13}/D^{12}$ circle bound up to a square-root error, where $q$ is proportional to the convex subset size. We use the previously proved [heavy-circle theorem 1799](https://github.com/blakestone-x/math/blob/df9d88a8a33214390af2ccbf8f4ded2a843efb98/Erdos-132-convex-lattice/heavy-circle-shell-structure-1799/theorem.md) only *after* the circle bound. The comparison is with the stated exponent in the linked Davis proof, not an assertion of historical priority, optimality or a result at the endpoint $51/52$.

## 1. Anchor triples and profiles

Write $m$ for the convex subset size. For each of its sites take a strictly exposing outward normal. Use a most populated of 100 equal half-open sectors of unit normals and make its middle direction vertically up. The corresponding sites have upper supporting lines with slopes of absolute value less than $1/10$. Thus they have distinct horizontal coordinates, and every chord also has slope of absolute value less than $1/10$, by the supports at its two ends. In increasing horizontal order this is a strictly concave chain: the supporting line at any middle site places it strictly above a chord spanning it. Forward chord directions have positive pairwise dot products, so for any increasing triple the distance between its extreme sites is the largest. All increasing triples are noncollinear with the same orientation.

A fixed nonzero translation takes at most one site of the chain to another. Indeed, reverse it if necessary so the horizontal displacement is positive (vertical displacement is impossible). For fixed horizontal displacement, the height increment strictly decreases with the starting site. To see this, interpolate linearly on the chain. For two distinct starting sites the slope along the earlier interval is at least the slope at the corresponding position in the later one, with strict inequality for a short positive interval just after the starts because the later starting site is an interior corner. Integrate the slopes.

Use $4q$ sites of this chain, $q=\lfloor m/400\rfloor$, in order. The first $3q$ give $q$ disjoint consecutive ordered anchor triples and the final $q$ sites form a set $X$ of pins. For each anchor triple $T=(a_1,a_2,a_3)$ write
$$
        F_T(x)=(|x-a_1|^2,|x-a_2|^2,|x-a_3|^2),\qquad x\in X.
$$
This profile is injective in $x$ even in its first coordinate. Replace its entries by their ranks among the $D$ increasing squared lengths. For any pin the ranks decrease strictly along the anchors, so the sum over triples of the differences between first and last ranks is at most $D$. In particular $D\ge q$ and at least half the $q^2$ profiles have rank span (first minus last) at most $2D/q$. There are at most $D(2D/q)^2$ possible such profiles, using the first rank and two strictly positive offsets.

Cauchy–Schwarz on the profile multiplicities, followed by averaging the first triple, supplies one $T_0$ such that
$$
       \sum_T |F_{T_0}(X)\cap F_T(X)|
                  \ \ge\ \frac{q^5}{16D^3}=2bq^2,\qquad
                   b=\frac{q^3}{32D^3}.                            \tag{2}
$$
We may include the term $T=T_0$.

## 2. Congruence or a curve

If a triple $T$ is not congruent to $T_0$ in the given order, every common profile gives a distinct pin $x$ on one nonzero plane polynomial of degree at most two. Indeed, write the anchors of $T_0,T$ as $a_i,b_i$ respectively. Equating $|x-a_i|^2=|y-b_i|^2$ and subtracting the first equation from the other two determines $y=Kx+t$ with an invertible matrix $K$, by noncollinearity on both sides. Substitution into the first equation gives the polynomial. If it vanished identically, so would all three equations by the subtractions. Thus $K$ would be orthogonal by the quadratic terms, and $Ka_i+t=b_i$ for all $i$ by taking $x=a_i$, contrary to noncongruence.

Suppose any such intersection has at least $bq$ profiles. A line or a union of two lines can contain at most four of the sites, and $bq\to\infty$ in the theorem's range. A polynomial of degree at most two containing a circle has that circle as its zero locus (restrict to the unit circle after a similarity and equate the harmonics). Otherwise the [Pach–de Zeeuw bound, Theorem 1.1](https://arxiv.org/pdf/1308.0177#page=2) for a plane algebraic curve of bounded degree containing neither line nor circle gives $D\gg(bq)^{4/3}$. But
$$
                   bq\gg_C n^{12/13+4\epsilon},                    \tag{3}
$$
so that bound contradicts $D\le Cn$ for large $n$. Thus in this branch there is a circle with at least $bq$ sites.

In the remaining branch the noncongruent terms together cost at most $bq^2$ in (2). For each congruent triple use the unique isometry $g$ sending $T_0$ to that triple in order. It preserves orientation by the common orientation of the triples. For $x\in X$, the corresponding pin in the common profile, if present, must be $gx$, because three noncollinear centers determine a point from its distances to them. Consequently the resulting set $G$ of motions satisfies
$$
 |G|\le q,\qquad U_g=\{x\in X:gx\in X\},\qquad
                       \sum_{g\in G}|U_g|\ge bq^2 .                \tag{4}
$$
There is no need to require every $|U_g|$ to exceed a fixed threshold. Distinct motions have different rotation angles: otherwise one target triple would be a nonzero translate of the other, impossible on this chain.

## 3. A weighted conjugation estimate

Let $H$ denote the maximum number of sites of $S$ on any one circle of positive radius. We claim that (4), with the common-anchor setup above, implies
$$
                        H\ge\frac34\big(b^4q-1-2\sqrt q\big).       \tag{5}
$$

For $h\in G,y\in X$ let $F(h,y)$ count the $g\in G$ for which $y\in gU_h$. Then
$$
  \sum_{h,y} F(h,y)=\sum_{g,h}|U_g\cap U_h|
       \ge \frac1q\left(\sum_g|U_g|\right)^2\ge b^2q^3.
$$
Here $y\in X$ enforces membership of its preimage in $U_g$. Squaring and using at most $q^2$ entries gives
$$
        \sum_{g,g'}\sum_{h\in G}|gU_h\cap g'U_h\cap X|
           =\sum_{h,y}F(h,y)^2\ge b^4q^4.                          \tag{6}
$$
The diagonal $g=g'$ costs at most $q^3$. The claim is immediate if its right side is nonpositive; otherwise there exist distinct $g,g'$ contributing at least $b^4q^2-q$ summed over $h$.

Fix them. Then $k=(g')^{-1}g$ is a rotation with nonzero angle and unique center $w$. For each $h$, put $e_h=hkh^{-1}$ and for a distinct conjugate $e$ put $V_e=\{z\in X:ez\in X\}$. The summand at $h$ is at most $|V_{e_h}|$: if $y=gx=g'x'$ with $x,x'\in U_h$, then $x'=kx$ and the injectively assigned $z=hx\in X$ satisfies $e_hz=hx'\in X$.

The distinct conjugates have the same rotation angle. Their domains $V_e$ intersect pairwise in at most one point: on common inputs the images differ by a fixed nonzero translation, and all these images belong to the chain. For the conjugates with $|V_e|\ge2\sqrt q$, let $W$ be the sum of these domain sizes and $r$ their number. Cauchy–Schwarz on $X$ gives
$$
                   W^2/q\le W+r(r-1)\le W+W^2/(4q),
$$
so $W\le4q/3$, including $r=0$.

For each fixed conjugate $e$, at most $H$ motions $h$ have $e_h=e$. Indeed every such $h$ sends $w$ to the unique center of $e$. Choose an anchor $a$ of the common triple $T_0$ different from $w$. Its images $ha$ are distinct sites in the disjoint target triples, all at positive distance $|a-w|$ from that center. This is why it is useful to keep a common reference triple throughout.

It follows that
$$
             b^4q^2-q
                  \le \sum_h |V_{e_h}|
                  \le 2q^{3/2}+\tfrac43 Hq .
$$
The first upper term counts all light contributions with their actual repetitions, using only $|G|\le q$. Rearrangement proves (5).

## 4. Threshold transfer

In (5) the leading term has size
$$
                  b^4q=\frac{q^{13}}{32^4 D^{12}}
                         \gg_C n^{3/4+13\epsilon}.                 \tag{7}
$$
It dominates $1+2\sqrt q$. Thus for all sufficiently large $n$ the result is at least $n^{3/4+6\epsilon}$. The alternative (3) suffices as well, since $12/13+4\epsilon>3/4+6\epsilon$. Now $0<6\epsilon<1/4$, so [1799, Theorem (1)](https://github.com/blakestone-x/math/blob/df9d88a8a33214390af2ccbf8f4ded2a843efb98/Erdos-132-convex-lattice/heavy-circle-shell-structure-1799/theorem.md) gives the entire-set assertion and (1). This uses a strictly positive exponent margin; it does not give the endpoint.

Run **python3 -IB verify.py** and compare **replay.txt** for finite diagnostics of the profile and weighted counting identities. The diagnostics do not establish either cited asymptotic theorem or a numerical onset for this result.
