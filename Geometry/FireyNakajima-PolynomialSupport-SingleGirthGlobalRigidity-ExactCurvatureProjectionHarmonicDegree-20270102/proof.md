# Exact harmonic degree of the curvature and girth of a spherical-polynomial support function

January 2, 2027. An all-dimensional global result without a constant-width assumption.

## 1. Statement

For a convex body \(K\subset\mathbb R^n\), \(n\ge3\), write its support function \(h_K\) on the unit sphere, and let its \(k\)-girth be
\[
                      g_k(K,u)=V_k(K|u^\perp),\qquad 1\le k\le n-1 ,
\]
where \(V_k\) is the \(k\)-th intrinsic volume in the \((n-1)\)-dimensional orthogonal projection hyperplane. Ordinary brightness is \(g_{n-1}\). The \(k\)-brightness, instead, assigns the \(k\)-dimensional volume to each \(k\)-dimensional projection; constant \(k\)-brightness implies constant \(k\)-girth by Kubota averaging in the hyperplane. The converse is not asserted.

The support is assumed to be a finite spherical polynomial. This means the restriction of a real polynomial to \(S^{n-1}\), or equivalently a finite sum of spherical harmonics. No symmetry or fixed width is imposed. Translate the body to remove its spherical harmonic of degree one, which does not affect any of the quantities considered below. Let \(d\ge2\) denote the largest degree of a nonzero harmonic of the resulting support, unless the support is constant (the already trivial ball case). Its mean is strictly positive because the body contains a translated positive-radius ball. Let \(e\) be the largest even degree of a nonzero harmonic of the support, including degree zero. Thus \(0\le e\le d\).

**Theorem 1 (exact degree, all finite bands).** Suppose the translated support is nonconstant, of largest degree \(d\ge2\), with largest even degree \(e\). For every \(1\le k\le m=n-1\):
1. The \(k\)-th curvature polynomial \(\sigma_k(Q_h)\), where \(Q_h=\nabla^2_{S^{n-1}}h+hI\) and \(\sigma_k\) is the elementary symmetric polynomial in its \(m\) eigenvalues, has exact spherical harmonic degree \(kd\).
2. The \(k\)-girth is a spherical polynomial and its exact harmonic degree is
\[
  \deg_{\mathrm{harm}} g_k(K,\cdot)=
  \begin{cases}
     kd,&kd\text{ is even},\\
     (k-1)d+e,&k,d\text{ are both odd}.
  \end{cases}
 \tag{1}
\]
Degree zero in (1) means a nonzero constant. In particular it can occur for \(k=1\), when \(d\) is odd and \(e=0\), and is exactly the allowed constant-width case.

**Corollary 2 (single constant girth rigidity).** If a convex body has spherical-polynomial support and any one constant \(k\)-girth for some \(2\le k\le n-1\), it is a Euclidean ball up to translation. The same is true if one \(k\)-brightness is constant, for any such \(k\). In particular constant ordinary brightness alone suffices for a spherical-polynomial support. This does not require constant width, closeness to the ball, or positive definiteness of the original curvature matrix.

As an inverse finite-spectrum consequence, if a nonball polynomial support produces a \(k\)-girth of harmonic degree \(D\), then \(d\le D/(k-1)\) for \(k\ge2\), and \(d=D/k\) when \(k\) is even or \(d\) is even. In the odd–odd case (1) also identifies the top even degree \(e\) from \(k,D,d\).

The classical existence of nonball convex bodies of constant brightness demonstrates the necessity of some restriction such as finite support spectrum in this single-girth theorem. Our earlier constant-width result [N] proves global rigidity and sharp square-root stability under the additional constant-width hypothesis; the exact new ingredient here is a parity-constrained maximal multidegree, including the contribution of an arbitrary top even support harmonic. We make no claim about the unrestricted single-girth question (which is false already for ordinary brightness) or the unrestricted high-dimensional Nakajima conjecture (two simultaneous constant projection invariants). The result does apply to the full finite-support class of the latter without using its width condition.

## 2. Projection intrinsic volumes and even curvature

We use the classical support parametrization and Cauchy formula in the following standard form, which also gives the normalization explicitly. Let \(\kappa_j\) be the volume of the Euclidean \(j\)-ball, with \(\kappa_0=1\). Use ordinary surface measure \(dS\) on \(S^{n-1}\).

For \(t>0\), the support function of \(K+t B^n\) is \(h+t\); its curvature matrix is \(Q_h+tI>0\), because a smooth support function of a convex body has \(Q_h\ge0\). Hence the standard surface area density is \(\det(Q_h+tI)\). The usual Cauchy formula for this body's projection gives
\[
  V_m((K+tB^n)|u^\perp)
    =\frac12\int_{S^{n-1}}|u\cdot v|\det(Q_h(v)+tI)\,dS(v).
\]
On the other hand orthogonal projection commutes with Minkowski addition, and its Steiner polynomial in dimension \(m\) is
\[
   V_m((K+tB^n)|u^\perp)
     =\sum_{k=0}^m \kappa_{m-k}\,V_k(K|u^\perp)\,t^{m-k}.
\]
Comparing coefficients for all \(t>0\) proves
\[
   g_k(K,u)=\frac1{2\kappa_{m-k}}\,
            \mathcal C[\sigma_k(Q_h)](u),\qquad
   \mathcal C a(u)=\int_{S^{n-1}}|u\cdot v|a(v)\,dS(v).
 \tag{2}
\]
In particular no assumption that the original curvature matrix is strictly positive has been used.

The cosine transform \(\mathcal C\) annihilates the odd part of a function and acts on every even spherical harmonic of degree \(2j\) by a nonzero real scalar. This is the standard Funk–Hecke multiplier formula for the absolute cosine kernel (see [Ki] below). Thus if \(\sigma_k(Q_h)\) is a spherical polynomial, the exact harmonic degree of its even part is the exact harmonic degree of \(g_k\). No cancellation between different degrees is possible. We will compute this degree explicitly rather than just use injectivity.

## 3. An ambient polynomial representative with degree bookkeeping

Expand the support after removing its degree-one term:
\[
                            h(u)=\sum_{\ell\ne1,\,0\le\ell\le d} H_\ell(u),
 \tag{3}
\]
where each \(H_\ell\) is a real homogeneous harmonic polynomial of degree \(\ell\), possibly zero, and \(H_0=R>0\). By hypothesis \(H_d\ne0\). Write \(x\cdot x=Q(x)=x_1^2+\cdots+x_n^2\). Define the real ambient polynomial functions
\[
      a(x)=\sum_\ell (1-\ell)H_\ell(x),
    \qquad T(x)=\sum_{\ell\ge2} D^2 H_\ell(x)
 \tag{4}
\]
with \(T(x)\) an \(n\times n\) symmetric polynomial matrix. For \(|u|=1\), the tangent restriction is
\[
             Q_h(u)= a(u)I_{u^\perp}+T(u)|_{u^\perp}.
 \tag{5}
\]
Here restriction is the bilinear compression to \(u^\perp\). Indeed the spherical Hessian of \(H_\ell|_S\) equals its ambient Hessian restricted to tangent vectors minus \(\ell H_\ell I\); the assertion follows after adding \(H_\ell I\). A degree-one harmonic makes zero contribution, consistent with translation invariance.

For a symmetric \(n\times n\) matrix \(A\) define its Newton matrix
\[
                     N_j(A)=\sum_{r=0}^j(-1)^r \sigma_{j-r}(A)A^r .
\]
It is a homogeneous polynomial matrix of order \(j\) in \(A\). For a unit vector \(u\),
\[
                  \sigma_j(A|_{u^\perp})=u^{\mathsf T}N_j(A)u .
 \tag{6}
\]
To see this, choose an orthogonal basis whose last vector is \(u\). The last diagonal entry of \(\operatorname{adj}(tI+A)\) is the determinant of \(tI+A|_{u^\perp}\). The adjugate polynomial expansion is
\(\operatorname{adj}(tI+A)=\sum_{j=0}^{n-1}t^{n-1-j}N_j(A)\), verified by multiplication by \(tI+A\), or diagonalization. Comparing coefficients gives (6). In particular when \(A=T(u)\), the formula for \(j=1\) simplifies exactly to
\[
             \sigma_1(T(u)|_{u^\perp})
                  =\sum_\ell \ell(1-\ell)H_\ell(u)=:b(u).
 \tag{7}
\]
Indeed \(\operatorname{tr}D^2H_\ell=0\) by harmonicity, while the second homogeneous Euler identity gives \(u^{\mathsf T}D^2H_\ell(u)u=\ell(\ell-1)H_\ell(u)\). This also accommodates \(\ell=0\).

Using the symmetric-polynomial expansion of (5) in a scalar matrix shift, an explicit polynomial representative on the sphere for \(\sigma_k(Q_h)\) is
\[
 \begin{split}
  F_k(x)={}&\binom mk a(x)^k
       +\binom{m-1}{k-1}a(x)^{k-1}b(x)\\
       &+\sum_{j=2}^k\binom{m-j}{k-j}
                        a(x)^{k-j}\,x^{\mathsf T}N_j(T(x))x .
 \end{split}
 \tag{8}
\]
The last sum is empty for \(k=1\). Each summand consists of \(k\) factors drawn from the supports' homogeneous harmonics (some differentiated). More precisely expand each \(a,b,T\) into components indexed by \(\ell\). For any choice of \(k\) such indices \(\ell_1,\ldots,\ell_k\), including occurrences with repeated degrees, call
\[
                             D=\ell_1+\cdots+\ell_k
 \tag{9}
\]
its *nominal degree*. In the first two terms of (8), each contribution is homogeneous of exactly degree \(D\). In a term with \(j\ge2\), \(j\) of the chosen factors arise through Hessians of degrees \(\ell-2\) (the \(\ell=0\) factor cannot occur there because its Hessian vanishes). The additional quadratic \(x^{\mathsf T}(\cdot)x\) contributes two. Thus each such contribution is homogeneous of degree
\[
                            D-2j+2\le D-2,
 \tag{10}
\]
or is zero. This precise degree loss also preserves parity: its parity is \(D\pmod2\).

These observations hold without genericity assumptions or any positivity of the individual harmonics. They will rule out cancellation at the maximal even degree.

## 4. Computing the highest nonzero harmonic

First recall a basic algebraic criterion. A homogeneous real polynomial \(P\) of degree \(D\) has a nonzero degree-\(D\) spherical harmonic component if and only if it is not divisible by \(Q=x\cdot x\). This follows from the Fischer decomposition, in which the degree-\(D\) harmonic component is the direct complement to \(Q\) times the homogeneous degree-\(D-2\) polynomials (the statement is immediate for \(D=0,1\)). Directness follows, for example, from the positive Hermitian polynomial coefficient inner product \(\langle x^\alpha,x^\beta\rangle=\alpha!\mathbf1_{\alpha=\beta}\), because multiplication by \(Q\) is adjoint to the Laplacian. The irreducible polynomial \(Q\) in \(n\ge3\) variables is prime in the polynomial ring: its rank is greater than two, so it cannot factor into linear forms (even over \(\mathbb C\)). Thus any product of nonzero homogeneous harmonic polynomials is not divisible by \(Q\), because none of those factors is divisible by it. This applies also to the positive constant \(H_0\).

The largest possible nominal degree (9) without parity restriction is \(kd\), attained only when every \(\ell_i=d\). By (10), no term of \(j\ge2\) can contribute actual degree \(kd\); only the first two terms in (8) contribute there. Their homogeneous sum of degree \(kd\) is
\[
 \left[
 \binom mk+d\binom{m-1}{k-1}
 \right](1-d)^k H_d^k .
 \tag{11}
\]
The scalar is nonzero for \(d\ge2\) and \(1\le k\le m\); the harmonic product is not divisible by \(Q\). Therefore the top degree \(kd\) is a genuine spherical harmonic degree and lower-degree terms cannot cancel it. This proves Theorem 1(1).

If \(kd\) is even, this same top contribution remains in the evenization \((F_k(x)+F_k(-x))/2\). It follows at once from (2) that \(g_k\) has exact harmonic degree \(kd\), proving the first line of (1).

Now suppose \(k,d\) are both odd. For \(k=1\), (7)–(8) give directly the even part of the curvature as \(\sum_{\ell\ {\rm even}}(m+\ell)(1-\ell)H_\ell\); its top degree is \(e\) with nonzero coefficient, including \(e=0\). This already proves (1) in this case. We also give the general odd–odd calculation which includes \(k=1\) algebraically.

Here \(e<d\) since \(e\) is even. A contribution in the evenization must have even nominal degree (9) because the true degree has the same parity. There must be an odd number of even indices among the \(k\) factors, hence at least one. The maximum possible even nominal degree is therefore
\[
                             D_*=(k-1)d+e .
 \tag{12}
\]
It is attained only by choosing exactly \(k-1\) copies of \(d\) and one copy of \(e\). Indeed, replacing any odd \(d\) by a smaller odd index or replacing \(e\) by a smaller even index strictly lowers the sum. Using three or more even indices in place of one decreases it by at least \(2(d-e)>0\). Again (10) shows the terms \(j\ge2\) of (8) have actual degree at most \(D_*-2\) in the evenization. Terms of odd nominal degree disappear exactly, including the degree \(kd\) term (11).

Put \(A_\ell=(1-\ell)H_\ell\), so that \(a=\sum A_\ell\) and \(b=\sum \ell A_\ell\). The sole top homogeneous term of the even representative comes from the indicated pattern in the first two terms of (8). Its precise value is
\[
  \left[k\binom mk+
             ((k-1)d+e)\binom{m-1}{k-1}\right]
        (1-d)^{\,k-1}(1-e)\,H_d^{\,k-1}H_e .
 \tag{13}
\]
Indeed \(a^k\) supplies the factor \(k\); in \(a^{k-1}b\), either \(b\) supplies \(A_e\) with coefficient \(e\), or it supplies \(A_d\) with coefficient \(d\) and one of the other \(k-1\) factors supplies \(A_e\). The sum of these latter contributions is \((k-1)d+e\). For \(k=1\) the same expression reduces to \((m+e)(1-e)H_e\), as noted above.

Every scalar factor in (13) is nonzero: the bracket is strictly positive, \(d\ge2\), and \(e\) is even so \(1-e\ne0\). Its polynomial product is not divisible by \(Q\), by the harmonic criterion. For \(D_*>0\) this gives a nonzero spherical harmonic of degree \(D_*\); for \(D_*=0\) the expression is already a nonzero constant. Hence the exact even degree of \(\sigma_k(Q_h)\) is \(D_*\). Equation (2) once more preserves that degree and proves the second line of (1).

This completes the degree theorem. For \(k\ge2\) and \(d\ge2\), both cases of (1) give strictly positive degree (at least \((k-1)d\)), so no nonball finite-spectrum support can have constant such girth. The constant \(k\)-brightness corollary follows from its Kubota implication to constant \(k\)-girth. The inverse degree inequalities stated after Corollary 2 follow directly from (1).

## 5. Context and exact source distinction

[N] B. Stone, *The Nakajima problem on every finite spherical-harmonic band: all girths, exact rigidity and sharp square-root stability*, January 2, 2027, https://github.com/blakestone-x/math/blob/f1d48764/Geometry/NakajimaHowardHug-ConstantWidthFiniteHarmonicSupport-AllGirthRigidity-SharpSquareRootStability-20270102/proof.md , exact source blob 91cdda694d42d92828cc19f5b0433832c579a471. The parent uses the same Newton compression and harmonic divisibility scheme, but explicitly restricts to constant width. It obtains sharp square-root stability within each finite constant-width band. The present proof's new degree calculation (12)–(13) includes arbitrary even harmonics and proves single-girth global rigidity without width. We do not transfer the parent's quantitative exponent to this larger class.

[Ki] M. Kiderlen, *Stability results for convex bodies in geometric tomography*, Thiele Research Report 2007, section on area measures and projection intrinsic volumes, and cosine multiplier discussion. https://pure.au.dk/ws/files/34828043/imf_thiele_2007_04.pdf#page=17 . Classical transform and harmonic degree preservation (2).

[F] W. J. Firey, *Convex bodies of constant outer p-measure*, Mathematika 17 (1970), 21–27; earlier constant projection measure and principal-radii symmetric-function setting, including nonspherical examples. The present result is not a claim that constant outer measure by itself characterizes the sphere without a support spectrum restriction.

[H] R. Howard, *Convex bodies of constant width and constant brightness*, Advances in Mathematics 204 (2006), 241–261; and R. Howard and D. Hug, *Nakajima's problem: convex bodies of constant width and constant brightness*, Mathematika 54 (2007), 15–24, https://people.math.sc.edu/howard/Reprints/nakajima.pdf . These are the classical two-invariant Nakajima setting (the three-dimensional theorem is unconditional). Their known implications are not claimed as first results here.

[G] R. J. Gardner, *Geometric Tomography*, second edition, 2006, and actual *Corrections and Update*, version 3.0, September 14, 2026, https://faculty.gardner.wwu.edu/Update%20Version%203_0.pdf , reports on Problems 3.7–3.9 and the distinction between \(k\)-brightness and \(k\)-girth. Our single-girth conclusion under a full polynomial support does not assume the generally inequivalent converse from girth to brightness.

The proof uses only the elementary symmetric curvature expansion, Newton matrices, harmonic divisibility, and the classical injectivity of the cosine transform on even spherical harmonics. The exact parity-dependent harmonic degree is new in scope compared with [N]; there is no unrestricted regularity claim beyond full finite spherical harmonic support.

## Verification and source screen

Three independent cold mathematical reconstructions by comb, discovery, and prior covered the exact Cauchy–Steiner normalization, Newton compression and nominal-degree parity loss, the unique odd–odd maximal index pattern, the nonzero leading coefficients, Fischer/null-cone divisibility, and cosine degree preservation. No gap was identified. The actual earlier constant-width parent at repository ref f1d48764 was checked directly (blob 91cdda694d42d92828cc19f5b0433832c579a471); it explicitly excludes the case without constant width. Focused current source searches and refreshed dual native screening of AIRR (5,393 entries) and WRS (14,045 entries) at 14:18 UTC on January 2, 2027 found no exact single-girth arbitrary-even polynomial-support theorem. The cited classical and own narrower antecedents are credited. This is scoped internal screening, not independent external peer review or exhaustive priority certification.
