# A common field for a family of small sums with dilates

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Digit characters](digit-characters.md) · [Rotation scales](rotation-scales.md) · [Fractional fields](fractional-fields.md) · [Checks](check_operator_families.py) · [Output](operator-families-results.txt)

## 1. The simultaneous estimate

Let $A\subset\mathbb C$ have $a$ elements, $K\ge1$, $k=\log(2K)$, and
$$
 \Lambda\subseteq\{\lambda\in\mathbb C^\times:|A+\lambda A|\le Ka\},
          \qquad F=\mathbb Q(\Lambda).
$$
Take $\Lambda$ nonempty. Assuming $\log a\ge Ck^2$ for a sufficiently large absolute constant, we propose
$$
    \boxed{D=[F:\mathbb Q]\ll k,\qquad
             D\,\max_{\lambda\in\Lambda} h(\lambda)\ll k .}                \tag{1}
$$
Here $h$ is absolute logarithmic height. The degree factor is for the **entire field** even when the scalars have different degrees. More precisely, for some nonzero $F$-linear space $V$ of finite rational dimension $r$,
$$
      |A\bmod V|\le\exp(O(k^2)),\qquad
      r\left(1+\max_{\lambda\in\Lambda}h(\lambda)\right)\ll k .            \tag{2}
$$
We give an entropy proof of the common field, using [Rotation spaces §2](rotation-spaces.md) (RS). For the height we use the proposed [Digit characters (2)](digit-characters.md) as an input.

A consequence is a test for arbitrary sites in the pinned-distance problem. One may assign **a separate additive set to each pin and each target**, and test expansion on a single ordered arm at a time. Neither assignment needs to contain any of the sites. Positive probability of small expansion in §4 gives a short ordinary rotation list and, in the specified ranges, degree and height bounds in the original configuration.

## 2. Simultaneous invariance at almost every parameter

For $X$ uniform on $A$, take the largest maximizing rational subspace $V(s)$ at each parameter $s>0$ in RS (3),
$$
            f_X(V)-s\dim_{\mathbb Q} V,
          \qquad f_X(V)=H(X\mid X\bmod V).
$$
We first prove the following bound, independent of the size of $\Lambda$:
$$
      \left|\{s>0:\exists\lambda\in\Lambda,\ \lambda V(s)\ne V(s)\}\right|
                                    \le \log K .                         \tag{3}
$$
Here vertical bars on a parameter set denote Lebesgue measure. When $a>K$, $\Lambda$ is finite, since a collision in $A+\lambda A$ expresses $\lambda$ as a ratio of nonzero differences. This holds in our size range.

For one $\lambda$, let $Y$ be an independent copy of $X$. By RS (4) the maximizing space for $X+\lambda Y$ contains $V(s)+\lambda V(s)$. Since the integral of the dimension of a maximizing space is the entropy of the variable, we get
$$
   \int_0^\infty\big(\dim(V(s)+\lambda V(s))-\dim V(s)\big)\,ds
              \le H(X+\lambda Y)-H(X)\le\log K .                         \tag{4}
$$
Here and below dimensions without subscript are over $\mathbb Q$. This also applies with the minus sign in the sumset hypothesis, since changing sign preserves the spaces.

Take an irredundant generating subset $\lambda_1,\ldots,\lambda_l$ of $\Lambda$ for $F$ over $\mathbb Q$. If $l=0$ the assertion is automatic. At a parameter where $m\ge1$ of these generators fail to preserve $V=V(s)$, we have $V\ne0$. The remaining $l-m$ scalars generate a field $E$ preserving $V$. Indeed the scalars mapping $V$ into itself form a field by finite dimensionality. It has degree at most $\dim V$ by evaluation at a nonzero vector of $V$. In particular $E$ has finite degree, and
$$
                           [E:\mathbb Q]\ge 2^{l-m}
$$
by adjoining the remaining generators one by one. Each extension is strict by irredundancy.

For each failing generator, $V+\lambda_i V$ is also $E$-linear, since complex scalars commute. It therefore increases the dimension in (4) by at least $[E:\mathbb Q]$. Thus the sum of these increases is at least
$$
                               m2^{l-m}\ge l .
$$
If all generators preserve the space then so does every member of $\Lambda$. Summing (4) over just the generators and dividing by $l$ proves (3). The argument for (3) used no individual degree estimates.

## 3. A common space with the height gain

We have $|A-A|\le K^2a$ by Ruzsa's triangle inequality through any $-\lambda A$, and $|A+A|\le K^4a$ by Plünnecke–Ruzsa as in [Adaptive digits §5](adaptive-digits.md). The interval RS (7) has length $\gg(\log a)/k>\log K$ for $C$ sufficiently large. Throughout this interval the dimension of $V(s)$ is positive and $O(k)$. Combining with (3) and evaluating the stabilizer field on any nonzero vector gives $D\ll k$.

Take $\lambda_*$ of maximal height and put $H=1+h(\lambda_*)$. By Digit characters (2) there is a rational space $W$ with
$$
                   \dim W\ll k/H,\qquad H(X\bmod W)\ll k^2 ,
$$
where $H(\cdot)$ denotes entropy. In the interval $[kH,3kH]$ choose a parameter satisfying simultaneous invariance in (3). By optimality at this parameter,
$$
 H(X\bmod V(s))+s\dim V(s)
                 \le H(X\bmod W)+s\dim W\ll k^2 .
$$
Thus $V(s)$ is nonzero by the size hypothesis, is $F$-linear, and has dimension $r\ll k/H$. The largest fiber of the quotient has at least $a\exp(-O(k^2))$ elements, since the largest probability is at least the exponential of minus the entropy. Add one representative from each occupied coset to that fiber. These are disjoint translates inside $A+A$, giving (2). Finally $D\le r$ proves (1).

### Counting the scalars

For a number field of degree $D$ the number of elements satisfying $D h(\lambda)\le R$ is at most $\exp(O(D+R))$. We include the details to avoid dependence on a discriminant. The denominator ideal has norm at most $e^R$. The number of ideals of such norm is at most $e^{2R}\zeta(2)^D$, by summing inverse squared norms and bounding each Euler factor by the $D$-th power of the rational one. For a fixed denominator ideal $\mathfrak b$, all the elements are in $\mathfrak b^{-1}$.

At one representative of each Archimedean place, round $\log^+|\lambda|_v$ up to an integer $r_v$. With $d_v=1,2$ according to the place, $\sum d_v r_v\le R+D$. The number of tuples is at most $\exp(O(R+D))$ by counting weak compositions. In the resulting product of intervals or disks of radii $e^{r_v}$, subdivide in every real coordinate into intervals of length at most $\tfrac14 e^{-R/D}$. There are $\exp(O(D+R))$ boxes. Two distinct elements in one box would have difference of absolute norm less than $e^{-R}$, impossible since its principal ideal times $\mathfrak b$ is a nonzero integral ideal. This proves the count. In particular all the scalars of (1) use only $\exp(O(k))$ values. This argument gives cardinality from the common field and height. Cardinality alone also follows from incidences on $A\times A$.

The maximum in (1) cannot simply be replaced by simultaneous height summed over places after taking local maxima. For $A=[1,a]_{\mathbb Z}$ and all integers $2\le q\le K/2$, the family $1/q$ meets the small-sum bound since $qA+A$ lies in an interval of length at most $(q+1)a$. Its common denominator is a least common multiple whose logarithm grows linearly in $K$ by the prime number theorem.

## 4. Separate additive sets at every pin and target

Let $P$ have $n\ge3$ distinct planar sites, $L=\log(2n)$, and $\rho=n^{-2}\sum_x D_x(P)$ as in [Rotation scales §1](rotation-scales.md) (SC). Draw distinct $x,y$ uniformly. Choose $z$ uniformly on the circle at $x$ through $y$, or use a uniform counterclockwise successor step in $[j,2j)$ with integer $1\le j\le1/\rho$, requiring a circle of size at least $2j$. Unused draws and $z=y$ count as misses. Write $u=(z-x)/(y-x)$ and $r(u)=u/(1-u)$.

Assign any sets $A_x,B_y\subset\mathbb C$ of size $a$ to the pin and target labels, before drawing. Call a hit the single test
$$
                          |A_x+r(u) B_y|\le Ka .                          \tag{5}
$$
Use $K\ge1$, $k=\log(2K)$, and fix $0<\delta<1$. Assume
$$
                     \rho\le c_\delta,\qquad
                     \log a\ge C_\delta k^2 .
$$
For a sufficiently large constant, **one ordinary list of $\exp(O_\delta(k))$ rotations covers all hits except on an event of probability below $\delta/4$**. There is no restriction on $n$ compared to $a$ in this assertion.

Use the field $K_{B_0}$ of [Fractional fields §1](fractional-fields.md), consisting of the normalized coordinates and their conjugates on the sites with at most $n/10$ distances, with field operations allowed. Write $D_0=[K_{B_0}:\mathbb Q]$. If the probability of (5) is at least $\delta$ and also $L\ge C_\delta k^2$, then
$$
               D_0\ll_\delta k,\qquad
          \Pr\big(\text{hit},\ D_0 h(u)>C'_\delta k\big)<\delta/2 .         \tag{6}
$$
Alternatively require **both** (5) and $|A_x+r(1/u)B_z|\le Ka$ for a hit. In this version (6) holds without the lower bound on $L$ if $\rho\le c_\delta/(L\log(2L))^{2/9}$.

### How the tests compose

In the single-test case give a bipartite graph on pin and target labels one edge $x,y$ for every hit, labeled $r(u)$. In the two-test case give both edges of [Fractional fields (6)](fractional-fields.md). In either case iteratively delete triples at vertices with less than $\eta/n$ remaining mass, for a small constant $\eta$ depending only on $\delta$. This costs at most $2\eta$. Every used vertex now has $\gg_\eta n$ distinct neighbors by the pair marginals as in Fractional fields §4. Thus there are $O_\eta(1)$ components, each of diameter $O_\eta(1)$. Each surviving triple belongs to one component.

In one component write $C_i$ for the set assigned to a vertex $i$. A directed step from the target to the pin on an edge labeled $r$ has multiplier $r$, with reciprocal on the reverse step. For each such step from $i$ to $j$ with multiplier $\mu$,
$$
                         |C_j-\mu C_i|\le K^{O(1)}a.
$$
Indeed the corresponding plus bound is given. The self-differences of either set cost at most $K^2a$ and the self-sums at most $K^4a$ as in §3. Insert $-\mu C_i$ in the difference estimate by Ruzsa's triangle inequality. The reverse estimate follows by scaling. For a path multiply the first estimate by the next multiplier and compose through the scaled intermediate set, again by the triangle inequality. The resulting bound for a path of length $l\ge1$ costs at most $K^{O(l)}a$.

Choose a root $o$ and fixed shortest paths from it, with products $s_i$ and $s_o=1$. For each edge from target $y$ to pin $x$, the scalar
$$
                        \lambda=r\,s_y/s_x
$$
is the product of a closed path of length $O_\eta(1)$ at the root. Hence
$$
                  |C_o+\lambda C_o|\le K^{O_\eta(1)}a
$$
by the path estimate and the same sign change. Apply (1) to **all** these products on $C_o$. They belong to a common field $F$ with
$$
            D=[F:\mathbb Q]\ll_\eta k,\qquad
                        D h(\lambda)\ll_\eta k
$$
for each product. The counting argument in §3 therefore bounds the number of scaled edge labels by $\exp(O_\eta(k))$ per component. Taking scales $p_x=1/s_x$ and $t_y=1/s_y$ as in SC (1), this provides one list for $g$, across all components, and also for $g'$ in the two-test case. The original, unscaled labels could have been different on every edge.

Taking $\eta$ sufficiently small and using SC (3) proves the ordinary-list assertion. If $L\ge C_\delta k^2$, apply the ordinary-list version of SC (5) with tolerance chosen for the surviving mass, giving (6).

### Using both tests when $a$ may greatly exceed $n$

Suppose the two-test hit probability is at least $\delta$. After pruning with small enough $\eta$, the remaining components each have mass at least a fixed positive constant depending only on $\delta$, since any pin in one of them has $\gg_\eta n$ neighboring targets each incident to mass at least $\eta/n$. For each component, the scaled labels belong to its field $F$. Assuming $\rho\le c_\delta/(L\log(2L))^{2/9}$, the final field test in Fractional fields §4 gives $K_{B_0}\subseteq F$. In particular $D_0\le D\ll_\delta k$. On all components both scaled coefficients thus have height $O_\delta(k/D_0)$. Apply the **list-free** assertion SC (2) with tolerance $\delta/4$, using the union of the scale assignments and $H$ a sufficiently large multiple of $k/D_0$. This proves (6) after allowing the pruning loss.

## 5. A converse with one common additive set

In the regime of (6), for **every sufficiently large integer $a'$** there is one common set $A'\subset\mathbb C$ of size $a'$ such that
$$
        |A'+r(u) A'|,\quad |A'+r(1/u) A'|\le a'\exp(O_\delta(k))
$$
on a subfamily of hits of probability at least $\delta/3$. The threshold on $a'$ may depend on the entire configuration. This conclusion also holds starting from an ordinary list of at most $K$ rotations with probability at least $\delta$, under $L\ge C_\delta k^2$ and $\rho\le c_\delta$. In that case use the ordinary-list estimate SC (5) instead of (6).

Indeed retain the hits satisfying the height bound in (6) with all three sites in $B_0$. Each site marginal costs at most $10\rho$ in deletions, so the asserted probability remains. Both scalars $\lambda=r(u),r(1/u)$ then belong to the same field $E=K_{B_0}$ of degree $D_0\ll_\delta k$, with $D_0 h(\lambda)\ll_\delta k$ by the height inequalities.

Embed the ring of integers of $E$ as a lattice in the product of one completion per Archimedean place. Take $A_R$ to consist of its elements with every such magnitude at most $R$. For each scalar $\lambda$ with denominator ideal $\mathfrak b$, the sum $A_R+\lambda A_R$ lies in $\mathfrak b^{-1}$ with bounds $R(1+|\lambda|_v)$ at these places. The latter lattice has covolume smaller by the factor $N\mathfrak b$. Counting lattice points in these expanding products of intervals and disks gives
$$
           \limsup_{R\to\infty}\frac{|A_R+\lambda A_R|}{|A_R|}
             \le N\mathfrak b\prod_{v\mid\infty}(1+|\lambda|_v)^{d_v}
             \le 2^{D_0}e^{D_0 h(\lambda)}.
$$
Here the lattice asymptotic is just volume divided by covolume up to relative error tending to zero, by covering with bounded fundamental cells and allowing a bounded boundary layer for each fixed lattice. It holds simultaneously for the finitely many scalars. Also $|A_R|\sim c_E R^{D_0}$ with $c_E>0$. Choose $R$ so $c_E R^{D_0}=2a'$ and then any $a'$ elements of $A_R$, which is allowed for all sufficiently large $a'$ and costs a bounded factor in the ratios.

Thus in this range local small sums can be replaced, on a substantial family, by a single large-set test. Conversely an ordinary list supplies such a common test. These conversions allow constant losses in success probability and constant factors in the logarithmic parameters.

## 6. Checks and limits

The [exact diagnostic](check_operator_families.py) and [saved output](operator-families-results.txt) test the dimension gain when only some generators stabilize a subspace, as well as the root scalings in a collection of separate additive sets. These finite examples do not verify the asymptotic estimates.

An important remaining issue is how to find the sets in (5) directly from the pinned comparisons, without first assuming a short list. The sharp sum estimate for arbitrary planar configurations in [Erdős 604](https://www.erdosproblems.com/604) remains open.
