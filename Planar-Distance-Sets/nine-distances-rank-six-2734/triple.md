# The three-index argument at a two-dimensional pencil

This treats the remaining case of [§4 of the main proof](theorem.md): $h=a=2$, $b=2$, $p=1$ and $I=\{1,j,k\}$. The six coordinate planes are independent. The two generating compression supports are independent two-spaces, and their common kernel $N\subset W$ has dimension two. We keep all notation from the main proof.

## 1. Why the within-class columns are constant

On $N$ the first nonzero power action from §2 has index $l\ge3$, say, and compresses to a nonzero scalar multiple of the dot product. All lower moments and the degree-$l$ moments divisible by the metric norm form vanish there. These statements are algebraic in the original coordinate basis over $K$: for the last moments take the metric norm times every degree-$(l-2)$ monomial. The scalar is algebraic as well by evaluating on a nonzero rational vector of $N$.

Since $N$ is rationally defined, transport to any real embedding preserves the vanishing and the assertion of a nonzero real scalar compression on $N$. Consequently every real embedded metric is definite up to sign. In fact an indefinite one has norm form $xy$ in real null coordinates. The distance power then expands as $(x_a-x_b)^l(y_a-y_b)^l$. On $N$ only degree $l$ in each site can contribute and only the pure moments survive. This gives the quadratic form
$$
              2(-1)^l\left(\sum_a w_a x_a^l\right)
                       \left(\sum_a w_a y_a^l\right).
$$
A product of two real linear forms cannot be definite in dimension two, a contradiction.

If $j,k$ are real, their normalizations $\eta_j,\eta_k$ are positive: their fourth-power forms are positive semidefinite on the corresponding real deletions by definiteness up to sign, and the compressions on $W$ are nonzero. Thus $M_j,M_k$ on the physical coordinate block in $Z$ are positive semidefinite of rank at most one, since this block is in each deletion and the common correction is a Schur elimination. Their difference cannot be a nonzero multiple of the definite $G_1$ there. Otherwise $j,k$ are a conjugate pair, since conjugation fixes $1$ and preserves its class. On that same real block their restrictions are symmetric of rank at most one and entrywise conjugates of one another. Write the first as $v v^\top$ with $v=x+\mathrm i y$ and $x,y$ real. Their difference divided by $\mathrm i$ is $2(xy^\top+yx^\top)$ and cannot be definite either. By (6) the difference on that block is a scalar times $G_1$, so $a_{j1}=a_{k1}$ in either case.

Transitivity on $I$ now makes all its own columns constant off the diagonal, and §4 already gave this for outside columns. Write
$$
                 \eta_i H_i=F+A+c_iG_i\qquad(i\in I)
$$
with $c_1$ real, and $A$ a symmetric form on $Z$.

## 2. A cubic and two other coordinates

Let $r=\operatorname{rank}A$. By (1) and $\operatorname{rank}F=2$ we have $r\ge3$. If the support of $A$ meets $U_i$ in dimension $d_i$, then $r-2d_i\le\operatorname{rank}(A|_{\Delta_i})\le1$. Since $d_i\le2$ and $\sum_{i\in I}d_i\le r$, this forces $r=3$ and $d_i=1$ for every $i\in I$.

Write $x_i$ for a nonzero centered site function spanning this intersection line, completed by $y_i$ to a basis of $U_i$. The three lines are permuted semilinearly by the class stabilizer (the common $A$ is canonical up to scale by the unique block differences). We can take $x_1,y_1$ real and the coordinate changes algebraic. In particular, in the embedded metric norm $R_j(X,Y)$ written in the centered coordinates $X=x_j,\ Y=y_j$, the coefficient of $Y^2$ is nonzero. Indeed the corresponding claim at index $1$ follows from definiteness and transfers by an element carrying $1$ to $j$; replacing the complement to the distinguished line does not change nonvanishing.

In the three $x_i$ variables the symmetric matrix of $A$ is nonsingular, with all two-coordinate principal restrictions of rank at most one. Every diagonal entry is nonzero, since a zero would force its whole row to vanish. The off-diagonal entries are therefore nonzero too, and all two-coordinate restrictions have rank one. Write $\ell_i$ for a generator of the support of the restriction deleting $i$: it is a combination of the two other $x$ functions in $I$ involving both.

Work modulo constant site functions for the moment. The span of the linear and quadratic evaluations in the $i$th plane is
$$
                           U_i+E+\langle\ell_i\rangle .             \tag{T1}
$$
In fact on $\widehat\Delta_i$ the restriction of $\eta_i H_i$ has support the image of $E+\langle\ell_i\rangle$ modulo $U_i$, with dimension three because $E\cap Z^*=0$. The fourth-power expansion expresses that restriction in the three quadratic functions. This proves equality even at complex embeddings. Here $E$ is the two-dimensional support of $F$; **it need not be contained in the dot-product copy of $W$**.

The two radial cubics in plane $1$ add at most one dimension by (2), since $t=3$ and $\operatorname{rank}(H_1-c_1G_1)=5$. They add at least one: the support of $F+A$ contains both $x_j,x_k$, and the fourth-power expansion places this support in the span of linear, quadratic and radial cubic evaluations. Neither $x_j$ nor $x_k$ belongs to (T1) for $i=1$. Thus there is a real cubic $C$ vanishing at all physical sites, with leading form $LR$, where $R=u^2+v^2$ in real orthonormal physical coordinates $(u,v)$ and $L$ is a nonzero real linear form. The functions $x_j,x_k$ can be represented by cubics with leading forms nonzero multiples of $L'R$ for a fixed real linear form $L'$ independent of $L$ (subtract multiples of $C$). Every element of $E$ has a physical representative of degree at most two.

Restore constants. By the same rank statements under the class stabilizer, the span of constants, linear, quadratic and radial cubic evaluations at $i$ is
$$
             \mathcal V_i=\langle1,E,x_1,x_j,x_k,y_i\rangle .
$$
Indeed it contains this seven-dimensional space by the expansion and the support of $F+A$, and has dimension seven by transfer of the physical rank. Conjugation of these statements uses only the algebraic coordinate bases, with the respective metric forms. Centering a coordinate changes a radial cubic by lower degrees.

## 3. The irreducible cubic case

Let
$$
                \mathcal S=\langle1,E,x_1,x_j,x_k\rangle .
$$
Every element has a physical polynomial representative of degree at most three, with any cubic leading part divisible by $R$. By (T1) there are exact site identities
$$
              X^2=tY+P,\qquad XY=cY+Q,\qquad Y^2=dY+T,             \tag{T2}
$$
where $X=x_j,\ Y=y_j$, the letters $t,c,d$ now denote scalars, and $P,Q,T$ are in $\langle1,X,E,\ell_j\rangle\subset\mathcal S$. In fact
$$
               \langle1,X,P,Q,T\rangle=\langle1,X,E,\ell_j\rangle ,
$$
since the three quadratics span all three dimensions above affine functions.

Suppose $C$ is irreducible over $\mathbb C$. If $t=0$, the polynomial $X^2-P$ in physical representatives has degree six with leading part a nonzero multiple of $(L'R)^2$. It is not divisible by $C$, yet shares nineteen distinct sites with it, exceeding $3\cdot6$. The elementary dimension count justifying this bound is given below.

Let $t\ne0$. In $\langle1,X,P,Q,T\rangle$ there is a function $S_0$ with a physical quadratic representative of leading form exactly $R$. Indeed $\ell_j$ is a combination of $x_1,x_k$ involving both. Adding a multiple of $X$ makes it a nonzero multiple of $\ell_1$ plus a multiple of $x_1$. Thus, together with $E$, the indicated span realizes a basis of the three physical quadratics above affine functions, by (T1).

Let $\mathcal S^2$ denote the span of sitewise products of two members of $\mathcal S$. Then $Y,XY,Y^2$ belong to it by (T2), using $t\ne0$ and $1\in\mathcal S$. So do $X^2Y=X(cY+Q)$ and $XY^2=X(dY+T)$. Also $Y R_j(X,Y)\in\mathcal V_j\subset\mathcal S^2$. Since the coefficient of $Y^2$ in $R_j$ is nonzero, this gives $Y^3\in\mathcal S^2$. It follows that
$$
            YP=X^2Y-tY^2,\qquad YQ=XY^2-cY^2,\qquad YT=Y^3-dY^2
$$
belong to $\mathcal S^2$. Hence $Y S_0\in\mathcal S^2$. Consequently
$$
                     X^2 S_0=P S_0+t Y S_0
$$
on the sites expresses the left side as a sum of products of two members of $\mathcal S$. Subtract such a sum in physical representatives. The resulting polynomial $B$ has degree eight, with leading form a nonzero multiple of $(L')^2 R^3$ because the subtracted terms have degree at most six. Therefore $C$ does not divide $B$.

Here is the intersection count, including the two points at infinity. For coprime plane polynomials of degrees $3,m$ their homogenizations are coprime. In degree $D$ sufficiently large, the sum of the spaces of homogeneous multiples has codimension $3m$: count monomials in three variables, subtracting the intersection of the two spaces, which consists of multiples of the product. Distinct common projective points give independent evaluations annihilating that sum by interpolation in one chart containing the finite list. This already gives the bound used for $m=6$.

For $m=8$ each of the two isotropic points at infinity, the roots of $R$ on the line at infinity, gives **three** independent conditions instead of one. The homogenized cubic $C$ is smooth there by its square-free leading form. The homogenized $B$ vanishes there to order at least three: the homogenized product $X^2S_0$ has three vanishing factors, and every subtracted product of two degree-three representatives (homogenize to degree three even for smaller degree) has two more powers of the homogenizing variable and both representatives vanish there. In a chart take a nonzero tangent vector $v_0$ at such a point $p_0$ and a vector $w_0$ making $C(p_0+v_0 z+w_0z^2)$ zero modulo $z^3$; the second-order coefficient can be adjusted by the nonzero gradient. Evaluation at this truncated arc gives three linear functionals killing all the multiples in question.

These conditions and the nineteen finite-site values are jointly independent in large degree. In a common chart use products of lines separating one point from the others, cubing the product to annihilate even the other arc data. At the chosen arc the product is a unit modulo $z^3$; a linear function vanishing at the point with nonzero tangent derivative, and its square, together with $1$, give all three coefficients after multiplication by that unit. Homogenize to any common sufficiently large degree. We thus have $19+2\cdot3=25>24$ independent conditions, impossible.

## 4. The real line and circle case

A reducible real cubic has a real linear factor, since nonreal factors come in conjugate pairs. Its leading form must be proportional to $L$, leaving a circle equation as the other factor.

**At most five sites lie on that line.** Suppose there are six, with distinct affine parameters $r_a$ on the physical line. Their $X$ values $s_a$ are a polynomial of exact degree three in $r_a$, since $L'$ is independent of $L$ and $R$ is positive on every real direction. In the $j$th plane all six sites are collinear by conjugation of the affine rank test. They remain distinct there, since squared lengths stay nonzero. Since $X$ is nonconstant on this six-point subset, its values $s_a$ are distinct and $Y$ is affine in $X$ there. The line is nonisotropic by the same nonzero squared-length test. Thus the restrictions of $\mathcal V_j$ contain the evaluations of $1,s,s^2,s^3$, the last using $X R_j(X,Y)$. Yet all its generators in §2 are represented on these sites by polynomials of degree at most three in $r$, since even $Y$ is affine in $X$ there. The two spaces of degree-at-most-three evaluations agree by dimension four.

For any six distinct parameters $r_a$ the annihilator of these evaluations is spanned by the columns
$$
            w_a=\frac1{\prod_{b\ne a}(r_a-r_b)},\qquad r_a w_a .
$$
Indeed Lagrange interpolation at degree five gives the two annihilations by comparing leading coefficients. The same holds for $s$. Equality of the annihilators therefore gives $s_a=(A+B r_a)/(C'+D r_a)$ with an invertible coefficient matrix and no zero denominator, by changing the basis of the two columns. But the polynomial representing $s$ has degree three; after cross multiplication the nonzero polynomial of degree at most four cannot vanish at six parameters. This proves the line bound.

At least fourteen sites are therefore on the circle, which must be genuine. Use a complex unit parameter $z$ on it. The physical coordinates have Laurent orders between $-1$ and $1$, and $R$ is affine on the circle. Hence $X,P,Q,T$ have exponents from $-2$ to $2$. By (T2),
$$
                         (X-c)(X^2-P)-tQ=0
$$
holds identically as a Laurent polynomial: the exponents are from $-6$ to $6$ and there are more than twelve roots. Its cube term shows that $X$ has no exponent $2$ or $-2$, since all other terms have absolute order at most four. Thus $X$ is affine on the circle. It is not constant: otherwise the $j$th affine evaluation rank on those sites would be at most two including constants, and conjugating back would make the circle sites collinear.

The other two identities give
$$
                     Q^2-d Q(X-c)-T(X-c)^2=0
$$
identically, now with absolute orders at most four. The rational function $Q/(X-c)$ satisfies the monic quadratic with coefficients $-d,-T$, hence has no poles away from zero and infinity and pole order at most one at each of those points, by comparing orders in the equation. It is a Laurent polynomial with exponents between $-1$ and $1$. It represents $Y$ at all but at most two circle sites, since $X-c$ has at most two zeros there.

On at least twelve sites, therefore, $U_1,U_j$ have identical restrictions modulo constants: both have rank two by noncollinearity and conjugation, and both are affine in the physical coordinates. This equality of restricted spaces is algebraic and the Galois action leaves the site indices unchanged. Transitivity within a triple gives transitivity on its unordered pairs, so all three planes in $I$ restrict identically, and the same holds within the other triple. The twelve-dimensional $Z^*$ then restricts with rank at most four modulo constants. Its kernel would have dimension at least eight, yet functions modulo constants vanishing modulo constants on those sites can be represented on the complement of at most seven sites. This contradiction finishes the three-index argument. $\square$
