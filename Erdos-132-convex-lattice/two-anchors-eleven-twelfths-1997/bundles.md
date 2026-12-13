# Matches of unequal-length edges: nearby witnesses and conic bundles

Keep the cap, edges $e_i=A_i A_{i+1}$, pin set $X$ and profiles $F_i$ of [the main proof](theorem.md). We use the following cap properties:

* Each anchor sees the pins at strictly increasing distances, and each pin sees the anchors at strictly decreasing distances.
* The anchor edges are supporting segments of a strictly convex polygon and their lines are pairwise nonparallel. No three sites of the cap are collinear. Increasing triples of pins have the same orientation.

Let $H$ be the largest circle population of the whole set. We prove
$$
 \mathcal E_{\ne}:=
 \sum_{\substack{1\le i,j\le m\\ |e_i|\ne |e_j|}}
          |F_i(X)\cap F_j(X)|
 \le (19/18)^2m^2 H+6m^{11/4}+(50/9)m^{5/2}+m^2 .             \tag{B1}
$$
For $m=1$ the sum is empty. Suppose $m\ge2$. In the case of only two anchor edges we need only the shared-endpoint case below.

## 1. The short next match

Write
$$
 \Gamma_{ij}=\{(x,y)\in X^2:F_i(x)=F_j(y)\}.
$$
Each is the graph of an increasing partial bijection of the two ordered pin lists. Its size is the profile intersection size. For a fixed $(x,y)$, the pairs $(i,j)$ for which $(x,y)\in\Gamma_{ij}$ and $|e_i|\ne|e_j|$ also form an increasing partial matching, now between anchor-edge indices. Both facts follow using just the first coordinate of each profile.

Put $L=\lfloor m^{1/4}\rfloor$. In this latter list count separately the last entry, if any, and every entry followed by an increase greater than $L$ in either coordinate. The sum of increases in both coordinates is at most $2(m-1)$, so this costs at most
$$
 m^2\bigl(1+2(m-1)/(L+1)\bigr)\le m^2+2m^{11/4}.               \tag{B2}
$$
For the remaining entries we have a next match $(k,l)$ with
$1\le k-i,l-j\le L$. Charge the entry $(i,j,x,y)$ to this witness, retaining $(i,j)$ as part of its index. There are at most $m^2 L^2$ index quadruples. Those with
$|\Gamma_{ij}\cap\Gamma_{kl}|\le2$ therefore cost at most $2m^{5/2}$.

## 2. Affine consistency and a missing factor of L

Consider a quadruple with at least three common pin pairs. The ordered anchor matches are
$$
 (A_i,A_j),\quad (A_{i+1},A_{j+1}),\quad
 (A_k,A_l),\quad (A_{k+1},A_{l+1}).                           \tag{B3}
$$
The middle two coincide on the left exactly when they coincide on the right, by strict monotonicity of the anchor distances at a common pin pair. Thus either we have the shared-endpoint case $k=i+1,\ l=j+1$, or there are four distinct positions on each side.

For every $(a,b)$ in (B3) the matched pins satisfy
$$
                      |x-a|^2=|y-b|^2.                       \tag{B4}
$$
Take three distinct correspondences and subtract the first equation from the other two. The anchor triples on both sides are noncollinear, so this gives
$y=T(x)=Kx+t$ with $K$ invertible. Three common pin pairs have different and hence noncollinear source pins, in the same order as their images. Thus $T$ preserves orientation. If there is a fourth correspondence, the difference of its equation from the first, with $y=T(x)$ substituted, is affine in $x$ and zero at three noncollinear pins. It is identically zero. Consequently
$$
 |x-a|^2-|T(x)-b|^2
$$
is a single polynomial independent of the choice in (B3). In particular the affine map on the **anchors**
$$
               a\longmapsto A_j+K^{-\mathsf T}(a-A_i)
$$
takes all the indicated source anchors to their matched targets, by the linear coefficients. It need not be the map on the pins.

For fixed $i,j,k$ there is at most **one** possible $l$ in this case of three or more common pairs. This is immediate if $k=i+1$. Otherwise the source supporting lines of $e_i,e_k$ intersect, say at $A_i+\tau(A_{i+1}-A_i)$. The target lines must intersect at $A_j+\tau(A_{j+1}-A_j)$, a fixed point. The latter is exterior to the anchor polygon when such a match exists, since the two exposed target edges are disjoint. Through an exterior point there are only two supporting lines of a convex polygon (the two extreme rays subtending the polygon), one already used by $e_j$. No supporting line carries two edges. This proves uniqueness, not just a count averaged over target positions.

There are therefore at most $m^2L$ such quadruples. Those with fewer than $4\sqrt m$ common pairs cost at most $4m^{11/4}$. This bound needs no classification of their loci.

## 3. Rich conics

Call the remaining quadruples rich. Their common polynomial from §2 is not identically zero. Otherwise $K$ would be orthogonal and evaluation at each $a$ would give $T(a)=b$, contrary to $|e_i|\ne|e_j|$.

All source pins of a rich quadruple belong to one nonzero quadratic locus $Q$; all target pins belong to the image $Q'$ under $T$, with at least $4\sqrt m$ pins on each. We identify equations up to nonzero real scalar. Every quadratic equation carrying five cap sites is unique up to scale through those five: for each of them the product of the equations of two lines pairing the other four vanishes on the four but not there, so the evaluation map on the six-dimensional space has rank five. Such a quadratic is of degree two and its symmetric homogeneous $3\times3$ coefficient matrix is nonsingular. A real singular quadratic form in three variables has projective real null set contained in a point or at most two lines unless the form vanishes identically, by diagonalization. That cannot carry five sites with no three collinear.

Take the family of **all** equations carrying at least $4\sqrt m$ pins of $X$. It is finite by five-point uniqueness. Distinct members share at most four pins. Write $N$ for their number and $J$ for the sum of their pin populations. By Cauchy–Schwarz on the $m$ pins,
$$
      J^2/m\le J+4N^2\le J+J^2/(4m),
   \qquad J\le4m/3,\qquad N\le\sqrt m/3.                      \tag{B5}
$$
This counts equations once even if they arise from many different nearby witnesses.

Fix representative equations for this family and denote their homogeneous matrices by $M_Q$, so $Q(x)=(x,1)^{\mathsf T} M_Q(x,1)$ with $(x,1)$ understood as a column. For each rich quadruple there is a nonzero real $\lambda$ such that, for **every** anchor match $(a,b)$ in (B3),
$$
      |x-a|^2-|Kx+t-b|^2=\lambda Q(x)\quad\text{for all }x.     \tag{B6}
$$
The equation for $Q'$ is proportional to $Q(T^{-1}y)$, by the five matched pins. Write $Q(x)=x^{\mathsf T}Ux+2w^{\mathsf T}x+q_0$. Then
$$
        K^{\mathsf T}K=I-\lambda U,\qquad
        K^{\mathsf T}(b-t)=a+\lambda w.                       \tag{B7}
$$
The quadratic matrix of $Q(T^{-1}y)$ is
$K^{-\mathsf T}U K^{-1}=(K^{-\mathsf T}K^{-1}-I)/\lambda$.
Thus it is scalar exactly when $U$ is scalar. In that case both rich loci are positive-radius circles.

## 4. Noncircular bundles: two strains per anchor

Fix $i,Q,Q'$, with $Q$ noncircular, and put $a=A_i$. For every admissible $\lambda$ one has
$$
 \det\left(
 \begin{pmatrix} I&-a\\-a^{\mathsf T}&|a|^2\end{pmatrix}
                     -\lambda M_Q\right)=0.                   \tag{B8}
$$
Indeed the difference inside represents $|Kx+t-b|^2$ and has rank two. The determinant is cubic with nonzero leading coefficient and vanishing constant term. There are at most **two** nonzero choices of $\lambda$.

For the same $\lambda$, any two maps $T_1,T_2$ have the same linear Gram matrix by (B7). Thus $T_2 T_1^{-1}$ is a direct isometry preserving the equation $Q'$ up to scale. There are at most four such isometries. Its rotation must permute the two orthogonal eigendirections of the nonscalar quadratic matrix of $Q'$, giving at most four angles. For a fixed angle there is at most one translation part: a nonzero translation cannot preserve $Q'$ up to scale. Comparing quadratic terms first fixes that scale to one, and comparing the linear and constant terms then puts the translation vector with last coordinate zero in the kernel of $M_{Q'}$.

Consequently for fixed $i,Q,Q'$ there are at most eight maps, each fixing $j$ by the second identity in (B7). Each map supplies at most $|Q\cap X|$ charged entries at $(i,j)$, where the notation means the number of source pins on the locus. There is no factor for the choices of $k,l$: we are counting original entries $(i,j,x,y)$ with their uniquely selected next match. The cost over all noncircular rich witnesses is thus at most
$$
                       8m JN\le(32/9)m^{5/2}.                  \tag{B9}
$$

## 5. Circular bundles: swap the radii, count the centers

For a source circle of center $c$ and radius $\rho>0$, normalize
$Q(x)=|x-c|^2-\rho^2$. Then $K^{\mathsf T}K=s^2 I$ with
$s>0,\ s\ne1$. The target circle has center $c'=T(c)$ and radius $s\rho$. Expanding (B6) around $c$ gives
$$
 a-c=K^{\mathsf T}(b-c'),\qquad
 |a-c|^2-|b-c'|^2=(s^2-1)\rho^2 .
$$
Hence for **both** endpoints of the first matched edge,
$$
                  |b-c'|=\rho,\qquad |a-c|=s\rho.              \tag{B10}
$$
The source pins have the target **anchor** radius and conversely.

Let $d_i$ count the **distinct centers** of rich circles on the perpendicular bisector of $e_i$. Each pair of distinct centers occurs together on at most one such bisector, since the edge directions are pairwise nonparallel. With (B5) this gives
$$
    \sum_i d_i\le m+\sum_i\binom{d_i}{2}
                   \le m+\binom N2\le 19m/18.                  \tag{B11}
$$
For fixed $i,j$, (B10) restricts $c,c'$ to those $d_i,d_j$ choices. For **fixed** $i,j,c,c'$ the source pin radius is forced to be $|A_j-c'|$, leaving at most $H$ choices of $x$, each with at most one $y$ by profile injectivity. This applies also when $c=c'$, and does not multiply by the number of rich concentric circles about one center. Summing costs at most $H(\sum_i d_i)^2$.

Adding (B2), the at-most-two term, the light term, (B9) and the last bound proves (B1).
