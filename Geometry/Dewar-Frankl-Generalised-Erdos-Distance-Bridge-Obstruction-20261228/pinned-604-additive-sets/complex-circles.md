# Counting rich circles in complex lines

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Application to rotations](angle-cells.md) · [Checks](check_complex_circles.py) · [Output](complex-circles-results.txt)

## 1. A four-dimensional incidence estimate

For a set $P$ of $N$ distinct sites in $\mathbb C^2$, put
$$
    C(x,y)=\{x+\zeta(y-x):\zeta\in\mathbb C,\ |\zeta|=1\}
                    \quad(x\ne y\in P).
$$
This is an ordinary real circle in the complex line $xy$. Let $M$ be the largest number of sites of $P$ on a complex affine line. Then for $b\ge1$ we propose
$$
     \boxed{\quad
       \#\{(x,y)\in P^2:x\ne y,\ |C(x,y)\cap P|\ge b\}
                    \ll N^2/b^4 + N^{7/4}+ NM .\quad}                 \tag{1}
$$
All constants are absolute. A circle with $k$ targets contributes $k$ ordered arms. In particular the count concerns incidences, with the **center also in the set**. No field relations between the two complex coordinates are assumed. The proof uses real polynomial partitioning in dimension four. Its main issue is how to count circles contained in the zero set. We give the argument for that issue first.

Each complex line can be given a complex affine coordinate, in which these circles become ordinary planar circles. A change of coordinate acts by a similarity. The estimate therefore applies to a finite set in any $\mathbb C^k$, $k\ge2$, by a generic complex-linear projection to $\mathbb C^2$. Choose a map that separates the sites and preserves independence of every pair of independent differences. This avoids finitely many proper algebraic conditions. Collinearity and ratios of collinear differences are then preserved in both directions.

## 2. Circles contained in a real hypersurface

Suppose that $F$ is a nonzero real polynomial in four real variables of degree at most $R$, where $1\le R\le N^{1/4}$. Consider any family of the circles in (1) contained in the zero set of $F$, with at least $b\ge 16R$ targets apiece. We claim that together they contribute
$$
                             O(N^{7/4}+NM)                                 \tag{2}
$$
arms. Use the full target sets for these circles. At one center the circles are disjoint, since every arm specifies its circle.

### Getting one affine span at every target

Partition the **centers** into disjoint sets $X_i$ by the following procedure in $\mathbb R^4$. For $j=1,2,3$ in order, repeatedly take all remaining centers on a real affine $j$-flat containing at least $N^{j/4}$ of them, until no such flat remains. Assign the remaining centers to one final set for $j=4$, omitting empty sets. Write $A_i$ for the defining flat, using the full space in the final step. At stage $j$ there are at most $N^{1-j/4}$ sets. For any one of them, every proper affine subflat of $A_i$ has at most $N^{(j-1)/4}$ of its centers. This includes the point bound at stage one.

For each $X_i$ separately, start with all our circles having centers there. Perform either of these deletions until neither applies.

* If the centers still incident to a target $y$ fail to affinely span $A_i$, delete the target from this part of the count.
* If a circle loses more than half its original targets, drop it.

Each target deletion in this part costs at most $N^{(j-1)/4}$ arms. Each circle deletion costs at most the number previously lost on it. Thus the total deleted over all parts is at most
$$
                 2N\sum_{j=1}^4 N^{1-j/4} N^{(j-1)/4}=8N^{7/4}.
$$
The remaining circles have at least $b/2$ surviving targets each. In every nonempty part the incident centers at each surviving target now span the same $A_i$. A target in different parts is considered separately in them.

### Infinitesimal rotations force translations

Fix a nonempty part with surviving target set $Y$ and flat $A=A_i$. Let $\mathcal V$ be the real vector space of all polynomials of degree at most $R$ vanishing on $Y$. It contains $F$. Each $Q\in\mathcal V$ vanishes identically on **every** surviving circle of this part, since its restriction has trigonometric degree at most $R$ and more than $2R$ zeros. For each $a\in A$ define the operator
$$
                        L_a Q(p)=dQ_p\big(i(p-a)\big).
$$
This polynomial has degree at most $R$. At each $y\in Y$ it vanishes for all incident centers $a$ by differentiating along the circles. It is affine in $a$, so it vanishes there for all $a\in A$. Thus $L_a\mathcal V\subseteq\mathcal V$.

Consequently the common zero set $Z$ of $\mathcal V$ is invariant under all simultaneous complex rotations about any $a\in A$. Indeed for $p\in Z$ every derivative at $t=0$ of
$$
                         Q(a+e^{it}(p-a))
$$
vanishes, since the derivative of order $k$ there is $(L_a^k Q)(p)$. This real analytic function is identically zero. Composing half turns about centers in $A$ yields every translation in the real direction space $A-A$. Conjugating by a quarter turn and composing also gives every translation in
$$
                          U=(A-A)+i(A-A).
$$
The space $U$ is a nonzero complex subspace. It cannot be $\mathbb C^2$, since $Z$ is nonempty and $F$ is nonzero. Thus $A$ lies in a complex line $B=a+U$ and $Z$ is invariant under translation along it.

### Counting cylinders and overlaps

All arms with $y\in B$ cost at most $NM$ across all parts, since the center determines its part. For the other arms choose an affine complex functional $\ell$ vanishing exactly on $B$. Every surviving target $y\notin B$ forces the entire circular cylinder
$$
                   T=\{p:|\ell(p)|^2=r^2\},\qquad r=|\ell(y)|>0,
$$
to lie in $Z$ and hence in the zero set of $F$. Indeed this is its orbit under translations along $B$ and simultaneous rotations around $a$. Each surviving circle through such a target lies on that cylinder.

There are at most $R/2$ distinct cylinders across **all** the parts. In affine coordinates on $\mathbb C^2$ with $\ell=u+iv$, the defining polynomial $u^2+v^2-r^2$ divides $F$. Divide by this monic quadratic in $u$ and test the linear remainder at both signs of $\sqrt{r^2-v^2}$ for $|v|<r$ and all other coordinates. The remainder vanishes. This quadratic is irreducible over the reals and distinct cylinders give nonassociate factors. Each cylinder determines its axis $B$, as its translation space determines $U$ and the quotient circle has a unique center.

Separate the circles contained in two distinct cylinders. Let their axes be $B,B'$, the first being the axis of the part containing $x$. Write $\ell'$ for the functional for $B'$, with linear part $l'$. For each target $y$ on the circle the function
$$
            |\ell'(x)+\zeta l'(y-x)|^2
$$
is constant for $|\zeta|=1$. Hence either $x\in B'$ or $y-x$ is parallel to $B'$. As $x\in B$, this permits at most two centers per $y$ for nonparallel axes. Parallel distinct axes are impossible since $y\notin B$. Cylinders with identical axes and distinct radii are disjoint. This costs $O(NR^2)$ arms, within (2).

Each remaining circle meets any other cylinder at most twice by the same formula, a first harmonic. Thus at least half of its surviving targets belong to just its own cylinder in the list, using $b\ge16R$. At any such uniquely assigned target there are at most $M$ centers since all are on its cylinder's axis. Doubling the count on uniquely assigned targets costs at most $2NM$. This proves (2). The argument needs no smoothness of the partition surface.

## 3. Separating the complex lines

By [Tóth's complex incidence theorem](https://arxiv.org/abs/math/0305283), at most $O(N^2/T^3+N/T)$ complex lines contain at least $T\ge2$ sites. Those with more than $\sqrt N$ sites number $O(\sqrt N)$ and so have total population $O(N)$ by the same theorem. They cost at most $O(NM)$ arms. On lines with population $t\le\sqrt N$ the dyadic range $T\le t<2T$ has $O(N^2/T^3)$ lines for $T\ge2$. We may assume $b$ larger than an absolute constant.

### Intermediate lines

First consider $b^2/8<t\le\sqrt N$. On one such line write $m$ for the number of circles of richness at least $b$ with their centers among the $t$ sites. Let $I$ count their incidences with these sites, so $I\ge bm$. Two estimates suffice.

* $I\ll t^{7/3}/b$ by counting ordered isosceles triples including repeated targets, as in [Sampled rotations §5](sampled-rotations.md). Each arm supplies at least $b$ triples.
* By [Sharir–Zahl, Theorem 1.3 and Remark 3.2](https://arxiv.org/pdf/1604.07877#page=14), for $\epsilon=1/1000$,
$$
        I\ll t^{6/11}m^{9/11+\epsilon}+t^{2/3}m^{2/3}+t+m.
$$
  Indeed the distinct circles are irreducible curves of a fixed three-dimensional family in a real plane.

For $t\ge b^5$ sum the first estimate over the dyadic ranges for a cost $O(N^2 b^{-1}(b^5)^{-2/3})$. For $t<b^5$ use the second. Bound $m^\epsilon\le t^{2\epsilon}$ since every circle uses at least one arm. Substitution of $m\le I/b$ and absorption give
$$
             I\ll t^{3+11\epsilon}b^{-9/2}+t^2/b^2+t .
$$
After multiplying by $O(N^2/T^3)$ per dyadic range this sums to $O(N^2/b^4)$. For the first term use $T^{11\epsilon}\le b^{55\epsilon}$ and for the others use $T>b^2/16$.

### Small lines

On each line with $t\le b^2/8$ use $m,I$ as above. Two circles on this line meet at most twice. Summing squared incidence degrees at the $t$ sites and applying Cauchy–Schwarz gives
$$
              I^2\le t(I+2m^2)\le tI+I^2/4 .
$$
Thus $m\le2t/b\le b/4$. On each such circle discard the targets it shares with another counted circle on that line, losing at most $2(m-1)\le b/2$ if $m>0$. Retain at least half the original incidences per circle. **Any pair of distinct targets now occurs on at most one circle**, because it determines its complex line.

## 4. Partitioning in real dimension four

It is enough to consider $b\le N^{1/16}$ by monotonicity and the $N^{7/4}$ term in (1). Take $R=\lfloor b/64\rfloor$. Apply the real polynomial [partition theorem of Guth and Katz](https://arxiv.org/abs/1011.4105) in dimension four to $P$. Use a nonzero $F$ of degree at most $R$ so each component of the complement of its zero set contains $O(N/R^4)$ sites. Equivalently one may use open sign regions of the partition factors. This version follows directly by successive simultaneous polynomial bisections of at most $2^j$ classes, with degrees $O(2^{j/4})$ at step $j$, stopping at $\asymp R^4$ classes. Points on the zero set are handled separately.

Apply §2 to the contained circles, using full target sets before discards. For each other small-line circle the restriction of $F$ has at most $2R$ zeros. Thus at least a quarter of its original incidences remain after the discards and exclusion of the zero set. The circle meets at most $2R+1$ open cells.

Let $I_0,m_0$ count original incidences and circles in this last family. In cell $j$ let $n_j$ count sites and $s_j$ count circles meeting the cell. The retained incidence count there is at most $s_j+n_j\sqrt{s_j}$. Indeed for each circle with $k$ retained targets in the cell use $(k-1)_+^2\le 2\binom k2$, the pair property of §3 and Cauchy–Schwarz. Summing gives
$$
       I_0/4\le(2R+1)m_0+
                O\left((N^2/R^4)^{1/2}(Rm_0)^{1/2}\right),
$$
since $\sum n_j^2\ll N^2/R^4$. Use $m_0\le I_0/b$ to absorb the first term and obtain $I_0\ll N^2/(R^3 b)\ll N^2/b^4$. This completes (1).

## 5. Why concentration of centers matters

The $NM$ term cannot simply be omitted. Use integers $b\ge 2$ and $H$ a large multiple of $4b$. Write $[H]=\{1,\ldots,H\}$ and use Gaussian integers in squares $[H]+i[H]$. Take the targets
$$
             y_{t,s}=\left(\frac{s}{t-i},\frac{t+i}{t-i}\right)
           \qquad(1\le t\le b,\ s\in [H]+i[H]).
$$
For $a$ in the square of side $H/(4b)$ and $c$ in the square of side $H/2$, use the centers
$$
                           x_{a,c}=\left(\frac{c-ia}{-2i},0\right).
$$
Include repeated centers just once. For each parameter pair, $s=at+c$ is allowed for all $t$, and
$$
          y_{t,at+c}-x_{a,c}
                     =\frac{t+i}{t-i}\left(\frac{c+ia}{2i},1\right).
$$
Thus this is a rich circle, and a center and target together recover $a,c$ by the two equations for $c-ia$ and $at+c$. The total number of distinct arms is $\gg H^4/b\asymp N^2/b^3$ since $N\asymp bH^2$. With $H$ sufficiently large compared with $b$ this exceeds both other terms of (1) by unbounded factors. These centers all lie on one complex line.

[The finite check](check_complex_circles.py) tests the geometry on small examples. The asymptotic bound requires the argument above. The application in [Angle cells](angle-cells.md) controls $M$ by using both site coordinates and their conjugates. It leaves the unrestricted pinned-distance problem open. A further question is whether the fourth power can be increased for the particular point sets arising from embeddings of one field.
