# The projective family of triangle comparisons has dimension three

For a real positive definite symmetric $2\times2$ matrix $G$ let
$g=(G_{11},G_{22})^T$ and put
$$
 F_G(\delta)=\tfrac14(\delta-g)^TG^{-1}(\delta-g).
$$
A nonzero real polynomial in two variables of degree at most two
has six coefficients, considered up to common scale in $\mathbb{RP}^5$.

**Theorem.** Fix $G$. Let $H$ vary over all real positive definite
symmetric $2\times2$ matrices other than $G$. The projective coefficient
points
$$
                         [F_H-F_G]
$$
have irreducible Zariski closure of dimension **three**, of degree at
most **27**, uniformly in $G$. The same dimension and degree bounds
hold over $\mathbb C$, and after any fixed invertible affine change
of the variables $\delta$. The change of variables and the variety
may depend on the fixed first placement; the complexity bound does not.

This gives a three-dimensional family for the **one-sided**
comparison of [1740](../rare-distance-nine-twentieths-growth-1740/comparisons.md),
rather than the full five-dimensional family of conics. It does not
assert that varying both triangles gives one three-dimensional family.

## Cubic parametrization and closure

Write $H=\left(\begin{smallmatrix}a&b\\b&c\end{smallmatrix}\right)$,
$h=(a,c)^T$. The difference has nonzero quadratic part since
$H^{-1}\ne G^{-1}$. Represent its projective point by the coefficients
$P_0,\ldots,P_5$ of
$$
  (\delta-h)^T\operatorname{adj}(H)(\delta-h)-4\det(H)F_G(\delta).
$$
These are polynomials of degree at most three in $a,b,c$. The
factor $4\det(H)$ cleared here is nonzero on the parameter domain.

For either field $\mathbb K=\mathbb R,\mathbb C$, the homogeneous
vanishing ideal of the real image is the kernel of
$$
 \mathbb K[Z_0,\ldots,Z_5]\longrightarrow
 \mathbb K[a,b,c,t],\qquad Z_i\longmapsto tP_i .
$$
Indeed a homogeneous relation of degree $k$ holds exactly when the
coefficient of $t^k$ after substitution vanishes identically: vanishing
on this nonempty real open parameter domain is sufficient, even with
complex coefficients. Separate powers of $t$ handle all degrees.
The kernel is prime. Its complex version is the extension of the real
kernel by taking real and imaginary parts. Thus the real points used
here are Zariski dense also in the complex projective closure,
with no extra component from clearing denominators or the excluded
point $H=G$. The same kernel describes the closure obtained by allowing
all nonsingular complex symmetric $H\ne G$.

Let $H_F(k)$ denote the dimension of the degree-$k$ part of the
homogeneous coordinate ring. That piece identifies with a space of
polynomials of degree at most $3k$ in three variables, giving
$$
                   H_F(k)\le {3k+3\choose 3}.
\tag{1}
$$

## The projective rank

Take the real input $H=2G$. Use the coefficient of $\delta_1^2$,
nonzero there, to normalize the other coefficients. The two other
quadratic coefficient ratios have differential of rank two. In fact
before projectivizing, the quadratic matrix is $(H^{-1}-G^{-1})/4$,
whose derivative in a symmetric direction $V$ is
$-H^{-1}VH^{-1}/4$. This linear map is invertible on symmetric
matrices. At $H=2G$ the variations changing the quadratic matrix
only by a scalar multiple of itself are exactly $V\in\mathbb R G$.

Along $H=\lambda G$ the difference is
$$
 F_{\lambda G}(\delta)-F_G(\delta)=
 \tfrac14\left((\lambda^{-1}-1)\delta^TG^{-1}\delta
       +(\lambda-1)g^TG^{-1}g\right).
$$
The ratio of the constant term to the coefficient of $\delta_1^2$ is
$-\lambda g^TG^{-1}g/(G^{-1})_{11}$. Its derivative at two is nonzero.
Hence these three ratios have independent differentials there.

By the real inverse function theorem the three ratios fill an open
set of $\mathbb R^3$. No polynomial relation among them holds, even
over $\mathbb C$. Consequently the four homogeneous coordinates used
for them have independent monomials of each fixed degree $k$: divide
a proposed relation by the $k$-th power of the normalizing coordinate.
Thus
$$
                    H_F(k)\ge {k+3\choose 3}.
\tag{2}
$$

By the Hilbert polynomial characterization of dimension and projective
degree (e.g. Decker and Pfister,
[*A First Course in Computational Algebraic Geometry*, Remark 1.107](https://sites.math.washington.edu/~billey/classes/applied.algebraic.geometry/references/BookDeckerPfister.pdf#page=69)),
the eventual Hilbert polynomial has degree equal to dimension, and
its leading coefficient times the factorial of that dimension is
projective degree. Equations (1)–(2) give dimension three and
degree at most $3^3=27$. This uses the complex closure for the degree
and gives identical Hilbert functions over both fields. The real
dimension is three also in the local projection sense: there is the
open three-coordinate projection just proved, and no four coordinate
ratios in any chart can fill an open set, by (1) and the same
monomial test. The original real parametrized image already contains
a local three-dimensional patch.

An invertible affine substitution on the variables acts by an
invertible linear transformation on degree-at-most-two polynomials.
It therefore induces a projective automorphism preserving dimension
and degree. In particular, for a fixed first ordered triangle with
edge matrix $N$ and Gram matrix $G=N^TN$, the comparison in test
coordinates uses $\delta=g-2N^Tz$, invertible by noncollinearity.

## Consequence for incidences

In the assumptions and notation of
[1740's comparison lemma](../rare-distance-nine-twentieths-growth-1740/comparisons.md),
the number of ordered equal-record incidence pairs satisfies
$$
Q\ll_\varepsilon M D_*
\left(m+b+(mb)^{2/3}+n^{2\varepsilon}m^{6/11}b^{9/11}\right).
\tag{3}
$$
Here $b\le n^2$ bounds the number of represented ordered shapes,
$M$ counts placements, $m$ counts test sites and $2D_*$ bounds
the incidence count of any fixed shape and record.

Indeed fix a first placement. The different comparing shapes give
nonproportional equations by the noncollinearity of the coefficient
vectors in the affine polynomial space proved in 1740. Nondegenerate
real conics on this list therefore share no irreducible component.
This includes positive-radius circles. Use
[Sharir–Zahl, Definition 3.1 and the precise Theorem 1.3, pp. 13–14](https://arxiv.org/pdf/1604.07877v1#page=13):
family complexity is the degree of the projective variety, and the
implicit constant depends only on family dimension, curve degree,
family complexity and $\varepsilon$. Thus the constant is uniform
over first placements; we can take a maximum over the integer
complexities at most 27. With family dimension three and curve
degree two the nonclassical term is
$m^{6/11} b^{9/11+\varepsilon}$. Use $b^\varepsilon\le n^{2\varepsilon}$.
No three-point degrees-of-freedom condition is needed.

The remaining costs are unchanged: line components have at most
three opposing shapes per line by the reflection argument of 1740,
singleton or empty loci cost at most $b$, and comparisons to the
same shape cost at most $2D_*$ per first test. Each compatible
opposing shape likewise costs at most $2D_*$ per test, not its entire
placement count. Summing over first placements gives (3).

**Diagnostics.** Run `python3 -B verify.py` with assertions enabled.
It checks the chart derivatives by exact cubic differences on a
finite set of positive definite Gram matrices and prints sample
Hilbert bounds. The proof for arbitrary real matrices is above.
Neither sharpness of the degree bound nor a rare-distance exponent
is asserted here.
