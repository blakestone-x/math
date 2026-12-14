# Gram nets and the available projective sets

Use the coordinates, forms and spaces of [the main theorem](theorem.md). A support $U_f$ is a vector two-space, hence a projective line in three-space. A parameter point $[f]$ in the net belongs instead to a **projective plane**. Collinearity in this file, except where specified otherwise, concerns parameter points.

We obtain only the following options for the selected points in each net.

* **Rotation:** an infinite subset of a nonsingular conic, not contained in any union of two lines. Any two supports in one group are complementary.
* **Four triples:** the six intersections of four lines in general position. These six points are not covered by two lines and their symmetric squares span the symmetric square of the parameter space.
* **Four points:** four points with no three collinear. Their supports are distinct. Complementarity is a regular graph on the four points of positive degree. There is no rank-one form anywhere in the net, and no line joining two selected parameters consists entirely of matrices of rank at most two.

The second group in each case is obtained by applying a fixed automorphism of $\mathbb C$ extending the other embedding of $K$. Automorphisms and descent are justified as in [2520, §2][mom], also with $K$ replacing $\mathbb Q$. The argument determining the options uses the physical first group. It does **not** assume that all embeddings of a finite extension are real.

## 1. Parameter selection

For the rotating alternative of [2529, (1)][rot] use that basis and write $(X,Y)$ for the physical parameter. The normalized parameter rows are $f=f_0+x f_1+y f_2$ with $x^2+y^2/B=\rho$ on the real ellipse. The Gram matrix at arbitrary homogeneous coordinates $(a,c,d)$ on $f_0,f_1,f_2$ is
$$
 \begin{pmatrix}
 a&0&c&d\\
 0&aB&d&-Bc\\
 c&d&a\rho&0\\
 d&-Bc&0&a B\rho
 \end{pmatrix}.                                                   \tag{1}
$$
Its determinant is $B^2(a^2\rho-c^2-d^2/B)^2$, by eliminating the first two coordinates for $a\ne0$ and then polynomial identity. At $a=1$ on the ellipse it has rank two by the same elimination. No nonzero member of the net has rank one: for $a\ne0$ the leading pair is nonsingular, while for $a=0$ the two off-diagonal blocks have the same positive rank. No projective line lies on the determinant locus because the displayed conic is nonsingular. Two selected supports cannot meet nontrivially: otherwise their sum would have dimension at most three, making the entire joining line singular.

Every rational linear functional on label rows annihilating $\mathcal F$ and $\lambda^{\circ2}$ also annihilates $f^{\circ2}$ for all these parameters. Indeed the resulting polynomial of degree at most two over $K$ vanishes at $(X,Y)$, and $1,X,Y,X^2,XY$ are independent over $K$ by 2529. Reduce $y^2$ using the ellipse equation. Since $b_2$ is zero or a rational direction by [2520][mom], this gives $[f^{\circ2}]\in\mathbb C b_2$. In the nonzero case discard parameters with zero class. This discards only finitely many since a coordinate of the class is a nonzero polynomial on the ellipse (use its elementary trigonometric parametrization, giving a finite Laurent polynomial). In the zero case $M_{ff}|_W=0$: all first moments vanish for $W$ in the corresponding real plane, and the fourth-power form is zero on $W$; its real quadratic-moment formula $2(\operatorname{tr}M)^2+4\operatorname{tr}(M^2)$ forces $M=0$. These moment identities extend from a rational basis of $W$ by complex linearity, and then to the second group by conjugation. Any infinite subset of the ellipse spans the parameter space and is not contained in a union of two lines.

Otherwise use the finite branch of 2529. Put $m=[E:K]\in\{4,5,6\}$ and take in the first group all $m$ conjugates of $\lambda$ over the chosen real copy of $K$. These give $m$ distinct normalized points $(1,x',y')$ because $E=K(x,y)$. They span the parameter plane: $1,x,y$ are independent over $K$, so their embedding rows have rank three (extend to a basis of the separable extension $E/K$ and use its invertible embedding matrix). Their Gram matrices have rank two by conjugation. The automorphisms over $K$ act transitively. They carry the physical fourth-power class to zero or to a nonzero multiple of itself by its rational projective direction; if it is zero they also transfer the vanishing of the physical quadratic moments on the rational $W$. The same applies to the second group over the other copy of $K$. This only transfers ranks and vanishing identities, not positivity.

## 2. Finite-branch preliminaries

For $B\notin K$ in [2529, §2][rot], choose $x=B$ as there. The part of the rank-at-most-two locus with first coordinate normalized to one and $x'\ne0$ is finite over $\mathbb C$. Indeed the first two coordinates of the Gram matrix give the invertible block $\operatorname{diag}(1,x')$. Vanishing of its Schur complement is exactly the system (3) of 2529, proved there to have only finitely many such solutions. Every selected point belongs to this open chart.

If $B\in K$ and we are not in the rotating alternative treated in §1, then $\dim_K L^{(2)}=4$ and $m=4$ by [2529, §3][rot]. Here $L^{(2)}$ denotes the span over $K$ of pairwise products. We still need that **no joining line** of selected parameters consists entirely of forms of rank at most two. For a line in the affine chart with nonzero direction $w\in\mathbb C^2$, the vanishing Schur equations for the fixed $\operatorname{diag}(1,B)$ block have leading quadratic coefficient
$$
                   w w^{\mathsf T}+B^{-1}(F w)(F w)^{\mathsf T}.
$$
In this expression $F$ is the coefficient matrix giving the two linear parts of $d,e$ as functions of $x,y$ in (1) of the main file. It is the matrix of the map on classes in 2529, §3, or its transpose according to row convention. Vanishing of this coefficient forces $F w=\pm i b\,w$ by equality of the two rank-one ranges. Since $F$ is real, its eigenvalues must be both $i b$ and $-i b$, so $F^2=-B I$. In this case the basis change and completion of squares in the last paragraph of 2529, §3, give exactly (1) above. Those algebraic operations require only $F^2=-B I$ and the basis $1,x,y$, not independence of the five monomials. The determinant locus in those coordinates contains no line. This proves the required assertion in all finite cases.

Thus the supports of any two selected matrices are distinct: equal supports would put every linear combination on a common two-space. Also some pair of supports is complementary. Otherwise every two of the corresponding projective lines in three-space meet, so they all lie in a plane or all contain a common point. To see this, take two intersecting lines. Any line outside their plane meeting them both must contain their intersection, and its presence forces every other line in the plane to contain that intersection too.

In the planar case the common kernel of the forms is nonzero; in the concurrent case their supports have a nonzero common intersection. Each of these subspaces is defined over $K$ by transitivity and descent (its unique reduced row-echelon basis is invariant under all automorphisms over $K$). A nonzero kernel vector over $K$ contradicts the $K$-independence of the physical basis: the physical Gram matrix is a real Euclidean Gram matrix. A common support vector over $K$ gives a nonzero real linear projection of $V$ with image in $K$, since it is in the physical row space and the coordinates of $V$ on the basis are all of $K^4$. Its kernel has dimension three over $K$ on a real line. The space $X$ of coordinates of that kernel on a unit axis satisfies $XX\subset L$ by polarization. For $0\ne t\in X$, $tX=L$ by dimensions. Then $X/t=L/t^2$ contains one and is closed under multiplication, so is a field by finite dimensionality. This would give a stabilizer strictly larger than $K$.

In particular the determinant quartic is not identically zero: the sum of two forms with complementary supports has full rank, as is seen in a basis of the dual formed from the two supports.

## 3. The finite configurations

For four to six transitive points spanning a plane, no line contains four of them. Two such lines would need at least seven points, and a unique such line would be invariant and contain all points. Each point belongs to the same number $a$ of three-point lines. These use disjoint pairs, so $2a\le m-1$ and $3$ divides $ma$. For $m=4,5$ this gives $a=0$.

If there are no collinear triples and $m\ge5$, choose a complementary pair as the first two matrices, and a third forming a basis of the net with them. In complex coordinates by congruence the first two are $\operatorname{diag}(I_2,0)$ and $\operatorname{diag}(0,I_2)$, and the third is $Z Z^{\mathsf T}$ with $Z$ a four-by-two column matrix of rank two. Write $Z=(X^{\mathsf T},Y^{\mathsf T})^{\mathsf T}$ in two-row blocks. With $a b' c\ne0$,
$$
 \operatorname{rank}\big(\operatorname{diag}(a I_2,b'I_2)+c ZZ^{\mathsf T}\big)=2
 \quad\Longleftrightarrow\quad
         I_2+(c/a)X^{\mathsf T}X+(c/b')Y^{\mathsf T}Y=0.       \tag{2}
$$
Indeed the large matrix has the same nullity as the two-by-two matrix on the right: a null vector on the left is recovered from its $Z^{\mathsf T}$ image using the invertible diagonal block, and the reverse substitution gives a null vector for every null vector on the right. Rank two means nullity two.

All additional selected points have three nonzero coefficients in this basis by the no-three condition. Two such points give two distinct solutions to the affine-linear system in $c/a,c/b'$, hence an entire line of solutions. Infinitely many have both coordinates nonzero and are in the open chart of §2: on transforming back these nonvanishing conditions hold at the fourth point and exclude at most finitely many parameters on this line. This contradicts finiteness, since $m\ge5$ in the finite branch requires $B\notin K$.

This leaves $m=6$ with $a=1$ or $2$, besides $m=4$.

### Real triple-pencil lemma

Suppose three distinct, normalized selected parameters lie on a real line through the physical point. Then one of the selected parameters on that line gives a **real indefinite** rank-two form.

To prove this, write the real pencil in the affine normalization as $P+tA$, where $P$ is the physical positive-semidefinite matrix. Its determinant vanishes identically: a polynomial of degree at most four cannot have three distinct zeros of multiplicity at least two. The multiplicity follows from rank two in dimension four, since every first derivative of the determinant is a linear combination of three-row minors. The first basis vector has constant squared length one throughout the pencil.

The pencil has a common kernel. Indeed, if $(P+iA)z=0$ for nonzero complex $z$, the real part after multiplication by $z^*$ gives $z^*Pz=0$ since $A$ is real symmetric, hence $Pz=Az=0$. The real and imaginary parts give a nonzero real common kernel. Restrict both forms to a real complement of their full common kernel. Their ranks at every parameter are unchanged, the remaining dimension is at most three, and it cannot be at most two by the no-joining-line property. In this three-dimensional quotient the determinant is not identically zero by the same $P+iA$ test: a null vector there would give another common kernel vector. It has the three distinct finite roots supplied by the normalized selected points. Thus it has degree exactly three, each root is simple, there are no other roots, and the derivative matrix $A$ on the quotient is invertible (its determinant is the leading coefficient).

At $t=0$ in the quotient, $P$ has two positive eigenvalues and one zero eigenvalue. The two positive ones stay positive nearby, and the determinant changes sign at this simple real root. Hence on one side, at a sufficiently close real parameter $t_0$, the matrix is positive definite. Congruence there reduces the pencil to $I+(t-t_0)C$ with $C$ real symmetric and invertible. The original first basis vector projects to a nonzero vector in the quotient since its value at $P$ is one. Its derivative value is zero by normalization. This gives a nonzero isotropic vector for $C$, which together with invertibility forces both positive and negative eigenvalues.

Diagonalizing $C$ gives three distinct real roots $t_0-1/\gamma$ for its three eigenvalues $\gamma$. On the side of $t_0$ with two roots, the farther root has rank two with one eigenvalue of each sign: the first linear factor has already changed sign, the second is zero, and the third remains positive. This proves the lemma.

**Two disjoint triples ($a=1$).** The unique triple line through the physical parameter is real by complex conjugation. The lemma gives a real indefinite selected parameter, so its values of $x',y'$ give a real embedding of $E=K(x,y)$ over $K$. The site coefficients span $K^4$, so the conjugate site Gram is a surjective pullback of this indefinite form. Dividing by any nonzero real conjugate label to restore the unit-label normalization preserves indefiniteness. This contradicts [2527][real]. No other embedding was assumed real.

**Four triples ($a=2$).** There are four lines, every selected point an intersection of two, accounting for all six pairs of lines. Thus two lines cannot cover the points: both would have to be triple lines but then intersect at a selected point. A quadratic through all six would vanish identically on each of the four lines, impossible for a nonzero quadratic. Hence the six symmetric squares of the parameter vectors span the full symmetric square, by duality.

## 4. No rank-one member in the four-point net

Suppose $m=4$. The complementarity graph on the selected points is regular by transitivity, with positive degree by §2. If a projective rank-one member $D$ lay on a joining line, the two endpoints could not have complementary supports, since any combination with both coefficients nonzero would then be nonsingular. Their distinct supports therefore span a three-space. In coordinates supported on that space, the determinant on the joining line is cubic, vanishing at both endpoints and with multiplicity at least two at $D$. It must vanish identically, contradicting §2.

So $D$ lies on no joining line. Its joins to the four selected points are four distinct lines on the quartic determinant locus, since along each line the matrix rank is at most $1+2=3$. The nonzero determinant polynomial would be the product of these lines up to scale. It would have multiplicity one at each selected point, as no second line passes through it. Rank two forces multiplicity at least two, again impossible.

All rank and incidence assertions in the second group follow by conjugating these identities. The products and support restrictions are handled in [products.md](products.md).

[rot]: https://github.com/blakestone-x/math/blob/a22efd55a3d461756f97e949af2a3d4726529034/Erdos-132-convex-lattice/quadratic-stabilizer-rotation-and-specialization-2529/theorem.md
[mom]: https://github.com/blakestone-x/math/blob/24be5c4e9f614ed67d3e89bf6b05734e98ada2d5/Erdos-132-convex-lattice/nineteen-site-six-label-rank-nonfield-gate-2520/theorem.md
[real]: https://github.com/blakestone-x/math/blob/aeea18381a3b81126a5fc587a439c2173973ed32/Erdos-132-convex-lattice/nineteen-site-real-conjugates-and-cubic-exclusion-2527/theorem.md
