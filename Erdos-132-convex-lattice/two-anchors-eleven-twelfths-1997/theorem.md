# Two consecutive anchors and the 11/12 convex-subset threshold

For a finite set of $n$ distinct planar sites let $D$ count its distinct positive distances, $H$ be its largest population on any positive-radius circle, and $\mathcal R$ count distances occurring on at least one and at most $n$ unordered pairs.

An **acute cap** is a list of sites, in some orthonormal coordinates, with strictly increasing horizontal coordinates and strictly decreasing successive slopes, all in $(-1,1)$.

**Finite theorem.** If there is an acute cap of length at least $2m+1$, $m$ a positive integer, then
$$
             \boxed{\quad\frac{4m^3}{9D^2}
                     \le \frac73 H+16m^{3/4}.\quad}             \tag{1}
$$
A subset of $M\ge10$ sites in strict convex position always supplies such a cap with $m=\lfloor M/10\rfloor$. No distance budget, general-position assumption on the remaining sites, or external incidence estimate enters (1).

**Asymptotic consequence.** Fix $C\ge1$ and $0<\epsilon<1/12$. If $D\le Cn$ and at least $n^{11/12+\epsilon}$ sites are in strict convex position, then for sufficiently large $n$ depending on $C,\epsilon$,
$$
                         H\ge n^{3/4+2\epsilon}.              \tag{2}
$$
Consequently, apart from a possible point at their common center, all sites lie on $k=O_C(1)$ concentric circles. Moreover
$$
                  D-\mathcal R=O_C(n^{2/3}),\qquad
       \mathcal R\ge(k+1)(n-1)/4-O_C(n^{2/3}).                  \tag{3}
$$
With the convex-subset condition alone, $\mathcal R\ge n/2-O(1)$ for sufficiently large $n$. No endpoint assertion at $11/12$ or unrestricted linear rarity bound is intended.

**Method and context.** Compare [Cinna Davis's inverse theorem and consecutive-triple method, §§1–2](https://itsdavis.com/solved-conjectures/results/fishburn-polygon-rigidity/proof/) at exponent $1-1/4096$, and the [weighted three-anchor inequality, 1989](https://github.com/blakestone-x/math/blob/89ad05f3e48b99dab0971e5f6ee37bd8dc639fcd/Erdos-132-convex-lattice/weighted-frames-fifteen-sixteenths-1989/theorem.md) at $15/16+\epsilon$. We use the triangular-weight and normalized-frame principles of 1989. Passing from three anchors to two improves the energy lower bound, but a noncongruent match of just two distances no longer forces the pins onto a conic. The additional argument in [bundles.md](bundles.md) uses the **next matched edge**, uniqueness of a second support through an exterior point, and a determinant constraint or a swap of radii for the resulting rich loci. The comparison is of sufficient exponents, not a priority claim. The final shell and rarity implications use [1799, Theorem (1)](https://github.com/blakestone-x/math/blob/df9d88a8a33214390af2ccbf8f4ded2a843efb98/Erdos-132-convex-lattice/heavy-circle-shell-structure-1799/theorem.md).

## 1. Extracting a cap and counting profiles

For each vertex of the indicated convex subset choose a strictly exposing unit normal, and divide the normal directions into four half-open quadrants. At least $\lceil M/4\rceil$ vertices belong to one quadrant. Rotate so it is centered on the upward vertical. These vertices have strictly supporting upper lines of slopes in $[-1,1]$; two cannot have the same horizontal coordinate. In increasing horizontal order every chord slope is strictly between the two respective supporting slopes. This also makes successive chord slopes strictly decreasing, by using the support at their common endpoint. Thus we have an acute cap. Writing $m=\lfloor M/10\rfloor\ge1$, one has $\lceil M/4\rceil\ge2m+1$.

Retain $2m+1$ consecutive cap sites. Write the first $m+1$ as anchors $A_i$, the last $m$ as the ordered pin set $X$. All forward chord vectors have positive mutual dot product, so distances from a fixed anchor increase strictly along the pins, and distances from a fixed pin decrease strictly along the anchors. Edge lines of $e_i=A_iA_{i+1}$, $1\le i\le m$, are pairwise nonparallel, and every other site of the cap lies strictly on the same side of each oriented edge, by strict concavity.

Let $F_i(x)=(|x-A_i|^2,|x-A_{i+1}|^2)$. This is injective on $X$. Define
$$
                \mathcal E=\sum_{i,j=1}^m |F_i(X)\cap F_j(X)|
                          =\mathcal E_{=}+\mathcal E_{\ne},     \tag{4}
$$
separating equal and unequal edge lengths. Replace squared distances by integer ranks $1,\ldots,D$ in increasing order. For fixed $x$, the sum of the rank gaps $s>0$ between the two entries of each $F_i(x)$ telescopes to at most $D$.

Give a profile weight $(1-s/T)_+$, $T=3D/m$. The sum over all $m^2$ occurrences is at least $m^2-mD/T=2m^2/3$. Over distinct profiles the sum of squared weights is at most
$$
           D\sum_{s\ge1}(1-s/T)_+^2
            \le D\int_0^T(1-x/T)^2\,dx=D^2/m .
$$
Since $\mathcal E$ is the sum of squared multiplicities of profiles, Cauchy–Schwarz gives
$$
                         \mathcal E\ge4m^5/(9D^2).              \tag{5}
$$

## 2. Equal edge lengths

For completeness we detail the edge version of the frame estimate. Group the $m$ ordered edges into classes by length. For each class choose a template edge and let $h_i$ be the direct isometry taking edge $i$ to that template in order. For two indices in a class, equality of profiles at $x,y$ is equivalent to $h_i x=h_j y$. The possible reflection in the template line is excluded because all pins are strictly on the **same** side of their respective oriented edges. The rotation angles of the $h_i$ within a class are distinct by the distinct edge directions.

For $z\in X$ and each $k$, let $N_{zk}$ count indices $i$ in the class of $k$ with $h_i z\in h_k X$. Their sum is $\mathcal E_{=}$; thus
$$
                    \mathcal E_{=}^2/m^2\le\sum_{z,k}N_{zk}^2.   \tag{6}
$$
In expanding the right-hand side, the diagonal $i=j$ costs at most $m^3$. Fix a class of size $t$. For $i\ne j$ in the class, $h_i h_j^{-1}$ is a nontrivial rotation about some $w$. For each $k$ in the class let $F_k^*$ be the domain in $X$ carried into $X$ by
$$
                            h_k^{-1} h_i h_j^{-1} h_k.
$$
Every $z$ counted for this $i,j,k$ yields a distinct member $h_k^{-1}h_jz$ of $F_k^*$. These conjugate rotations have equal angles and centers $h_k^{-1}w$.

Two different centers give domains overlapping in at most two pins. Indeed the two outputs for a common input differ by a fixed nonzero translation, and no such translation sends three vertices of a strictly convex set to vertices of that set. To see the latter, the three directed segments would be on distinct parallel lines by noncollinearity. The middle segment is the full section of the convex hull on its line, as both its endpoints are extreme. Interpolating the outer two segments into this line gives the same length within that section, contradicting strict extremality of its endpoints.

For each center $w$ arising in the class put
$$
 C_{w,y}=\{k:h_k^{-1}w=y\},\quad r_{w,y}=|C_{w,y}|,\qquad
 f_w=\max_y r_{w,y},\qquad E_w=\sum_y r_{w,y}(r_{w,y}-1).
$$
Count only nonempty fibers. A template endpoint different from $w$ maps back in such a fiber to distinct endpoints on a positive-radius circle around $y$; hence $f_w\le H$. Also $E_w$ counts the ordered pairs $i\ne j$ with center $w$, so their total is $t(t-1)$. For $W=\sum_k |F_k^*|$, Cauchy–Schwarz and the overlap bound give
$$
             W^2/m\le f_w W+2t^2,\qquad
             W\le m f_w+\sqrt{2m}\,t.                            \tag{7}
$$

Two distinct fibers $C_{w,y}$ intersect in at most one index: if they have different $w$ and two common indices, two direct isometries agree on two distinct points and are identical. Call a fiber large when it has size $>2\sqrt t$, and write $L_w$ for the sum of large sizes at $w$, $L_*=\sum_w L_w$. There are at most $L_* /(2\sqrt t)$ such fibers. Cauchy–Schwarz on the $t$ indices gives
$$
                     L_*^2/t\le L_*+L_*^2/(4t),
                         \qquad L_*\le4t/3 .
$$
Centers with $f_w\le2\sqrt t$ cost at most $2t^{5/2}$ in $\sum_w f_w E_w$. At the others $E_w\le2t^{3/2}+H L_w$, with $\sum_{w:f_w>2\sqrt t} f_w\le L_*$. Thus
$$
                 \sum_w f_w E_w\le(14/3)t^{5/2}+(4/3)tH^2.
$$
By (7), the off-diagonal cost of this class in (6) is at most $m\sum_w f_w E_w+\sqrt{2m}\,t^3$. Using $\sum t=m$ over classes, (6) gives
$$
 \frac{\mathcal E_{=}}{m^2}\le
       \sqrt{(4/3)H^2+(14/3+\sqrt2)m^{3/2}+m}.                  \tag{8}
$$

## 3. Unequal edge lengths and the total

The independent [next-match argument, (B1)](bundles.md) gives
$$
 \frac{\mathcal E_{\ne}}{m^2}
 \le (19/18)^2H+6m^{3/4}+(50/9)m^{1/2}+1 .                     \tag{9}
$$
Combine (5), (8), (9). The coefficient of $H$ is at most
$(19/18)^2+\sqrt{4/3}<7/3$. The remaining terms are bounded by $16m^{3/4}$, since $6+50/9+1+\sqrt{14/3+\sqrt2+1}<16$. This proves (1).

## 4. Transfer of the finite inequality

With $M\ge n^{11/12+\epsilon}$, take $m=\lfloor M/10\rfloor\ge M/20$. If $D\le Cn$ then
$$
         \frac{4m^3}{9D^2}\ge
                  \frac{n^{3/4+3\epsilon}}{18000 C^2}.
$$
The $16m^{3/4}$ term is at most $16n^{3/4}$, so (1) implies (2) for sufficiently large $n$. In [1799, Theorem (1)](https://github.com/blakestone-x/math/blob/df9d88a8a33214390af2ccbf8f4ded2a843efb98/Erdos-132-convex-lattice/heavy-circle-shell-structure-1799/theorem.md) take $\delta=2\epsilon\in(0,1/4)$. The distance budget and positive-radius circle hypotheses are exactly as required there. The resulting bounded-shell theorem gives (3) after dropping its nonnegative imbalance term.

For the last claim, if $D>n$, fewer than $n/2$ distances can be nonrare by counting pairs. Otherwise apply (3) with $C=1$. For $k\ge2$ its leading coefficient is at least $3/4$, enough for the claim. For $k=1$ a noncentral pin sees at least $(n-2)/2$ distinct chords since each length has degree at most two on that circle. All those lengths are rare except possibly the single radius when the center is occupied. This proves the stated $\mathcal R$ bound.

## Diagnostics

Run **python3 -IB verify.py** and compare [replay.txt](replay.txt). The integer and rational checks probe the energy argument and geometric identities; they are not a finite reduction or a substitute for the proof.
