# Weighted profiles and normalized frames: a finite circle inequality and the 15/16 threshold

For a finite planar set $S$ of distinct points, let $n=|S|$, let $D$ be its number of distinct positive distances, and let $H$ be the largest number of sites lying on one positive-radius circle. A **chain** here is a list of sites in strict convex position in the indicated cyclic order (either sense, starting at the indicated first site), with
$$
                        |x-z|>\max(|x-y|,|y-z|)
$$
for every increasing triple $x,y,z$ in the list. Strict convex position refers to the vertices of the list's own convex hull.

**Finite inequality.** For any positive integers $u,v$ such that there is a chain of length at least $u+v+2$,
$$
 \boxed{\quad \frac{3u^2v}{16D^3}
 \ \le\ \frac{\max\{H,\,9D^{3/4}\}}{v}
     +\sqrt{\frac{100H^2}{99u^2}+\frac{21}{\sqrt u}
                       +\frac{1}{u}+\frac{2}{\sqrt v}}\ .\quad}       \tag{1}
$$
The proof of (1) below is elementary; in particular it needs no unspecified constant from a curve-incidence theorem.

**Inverse theorem.** Fix $C\ge1$ and $0<\epsilon<1/16$. Suppose $D\le Cn$ and at least $n^{15/16+\epsilon}$ sites of $S$ are in strict convex position. For all sufficiently large $n$ depending on $C,\epsilon$, some circle contains at least $n^{3/4+2\epsilon}$ sites. Apart from a possible site at its center, the **entire** set lies on $k=O_C(1)$ concentric circles about that center.

Let $\mathcal R$ count distances occurring on at least one and at most $n$ unordered pairs. With the same hypotheses,
$$
       D-\mathcal R=O_C(n^{2/3}),\qquad
       \mathcal R\ge (k+1)(n-1)/4-O_C(n^{2/3}).                      \tag{2}
$$
In particular, under the convex subset condition alone, $\mathcal R\ge n/2-O(1)$ for all sufficiently large $n$.

**Background.** The three-anchor method and the comparison point here come from [Cinna Davis, *The regular-polygon threshold for intervertex distances*, inverse theorem and §§1–2](https://itsdavis.com/solved-conjectures/results/fishburn-polygon-rigidity/proof/); see also the [sources and earlier credits](https://itsdavis.com/solved-conjectures/results/fishburn-polygon-rigidity/sources/). The hypothesis in that inverse theorem is a convex subset of size at least $n^{1-1/4096}$. We use overlapping triples with a triangular weight, and keep **all** congruence classes in a common sum rather than choosing a single reference triple. We adapt the center summation from the [normalized-frame argument, 1596 §3](https://github.com/blakestone-x/math/blob/d235ba14999d8d237ab00e4b58a2056317dc7e02/Erdos-132-convex-lattice/effective-normalized-frames-and-ring-energy-1596/theorem.md), with different numbers of anchors and tested pins. The shell conclusions use [1799, Theorem (1)](https://github.com/blakestone-x/math/blob/df9d88a8a33214390af2ccbf8f4ded2a843efb98/Erdos-132-convex-lattice/heavy-circle-shell-structure-1799/theorem.md). The comparison concerns the stated sufficient exponent, not historical priority or optimality. There is no assertion at the endpoint $15/16$.

## 1. Profiles with a triangular weight

Use the first $u+2$ sites of a chain as anchors and the next $v$ as the pin set $X$. Let $T_i$ be the ordered triple of consecutive anchors starting at $i$, $1\le i\le u$. For a triple $T=(a_1,a_2,a_3)$ write
$$
                   F_T(x)=(|x-a_1|^2,|x-a_2|^2,|x-a_3|^2).
$$
This profile is injective on $X$ even in its first coordinate, by the chain property. The entries strictly decrease along the triple. Replace the squared lengths by their increasing ranks $1,\ldots,D$. For fixed $x$, the sum of the rank spans (first minus last) of the $u$ profiles is at most $2D$, since each adjacent rank decrement appears at most twice.

Set $T_*=4D/u$ and give a profile of rank span $s$ weight $(1-s/T_*)_+$, where $r_+=\max(r,0)$. The total weight on the $uv$ occurrences is at least $uv/2$. The sum of squared weights over *distinct possible profiles* is at most
$$
 D\sum_{s\ge2}(s-1)(1-s/T_*)_+^2
 \le D\int_0^{T_*} x(1-x/T_*)^2\,dx
 =DT_*^2/12 .
$$
There are at most $D$ possible first ranks and $s-1$ middle choices. In the integral comparison, use $x\in[s-1,s]$ for the terms with $s\le T_*$.

By Cauchy–Schwarz on profile multiplicities,
$$
 \mathcal E=\sum_{i,j}|F_{T_i}(X)\cap F_{T_j}(X)|
    \ \ge\ \frac{3u^4v^2}{16 D^3}
    = b u^2v,\qquad b=\frac{3u^2v}{16D^3}.                         \tag{3}
$$
All pairs in this energy are ordered, including the diagonal.

## 2. Congruences and noncircular quadratics

**Translation bound.** A nonzero translation carries at most two sites of any strictly convex subset back into that subset. Otherwise three directed segments with the same displacement lie on three distinct parallel lines, since no three sites are collinear. Interpolating the two outer segments onto the middle line gives a parallel segment of the same length in the convex hull. Since the endpoints of the given middle segment are extreme, they are the endpoints of the hull section on that line. The interpolation would have to give that segment exactly, exhibiting its endpoints as proper convex combinations, a contradiction.

For two triples with sites $a_\ell$ and $b_\ell$, equate their profiles at $x$ and $y$. Subtract the first squared equation from the other two. Both triples are noncollinear, so the two resulting linear equations give $y=Kx+t$ with $K$ invertible. The three polynomials
$$
                   |x-a_\ell|^2-|Kx+t-b_\ell|^2                     \tag{4}
$$
are identical as functions of $x$ by construction. If this polynomial is identically zero, then $K$ is orthogonal and $Ka_\ell+t=b_\ell$ by evaluating at the anchors. Thus for noncongruent ordered triples the source pins of all common profiles lie on a single nonzero polynomial of degree at most two.

We give an explicit bound on the possible number of chain sites on such loci. Five distinct sites with no three collinear determine a quadratic equation uniquely up to scale: evaluation on the space of polynomials of degree at most two has rank five, since for each chosen site the product of lines through two pairs of the other four vanishes at exactly those four among the five.

**Quadratic bound.** If $p$ sites of a chain lie on a fixed nonzero polynomial $Q$ of degree at most two whose quadratic matrix is not scalar, then
$$
                                p\le9D^{3/4}.                        \tag{5}
$$
For $p<18$ this follows from $D\ge p-1$ for $p\ge2$ by pinning the first site (and $D\ge1$ throughout). Otherwise take the subchain on those $p$ sites. Use (3) there with $u_0=\lfloor p/2\rfloor-2$ and $v_0=\lceil p/2\rceil$, both at least $p/3$. If two anchor triples have at least five common profiles, the polynomial (4) is a multiple of $Q$, possibly zero, by the five-point observation on the source pins. It therefore vanishes at the three source anchors too. Hence $Kx+t$ maps the three anchors to their respective targets and, since the squared distances in (4) also agree at the other anchors, the triples are congruent. The affine map sending a noncollinear triple to a congruent one is an isometry. Its orientation is positive because increasing triples on the chain have the same orientation.

The polynomial $Q(Kx+t)$ also vanishes at the five source pins, so is a nonzero multiple of $Q(x)$. Therefore the rotation $K$ preserves or interchanges the two orthogonal eigendirections of the nonscalar real symmetric quadratic matrix. There are at most four such rotation angles. For a fixed source triple, two different target triples cannot use the same angle, since that would make them translates, violating the translation bound on three points. This also holds for overlapping triples; distinct starts give different first sites. Thus per source triple at most four terms cost as much as $v_0$ each, and all others cost at most four each. By (3),
$$
              3u_0^4 v_0^2/(16 D^3)\le4u_0(v_0+u_0)\le4u_0p .
$$
It follows that $p^4\le5184D^3<9^4D^3$, proving (5).

If instead the nonzero polynomial has scalar quadratic matrix, its zero locus is empty, a point, a line, or a positive-radius circle. Thus for each **noncongruent** pair of anchor triples the profile intersection in the original chain has size at most
$$
                              P=\max\{H,9D^{3/4}\}.                  \tag{6}
$$
In particular the total of the **congruent** terms of (3) is at least $(b-P/v)_+u^2v$.

## 3. All congruent terms in one moment

Partition the $u$ triples by ordered congruence. In each class choose one template triple from it. Let $h_i$ be the unique direct isometry sending $T_i$ to its class template, and $D_i=h_i X$. The maps are distinct within each class. For $i,k$ in the same class the profile intersection size equals $|D_i\cap D_k|$, since three noncollinear squared distances determine a pin uniquely in the common frame.

For $z\in X$ and $1\le k\le u$, define
$$
    N_{zk}=\#\{i:\ i\text{ in the class of }k,\ h_i z\in D_k\}.
$$
Summing in $z,k$ gives exactly the total congruent energy. A single Cauchy–Schwarz, on these $uv$ entries, now yields
$$
             \mathcal S=\sum_{z,k}N_{zk}^2
                         \ \ge\ (b-P/v)_+^2 u^3 v.                 \tag{7}
$$
There is no factor for the number of classes. The diagonal $i=j$ in this second moment costs at most $u^2 v$. Each off-diagonal term involves indices $i,j,k$ all in the same class.

Fix one class of size $t$. For distinct indices $i,j$ in it, $h_i h_j^{-1}$ is a rotation by a nonzero angle. Indeed, equality of the angles of $h_i,h_j$ would make the two triples translates, again impossible. Let $w$ be the unique center of this rotation. For each $k$ in the class, every $z$ counted at this $i,j,k$ gives a distinct site $h_k^{-1}h_jz$ in $X$ sent back into $X$ by
$$
                         h_k^{-1}h_i h_j^{-1}h_k.                   \tag{8}
$$
Let $F_k$ be the full domain in $X$ sent back into $X$ by (8), with $i,j$ fixed. These rotations have common angle and centers $h_k^{-1}w$. Different centers give domains intersecting in at most two sites, since the images of common inputs differ by one fixed nonzero translation. Equal centers give identical domains.

For each center $w$ arising from an ordered $i\ne j$ in this class, group the class indices into the nonempty sets
$$
        C_{w,y}=\{k:h_k^{-1}w=y\},\qquad
        r_{w,y}=|C_{w,y}|,\quad f_w=\max_y r_{w,y},\quad
        E_w=\sum_y r_{w,y}(r_{w,y}-1).
$$
Every $f_w\le H$: choose one template anchor $a\ne w$. For the indices in $C_{w,y}$ the sites $h_k^{-1}a$ are distinct, because they have the same offset in triples with distinct starts. They are on the positive-radius circle of center $y$ and radius $|w-a|$. Also $E_w$ is exactly the number of ordered $i\ne j$ in this class with center $w$, since $h_i^{-1}w=h_j^{-1}w$ characterizes the fixed point of $h_i h_j^{-1}$. Hence $\sum_w E_w=t(t-1)$.

For fixed $i,j$, put $W=\sum_k|F_k|$. By Cauchy–Schwarz on $X$ and the domain intersections,
$$
          W^2/v\le\sum_{k,l}|F_k\cap F_l|\le f_w W+2t^2,
                 \qquad W\le v f_w+\sqrt{2v}\,t .                 \tag{9}
$$

## 4. Summing centers before classes

Two distinct sets $C_{w,y}$, indexed by distinct pairs $(w,y)$, intersect in at most one index: when $w$ is the same they are disjoint, and for different $w$ two common indices would give two direct isometries agreeing on two distinct sites, hence identical. Count as large those sets having more than $10\sqrt t$ members. Write $L_w$ for the sum of the large sizes at $w$, $L_*=\sum_w L_w$, and $a_*$ for the number of large sets. Cauchy–Schwarz on the $t$ indices gives
$$
        L_*^2/t\le L_*+a_*^2\le L_*+L_*^2/(100t),
                       \qquad L_*\le100t/99 .                      \tag{10}
$$

For $f_w\le10\sqrt t$, summing $f_w E_w$ costs at most $10t^{5/2}$ in total. On the remaining centers we have $E_w\le10t^{3/2}+H L_w$, since each small class has $r_{w,y}\le10\sqrt t$ and the sizes at each fixed $w$ sum to $t$. Also $\sum_{w:f_w>10\sqrt t} f_w\le L_*$. Using $f_w\le H$ on the $H L_w$ terms gives
$$
           \sum_w f_w E_w
             \le 10t^{5/2}+10t^{3/2}L_*+H^2L_*
             \le 21t^{5/2}+(100/99)tH^2 .                         \tag{11}
$$

By (9), the contribution of the class to the off-diagonal part of $\mathcal S$ is at most $v\sum_w f_w E_w+\sqrt{2v}\,t^3$. Sum (11) over the classes, using $\sum t=u$, $\sum t^{5/2}\le u^{5/2}$ and $\sum t^3\le u^3$. Reinserting the diagonal,
$$
      \mathcal S\le u^2v+21u^{5/2}v+(100/99)uvH^2+\sqrt{2v}\,u^3 .
$$
Combining with (7), dividing by $u^3v$ and bounding $\sqrt 2$ by $2$ proves (1).

## 5. The threshold

Take a convex-position subset of size $m\ge n^{15/16+\epsilon}$. Divide strictly exposing normal directions at its vertices into four half-open quadrants. Rotate coordinates so that a most populated quadrant is centered around vertical up. Its at least $m/4$ sites have supporting upper lines of slopes in $[-1,1]$. Strict exposure at both ends makes every chord slope strictly between $-1$ and $1$ and forbids equal horizontal coordinates. In increasing horizontal order they form a strictly concave chain: any middle site lies above the chord spanning it. Every two forward chord vectors have positive dot product, proving the required distance inequalities for triples.

Use $u=v=\lfloor m/10\rfloor$ in (1), permissible for large $m$. If $H<n^{3/4+2\epsilon}$, multiplication of (1) by $u$ gives
$$
         \frac{3u^4}{16D^3}
             \ll H+D^{3/4}+u^{3/4}
             \ll_C n^{3/4+2\epsilon}.
$$
But the left side is $\gg_C n^{3/4+4\epsilon}$, impossible for sufficiently large $n$. Thus $H\ge n^{3/4+2\epsilon}$, and [1799, Theorem (1)](https://github.com/blakestone-x/math/blob/df9d88a8a33214390af2ccbf8f4ded2a843efb98/Erdos-132-convex-lattice/heavy-circle-shell-structure-1799/theorem.md) applies at exponent margin $2\epsilon\in(0,1/4)$, giving the shell assertion and (2).

For the final rarity statement, if $D>n$ there are fewer than $n/2$ nonrare distances by counting pairs. Otherwise take $C=1$. For $k\ge2$ (2) suffices; for $k=1$ a circle pin sees at least $(n-2)/2$ positive chord lengths. Each chord length has degree at most two on the circle, and at most one such length can gain pairs from a site at the center. This proves the claim.

## Diagnostics

Run **python3 -IB verify.py** and compare **replay.txt**. The finite diagnostics check the weighted count, frame identities, quadratic and center bookkeeping on explicit instances, not the large-$n$ conclusion. The theorem concerns a convex subset condition for [Erdős–Pach #132](https://www.erdosproblems.com/132), not the unrestricted linear rarity question.
