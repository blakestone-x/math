# Distances between affine grids with different rational spans

**28 December 2026 · Proposed proof for independent review**

[Project](../README.md) · [Three reflections](chord-triangles.md) · [Exact checks](check_cross_grids.py) · [Output](cross-grids-results.txt)

## 1. A linear bound across different spans

Partition a set $P$ of $n$ points of the real Euclidean plane into $m$ pieces $P_i$ with
$$
       P_i\subset a_i+A_i [N_i]^2,\qquad [N_i]=\{0,\ldots,N_i-1\},
$$
where $a_i\in\mathbb R^2$ and $A_i$ is any invertible real $2\times 2$ matrix. The grids can be arbitrarily sheared, scaled, translated and thinned. Put $V_i=A_i\mathbb Q^2$, the rational span of the two step vectors, and $B=\sum_i N_i^2$. Equality $V_i=V_j$ is equivalent to $A_i^{-1}A_j$ having rational entries, or to commensurability of the step lattices. The translations do not enter this condition. Section 7 extends the bound to every positive arm except those whose endpoints belong to pieces sharing the same span proportional to an imaginary quadratic field. Section 8 extends [the shift argument](shift-incidences.md) to translates of any single affine lattice when their shifts are distinct modulo its rational span.

Take any family $\mathcal A$ of ordered arms $(x,y)\in P_i\times P_j$ with $V_i\ne V_j$. We propose
$$
 \begin{aligned}
 &\#\{(x,y,z):(x,y)\in\mathcal A,\ z\in P,\ |x-y|=|x-z|\}\\
 &\hspace{30mm}\le 4|\mathcal A|+O_\sigma\big(m^{3/2} B^{3/2+\sigma}\big)
                                      \qquad(\sigma>0).                    \tag{1}
 \end{aligned}
$$
The implied constant is independent of the matrices and translations. More precisely, outside $O_\sigma(m^{3/2}B^{3/2+\sigma})$ exceptional triples there are at most **four** choices for $z$ per arm, including $y$ itself.

In particular suppose $B\le n^{1+o(1)}$ and $m\le n^{1/3-\epsilon}$ for fixed $\epsilon>0$. Every dense family of arms between different spans then gives $\gg n^2$ distinct pin–distance pairs. Indeed the right side of (1) is $4|\mathcal A|+o(n^2)$ and the count bounds the sum of squared multiplicities on the selected arms. All but $o(n^2)$ arms across different spans have at most four targets of $P$ on their pinned circle.

Write $S(P)=\sum_{x\in P}D_x(P)$ for the sum of positive distance counts. In this range of $m,B$,
$$
 \boxed{\displaystyle
 S(P)=o(n^2)\quad\Longrightarrow\quad
       \max_V\sum_{i:\,V_i=V}|P_i|=(1-o(1))n .}                            \tag{2}
$$
Indeed if the span populations are $b_V$, the family of all cross-span arms has size $n^2-\sum b_V^2\ge n(n-\max b_V)$. Deleting the arms involved in any exceptional triple and counting the survivors with multiplicity at most four gives the explicit estimate
$$
                   S(P)\ge \tfrac14(n^2-\sum b_V^2)
                         -O_\sigma(m^{3/2}B^{3/2+\sigma}).
$$
This applies in particular to putative counterexamples at the scale $n^2/\sqrt{\log(2n)}$ of [Erdős 604](https://www.erdosproblems.com/604). For square lattices in complex notation, a ratio of step vectors outside $\mathbb Q(i)$ certifies different spans. In general the pieces can even share a common step vector.

[Three reflections](chord-triangles.md) leaves the possibility of many bisectors carrying one pin per piece and one reflected pair per ordered pair of pieces. Here we bound those configurations directly for the indicated grids. A rational linear system recovers the pin from the two targets. Usually its formulas cannot take integer values on many inputs. When recovery fails, the primitive direction of the bisector supplies a different rational system. This second use of the rational coordinates controls arbitrarily many repeated pins as well. We use no conjectural input about distances.

## 2. Three elementary counting facts

We use $O_\sigma(B^\sigma)$ for any fixed $\sigma>0$, decreasing $\sigma$ in intermediate estimates to absorb finitely many logarithms and products of such factors. All polynomial degrees below are bounded by absolute constants, and all integer arguments and output values under consideration are bounded by $O(B)$ in magnitude. There is **no** initial height bound on polynomial coefficients.

A nonzero polynomial in a fixed number of variables on integer intervals of lengths $n_1,\ldots,n_s$ has at most
$$
                   O\left((\prod n_i)/\min n_i\right)
$$
zeros there, by induction on the variables using a nonzero leading coefficient. We will use this bound also over the reals as coefficient field.

### Integer values of a rational function

Let $P/Q$ be a rational function over $\mathbb Q$, in reduced form, of bounded degree. If $Q$ is nonconstant, the number of integers $t$ for which $P(t)/Q(t)$ is a defined integer, with both $t$ and the value in the stated range, is $O_\sigma(B^\sigma)$.

Here is also the homogeneous version. Let $P,Q$ be coprime binary forms over $\mathbb Q$ of the same positive degree, with nonconstant quotient. For primitive integer pairs $u=(u_1,u_2)$ with $\|u\|_\infty\le H\le B$ the number giving a defined integer value of size $O(B)$ is
$$
                              O_\sigma(H B^\sigma).                       \tag{3}
$$

For either assertion let $d$ be the maximum of the two degrees. Unless there are at least $2d+1$ distinct arguments (projective arguments in the second case), the claim follows at once. Otherwise interpolate on $2d+1$ of them using the linear equations $P(t)-vQ(t)=0$ with the appropriate integer values $v$, and the analogous equations on pairs. The solution space for the coefficients is one-dimensional. Cross multiplication with the original solution gives a polynomial of degree at most $2d$ vanishing identically by the number of arguments. Coprimality and the degree limit then leave only scalar multiples. Thus integer coefficients of size $B^{O(1)}$ suffice, by minors of this bounded matrix.

In one variable, the Euclidean algorithm or the resultant gives an integer linear combination with polynomial coefficients equal to a nonzero integer $R$ of size $B^{O(1)}$. To see the height bound, solve a Bézout identity with degrees bounded by the sum of the degrees, clearing denominators by a nonzero minor. Thus $Q(t)$ divides $R$ at every solution. The elementary divisor estimate gives $O_\sigma(B^\sigma)$ signed divisors, each with boundedly many preimages. For completeness, $\prod_{p^a\Vert R}(a+1)\ll_\eta |R|^\eta$ for any $\eta>0$ follows from $a+1\le 2^a$ at large primes and a bounded extra constant at each of the finitely many others.

For binary forms dehomogenize on each chart, apply the same identity, and homogenize back. At a solution the nonzero integer $Q(u)$ divides both $R_1u_1^b$ and $R_2u_2^b$ for bounded $b$ and nonzero $R_i$ of size $B^{O(1)}$. Primitivity implies it divides $R_1R_2$. For each signed divisor the polynomial bound above gives $O(H)$ pairs since $Q$ is homogeneous of positive degree. This proves (3).

### Levels of a quadratic with two distinct rational factors at top degree

Let $f$ be a rational polynomial in two variables whose homogeneous quadratic part is a product of two independent rational linear forms. On a box of lengths $N,N'$ the number of integer arguments at which $f$ takes an integer value in $[M]$ is
$$
                         O_\sigma(M B^\sigma +N+N').                      \tag{4}
$$
Indeed, after an invertible affine change with rational coefficients it is a product of two independent affine forms plus a constant. At one exceptional level the two lines cost $O(N+N')$. Every other level containing five or more points has a defining quadratic with integer coefficients of size $B^{O(1)}$. To verify this, transform it temporarily to $XY=c\ne0$. The restriction of any quadratic to this curve, multiplied by $X^2$, is a polynomial in $X$ of degree at most four. Five distinct points force the restriction to vanish identically, and the quadratic is then a multiple of $XY-c$ by substitution. Interpolating in the original coordinates by minors proves the height assertion.

For that bounded equation, translate to its center by solving its two gradient equations, whose linear part is invertible. The quadratic part splits over $\mathbb Q$ with bounded-height factors by the quadratic formula (or directly if there is no square term). The center and both factors have numerators and denominators of size $B^{O(1)}$. Clearing them turns the equation into a product of two independent integer affine forms equal to a nonzero integer of size $B^{O(1)}$. Each signed divisor gives at most one point. The divisor estimate now gives (4), including the levels with fewer than five points.

## 3. A fixed triple of grids

Fix pieces for the pin, first target and second target respectively. Use the first grid's coordinates, with its translation subtracted. The three points have coordinates
$$
         x\in[M]^2,\qquad y=a+C v,\quad v\in[N]^2,\qquad
         z=b+E w,\quad w\in[N']^2 .
$$
Here $C,E$ are invertible and **$C$ is not a rational matrix**, by the hypothesis on the arm. The inner product in these coordinates has symmetric positive definite matrix $G=A_i^T A_i$. We use ordinary column vectors and the usual dot for coordinate pairings. Exclude $z=y$ until the end. Define $s=(v,w)$ and
$$
     L(s)=G(y-z),\qquad H(s)=\tfrac12(y^T G y-z^T G z).
$$
The required equation is
$$
                             L(s)^T x=H(s).                               \tag{5}
$$
Take a basis over $\mathbb Q$ for the span of all real coefficients of $L_1,L_2,H$. It has bounded size. Expanding the coefficients in this basis gives two columns $l_1,l_2$ of rational affine polynomials and one column $h$ of rational quadratic polynomials. For integer $x,s$ equation (5) is equivalent to
$$
                          l_1(s)x_1+l_2(s)x_2=h(s).                      \tag{6}
$$

For each triple of grids we allow error
$$
        O_\sigma\left(B^\sigma
              (N^2 N'+N(N')^2 + M(N^2+(N')^2))\right).                   \tag{7}
$$
Outside this error, for each $x,y$ only the following possibilities will remain for $z$.

1. A single reflection across a line through the pin with a direction determined by the pin and first target **grids**. We allow at most two such directions in total for that pair of grids.
2. The solution of one fixed linear relation among $x,y,z$ determined by those same two grids. This gives at most one $z$.

In particular these possibilities do not acquire a factor from the number of second target grids.

### The rank-one locus

At all target pairs with rank at most one for $(l_1,l_2)$ and a solution of (6), the parameters $s$ satisfy a nontrivial polynomial equation of bounded degree. This follows immediately if some two-row minor is a nonzero polynomial. Otherwise $l_1,l_2$ are identically dependent over $\mathbb Q(s)$. The two real affine forms $L_1,L_2$ have independent linear parts since $GC$ is invertible. Thus they are relatively prime. For every row $i$,
$$
                     (l_1)_i L_2=(l_2)_i L_1.
$$
Consequently the two rational entries in each row are the same real scalar times $L_1,L_2$ respectively, since their degrees are at most one. Choose a nonzero row. Both $L_1,L_2$ are a common nonzero real multiple $\lambda$ of the entries of this row. If also every minor with $h$ vanishes identically, the same row relations show that $H$ is $\lambda$ times its entry of $h$. This would give rational matrices $GC/\lambda$ and $C^T GC/\lambda$, the latter from the coefficients quadratic in $v$. Their quotient gives $C^T$ rational, a contradiction. Hence at least one minor with $h$ gives the required nonzero equation.

There are therefore $O(N^2 N'+N(N')^2)$ possible target pairs on this locus. At each such pair of rank at most one the nonzero vector $L(s)$ is proportional to a primitive integer vector $u$. Indeed its components are then rationally proportional in the coefficient basis, and $y\ne z$. The bisector in grid coordinates has equation $u^T x=r/2$ with
$$
                  r=u^T(y+z)\in\mathbb Z
$$
whenever there is an integer pin. If $\|u\|_\infty>M$ there is at most one pin, since differences of integer solutions are multiples of $(-u_2,u_1)$. These triples fit (7). The next section counts all smaller directions with their full pin multiplicities.

## 4. Primitive directions and repeated pins

Put $U=G^{-1}$ and
$$
                    n_u=\frac{Uu}{u^T Uu}.
$$
For the bisector of the preceding section the first target is given by
$$
                  y=z+(r-2u^T z)n_u .                                   \tag{8}
$$
This is reflection in the actual metric. Call a rational direction $u$ exceptional if $n_u\in C\mathbb Q^2$. This condition is independent of the second target grid.

There are at most two exceptional directions. Otherwise $C^{-1}U$ takes three distinct rational directions to rational directions, so $C^{-1}U=\lambda R$ for a nonzero real $\lambda$ and an invertible rational matrix $R$. Indeed take the first two directions as bases in the domain and image, with rational representatives. The matrix becomes diagonal and the third direction forces its diagonal ratio to be rational. For each of the three $u$, the nonzero rational vector $Ru$ times $\lambda/(u^T Uu)$ is rational. Hence the quadratic form $U/\lambda$ takes rational values at the three integer directions. This determines its three symmetric entries over $\mathbb Q$, since a nonzero homogeneous binary quadratic cannot vanish on three different directions. We obtain $C=(U/\lambda)R^{-1}$ rational, a contradiction. For a fixed pin and first target each exceptional direction determines just one reflection.

For a fixed $z$ we show there are $O_\sigma(J B^\sigma)$ nonexceptional primitive directions with $\|u\|_\infty\le J\le M$ admitting (8) with integer $v,r$ and $y\ne z$. Clearing the denominator $D(u)=u^TUu$ in (8) gives
$$
             D(u) C v-Uu\,r=D(u)(z-a)-2(u^T z)Uu .                       \tag{9}
$$
Expand both rows over a rational basis of the real coefficients, now with $z$ fixed. This gives a rational polynomial system in the three unknowns $v_1,v_2,r$. At each nonexceptional integer $u$ its coefficient matrix has rank three. A rational dependence with nonzero last coefficient would give $n_u\in C\mathbb Q^2$, and one with zero last coefficient contradicts invertibility of $C$.

If there is any such direction, choose a three-row minor nonzero there. It is homogeneous of degree five, since its column degrees are $2,2,1$. Apart from at most five directions, Cramer's rule expresses each entry of $v$ as a ratio of binary forms of degree five. If both quotients are constant, the available $y$ is fixed, so $y\ne z$ fixes the direction. Otherwise apply (3) to a nonconstant entry after cancelling common factors. Its value is an integer of size at most $N$. This proves the count, and rank three gives at most one $y$ per nonexceptional direction even at the omitted directions.

In a dyadic shell $J/2<\|u\|_\infty\le J$, there are $O(1+M/J)$ pins per possible pair. Taking dyadic shells up to $M$ (truncating the last one), and absorbing the logarithm in $B^\sigma$, gives
$$
                         O_\sigma(M (N')^2 B^\sigma)
$$
triples in all for the nonexceptional smaller directions. This fits (7).

## 5. Recovering the pin at rank two

Suppose that a two-row minor of $(l_1,l_2)$ is nonzero as a polynomial. Choose one of largest degree. Its degree is at least one. Indeed if all degree-two parts vanish, the argument of §3 on the homogeneous linear parts shows that
$$
       l_1=c F_1+c_1,\qquad l_2=c F_2+c_2
$$
for a common nonzero rational column $c$, independent rational linear forms $F_1,F_2$ and constant columns $c_i$. To see rationality, use the entries of any nonzero homogeneous row as the two forms and compare coefficients to it in every other row. If all degree-one parts of minors vanish too, independence of the forms forces both $c_i$ parallel to $c$. This contradicts the existence of a nonzero minor.

At rank two the pin is unique. Where the selected minor vanishes, the polynomial zero count suffices for (7). Everywhere else each coordinate of $x$ is given by a rational function of $s$ over $\mathbb Q$ with numerator degree at most three and denominator the selected minor. If a reduced denominator is nonconstant, choose a variable in which it has positive degree. Freeze the other three variables. Except on a proper algebraic set of bounded degree in those variables the denominator stays nonconstant and coprime to the numerator. Indeed its leading coefficient and the resultant in the chosen variable are nonzero polynomials, by coprimality and Gauss's lemma. The exceptional slices therefore account for $O(N^2N'+N(N')^2)$ arguments even counted in full. The one-variable estimate of §2 gives $O_\sigma(B^\sigma)$ possibilities per remaining slice, within (7).

Thus we may assume both coordinates are polynomials, jointly denoted $x=P(s)$, of degree at most two since the chosen minor has positive degree. If (5) is not a polynomial identity after substitution, the zero count again suffices.

### Quadratic identities

If the degree of $P$ is two, the chosen minor had degree one. In the notation above the homogeneous linear part of the real vector $L$ is a common nonzero real multiple of $(F_1,F_2)$. Hence the degree-three part of (5) forces the quadratic part of $P$ to have the form
$$
                         (-F_2,F_1)\,R
$$
for a nonzero rational linear form $R$, by relative primality. At least one component is a product of independent rational linear forms. Choose two coordinate variables on which these two forms remain independent, using a nonzero minor of their coefficient matrix. Fix the other two variables. The chosen pin coordinate is an integer in $[M]$, so (4) applies on this slice. If the two varying lengths are $U_1,U_2$, taken from $N,N,N',N'$, the resulting bound is
$$
            O_\sigma\left(\frac{N^2(N')^2}{U_1U_2}
                      (M B^\sigma+U_1+U_2)\right).
$$
This fits (7), including when both varying coordinates come from the same target.

### Affine identities

Use the original Euclidean coordinates temporarily. Since the two target parametrizations are invertible, a polynomial identity with affine pin can be written with $x$ affine in $y,z$ for arbitrary $y,z$ in the plane. Write $J$ for counterclockwise rotation through a right angle. Then
$$
                      x=(I/2+\tau J)y+(I/2-\tau J)z                       \tag{10}
$$
for some fixed real $\tau$. Indeed $x-(y+z)/2$ is perpendicular to $y-z$ for all choices of the midpoint and difference. Its constant and midpoint terms must vanish, and the remaining linear map on the difference is skew-symmetric.

In (10) the coefficient of the first target must take $V_j$ onto $V_i$, where $i,j$ are the pin and first target piece indices. In fact $A_i^{-1}(I/2+\tau J)A_j$ is rational as the coefficient of $v$ in $P$, and is invertible. There is at most one such $\tau$ for this ordered pair of grids. If $\tau,\tau'$ both work and $\Delta=\tau-\tau'\ne0$, then $A_i^{-1}\Delta J A_j$ is rational and invertible. Taking its inverse times the first rational matrix yields
$$
             A_j^{-1}\left(\frac{\tau}{\Delta}I
                             -\frac{1}{2\Delta}J\right)A_j .
$$
Its trace is $2\tau/\Delta$, hence $\tau/\Delta$ is rational. Subtracting the corresponding rational multiple of $A_i^{-1}\Delta J A_j$ from the first matrix now makes $C/2=A_i^{-1}A_j/2$ rational. This contradicts the span hypothesis. Thus the same $\tau$ works for all possible affine identities even as the second target grid varies. Since $I/2-\tau J$ is invertible, (10) gives at most one second target per arm.

## 6. Summation, consequences and limits

For each fixed ordered triple of pieces, §§3–5 give (7) plus the two exceptional reflection directions and the affine alternative. These latter choices depend only on the first two pieces. After summing over the third piece, each actual arm therefore still has at most three such other targets. The omitted diagonal contributes one. Summing (7) over all triples costs at most a constant times
$$
                 B^\sigma m B\sum_i N_i
                \ \le\ B^\sigma m^{3/2}B^{3/2}.
$$
This proves (1) and the consequences in §1. There is no minimum density assumption on the pieces for (1).

For example, take $m=\lfloor n^{1/4}\rfloor$ square grids of roughly equal size and arbitrary translations avoiding overlap, with step lengths $\sqrt{p_i}$ for distinct primes and common axis directions. One may use square boxes of side $\lceil\sqrt{n/m}\rceil$ and take a total of exactly $n$ sites with balanced populations. No two spans coincide, so the pin sum is of order $n^2$. The same result holds for arbitrarily shaped invertible real grids with the same span separation. Even when the arm family is restricted to a fixed positive fraction, the estimate still gives a linear number of different distances at a positive proportion of pins.

A fixed positive fraction of such a set with largest span population bounded away from its full size also satisfies the linear bound, by restricting (1). If every span has $o(n)$ points, then every fixed positive fraction has a linear-order pin sum, and all but $o(n)$ pins see a linear number of distances there. Indeed all but $o(n^2)$ arms between distinct spans have at most four targets, and same-span arms number $o(n^2)$. For any fixed tree on $v$ vertices one gets $\gg n^{v-1}$ distinct injective labeled edge-length records. For instance, delete all arms involved in exceptional triples and all same-span arms. Discard the $o(n)$ vertices with more than a small fixed fraction of outgoing arms deleted, then draw the rooted tree in this remaining set. Each new edge has $\gg n$ unused target choices and at most four retained choices at each given length and pin. With the root image fixed this gives the claimed count.

## 7. Which common rational spans can remain?

There is an additional restriction even when $V_i=V_j$. Call a span **quadratic** if its inner product in some rational basis is a real multiple of a rational matrix. This does not depend on the rational basis. In complex notation it means the span is a scalar multiple of an imaginary quadratic field. Indeed normalize its first basis vector to 1. The other basis vector $z$ then has rational real part and rational squared absolute value, and conversely these conditions suffice. Compare the single-grid discussion of [Rank two](rank-two.md).

**Extension of (1).** We may also include all positive arms with $V_i=V_j$ nonquadratic, keeping the same bound, even for $i=j$. In particular the span of population $(1-o(1))n$ forced by (2) must be quadratic.

To verify this, allow $C$ rational in §§3–5 provided $G$ is not proportional to a rational matrix. There are three uses of the old hypothesis.

* In §3 having both $GC/\lambda$ and $C^T GC/\lambda$ rational would give $C$ rational, then $G/\lambda$ rational.
* In §4 three exceptional directions would give $G^{-1}/\lambda$ rational directly.
* In §5 two choices of $\tau$ would give $C$ rational and invertible, and thus $\Delta A_i^{-1}J A_i$ rational. But $A_i^{-1}J A_i=JG/\det A_i$, so $G$ would be proportional to a rational matrix.

These are all contradictions. The same summation proves the extension. For (2), whenever all quadratic spans have population bounded away from $n$ by a fixed fraction, the new family has positive density, since its excluded positive arms number at most $\sum_{V\ {\rm quadratic}} b_V^2$.

## 8. Translates of one affine lattice

Here is a further application using the conic and incidence argument of [Shift incidences](shift-incidences.md) (SI). Suppose $A_i=A$ for every $i$, $N_i=M$, and
$$
                A^{-1}(a_j-a_i)\notin\mathbb Q^2\qquad(i\ne j).
$$
For $m\le M$ and all arms crossing pieces, we obtain a triple count as on the left of (1) of
$$
                    O(m^2M^4)+O_\sigma(m^3 M^{3+\sigma}).                 \tag{11}
$$
This extends the square case of SI to **any** common invertible real matrix, uniformly in its shape. If $n\ge\delta mM^2$ and $m\le n^{1/3-\epsilon}$ with fixed $\epsilon,\delta>0$, a positive fraction of crossing arms again gives a linear-order pin sum by Cauchy–Schwarz. In particular this holds when $m$ tends to infinity.

Section 7 handles the nonquadratic case. Here $B=mM^2\le M^3$, so it suffices to use $\sigma/3$ in (1). Otherwise in coordinates of $A$ write the metric up to positive scaling as a positive definite rational matrix $G$. We give the changes to SI, including the dependence on this rational form.

### Conics in a rational metric

Write $a=A^{-1}(a_j-a_i)$, $b=A^{-1}(a_k-a_i)$. Compare displacements $a+v,b+w$ with $v,w\in[-M,M]^2$ integral. All but $O_\sigma(M^{1+\sigma})$ equal-norm pairs are related by a rational isometry of $G$. Indeed expand the quadratic identity over a rational coefficient basis including 1 as in SI §2. A nontrivial affine condition $\alpha^Tv-\beta^Tw=c$ with rational coefficients and $\alpha\ne0$ follows since $Ga\notin\mathbb Q^2$. The coefficient of 1 gives a rational equation with leading part $v^T Gv-w^T Gw$.

If $\beta=0$, take the $O(M)$ available $v$ and use the conic bound of SI §2 on $w$, allowing a singleton. Otherwise write
$$
 w=\frac{\alpha^T v-c}{\beta^TG^{-1}\beta}G^{-1}\beta+s\,J\beta .
$$
After completing the square in $s$ the leading form on the right hand side is
$$
     \frac{v^TGv-(\alpha^Tv)^2/(\beta^TG^{-1}\beta)}
          {(J\beta)^TG(J\beta)} .
$$
It is nonzero by rank. The slicing argument of SI §2 applies verbatim. More explicitly, take a primitive direction from $(1,0),(0,1),(1,1)$ on which the leading form is nonzero, and a bounded unimodular complement. In the first variable the discriminant is quadratic or lower in the second. When it is not identically zero, apart from two slices we obtain nonsingular conics with nondegenerate top quadratic part, using an actual integer entry of $w$ with nonzero $s$ coefficient as the other coordinate. Thus SI §2 costs $O_\sigma(M^\sigma)$ per slice and the exceptions cost $O(M)$. When the discriminant vanishes identically there are at most two rational affine branches or only $O(M)$ rational possibilities. An affine branch either gives $O(M)$ zeros of a nontrivial equation or an identity. For an identity $b+w=U(a+v)+d$, comparing quadratic and linear terms gives $U^T G U=G$ and $d=0$, as required. This uses the height-uniform conic bound in SI, so no coefficient sizes enter. Each exceptional displacement pair gives at most $M^2$ pin choices.

### Direct isometries suffice

At each pin and radius, partition the targets of crossing arms by the orbits of their displacements under the rational isometry group of $G$. A target in the same piece as the pin has rational displacement, so it cannot belong to one of these orbits. Comparisons outside the orbits have just been counted. Each orbit splits into at most two orbits under the determinant-one subgroup. Since $(a+b)^2\le2(a^2+b^2)$ for real $a,b$, it suffices to count comparisons by direct rational isometries and double the result.

Let $q$ be the least positive integer clearing the entries of such a matrix $U$. The lattice $\{w\in\mathbb Z^2:Uw\in\mathbb Z^2\}$ has index $q$. Indeed $qU$ has determinant $q^2$ and its entries have greatest common divisor one by minimality of $q$, so its Smith factors are $1,q^2$. Any coset of this lattice has
$$
                             O(M+M^2/q)
$$
points in a box of side $M$. Project on the first coordinate to obtain step $h\mid q$, with step $q/h$ in each fiber, and multiply the two elementary bounds. This gives the number of possible first targets for a fixed pin, ordered pair of target pieces and isometry, because differences of possible first targets must lie in that lattice.

In physical coordinates $AUA^{-1}$ is multiplication by some complex $u$ of modulus one. For distinct direct isometries $U,V$ with clearing denominators $q,r$ and multipliers $u,v$,
$$
                |u-v|^2=2-\mathrm{tr}(UV^{-1})\ge 1/(qr).
$$
Indeed $rV^{-1}$ is integral by the adjugate formula, and the trace is unchanged by conjugation into physical coordinates. Thus the positive difference on the right is an integer multiple of $1/(qr)$. Unit-circle spacing gives $O(D)$ multipliers with $D\le q<2D$, uniformly in the metric.

### Incidences of the shifts

As in SI §3 take a rational-linear functional on the rational span of 1 and the lattice-coordinate shifts, with kernel exactly $\mathbb Q$ on the real entries. Apply it to both entries of each $A^{-1}a_i$, then multiply these column vectors by $A$ to obtain complex points $c_i$. They are distinct. Since $U$ has rational entries, a necessary condition on the indices is
$$
                             c_k=c_i+u(c_j-c_i).
$$
For $q>m$ each triple of indices determines at most one multiplier, and the total cost is $O(m^3M^2(M+M^2/m))=O(m^2M^4)$. For $q\le m$ in a dyadic band $[D,2D)$ apply the [complex Szemerédi–Trotter theorem of Tóth](https://arxiv.org/abs/math/0305283) as in SI to the distinct lines $Z=c_i+T(c_j-c_i)$ and points $(u,c_k)$. It gives
$$
                       O(m^2 D^{2/3}+mD+m^2)
$$
incidences. Each costs $O(M^4/D)$ actual comparisons since $D\le m\le M$. Their sum over dyadic bands is $O(m^2M^4)$. This proves (11).

### Repeated shifts

The estimate [SI (8)](shift-incidences.md#4-several-translates-in-the-same-rational-class) also holds for this general step matrix. Use the maximum multiplicity $b$ modulo $A\mathbb Q^2$ and count all arms between different classes. Direct rational isometries of a crossing displacement still yield crossing displacements, so the orbit reduction works unchanged. For $q>m$ the bound per triple of indices and the count of at most one multiplier still apply. For $q\le m$ the three layer counts and the per-band bounds in SI §4 use only the $O(D)$ multiplier count, the $O(M^4/D)$ estimate per incidence, uniqueness of an output at fixed pin, first target and multiplier, and the distinctness of projected shifts within each layer. All four hold here. Thus $b\ll(\log(2n))^{2/3}$ again suffices for the sharp pin sum under the stated density, size and crossing hypotheses.

The common step matrix is important in §8. For two rationally related step lattices with large denominators, the rational isometries still exist but their denominators need not give the same index estimate between those lattices. Can the sharp pin bound be recovered in that regime? General planar [Erdős 604](https://www.erdosproblems.com/604) remains open.

## 9. Finite checks

Run `python3 -I check_cross_grids.py` with assertions enabled and compare with [the saved output](cross-grids-results.txt). The [diagnostics](check_cross_grids.py) use exact arithmetic. They check both recovery methods, examples attaining affine identities, and the single-arm alternatives on grids with a common step direction. They also check the four-target case with one nonquadratic common span and check index and trace-spacing bounds for direct isometries of rational forms. The finite checks cannot establish the uniform bounds. The proof candidate awaits independent review.
