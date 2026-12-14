# Equal supports would force thirteen cocircular sites

Use the notation and hypotheses of [the main file](theorem.md) and the common quadratic and cubic spaces from [Moment cancellation, §1](moments.md). We show that $S_i=S_j$ is impossible if $U_i\cap U_j=0$. The proof does not assume the sites are in generic position.

## 1. Four quintics

Move the first index to the physical embedding by the Galois action, and suppose $S_1=S_j$ with $U_1,U_j$ independent. By (3) of Moment cancellation, $\mathcal P_{3,1}=\mathcal P_{3,j}$. As $S_1$ consists of centered evaluations from (5) of the main file, its leading cubics are circular: their space is contained in $t\operatorname{span}(x,y)$, $t=x^2+y^2$. Its intersection with the centered physical quadratic space is exactly $U_1$, because that space is $\mathcal B\oplus U_1$, $S_1\subset Y$ and $\mathcal B\cap Y=0$. Thus the two independent directions of $U_j$ have leading cubics spanning $t\operatorname{span}(x,y)$ in the physical plane.

For $u\in U_j$ and $b\in\mathcal B$, choose representatives modulo constants. The product $u b$ belongs to $\mathcal P_{3,j}$ because the factors are linear and quadratic there. In physical coordinates they have degrees at most three and two, respectively, and the quadratics from $\mathcal B$ have every leading quadratic part. Subtracting representatives of degree at most three in the physical plane thus gives four vanishing quintics $F_0,\ldots,F_3$ with leading forms
$$
                    t x^{3-k}y^k,\qquad 0\le k\le3 .
$$
For example choose leading factors $tx,x^2$ for the first one. The quintics can be taken real by taking real parts after matching the desired real leading forms.

## 2. Exact dimension and common factor

No nonzero polynomial of degree at most four vanishes on the sites. If the four quintics do not span the vanishing space of degree at most five, there is a fifth real vanishing quintic with leading form $g$ outside $t$ times the homogeneous cubics. In particular $t$ and $g$ are coprime over $\mathbb R$ since $t$ is irreducible. The products of the first four leading forms with $x,y$ span $t$ times all homogeneous quartics, of dimension five. Modulo that space, $xg,yg$ are independent: $t$ dividing a linear form times $g$ would force it to divide the linear form. Thus leading forms of vanishing sextics span the full seven-dimensional space in degree six.

It would follow by subtracting these relations that every monomial of degree six reduces on the sites to degree at most five. Multiplication by monomials and induction then reduce every higher degree as well. The rank of all evaluations would be at most $\binom72-5=16$, impossible since products of eighteen affine linear factors interpolate arbitrary values at nineteen distinct sites. So $F_0,\ldots,F_3$ span exactly the degree-at-most-five vanishing space.

For $k=0,1,2$, the leading terms cancel in $y F_k-x F_{k+1}$. It is therefore a constant linear combination of the four $F_l$. This gives a three-by-four matrix of affine linear polynomials annihilating their column, with leading matrix
$$
                 \begin{pmatrix}
                   y&-x&0&0\\
                   0&y&-x&0\\
                   0&0&y&-x
                 \end{pmatrix}.
$$
The vector $G$ of signed three-by-three minors is in its kernel by determinant expansion. Choose the common sign so $G_k$ has leading term $x^{3-k}y^k$ for each $k$. The matrix has rank three over $\mathbb R(x,y)$, so the two kernel columns are proportional there. The $G_k$ have no nonconstant common polynomial divisor: its leading form would divide both $x^3$ and $y^3$. Clearing a reduced denominator in the proportionality thus gives
$$
                        F_k=Q G_k,\qquad 0\le k\le3
$$
for a common polynomial $Q$ with leading form $t$. This step uses only polynomial unique factorization, not an assumption about the ideal of the sites.

Every site not on $Q=0$ is a common zero of the $G_k$. There are at most six such sites: all cubic monomials reduce on them to degree at most two using the four leading terms, hence all monomials do by induction, and interpolation gives the bound $\binom42=6$. Thus $Q=0$ contains at least thirteen sites. With leading form $x^2+y^2$ this is a genuine circle.

## 3. A degree-six field and eight rational coordinates forbid this circle

Let $A$ be the set of the angular parameters of these circular sites, in turns modulo one. Its size $m$ is at least thirteen. Put $T=A-A$. Each positive chord length permits at most two directed differences, so $|T|\le19<3m/2$. For $u=a-b\in T$, both $A-a$ and $A-b$ are subsets of $T$. Their overlap implies
$$
              |A\cap(A+u)|\ge 2m-|T|>m/2 .
$$
For any $u,v\in T$ there is therefore a point in $A\cap(A+u)\cap(A+v)$, implying $u-v\in T$. Hence $T$ is a finite subgroup of the circle. Writing $n=|T|$, it consists of the $n$ equally spaced angles (each element has order dividing $n$). The circular sites lie after rotation among the vertices of a regular $n$-gon, $13\le n\le19$, and **all** its positive chord lengths occur since all differences in $T$ occur.

Let $\zeta$ be a primitive $n$th root of unity for one positive angular step. The ratio of the squared two-step chord to the squared one-step chord is $2+\zeta+\zeta^{-1}$. Hence $\zeta+\zeta^{-1}\in K$. Its degree is $\varphi(n)/2$ by cyclotomic irreducibility and the quadratic equation for $\zeta$ over this real field, as in [2496, §4][cyc]. The squared chords, scaled by the squared radius, belong to this field by the cosine recurrence. In order from $n=13$ to $19$ the seven degrees are
$$
                              6,\ 3,\ 4,\ 4,\ 8,\ 3,\ 9 .
$$
Degrees $4,8,9$ do not divide $[K:\mathbb Q]=6$. At $n=14,18$ the chords already occupy seven or nine of the nine labels, respectively, and have rational squared-length rank at most three. Even the unused labels cannot raise this to six.

At $n=13$ all thirteen vertices occur. Their differences have rational span of dimension twelve: after a similarity the twelve complex numbers $\zeta^j-1$, $1\le j\le12$, are rationally independent. A dependence would give a polynomial of degree at most twelve vanishing both at $\zeta$ and at one, impossible since the thirteenth cyclotomic polynomial has degree twelve and does not vanish at one. This contradicts $\dim_{\mathbb Q} V=8$. All possibilities are excluded.

[cyc]: https://github.com/blakestone-x/math/blob/f17812d58a8cba53e9fe08ea1256c15f4e4de18b/Erdos-132-convex-lattice/rational-defect-convex-layers-2496/theorem.md
