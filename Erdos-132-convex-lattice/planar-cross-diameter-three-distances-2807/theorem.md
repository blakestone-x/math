# Three cross distances with a cross diameter: the sharp total is ten

**2807. Theorem (computer-assisted).** Let $R,S$ be disjoint finite sets of points in the Euclidean plane, with $|R|,|S|\ge4$. Suppose at least one diameter pair of $R\cup S$ has one endpoint in each set. If the distances from $R$ to $S$ take at most three values, then
$$
                             |R|+|S|\le10.
$$
Both size profiles attaining ten are possible. Ties at the diameter **within** the classes are allowed. Apart from the diameter condition we assume nothing about distances within either class, or their relation to the cross distances.

**Examples.** For $5+5$, color the vertices of a regular decagon alternately. Cross steps are $1,3,5$ and same-color steps are $2,4$. For $4+6$, take
$$
 R=\{(0,0),(0,6),(\pm2\sqrt3,6)\},\qquad
 S=\{(\pm\sqrt3,y):y=1,5,7\}.
$$
The cross squares are $4,28,52$ and the greatest same-class square is $48$, by direct subtraction. The condition on a diameter matters: take six equally spaced points at radius one, and in the other class the center and a concentric regular hexagon of radius $\sqrt3$ rotated through $30^\circ$. The cross squares are $1,4,7$ by the cosine rule but an outer diameter has square $12$.

**Context.** This is a finite, diameter-constrained variant of the bipartite distinct-distances problem; compare [Mathialagan (2021)][math] for asymptotic bounds without this condition. Our proof adapts [2785, §§2–4][old], which tested two opposite cells with additional arithmetic, geometric and within-cell palette restrictions. Here we justify the geometric screen including equalities, treat the two golden-ratio fibers over the reals instead of using a binary residue obstruction, and need no length count or disjointness test for internal palettes. We give the whole test below. The earlier proof and the asymptotic bounds are not inputs to correctness. No claim of priority or classification of equality cases is made. Source comparison: 14 December 2026.

## 1. The two forbidden sizes

If the bound fails we can take a four-by-seven or five-by-six selection, interchanging the sides as necessary, **retaining a cross diameter**. It suffices to exclude these. Write $D$ for the diameter. Complete the list of cross squares to three distinct positive numbers if necessary, by adding unused squares below $D^2$. Scale all squares by the reciprocal of the difference of the two smaller ones. The list is then
$$
                m,\quad m+1,\quad m+t=D^2,\qquad m>0,\quad t>1,       \tag{1}
$$
with $D$ now in the scaled units. Code these by digits $0,1,2$. A restriction need not use all digits.

**No alternating diameter cycle.** Every endpoint of a diameter is strictly exposed, since the disk of radius $D$ about the other endpoint contains the entire set and its tangent there meets the disk in only that point. Any two disjoint diameter segments cross: otherwise in the convex quadrilateral of their endpoints they are opposite sides, and the sum of its diagonals strictly exceeds $2D$ by the triangle inequalities at the intersection. A cycle of cross diameters would be even, say with vertices in cycle order $u,v,p_1,\ldots,p_{2k-2}$. The successive $p_i$ alternate sides of the line of $uv$, so $p_1,p_{2k-2}$ lie on opposite sides. The disjoint edges $vp_1,p_{2k-2}u$ cannot cross, a contradiction.

**No complementary triples involving the diameter.** For three noncollinear anchors in one class there cannot be two sites in the other class whose columns on these anchors interchange $D$ and one smaller length $M$ in every entry. The midpoint of the two sites is then the circumcenter $O$ of the anchors by adding the squared distances. Write the two sites as $O\pm v$ and the circumradius as $r$. Subtracting the squared distances puts the anchors at one fixed absolute projection on $v\ne0$, measured from $O$. Thus they are among two antipodal pairs on their circle, so two are antipodal. Hence $2r,2|v|\le D$, whereas $r^2+|v|^2=(D^2+M^2)/2>D^2/2$.

## 2. Geometry of any four-by-six restriction

Four anchors in one class with six opponents cannot be collinear. To see this, put the extreme anchors at $\pm h$ on a line. For an opponent of projection $x$, the range of squared distances (maximum minus minimum) is
$$
     W(x)=\max_{y\in A}(x-y)^2-\min_{y\in A}(x-y)^2
$$
for the four line coordinates $A$. It is strictly increasing for $x\ge0$: the farthest can be taken at $-h$, and the maximum of $(x+h)^2-(x-y)^2$ over $y\ne-h$ is the maximum of strictly increasing affine functions. The other half is reversed. Opponents using all three labels therefore have at most two projections, each with at most two heights.

One radius cannot reach four collinear anchors. If some opponent uses only two labels, there must be two symmetric pairs of anchors around its projection, necessarily zero. The extreme and inner squared radii differ by a fixed positive amount. At most one possible ordered pair of those radii avoids the diameter, yielding at most two sites; all pairs using the diameter together give at most one further site since the extreme anchors would share any such diameter neighbors. The three-label projections are now symmetric, with the same absolute height at opposite projections because the farthest distance is $D$. At most two such positions can be used: among any three there is an antipodal pair about the line midpoint. Both that pair and the extreme anchors have separation at most $D$, so their cross distances are at most $D$ by the triangle inequality. Equality requires two opposite radius-$D/2$ vectors on one line, which would make the two antipodal pairs identical, impossible since the classes are disjoint. Neither member of such an antipodal pair could see an extreme at $D$. Therefore even in this case at most five opponents are possible.

Conversely the six opponents cannot be collinear: for every anchor their distances along a line would use all three radii twice, with the extremes symmetric about the anchor's projection. This puts all anchors on one perpendicular. Consequently distinct row sites have different full rows; noncollinear anchor triples also distinguish columns.

Use a noncollinear triple of anchors $P_1,P_2,0$, with Gram matrix $G_0$ for $P_1,P_2$ and $\ell$ its two diagonal entries as a column. A column of squared distances to them is $m+(\alpha,\beta,\gamma)$, with increments in $\{0,1,t\}$. Put
$$
  \eta=(\alpha-\gamma,\beta-\gamma)^{\mathsf T},\qquad
  G=\tfrac14 G_0^{-1}=\begin{pmatrix}u&v\\v&w\end{pmatrix},
  \quad \Delta=uw-v^2.                          \tag{2}
$$
For the opponent $X$ the entries of $\ell-\eta$ are $2P_i\cdot X$, so $|X|^2=(\ell-\eta)^{\mathsf T}G(\ell-\eta)$. Writing $\eta=(p,q)^{\mathsf T}$ this gives the linear system
$$
 up^2+2vpq+wq^2+xp+yq+z=\gamma,                                      \tag{3}
$$
where $(x,y)^{\mathsf T}=-2G\ell$, $z=\ell^{\mathsf T}G\ell-m$. Since $\ell=(w,u)^{\mathsf T}/(4\Delta)$ we also require
$$
 2(wx-vy)+w=2(uy-vx)+u=0,\qquad
 m=-\frac{wx+uy}{8\Delta}-z,\qquad u,\Delta>0.                         \tag{4}
$$
For a fourth anchor $A P_1+B P_2$ with column increment $\tau$ require
$$
 Ap+Bq+C=\tau-\gamma,\qquad
 4C\Delta=(A^2-A)w-2ABv+(B^2-B)u.                                   \tag{5}
$$
These follow by subtracting the squared distance to the origin. No division by an unknown zero determinant is made: $G_0$ is positive definite. The **linear** coefficient matrix in (3) may nevertheless be singular; the sieve retains that possibility.

## 3. Exact extension sieve

Here is the completeness argument for [verify.py](verify.py). Column and row permutations only rename points. The three distance digits are **never** permuted.

**Three anchors.** Enumerate all six-element subsets of the 27 ordered triples of digits. Distinctness follows from trilateration. Keep lexicographic representatives under permutation of the three anchors. Use these necessary tests:

* At most one constant triple occurs, because the circumcenter is unique. Opposite binary triples using 2 and one smaller digit are excluded by §1.
* The graph of digit 2 has no cycle. At the three-anchor stage, each column with at least two 2s joins its marked anchor indices. A pair already joined through earlier such columns cannot be joined again. Specifically, on three indices the union of earlier marked subsets of size at least two is connected whenever nonempty. A new subset of size two inside that union or a full triple meeting it in at least two gives a cycle.
* No pair of anchor rows agrees in every column: this would place all six opponents on a perpendicular bisector. Nor can any two rows give just one fixed ordered pair of radii across all columns (two circles have at most two intersections).

This leaves 24,725 triple patterns. Form the six-by-seven matrix of (3), using the six coefficients followed by the right-hand side. Its signed maximal minors give the six Cramer numerators $U,V,W,X,Y,Z$ and the coefficient determinant $d_0$. Even at a singular parameter, **if the system has a solution** the numerators equal $d_0$ times its corresponding coordinates by the adjugate identity. Thus
$$
           2(WX-VY)+Wd_0,\qquad 2(UY-VX)+Ud_0                         \tag{6}
$$
both vanish by (4). If $d_0$ is identically zero, require instead that all maximal minors vanish: consistency then forces augmented rank at most five.

For the simultaneous necessary polynomial equations in $t$ take their rational polynomial gcd, with zero denoting no restriction. Remove all factors $t$ and $t-1$, and choose positive leading coefficient when nonzero. If every coefficient after shifting $t=1+s$ is nonnegative, a nonzero polynomial cannot vanish at a positive $s$. Otherwise keep it, without assuming a root exists. There are 5,103 remaining triple patterns.

The program computes minors by exterior multiplication in increasing column order. It packs integer polynomials by evaluation at $2^{96}$ and decodes by centered remainders. The coefficient $\ell^1$ norm of any entry is at most 8 (an increment difference has norm at most 2). Each maximal minor therefore has norm at most $6!\,8^6<2^{28}$, each expression in (6) at most $5(6!\,8^6)^2<2^{58}$. The later two- and three-row difference minors below have entry norm at most 4. All decoded coefficients are thus strictly within half the base. Gcd and shifting operate on coefficient tuples, not on evaluations at a single value.

**Four anchors.** Choose the first three noncollinear, and either require all triples noncollinear, or designate the fourth anchor as strictly between two of the first three. This suffices by §2: if there is a collinear triple, put its two extremes and the off-line site first. For any pair of anchor rows, recover all possible third rows from the retained triple list by all six permutations of row roles, sorting by the pair of column digits and permitting all interchanges tied on both. Intersect the possible fourth rows from every pair that must form a noncollinear triple with it. If collinearity is designated, require its intermediate row entry strictly less than the maximum of the two extremes in every column by strict convexity of squared distance. Reject cycles of 2s on the full four-by-six array.

Intersect the polynomial conditions of the relevant triples by gcd. Also subtract the first anchor row from each other row of squared increments and then subtract each resulting row's first entry from that row. The three resulting rows are evaluations of linear functionals on the opponent differences from the first opponent. They have rank at most two. For a designated collinear triple, put the two extremes first: the second and the fourth difference rows (indexed by the original anchors) are proportional. Use all corresponding three-row or two-row minors, respectively, as additional necessary polynomial equations.

Sort columns; canonicalize over all row permutations when no collinearity is designated, or just over exchanging the two extremes with the third and fourth roles fixed otherwise. There are 620 resulting role patterns. Generating every row order and sorting columns gives 12,276 distinct ordered-row keys. This dictionary forgets the role only for extensions; the final test restores every possible role.

**Extensions.** A four-by-seven array restricted to any six columns must lie in the dictionary. Its seven columns are distinct by the noncollinear triple. Sort them, join the two six-column keys with the same first five and distinct last columns, and require every other deletion to be present. For a five-by-six array every four-row restriction must be present. Join two such keys on the first three rows, permitting all interchanges within ties of their column triples. The two added rows are distinct because the six opponents are noncollinear. Require every other row deletion to be present. Up to all permutations of rows and columns these necessary tests leave respectively 91 and 26 candidate extensions.

**Final algebra.** For each extension it suffices to exclude one four-by-six restriction in all its surviving roles. The verifier may leave a restriction undecided. It uses only these exhaustive tests for particular nonzero gcds:

* For $t^2-t-1$ and $t^2-3t+1$ take $(1\pm\sqrt5)/2$ and $(3\pm\sqrt5)/2$, respectively, retaining only values strictly greater than one.
* For a linear polynomial use its exact rational root. For $(t-2)^2,(t-2)(t-3)$ use the displayed roots. For $t^2-2t-1,t^2-4t+2,t^2-2$ use $1\pm\sqrt2,2\pm\sqrt2,\pm\sqrt2$, respectively, retaining only $t>1$. For all other gcds the role remains undecided.

Fix a retained $t$. Duplicate $\eta$ implies duplicate opponents. Otherwise row-reduce (3) and the linear part of (5) separately. Inconsistency gives exclusion; if $(A,B,C)$ is not unique or (3) has nullity greater than one, leave the role undecided. With a unique solution or affine line for (3), impose both equations on the left of (4) and the second equation of (5). These are at most quadratic in the one free variable, so evaluation at $0,1,-1$ gives their coefficients. A nonzero constant is impossible, a linear equation fixes a value, and two nonproportional quadratics eliminate their leading terms to give a linear or constant test. For a remaining quadratic discard a negative discriminant or try both roots when the discriminant is a rational square, including zero. Leave the role undecided if all three constraints vanish identically on a free line, or the required square root is not handled. Recheck all three equations on every candidate.

Require $u,\Delta,m>0$. Compute the distances inside each class in the two different coordinate systems. For differences $(i,j)$ among $(1,0),(0,1),(0,0),(A,B)$ the squared distance is
$$
                  (wi^2-2vij+uj^2)/(4\Delta);
$$
for differences $(i,j)$ of opponent vectors $\eta$ it is $ui^2+2vij+wj^2$, since $\eta$ differences are minus twice the two scalar products with the anchors. Each of these squares must belong to $(0,m+t]$. This is the only final within-class test. Any surviving solution leaves this role undecided. All computations are rational or in $\mathbb Q(\sqrt2)$ or $\mathbb Q(\sqrt5)$, ordering by comparing squared magnitudes for opposite-sign summands.

If we deliberately leave both golden-ratio gcds undecided, the last step leaves none of the 91 four-by-seven candidates and five of the 26 five-by-six candidates. With the stated exact real tests, **each** of the 117 extensions has some restriction eliminated in **all** its roles. Thus neither forbidden size is possible. $\square$

## Reproduction

Run with Python 3.10 or later and assertions enabled:

    python3 -IB verify.py | diff -u replay.txt -

Only the standard library is needed; there are no data files, floating-point decisions, or imports from the earlier proof. The last two checks verify the displayed $4+6$ example by scaled integer coordinates and the $5+5$ example by polygon step sets.

[math]: https://doi.org/10.37236/9687
[old]: https://github.com/blakestone-x/math/blob/84bea3187b2f4a182dfad2cd255b9b680e9e106d/Erdos-132-convex-lattice/ten-distances-binary-place-2785/theorem.md
