# Many rare distances from a sparse subset of a regular polygon

**2690.** A positive distance is *rare* in an $n$-point planar set if it occurs on at most $n$ unordered pairs. Write $K(X)$ for the number of rare distances actually occurring in $X$, and $N(X)$ for its number of distinct positive distances.

**Theorem.** Let $X$ be a nonempty finite set of $n$ distinct planar points. Let $u$ be a positive integer and suppose at least $u$ of the points belong to the vertex set of a regular $h$-gon, $h\ge3$. The remaining points are arbitrary. If
$$
 \begin{array}{ll}
       u^2\ge64n  & \text{for odd }h,\quad\text{or}\\
       u^2\ge352n & \text{for any }h,
 \end{array}                                                     \tag{1}
$$
then
$$
                         K(X)>u/18 .
$$
In particular there are at least two such distances. No upper bound on $h$, density in the polygon, diameter condition, separation hypothesis, or hull condition is needed. In the case where some site is neither on the given circumcircle nor at its center, we actually show
$$
                       N(X)>n/2+u/18-1.                          \tag{2}
$$

The order of the polygon may be much larger than the entire population. For example, the second criterion applies when at least $\sqrt{352n}$ points lie on one circle at angles differing by rational multiples of $2\pi$, by taking a common denominator. This is a geometric family for [Erdős problem 132][problem], not an unrestricted resolution.

Our proof counts distance sets for pairs of radii, in the spirit of the circle argument in [the December 2026 power-bound note, §1][rate]. For the cyclic directions in this problem an overlap bound independent of $h$ and $n$ is available. A second choice of reference point will be needed because a single reference set can give just half the point count. For odd order we give a direct overlap proof. For arbitrary order we use [Beukers–Smyth, §4.1][bs]. See [sources and checks](sources.md) for scope.

## 1. Comparing two sets of squared lengths

By a similarity the polygon is $H=\{z:z^h=1\}$ in the complex plane. For nonzero $p,q$ define the full list
$$
  D(p,q)=\{|p-qz|^2:z\in H\}
        =\{a-Az-\overline A/z:z\in H\},\quad
  a=|p|^2+|q|^2,\quad A=\overline p q .
$$
Include zero for now. A list is specified by the unordered pair of positive radii (retaining repetition), and by the phase $(A/|A|)H$ in the quotient of the unit circle by $H$, up to inversion. Call these data its type. For the same unordered pair of radii the lists are identical if the phases are equal up to inversion, and otherwise disjoint: two unit complex numbers with the same real part agree up to conjugation.

**Overlap lemma.** Distinct types have at most $B$ common values, where one may take
$$
                     B=8\quad(h\ \text{odd}),\qquad
                     B=44\quad(\text{any }h).
$$

We need only treat different unordered pairs of radii. Write the second list as $b-Cw-\overline C/w$, $w\in H$, and put $e=b-a$, $r=A\overline A$, $r'=C\overline C$. Both products are positive. We cannot have $e=0$ and $r=r'$ together: the sum and product determine the two squared radii as the roots of a monic quadratic. For a common value $\lambda$ put $s=a-\lambda$ and take one realizing pair $z,w$ of roots of unity. Thus
$$
                 Az+\overline A/z=s,\qquad
                 Cw+\overline C/w=s+e.                          \tag{3}
$$
Different values always give different $s$ and different pairs, regardless of other representations of a value.

### 1a. Any order

The complex Laurent polynomial
$$
             Az+\overline A/z-Cw-\overline C/w+e
$$
has Newton polygon with vertices $(\pm1,0),(0,\pm1)$, area $2$, also if $e=0$. By the theorem of Beukers and Smyth it has at most $22\cdot2=44$ pairs of roots of unity as zeros, unless it has a factor $z^i w^j-\omega$ with $\omega$ a root of unity and $i,j$ not both zero.

Such a factor would force the polynomial to vanish identically along $z=z_0 T^j,\ w=w_0 T^{-i}$, using any unit-modulus solution $z_0^i w_0^j=\omega$ and nonzero complex $T$. If exactly one of $i,j$ vanishes, there are unopposed nonconstant terms. If both are nonzero and $|i|\ne|j|$, there are again unopposed terms. Otherwise the constant coefficient requires $e=0$ and cancellation of either nonconstant power requires $|A|=|C|$, also impossible. This proves the bound for all orders.

### 1b. Direct bound for odd order

We give an elementary elimination argument that also handles the case $e=0$ or a common root of the two auxiliary quadratics. At a match put
$$
  f=Az-\overline A/z,\quad g=Cw-\overline C/w,\qquad
  f^2=P(s)=s^2-4r,\quad g^2=Q(s)=(s+e)^2-4r'.
$$
The polynomials $P,Q$ are distinct monic square-free quadratics, so none of $P,Q,P/Q$ is a square in $\mathbb C(s)$. Indeed a simple zero or pole remains, even if they share one root.

For any polynomials $L,U,V$ not all zero, the relation
$$
                         L+Uf+Vg=0
$$
implies at a match
$$
          J(s)=(L^2+U^2P-V^2Q)^2-4L^2U^2P=0.                   \tag{4}
$$
This is a **nonzero** polynomial. If $L$ and $U$ are both nonzero polynomials, a zero polynomial would make $P$ a rational square. If $U=0$ use nonsquareness of $Q$, and if $L=0$ use nonsquareness of $P/Q$ (one nonzero summand alone is immediate). These are statements about polynomial identities, so no endpoint where $f$ or $g$ vanishes is discarded.

Suppose there are at least five common values. Form rows
$$
                         (z,z^{-1},w,w^{-1},1)
$$
using one pair per common value. The coefficient vector $(A,\overline A,-C,-\overline C,e)$ is a null vector by (3). Every linear relation on the rows with complex coefficients rewrites as $L+Uf+Vg=0$ with $\deg L\le1$ and $U,V$ constants: use $2Az=s+f$, $2\overline A/z=s-f$ and the analogous formulas for $w$. Only multiples of the displayed null vector give $L=U=V=0$: the coefficients of $f,g$ force equal weights on each of the two sums in (3) within its pair, then vanishing of the affine part forces opposite weights and the stated constant. An independent relation would give a nonzero polynomial (4) of degree at most four with five different roots. Hence the matrix has rank exactly four.

The entries lie in $K=\mathbb Q(\exp(2\pi i/h))$. Normalizing the null vector by $A\ne0$ therefore puts all five entries in $K$, by linear algebra over $K$ (not by assuming the original radii or phases algebraic). Since $h$ is odd, doubling the exponents of the $h$-th roots defines an automorphism $\sigma$ of $K$. Let $c_1,\ldots,c_5$ be the images under $\sigma$ of the normalized entries. At each match,
$$
                c_1z^2+c_2z^{-2}+c_3w^2+c_4w^{-2}+c_5=0,
$$
where the first four coefficients are nonzero, and $c_5=0$ if $e=0$. Put
$$
         \alpha=c_1/A^2,\quad\beta=c_2/\overline A^2,\quad
         \gamma=c_3/C^2,\quad\delta=c_4/\overline C^2 .
$$
Twice the last relation has the form in (4), now with
$$
 \begin{aligned}
  U&=(\alpha-\beta)s,\qquad V=(\gamma-\delta)(s+e),\\
  L&=(\alpha+\beta)(s^2-2r)
       +(\gamma+\delta)((s+e)^2-2r')+2c_5 .
 \end{aligned}
$$
These polynomials cannot all be zero. That would require $\alpha=\beta,\gamma=\delta$, and then the quadratic and linear terms force $\alpha=-\gamma$ and $e=0$. But then $c_5=0$ and the constant term forces $r=r'$, excluded. Thus (4) has degree at most eight and is nonzero, proving the odd-order assertion. The proof counts distinct common values, including zero if it occurs; it does not count a symmetric pair of inputs twice.

## 2. Rotation classes and projection counts

Discard the center temporarily. Split $X\setminus\{0\}$ into its $k$ nonempty rotation classes $X_i$, obtained by intersection with the orbits $p_iH$, where $p_i\in X_i$ except that we may use $p_0=1$ for the specified polygon, even if $1\notin X$. Write $n_i=|X_i|$ and $n_0\ge u$. The center costs at most one in the population, so $\sum_i n_i\ge n-1$. The classes need not be full orbits.

Fix a nonzero reference $p$. For any collection of classes the types of $D(p,p_i)$ group their indices into singletons and pairs. Indeed a fixed type and reference prescribe the radius of $p_i$ and its direction modulo $H$ up to at most two choices, by the phase rule. If the phase equals its inverse there is at most one index. Otherwise on each individual orbit the projection $x\mapsto |p-x|^2$ is injective: equal real parts of two distinct rotated phases would require them to be conjugates, hence the phase coset to be its own inverse. In the self-inverse case the projection is at most two-to-one. The same statements hold with the reference rotated by a member of $H$, or when the two orbit roles are reversed.

Here are two consequences. In both we use actual squared distances in $X$, but allow a point to pair with itself so the total universe has $N(X)+1$ values.

1. From $X_0$ to a selected collection of classes $X_i$, use type $D(1,p_i)$ for each index. Within each group of identical types the union of actual values has size at least **half the sum of $\max(u,n_i)$** over the group. For a self-inverse phase, fix a point of either class and project the other; this gives at least half the larger population. For a nonsymmetric phase the same argument gives the full larger population, and the maximum of two such lower bounds is at least half their sum.
2. From a single point $p\in X\setminus\{0\}$ to a selected collection of classes, use type $D(p,p_i)$. In each group the actual union has size at least **half the sum of $n_i$**, by the same projection argument.

The square of a distance between two selected points lies on the specified full list because their rotation-index difference is in $H$. Counting per group uses actual unions, not two copies of a possible value. Between distinct groups we can subtract $B$ per pair as an upper bound for intersection by §1. In particular the size of a union of $M$ groups is at least the sum of their separate lower bounds minus $B\binom M2$, by the first two terms of inclusion-exclusion.

## 3. A second reference and the population bound

Assume some point $p\in X$ has radius different from both zero and one. With $B$ as in §1 use the hypothesis $u^2\ge8Bn$. Let
$$
                      k_0=\left\lceil u/(6B)\right\rceil .
$$

If $k\ge k_0$, apply the first projection count to any $k_0$ indices. There are at most $k_0$ groups. Thus
$$
 \begin{aligned}
   2N(X)&\ge u k_0-B k_0(k_0-1)-2\\
        &>5u^2/(36B)-2\ \ge\ 10n/9-2
                            \ \ge\ n+u/9-2 .
 \end{aligned}                                                    \tag{5}
$$
The strict step uses $k_0-1<u/(6B)$, including when the quotient is integral.

Now suppose $k<k_0$, so $u>6Bk$. Start with all $k$ indices in the first projection count. Use the second count with reference $p$, retaining indices whose second types are different from every first type. There are at least
$$
                          l=\lceil k/3\rceil
$$
such indices, as follows. Let $b$ count the classes at radii different from one. All $b$ indices are available since neither radius in their second type is one. Among the other $k-b$ indices, a second type can agree with a first one only if that first index has radius $|p|$. There are at most $b$ such first types. Each can block at most two indices at the second reference by the phase rule. Thus the available count is at least $\max(b,k-2b)\ge k/3$. This reasoning permits repeated radii and both inverse phases at either reference.

Use just $l$ available indices $T$. Their types may coincide with each other, but none coincides with a first type. The combined group count is at most $k+l$. Therefore
$$
 \begin{aligned}
  2N(X)
   &\ge\sum_{i}\max(u,n_i)+\sum_{i\in T}n_i
                          -B(k+l)(k+l-1)-2\\
   &\ge n-3+lu-B(k+l)(k+l-1).
 \end{aligned}                                                    \tag{6}
$$
The last step uses $\max(u,n_i)+n_i\ge n_i+u$ at each selected index and charges the possible center once. Using $k+l\le4l$ and $k+l-1\le4k/3-1/3$ gives
$$
       B(k+l)(k+l-1)\le (16Bk/3-4B/3)l
                          <(8u/9-4B/3)l .
$$
Since $l\ge1$ and $B\ge8$, (6) gives $2N(X)>n+u/9-2$ also in this case. This proves (2).

## 4. Count rare distances

At most
$$
      \left\lfloor\frac{\binom n2}{n+1}\right\rfloor
                    =\lfloor n/2\rfloor-1
$$
positive distances can occur on more than $n$ unordered pairs, since $n\ge u\ge8B\ge64$. Here we take $u$ positive as the number of vertices guaranteed by (1), which forces $u^2\ge8Bn$ and $u\le n$. Subtracting this upper bound from (2) gives $K(X)>u/18$.

If every point is on the given circle except for a possible center, one of the $u$ polygon vertices already sees at least $(u-1)/2$ distances on the circle. Every such distance except possibly the radius occurs on at most $n$ pairs, by the two-neighbor bound at each circle point, since no center pairs use it. Thus $K(X)\ge(u-3)/2>u/18$ here as well. This proves the theorem.

[problem]: https://www.erdosproblems.com/132
[rate]: https://itsdavis.com/solved-conjectures/results/erdos-132-rare-distances/rate/
[bs]: https://webhomes.maths.ed.ac.uk/~chris/preprints/beukers_smyth.pdf#page=7
