# Both ranks at least five

Assume (1) of the [main theorem](theorem.md) and that $D,B$ each have rank at least five.

## 1. All directions come from one cube

Every occupied high vertex interacts: otherwise its coefficient is isotropic in the complexification of at most a real line and hence zero. Thus the high support consists of edges from §4 of the main proof, with no other occupied vertices. On the low side the same observation shows that each occupied $D$ coefficient has some nonzero pairing with a high coefficient. In particular every occupied low point belongs to the list
$$
                P_v=\{l\pm v:l\in M_{33}(v)\}
$$
for at least one active edge direction $v$.

For each active edge the projection in (2) has rank at least three. Its rank equals the dimension of the span of $L e_{\pm v},L^*e_{\pm v}$, which is either two or four by separation of the two $v$-heights. Thus it is four. For $|v|^2=8,17$, the two transverse frequencies in the table then show that the image of $E+\bar E$ under $T_D$ consists of **all** scalar polynomials supported on the four points $P_v$. For $|v|^2=1$ its image is contained in the polynomials supported on the eight points $P_v$.

Any two such four-dimensional images intersect in dimension at least two. Therefore the corresponding $P_v$ sets meet. In particular a direction of squared length eight cannot occur: its points are of absolute type $(2,2,5)$ and fix that direction up to sign by the other two coordinates of magnitude two. All other types have absolute coordinates $(1,4,4)$, so only that one direction could occur, giving a total of four signed low points, insufficient for rank five. For the other types the coordinate of magnitude one is fixed within each $P_v$, and thus must be the same for all. Normalize it to the first coordinate. Consequently
$$
           \operatorname{supp}D\subseteq
               \mathcal P=\{(\pm1,\pm4,\pm4)\}.                \tag{3}
$$

## 2. Only the unit half-difference

First suppose every active edge has half-difference $\pm u$, $u=(1,0,0)$. Both $B,D$ have just first-coordinate heights $\pm1$. Let their respective positive-height parts be $e_u U$ and $e_u V$ in complexified real coordinates, and $W_U,W_V$ the complex spans of the coefficient vectors of $U,V$. The supports after the shift are in $M_{2467}(u),M_{33}(u)$. All mixed sums of these two planar sets are distinct, checked in the [integer replay](verify.py). At height two the equation $B\cdot D=0$ therefore gives $W_U\perp W_V$ for the bilinear product. Each has dimension at least three because the real fields have rank at least five. Both dimensions are exactly three.

The equation $U\cdot U=0$ follows at height two in the high norm. Since the frequencies lie on one circle, all pairings between nonopposite frequencies vanish. Any nonzero opposite pairing would require another nonzero opposite pairing to cancel at zero. This would give a nonsingular four-vector Gram matrix, impossible in $W_U$. Thus $W_U$ is totally isotropic, and $W_V=W_U^\perp=W_U$. In particular $V\cdot V=0$.

By (3) and (1), $d=0$ unless it is supported at $\pm u$: no other doubled coordinate unit occurs among sums in (3). But $V\cdot V=0$ now forces $d=0$ as well. Multiplying $W_U$ by $e_{-u}$ and its conjugate by $e_u$ is a pointwise real orthogonal change of coordinates. It sends $B,D$ to real unit fields on the two indicated circles with mixed inner product zero. By distinctness of mixed sums their real coefficient spaces are perpendicular. Each field must use two or more antipodal pairs since reversing this change of coordinates from just one pair could create at most four signed points, insufficient for rank five. Each thus has real rank at least four by the circle observation in §2. They cannot fit in six dimensions.

## 3. An edge of squared half-length 17

Suppose such an edge occurs. Its four-space projection in (2) has rank four and uses only $P_v$, a four-point set. Some occupied $D$ frequency lies outside it, by the rank assumption. Its nonzero isotropic coefficient and conjugate span the complexification of the complementary real plane. The four-dimensional projection and this plane in the kernel of that projection on the low span give rank six. In particular $T_D$ is injective.

Here is a short signed subset reduction. Join high vertices by all nonzero differences in $\mathcal P-\mathcal P$. This graph gives 24 edges with disjoint endpoints, hence 12 edge pairs under negation. Every actual high edge is in this list by (3). Test all subsets of at least two of the 12 pairs (one pair gives rank at most four), with the following necessary tests:

1. The union of $P_v$ for chosen edges of squared half-length 17 has size at most six, since their individual monomials lie in the image of $T_D$.
2. For each two chosen edge pairs some sum between their endpoints, allowing either sign on each edge, repeats up to unordered representation in the chosen signed support. Otherwise the two real four-spaces of their coefficient planes would be perpendicular by unit norm, impossible.

These are only necessary tests. The checker enumerates the 4,083 subsets. The survivors, grouped by the number of edge pairs, are:

| Directions | Two | Three | Four | More |
|---|---:|---:|---:|---:|
| Unit only | 6 | 4 | 1 | 0 |
| One direction of square 17 only | 4 | 0 | 0 | 0 |
| Mixed | 0 | 0 | 4 | 0 |

Unit only was treated separately. A single direction of square 17 cannot cover the low support, by §1. All four mixed survivors reduce by signs and permutations to the following. On the positive third-coordinate layer $H=(0,0,45)$ there are precisely the four edges
$$
             H\pm r+\{\pm v\},\qquad H\pm s+\{\pm u\},
$$
where the signs of the centers and offsets are independent and
$$
   r=(20,5,0),\quad v=(1,-4,0),\qquad
   s=(0,21,0),\quad u=(1,0,0).
$$
The negative layer is the negative of this set.

Denote by $E_1,E_2$ the isotropic coefficient planes for the two positive-layer edges with centers $H+r,H-r$. Their images under $T_D$ have the form
$$
                 L_j^*\operatorname{span}\{e_v,e_{-v}\},
             \qquad j=1,2
$$
with both $L_j$ supported on $(0,0,\pm4)$. By separation of $v$-heights the images are either identical or disjoint, according as $L_1,L_2$ are proportional or independent. In the disjoint case they span the entire four-point polynomial space on $P_v$. Injectivity then gives $E_1+E_2=E_1+\bar E_1$, the complexification of a real four-space. But every pairing between either of these two edges and the positive-layer edge centered at $H+s$ vanishes. Indeed their sums occur at the top height 90, and the offsets in that layer lie on a circle; none of these cross sums has zero horizontal part. The totally isotropic plane of the latter edge cannot lie in the complexification of a complementary real two-space. This rules out the disjoint case.

Thus $E_1=E_2$. The coefficient pairs in these two edges are proportional with one common nonzero multiplier: in this plane's complex coordinates the nonzero projection of $D$ annihilates both edge polynomials by the Hermitian product, and both pairs are independent, as in the determinant argument of §3 of the main proof. At the frequency $2r$ in $|B|^2$, a difference of two positive-layer offsets is needed. By the first coordinate, which must give difference 40, the only possibilities are $r+\sigma v$ minus $-r+\sigma v$ for $\sigma=\pm1$. Their two Hermitian products sum to a common nonzero multiplier times a positive sum of squared lengths; accounting for order multiplies this by two. There is no cancellation. This contradicts the unit norm, completing the high-rank proof. $\square$
