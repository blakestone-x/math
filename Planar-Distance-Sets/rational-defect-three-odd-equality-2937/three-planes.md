# Appendix B. Three independent directions with three indices each

This finishes the exceptional branch of [2937, §6](theorem.md).
Here $s=9,d=12,n=25$, $h=t=3$, $m=3$, $q=6$, $e=0$,
$r=2$ and $p=1$. Write $I=\{1,j,k\}$ for the physical projective
class. The nine planes are independent. This adapts the
[three-index argument of 2734][old] with an important distinction:
there is **no** two-dimensional common kernel of all three
compressions. We first produce a substitute for the real-signature
step. At 25 sites the subsequent intersection bound simplifies.

## 1. A real two-plane carrying pure moments

Take one compression from each of the three directions. The dot
product is a linear combination of the three. Since each has rank
two and $\dim W=6$, the coefficients are nonzero and their scaled
operators on $W$ are the projections onto three complementary
two-spaces $E_1,E_2,E_3$, indexed here by projective directions.
Indeed the images span, so form a direct sum, and the sum of the
operators is identity. They are symmetric and thus mutually orthogonal
for the bilinear dot product. The projections are permuted under
Galois by uniqueness. All are real: complex conjugation cannot swap
distinct ones, since for a nonzero symmetric projection $P$ in a real
orthonormal basis $\operatorname{tr}(P\bar P)=\sum_{a,b}|P_{ab}|^2>0$,
whereas different projections have zero product.

The corresponding full actions, with the same normalization, are
these projections followed by inclusion. In fact each kills the
other two spaces by repetition and their sum is inclusion. On
$E_2+E_3=\ker R_1$ the first nonzero full power has index $l\ge3$
and nonzero compression, of rank at most two by the moment test.
Thus exactly one of $E_2,E_3$ carries this nonzero scalar action on
that sum. On its real plane all lower moments vanish, and at degree
$l$ all moments divisible by the physical metric norm vanish.
This is the pure-moment conclusion of §2 of the main proof, since
a factor $z\bar z$ makes a moment mixed.

It follows that at **any real embedding** the embedded two-variable
metric is definite up to sign. Indeed the moment vanishings are
algebraic in the coordinates over $K$, using the norm form in those
coordinates times all degree-$(l-2)$ monomials. A Galois element
sending the physical embedding to that embedding sends the chosen
plane to another of the three real planes. The nonzero scalar
compression becomes a nonzero real scalar times the dot product
there and is definite. An indefinite nonsingular real metric would
have norm $XY$ in real null coordinates. Its power expands as
$(X_a-X_b)^l(Y_a-Y_b)^l$. The vanishings leave only
$$
             2(-1)^l\left(\sum_a w_a X_a^l\right)
                      \left(\sum_a w_a Y_a^l\right)
$$
on that real two-plane. A product of two linear forms cannot be
definite there.

Now the columns outside $I$ are already constant by §6 of the main
proof. If $j,k$ are real embeddings, their normalized fourth powers
on the deletions are positive semidefinite: each metric is definite
up to sign, the sign squares away, and the normalizations are positive
by the common nonzero compression on $W$. Thus their Schur residuals
$M_j,M_k$ restrict on the physical coordinate block to positive
semidefinite forms of rank at most one. Their difference cannot be
a nonzero multiple of the definite $G_1$. Otherwise conjugation
exchanges $j,k$, since it fixes index $1$ and preserves $I$.
Their restrictions on that block are conjugate symmetric forms
of rank at most one. Writing one as $vv^\top$ with $v=a+\mathrm i b'$
for real vectors $a,b'$, the difference divided by $\mathrm i$
is $2(a(b')^\top+b'a^\top)$, again not definite. But by (10) on
that block their difference is a scalar times $G_1$. Thus column
1 is constant off the diagonal, and so are the other two by
transitivity in $I$. Write
$$
                 \eta_i H_i=F+A+c_iG_i\qquad(i\in I).              \tag{B1}
$$
Here $F$ has rank two and support $E=E_1$ under dot-product
identification.

## 2. The three lines

Write $a=\operatorname{rank} A$. Then $a\ge3$ by the main proof's
rank obstruction (5). The support intersects each $U_i$ for $i\in I$
in dimension at least $\lceil(a-1)/2\rceil$ since each deletion has
rank at most one. The three planes are independent, so
$3\lceil(a-1)/2\rceil\le a$, forcing $a=3$ and an intersection
line in each. Denote generators by $x_i$ and complete each by
$y_i$ in $U_i$, using centered algebraic coordinates real at the
physical index. The three lines are permuted semilinearly by the
class stabilizer: the majority here is the common off-diagonal
coefficient, so (B1) and its common part are canonical up to an
overall scale. In particular the embedded metric norm
$R_j(X,Y)$ in $X=x_j,Y=y_j$ has nonzero coefficient of $Y^2$.
This holds physically by definiteness and transfers independently
of the complement chosen to the distinguished line. In this
appendix $R_j(X,Y)$ denotes that binary quadratic, not a compression.

In the variables $x_1,x_j,x_k$ the symmetric matrix of $A$ is
invertible with every two-coordinate principal restriction of
rank at most one. Each diagonal is nonzero (otherwise that row
vanishes), and hence all off-diagonal entries are nonzero. Let
$\ell_i$ be a support generator of its rank-one restriction deleting
$i$: it involves both other $x$ functions with nonzero coefficients.

Modulo constants the linear and quadratic evaluations of plane $i$
span precisely
$$
                           U_i+E+\langle\ell_i\rangle .             \tag{B2}
$$
On $\widehat\Delta_i$ the support of the normalized fourth-power
form is the image of $E+\langle\ell_i\rangle$ of dimension three.
The fourth-power expansion puts it in the image of the three
quadratics, proving equality. Thus physically $b=3$ and $g=1$:
(B1) gives corrected rank at most five, while (5) excludes
$b+2g\le4$. In physical orthonormal coordinates $u,v$ put
$R=u^2+v^2$. There is a real cubic $C$ vanishing on the sites with
leading part $LR$, $L$ a nonzero real linear form. Both $x_j,x_k$
have cubic representatives with leading part a nonzero multiple
of $L'R$ for a real linear form $L'$ independent of $L$. Indeed
the support of $F+A$ contains them, so the fourth-power expansion
including linear evaluations puts them in the radial cubic space.
Neither is in (B2) for $i=1$; subtract multiples of $C$ to fix
the leading direction.

Restoring constants, write
$$
    \mathcal S=\langle1,E,x_1,x_j,x_k\rangle,\qquad
    \mathcal V_i=\mathcal S+\langle y_i\rangle .
$$
The linear, quadratic and two radial cubic evaluations together
with constants span $\mathcal V_i$: they contain it by (B1) and
the full expansion, and have dimension seven by the physical
count and conjugation. Centering the coordinates only changes
radial cubics by lower terms. Every member of $\mathcal S$ has
a physical representative of degree at most three, with any
cubic leading part divisible by $R$.

## 3. Interpolation

By (B2) there are site identities
$$
          X^2=t'Y+P,\qquad XY=cY+Q,\qquad Y^2=d'Y+T,               \tag{B3}
$$
where $P,Q,T$ belong to $\langle1,X,E,\ell_j\rangle\subset\mathcal S$
and together with $1,X$ span that space. This follows because the
three quadratics span all three dimensions above affine functions.

Suppose $C$ is irreducible over $\mathbb C$. If $t'=0$ then
$X^2-P$ has degree six in the physical representatives and leading
part a nonzero multiple of $(L'R)^2$. It is not divisible by $C$
but shares 25 sites with it, exceeding $3\cdot6$.

If $t'\ne0$, choose $S_0\in\langle1,X,P,Q,T\rangle$ with a physical
quadratic representative of leading part $R$. Indeed $\ell_j$ is a
combination of $x_1,x_k$ involving both. Adding a multiple of $X$
makes it a nonzero multiple of $\ell_1$ plus a multiple of $x_1$.
Together with $E$ this supplies all physical quadratic leading
parts by (B2).

Let $\mathcal S^2$ be the span of products of two members of
$\mathcal S$. It contains $Y,XY,Y^2$ by (B3) and $1\in\mathcal S$.
It also contains $X^2Y=X(cY+Q)$ and $XY^2=X(d'Y+T)$. As
$Y R_j(X,Y)\in\mathcal V_j\subset\mathcal S^2$ with nonzero
$Y^3$ coefficient, it contains $Y^3$. Therefore
$YP=X^2Y-t'Y^2,\ YQ=XY^2-cY^2,\ YT=Y^3-d'Y^2$
all belong to $\mathcal S^2$, as does $YS_0$. It follows that
$X^2 S_0=P S_0+t'Y S_0$ equals on the sites a polynomial of degree
at most six. Subtract this polynomial. The result has degree eight
and leading form proportional to $(L')^2 R^3$, not divisible by
$LR$. Hence it shares at most $3\cdot8=24$ sites with $C$, again
a contradiction. This is why no multiplicities at infinity are
needed here.

A reducible cubic with real coefficients has a real line factor;
its leading form must be proportional to $L$ and the other factor
is a circle equation up to scale. At most six sites lie on this
line. Otherwise on seven distinct real line parameters $X$ has
degree exactly three, since $L'$ is independent of $L$ and $R$
is positive in every real direction. The corresponding sites are
collinear also in the $j$th coordinates by conjugating the affine
rank. Since $X$ is nonconstant on them, $Y$ is affine in $X$ there.
Then $X^2=t'Y+P$ compares a genuine sextic with a polynomial of
degree at most three at seven parameters, impossible.

At least nineteen sites thus lie on a genuine circle. In a complex
unit parameter on it the physical linear coordinates have Laurent
orders between $-1$ and $1$, and $R$ is affine there. Hence
$X,P,Q,T$ have orders from $-2$ to $2$. By (B3)
$$
             (X-c)(X^2-P)-t'Q=0
$$
identically on the circle: the absolute orders are at most six
and there are more than twelve roots. The cube term excludes both
orders $\pm2$ of $X$, since all other terms have absolute order
at most four. Thus $X$ is affine on this circle, and nonconstant:
the $j$th coordinates have affine rank two on these sites by
conjugation of noncollinearity. Also
$$
                    Q^2-d'Q(X-c)-T(X-c)^2=0
$$
identically, by the same argument. The rational function $Q/(X-c)$
satisfies a monic quadratic with coefficients $-d',-T$; by orders
it has no poles away from zero and infinity and pole order at most
one at each. Thus it too is affine on the circle, and equals $Y$
at all but at most two circle sites.

On at least seventeen sites, therefore, the restrictions of
$U_1,U_j$ modulo constants coincide: both have dimension two and
both are physical affine evaluations there. The equality of
restricted planes is algebraic. The class stabilizer is transitive
on the three unordered pairs, and the Galois group is transitive
on the three classes. The site indices do not move. Thus all nine
planes have combined restriction rank at most six modulo constants.
But their sum $Y$ in the notation of the main proof has dimension
eighteen, and the kernel of restriction to seventeen sites modulo
constants has dimension at most $25-17=8$, by support on the
complement. This last contradiction finishes the proof. $\square$

[old]: https://github.com/blakestone-x/math/blob/853d3430947474cc3d8e99266de98f65e1845573/Planar-Distance-Sets/nine-distances-rank-six-2734/triple.md
