# Unequal edge lengths: next matches, conics and repeated bisectors

Use the [notation and selected occurrences](theorem.md). The goal is
$$
              E_{\ne}/M^2\le10H+34M^{3/4}\sqrt k.               \tag{9}
$$
The next-match and strain argument is adapted from [1997, bundles](https://github.com/blakestone-x/math/blob/f17812d58a8cba53e9fe08ea1256c15f4e4de18b/Erdos-132-convex-lattice/two-anchors-eleven-twelfths-1997/bundles.md). Here pins are not required to have a common order, and anchor and pin sets can meet many chains.

## 1. Next matches in ordered chain pairs

Set $L=\lceil M^{1/4}\sqrt{k}\rceil\le 2M^{1/4}\sqrt k$. For each ordered pair of pins $x,y$, and each ordered pair of anchor chains, consider pairs of eligible edges $i,j$ in the respective chains with
$$
                          F_i(x)=F_j(y),\qquad |e_i|\ne |e_j|,
$$
where $e_i$ denotes the segment $(A_i,B_i)$. Split into decreasing and increasing profiles by the sign of the rank gap. For each sign we have an increasing partial matching in the two edge-index lists. Indeed each sign is a single run on each chain for the given pin, and the **first** profile entries in the two runs change strictly in the same direction. This statement orders edges for fixed pins, not the pins themselves.

Charge separately the last entry of each nonempty matching and any entry followed by an index increment exceeding $L$ on either side. There are at most $2k^2$ last entries per pin pair. For a fixed sign and pair of chains the two increments sum over the list to at most the sum of the two chain sizes. Summing over all ordered chain pairs and signs costs at most $4kM$ in increments per pin pair. These separate charges therefore total at most
$$
              M^2(2k^2+4kM/L)\le 6M^{11/4}\sqrt k.              \tag{10}
$$

Charge every remaining occurrence to its uniquely chosen next match $(i',j')$, retaining $i,j$. There are at most $M^2L^2$ quadruples. For each quadruple the pin pairs charged to it give the same four anchor correspondences
$$
          (A_i,A_j),\ (B_i,B_j),\ (A_{i'},A_{j'}),\
          (B_{i'},B_{j'}),                                     \tag{11}
$$
each with $|x-a|^2=|y-b|^2$ at the corresponding $(a,b)$. The middle two correspondences share a site on the left exactly when they do on the right: strict monotonicity on the run excludes a duplicated value at distinct sites. Each side therefore uses three or four anchors in one chain, every three distinct ones noncollinear.

Subtract the first equation from two others for three distinct correspondences. This gives $y=T(x)=Kx+t$ with $K$ invertible by noncollinearity on both sides. In particular for that quadruple each source or target pin is used at most once. The quadruples receiving at most $2k$ pairs cost at most
$$
              2k M^2 L^2\le 8 M^{11/4}\sqrt k                 \tag{12}
$$
by $k^{3/2}\le M^{1/4}$.

For all other quadruples we have three noncollinear source pins since a line carries at most $2k$. After substituting $T$, subtracting any two correspondence equations gives an affine polynomial in $x$, hence an identity. Thus
$$
                         |x-a|^2-|T(x)-b|^2                    \tag{13}
$$
is a common polynomial independent of the correspondence. Its linear coefficients imply that the affine map $a\mapsto A_j+K^{-\mathsf T}(a-A_i)$ takes all indicated source anchors to the target anchors.

For fixed $i,j,i'$ this determines at most one possible $j'$ in the present case. When the source edges share an endpoint the target edges share one, so it is immediate. Otherwise the two source lines meet, at some $A_i+\tau(B_i-A_i)$. The target intersection point must be $A_j+\tau(B_j-A_j)$. It is exterior to the hull of the target anchor chain: the two lines support that hull on disjoint edges. From an exterior point only two lines support the polygon (extreme rays to it), and one is already specified by $j$. No two edges of this chain have the same line. Crucially, $j'$ has to be in the **same** chain as $j$ by our matching rule.

Hence at most $M^2L$ quadruples remain. Those receiving fewer than $4\sqrt M$ pairs cost at most
$$
                           4 M^{5/2} L \le8 M^{11/4}\sqrt k.    \tag{14}
$$

## 2. Equations with many pins

For a remaining quadruple, (13) is a nonzero polynomial: identity with zero would force $K$ orthogonal and $T(a)=b$ at both ends of the initial edge, against unequal lengths. Its zero set contains at least $4\sqrt M$ source pins, and the image under $T$ contains as many target pins.

Use all real equations of degree at most two, up to nonzero scaling, that are nonzero polynomials vanishing on at least $4\sqrt M$ pins. Each is of degree two and nonsingular as a homogeneous quadratic form on three coordinates: a singular form has projective real locus empty, a point, or contained in two lines, by diagonalization. Two lines carry at most $4k<4\sqrt M$ pins. Each such nonsingular conic has no three collinear points. Any five of its pins determine it up to scale, since to separate one of the five take the product of the equations of lines pairing the other four; hence the five evaluations on a six-dimensional space are independent. In particular the family is finite and distinct equations share at most four pins. For the number $N$ of equations and the sum $J$ of their pin populations, Cauchy–Schwarz gives
$$
             J^2/M\le J+4N^2\le J+J^2/(4M),
             \qquad J\le4M/3,\qquad N\le\sqrt M/3 .              \tag{15}
$$

For source and target equations $Q,Q'$, the latter proportional to $Q\circ T^{-1}$, write
$$
         Q(x)=x^{\mathsf T} U x+2w^{\mathsf T}x+q_0,
$$
with $U$ symmetric, and let $M_Q$ be the homogeneous $3\times3$ matrix. For some real $\lambda\ne0$, (13) equals $\lambda Q(x)$. Thus
$$
          K^{\mathsf T}K=I-\lambda U,\qquad
          K^{\mathsf T}(b-t)=a+\lambda w .                       \tag{16}
$$
The quadratic matrix of $Q\circ T^{-1}$ is $(K^{-\mathsf T}K^{-1}-I)/\lambda$, scalar exactly when $U$ is scalar. The scalar case here is a pair of positive-radius circles.

## 3. Nonscalar case

Fix $i,Q,Q'$ and $a=A_i$. Then
$$
 \det\left(
  \begin{pmatrix} I&-a\\-a^{\mathsf T}&|a|^2\end{pmatrix}
                         -\lambda M_Q\right)=0,
$$
because the matrix inside represents $|Kx+t-b|^2$. This polynomial is cubic with nonzero leading coefficient and zero constant term, leaving at most two nonzero choices. For fixed $\lambda$, any two maps $T_1,T_2$ give an isometry $T_2 T_1^{-1}$ by (16), preserving $Q'$ up to scale. There are at most eight such isometries, including possible reflections: the orthogonal part must permute the two orthogonal eigendirections of the nonscalar quadratic matrix, with signs. For each such part the translation is unique, since a translation preserving the equation first fixes its scale by the quadratic terms, and then its translation vector with last coordinate zero lies in the kernel of the nonsingular homogeneous matrix by the linear and constant terms.

This leaves at most sixteen maps for fixed $i,Q,Q'$, each determining $b=A_j$ by (16), hence $j$ by distinctness of edge starts. For each map there are at most $|Q\cap X|$ original occurrences by the uniquely chosen next match. The total cost in this case is at most
$$
                         16 M JN \le 8 M^{5/2}.                \tag{17}
$$

## 4. Circular case

Take $Q(x)=|x-c|^2-\rho^2$. Then $K^{\mathsf T} K=s^2 I$ with $s>0$ and $s\ne1$ by (16). The target center is $c'=T(c)$ with radius $s\rho$. Expanding (13) about $c$ gives
$$
   a-c=K^{\mathsf T}(b-c'),\qquad
   |a-c|^2-|b-c'|^2=(s^2-1)\rho^2 .
$$
Thus at both ends of the matched edges
$$
                    |b-c'|=\rho,\qquad |a-c|=s\rho .           \tag{18}
$$

Let $d_i$ count distinct centers of circles from (15) on the perpendicular bisector of $e_i$. A given pair of distinct centers occurs together on at most $k$ such bisectors because within each chain no two edges are parallel. Using $u^2\le1+2u(u-1)$ for nonnegative integers,
$$
      \left(\sum_i d_i\right)^2
           \le M\sum_i d_i^2\le M(M+2k N^2)\le 2 k M^2 .
$$
If we count only centers of circles in the family having at least $\sqrt{Mk}$ pins, their number is at most $J/\sqrt{Mk}\le(4/3)\sqrt{M/k}$. Repeating the same count for the restricted $d_i'$ yields $(\sum_i d_i')^2\le5M^2$.

For each $i,j$ the centers $c,c'$ are among these bisector choices by (18). At fixed $i,j,c,c'$ both pin radii are forced by (18). The number of original occurrences is at most twice the smaller pin population: for each input the two distances to the distinct target anchors determine at most two pins, and conversely. This does not assume a single side or a unique next quadruple across different inputs. When the smaller population is below $\sqrt{Mk}$ the total charge is at most $4 k M^2 \sqrt{Mk}$. Otherwise the restricted count applies and gives at most $10 H M^2$. Together this is at most
$$
                         4 M^{11/4}\sqrt k+10 H M^2           \tag{19}
$$
by $k\le M^{1/6}$. Summing (10), (12), (14), (17) and (19) gives (9).
