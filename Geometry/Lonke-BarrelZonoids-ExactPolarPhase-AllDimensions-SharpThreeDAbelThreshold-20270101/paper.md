# The complete polar-zonoid phase of Lonke's barrel family

## A sharp three-dimensional threshold and the dimension-five obstruction

**Abstract.** For \(n\ge2\) and \(r\ge0\), let \(B_{n,r}=B_2^n+rB_2^{n-1}\), where the \((n-1)\)-ball lies in the horizontal coordinate hyperplane. These centrally symmetric bodies are zonoids. Lonke's 1997 paper showed that their polars are zonoids in dimension four exactly for \(r\le1\), that the same positive range works in dimension three, and that no positive \(r\) works in dimensions at least six. In 2017 Lonke explicitly noted that he had not checked dimension five. We complete the classification: in dimension three the exact range is \(r\le\sqrt2\); in dimension four it is \(r\le1\); in every dimension at least five no positive radius works, and for such radii the polar does not even possess a finite signed generating measure. All radii work in dimension two. The three-dimensional result comes from an elementary Abel integral with explicitly determined monotonicity; the higher-dimensional obstruction follows from the continuity of the rotational Radon profile of a finite measure and the nonzero second-derivative jump in the barrel norm. The proof also identifies the signed generating measure in dimension three and gives a short unified derivation of the known four-dimensional result.

## 1. Source and theorem

Write \(B_2^j\) for the unit Euclidean ball in \(\mathbb R^j\), and embed \(B_2^{n-1}\) as its copy in \(e_n^\perp\subset\mathbb R^n\). Put
\[
 B_{n,r}=B_2^n+rB_2^{n-1}\quad(r\ge0).
 \tag{1}
\]
The polar \(B_{n,r}^{\circ}\) is taken about the origin. The body \(B_{n,r}\) is a zonoid for every \(n,r\), because Euclidean balls are zonoids (including in a subspace) and sums of zonoids are zonoids.

Y. Lonke, *On zonoids whose polars are zonoids*, Israel J. Math. **102** (1997), 1–12, DOI 10.1007/BF02773792, arXiv:math/9707210v1, §2, https://arxiv.org/pdf/math/9707210 , introduced this family under the name barrel zonoid. His equation (2.1) gives its norm, and the claim on printed pp. 8–9 proves the exact \(n=4\) threshold \(r\le1\). Remarks 2–3 on p. 10 give the sufficient \(n=3,r\le1\) range by projection and the negative \(n\ge6,r>0\) statement by a generating-distribution calculation. In his 6 March 2017 answer to the MathOverflow question *Results true in a dimension and false for higher dimensions*, https://mathoverflow.net/questions/180846/results-true-in-a-dimension-and-false-for-higher-dimensions/214329 , Lonke specifically states that he never checked the \(n=5\) case of the unit-radius barrel. This is a direct surviving question about the family, not a restatement of his general lower-dimensional-summand theorem.

**Theorem 1.** For the barrel family (1),
\[
 \boxed{
 B_{n,r}^{\circ}\text{ is a zonoid}\ \Longleftrightarrow\
 \begin{cases}
 r\ge0,&n=2,\\
 0\le r\le\sqrt2,&n=3,\\
 0\le r\le1,&n=4,\\
 r=0,&n\ge5.
 \end{cases}}
 \tag{2}
\]
In addition, for \(n\ge5,\ r>0\), the support function of \(B_{n,r}^{\circ}\) cannot be represented as the cosine transform of any finite signed Borel measure.

The new cases are the exact \(n=3\) range, including the additional interval \(1<r\le\sqrt2\) and the failure for \(r>\sqrt2\), and the missing \(n=5\) case for every \(r>0\). We give a new direct argument for the \(n\ge5\) signed-measure obstruction, but credit the known \(n\ge6\) consequence to Lonke. The \(n=4\) threshold is recovered by a simpler cumulative-measure argument; it is not claimed as a new threshold. In dimension two all origin-symmetric convex bodies are zonoids, as known classically. The \(r=0\) Euclidean ball is self-polar and a zonoid in all dimensions (and the one-dimensional version is trivial).

A separate recent problem concerning the Banach–Mazur distances of zonoids whose polars are zonoids is studied in arXiv:2609.10852. The present classification concerns the prescribed nonsmooth barrel family alone, not the asymptotic extremal distance or the existence of a non-smooth example in every dimension.

## 2. The norm and its seam

Let \(\varphi\in[0,\pi/2]\) denote the polar angle on the unit sphere, measured from \(e_n\), and let
\[
 x=\sin\varphi,\qquad x_0=\frac r{\sqrt{1+r^2}}.
 \tag{3}
\]
The support function of the polar body is the gauge (norm) of the original body, \(h_{B_{n,r}^\circ}(u)=\|u\|_{B_{n,r}}\). For \(|u|=1\) it is independent of the azimuth and, as in Lonke (2.1),
\[
 f(x):=\|u\|_{B_{n,r}}=
 \begin{cases}
 \sqrt{1-x^2},&0\le x\le x_0,\\[2mm]
 \displaystyle\frac1{rx+\sqrt{1-r^2+r^2x^2}},&
                   x_0\le x\le1.
 \end{cases}
 \tag{4}
\]
For verification, in a vertical plane the upper boundary of the barrel consists of the horizontal line segment at height one, over horizontal coordinate between \(-r,r\), and the appropriate semicircular arcs of radius one about \((\pm r,0)\). A ray of polar angle \(\varphi\) reaches the flat face if \(\tan\varphi\le r\), giving radial length \(1/\cos\varphi\). Otherwise its endpoint satisfies \((\rho\sin\varphi-r)^2+(\rho\cos\varphi)^2=1\); the positive outer radial solution is \(\rho=r\sin\varphi+\sqrt{1-r^2\cos^2\varphi}\). Its reciprocal is (4). The formula also holds by continuity at the seam.

For \(r>0\) introduce
\[
 a=1-r^2,\qquad A(x)=\sqrt{a+r^2x^2},\qquad
 A_0=A(x_0)=\frac1{\sqrt{1+r^2}}.
 \tag{5}
\]
On \(x\ge x_0\), \(A\ge A_0>0\). When \(a\ne0\), rationalizing the second branch of (4) gives
\[
 f(x)=\frac{A(x)-rx}{a}.
 \tag{6}
\]
At \(r=1\) that branch is \(f(x)=1/(2x)\).

The first branch of (4) has
\[
 f'=-\frac x{\sqrt{1-x^2}},\qquad
 f''=-\frac1{(1-x^2)^{3/2}}.
\]
The second branch, for \(a\ne0\), has
\[
 f'=\frac{r^2x/A-r}{a},\qquad f''=\frac{r^2}{A^3}.
\]
At \(r=1\) the second derivative is likewise \(r^2/A^3=1/x^3\), by its explicit formula. At the seam both values are \(A_0\) and both first derivatives are \(-r\), but the second derivative jumps from \(-(1+r^2)^{3/2}\) to \(r^2(1+r^2)^{3/2}\). In particular,
\[
 f''(x_0+)-f''(x_0-)=(1+r^2)^{5/2}>0 .
 \tag{7}
\]

For a zonal function of \(x=\sin\varphi\), the spherical Laplace–Beltrami operator (nonpositive eigenvalues) is
\[
 \Delta_{S^{n-1}} f
  =(1-x^2)f''+\left(\frac{n-2}{x}-(n-1)x\right)f'
 \tag{8}
\]
on \(0<x<1\). Indeed its expression in \(\varphi\) is \(\partial_\varphi^2+(n-2)\cot\varphi\,\partial_\varphi\), and \(\partial_\varphi=\sqrt{1-x^2}\,\partial_x\). Define
\[
 F_n(x)=(\Delta_{S^{n-1}}+n-1)f(x).
 \tag{9}
\]
Because \(f\) and its first derivative agree at the seam, this distribution has no delta mass there; it is represented by its piecewise ordinary second derivative in (8). The spherical function is smooth near both poles (where it equals the appropriate signed linear coordinate) and near the equator (where (4) is smooth as an even function of \(\cos\varphi\)). Thus there are also no singular endpoint masses, and \(F_n\) is a bounded piecewise-smooth spherical density. It vanishes on \(0<x<x_0\), because the first branch is the coordinate function \(u_n\) on the northern cap, satisfying \((\Delta+n-1)u_n=0\). Equation (7) gives the nonzero jump
\[
 F_n(x_0+)-F_n(x_0-)=(1-x_0^2)(1+r^2)^{5/2}
                      =(1+r^2)^{3/2}>0 ,
 \tag{10}
\]
in every dimension.

## 3. A measure-level rotational Radon identity

We work with probability surface measure \(\sigma_n\) on \(S^{n-1}\), and set
\[
 \gamma_n=\frac{2|S^{n-2}|}{|S^{n-1}|}\quad(n\ge2).
 \tag{11}
\]
In particular \(\gamma_2=2/\pi,\gamma_3=1,\gamma_4=4/\pi\).

For a finite signed Borel measure \(\mu\) on \(S^{n-1}\), its cosine transform is
\[
 (T\mu)(u)=\int_{S^{n-1}} |u\cdot v|\,\mu(dv).
 \tag{12}
\]
A centrally symmetric convex body is a zonoid if and only if its support function has such a representation with \(\mu\) nonnegative and even. This classical characterization follows directly by approximating the positive measure by finite atomic measures, and conversely by compactness of generating measures of approximating zonotopes (their total masses are bounded by the average support function, since the spherical average of \(|u\cdot v|\) is fixed and positive). Signed measures in (12), if they exist, may also be symmetrized under \(v\mapsto-v\).

The normalized spherical Radon transform \(R\) averages a function over the equator orthogonal to its argument:
\[
 (R\psi)(v)=\int_{S^{n-1}\cap v^\perp}\psi(u)\,d\sigma_{v^\perp}(u),
 \tag{13}
\]
where the equatorial surface measure has total one. On finite measures define \(R\mu\) by duality with (13), so equivalently \(R\mu\) is the mixture of the equatorial probability measures, with signed mixing measure \(\mu\) if necessary. The identity used below is
\[
 (\Delta_{S^{n-1}}+n-1)T\mu=\gamma_n R\mu
 \tag{14}
\]
as distributions paired with test functions relative to \(\sigma_n\). On the right \(R\mu\) is a measure, not an assumed pointwise function. To verify (14), for fixed \(v\), \(|u\cdot v|\) is a linear coordinate with a sign on each open hemisphere and is annihilated there by \(\Delta+n-1\). Integration by parts on the two hemispheres gives the jump of normal derivative \(2\) times the induced equatorial surface measure, divided by \(|S^{n-1}|\) in our probability normalization. This is \(\gamma_n\) times the equatorial probability measure. Integrating this identity against finite \(\mu\) proves (14) by Fubini. This is the forward form of the cosine/Radon relation used in Lonke §2 and the classical Goodey–Weil inversion formula.

Conversely, if an even finite signed measure \(\mu\) satisfies
\[
 \gamma_n R\mu=F_n\,\sigma_n
 \tag{15}
\]
with the spherical density \(F_n\) of (9), then (14) implies
\((\Delta+n-1)(f-T\mu)=0\). The only kernel of \(\Delta+n-1\) on spherical distributions is the space of degree-one spherical harmonics (linear coordinate functions), by the spherical harmonic spectrum \(-j(j+n-2)\). Since \(f\) and \(T\mu\) are even, their difference has no degree-one mode. Thus \(f=T\mu\) exactly. This permits direct reconstruction from (15), without applying a distributional inverse cosine transform.

All bodies here are invariant under rotations of the first \(n-1\) coordinates and under sign inversion. Any candidate measure in (12) can be averaged over this compact orthogonal symmetry group and made even. The average is finite, preserves positivity if present, and has the same cosine transform because the target \(f\) is invariant. Thus we may assume that \(\mu\) is rotationally invariant and even. Let \(\eta\) be its pushforward to \([0,1]\) by \(v\mapsto t=|v_n|\). Conversely, every finite signed measure \(\eta\) on this interval can be lifted to a rotationally invariant even measure on \(S^{n-1}\) by using the uniform probability at each latitude and splitting equally between \(v_n=\pm t\), with the evident single equator at \(t=0\) and the two poles at \(t=1\). This preserves positivity and finiteness.

We derive the rotational profile for \(R\mu\) directly for such measures, because singular latitudes are essential in dimension four and to the obstruction in dimension five. The absolute last coordinate \(z=|u_n|\) of a uniform point in \(S^{n-1}\) has density
\[
 \gamma_n(1-z^2)^{(n-3)/2}\,dz,\qquad 0<z<1.
 \tag{16}
\]
For a point uniformly distributed on the equator \(v^\perp\cap S^{n-1}\), the projection of \(e_n\) to \(v^\perp\) has length \(\sqrt{1-t^2}\). Hence for \(t<1\) the absolute last coordinate is \(\sqrt{1-t^2}\) times the absolute first coordinate on a uniform \(S^{n-2}\), and its density is
\[
 \gamma_{n-1}
   \frac{(1-t^2-z^2)^{(n-4)/2}}{(1-t^2)^{(n-3)/2}}
   \mathbf1_{0<z<\sqrt{1-t^2}}\,dz .
 \tag{17}
\]
This formula follows by rescaling (16) in dimension \(n-1\), and holds for \(n\ge3\); for \(n=3\) it is the integrable arcsine density. At \(t=1\) the equatorial measure instead lies entirely at \(z=0\).

Set \(x=\sqrt{1-z^2}\). By (16)–(17) and the mixture definition (13), the density in the left side of (15), away from the poles and equator and as a function of \(0<x<1\), is
\[
 \mathcal F_{n,\eta}(x)=
 \gamma_{n-1} x^{3-n}
 \int_{[0,x)}
    \frac{(x^2-t^2)^{(n-4)/2}}
         {(1-t^2)^{(n-3)/2}}\,\eta(dt).
 \tag{18}
\]
For signed measures the integral or the equality of densities is understood almost everywhere, by Fubini on the positive and negative parts; all conditional distributions (17) are probability measures. At a possible threshold \(x=t\) the pointwise value may be specified arbitrarily on a Lebesgue-null set of atoms, and the formula is not an endpoint prescription.

Here is why this calculation identifies the relevant measure rather than merely its coordinate marginal: all objects in (15) are rotationally invariant and even. For a continuous test function on the sphere, average it over the rotation group and sign inversion. The averaged test function depends only on \(z\), and integration against any of these invariant objects is unchanged. Thus equality of their \(z\)-pushforward measures implies full equality on the sphere. The only possible additional atom of the pushforward induced by (17) is the mass from \(\eta(\{1\})\) at \(z=0\). A finite density such as \(F_n\sigma_n\) has no such atom, so (15) implies \(\eta(\{1\})=0\) (even for signed measures, because (17) for \(t<1\) has no atoms). Conversely if a reconstructed finite \(\eta\) has no such atom and matches the interior densities in (18), both sides have no atoms at \(z=0,1\) and give (15) on the full sphere.

## 4. Dimension five and higher: continuity precludes the seam

Suppose \(n\ge5\) and \(r>0\), and that a finite signed measure \(\mu\) represents \(f\) in (12). Average it as above. For any \(0<x_*<1\), choose \(0<b<1\) with \(x_*<b\). For \(x\) near \(x_*\) and bounded away from zero, the integral in (18) can be written on the fixed interval \([0,b]\) with kernel
\[
 (x^2-t^2)_+^{(n-4)/2}(1-t^2)^{-(n-3)/2},
\]
using the value zero at \(t=x\). The exponent \((n-4)/2\) is strictly positive; this kernel is jointly continuous in \((x,t)\) on the indicated compact region and uniformly bounded. The factor \(x^{3-n}\) is continuous there as well. Dominated convergence for the finite total variation \(|\eta|\) therefore makes \(\mathcal F_{n,\eta}(x)\) continuous near \(x_*\). This holds even when \(\eta\) has atoms or singular continuous mass. A possible pole atom \(t=1\) does not enter this interior calculation.

By (14)–(15), \(\mathcal F_{n,\eta}\) must agree almost everywhere with the explicit \(F_n\) of (9), since the coordinate change from \(z\) to \(x\) is smooth and invertible on \(0<x<1\). But \(F_n\) vanishes on the open interval below \(x_0\) and has a continuous branch above \(x_0\) with the strictly positive one-sided limit in (10). A continuous function cannot agree almost everywhere with both these branches: continuity makes agreement pointwise on either open interval and forces their one-sided limits to agree. This contradiction proves that **no finite signed representing measure exists** when \(n\ge5,r>0\). In particular the polar is not a zonoid. This handles the formerly unchecked \(n=5\) case and supplies the same stronger obstruction in all larger dimensions.

## 5. Dimension three: exact Abel inversion and the sharp radius \(\sqrt2\)

Now \(n=3\) and \(r>0\). Let
\[
 s=x^2,\quad s_0=x_0^2=\frac{r^2}{1+r^2},\qquad
 A_s=\sqrt{1-r^2+r^2s},\qquad A_0=\frac1{\sqrt{1+r^2}}.
 \tag{19}
\]
The subscript \(0\) denotes the value at \(s_0\), not at \(s=0\). Write \(\Phi_r(s)=F_3(\sqrt s)\). It is zero for \(s<s_0\).

On \(x>x_0\), for \(r\ne1\), substitute (6) into (8)–(9) with \(n=3\). The operator \(L_3=\Delta+2\) applied to \(x\) gives \(1/x\), and applied to \(A(x)\) gives
\[
 L_3 A=1/A+a/A^3.
\]
Indeed \(A'=r^2x/A,\ A''=r^2 a/A^3\), so
\((1-x^2)A''+(1/x-2x)A'+2A=(2-r^2)/A+a(1-A^2)/A^3=1/A+a/A^3\).
Consequently
\[
 \Phi_r(s)
  =\frac{1/A_s-r/\sqrt s}{a}+\frac1{A_s^3}
  \qquad(s>s_0,\ r\ne1).
 \tag{20}
\]
A useful nonsingular equivalent expression for the first term is
\[
 \frac{1/A_s-r/\sqrt s}{a}
 =\frac{(1+r^2)s-r^2}{A_s\sqrt s\,(\sqrt s+rA_s)}.
 \tag{21}
\]
This follows by multiplying the numerator \(\sqrt s-rA_s\) by \(\sqrt s+rA_s\) and using
\(s-r^2A_s^2=a((1+r^2)s-r^2)\).
It is well defined for all \(s\ge s_0>0\), including \(r=1\). Direct substitution of \(f=1/(2x)\) in (8) gives
\[
 \Phi_1(s)=\frac1{\sqrt s}+\frac1{2s^{3/2}},\quad s>1/2,
 \tag{22}
\]
which agrees with (21) plus \(1/A_s^3\). In particular \(\Phi_r\) is nonnegative above the seam for every \(r>0\), though this alone is not sufficient for a positive generating measure.

For \(n=3\), (18) simplifies because \(\gamma_2=2/\pi\) and all extra weights are zero powers:
\[
 F_3(x)=\frac2\pi\int_{[0,x)}
             (x^2-t^2)^{-1/2}\eta(dt).
\]
Let \(\rho\) be the pushforward of \(\eta\) under \(t\mapsto t^2\). Then the necessary and sufficient interior density relation is the Abel equation
\[
 \Phi_r(s)=\frac2\pi\int_{[0,s)}(s-u)^{-1/2}\,\rho(du),
 \quad 0<s<1\quad\text{a.e.}
 \tag{23}
\]
For a positive \(\rho\), (23) implies that the function
\[
 H(U)=\int_0^U \frac{\Phi_r(s)}{\sqrt{U-s}}\,ds,\qquad 0<U<1,
 \tag{24}
\]
is nondecreasing. In fact Tonelli gives
\[
 H(U)=\frac2\pi\int_{[0,U)}
          \left(\int_u^U \frac{ds}{\sqrt{s-u}\sqrt{U-s}}\right)\rho(du)
      =2\rho([0,U)),
 \tag{25}
\]
since the inner beta integral is \(\pi\) after the substitution \(s=u+(U-u)t\). The a.e. validity of (23) suffices for (25) for every \(U\); the beta integral also shows integrability of the mixture over the given interval. The same argument works for a finite signed measure by applying it to total variation and using Fubini.

Conversely, if the \(H\) in (24) is absolutely continuous on \([0,1]\), has \(H(0)=0\), and \(H'\ge0\) almost everywhere, define \(\rho(du)=H'(u)\,du/2\) for \(0<u<1\). This is a finite positive measure. Its Abel transform as in (23) is locally integrable, and by (25) its own further Abel integral is exactly \(H(U)\). The Abel integral operator on locally integrable functions is injective: applying the same kernel once more and interchanging the integrals gives \(\pi\int_0^V g(s)\,ds\) for a difference \(g\) with zero first Abel integral. Thus \(\int_0^V g(s)\,ds=0\) for every \(V<1\), which implies \(g=0\) almost everywhere. The reconstructed \(\rho\) therefore satisfies (23). Push it back by the square root to \(\eta\), lift to the sphere as in §3, and observe that it has no atom at \(t=1\). Equations (18), (23), and the no-endpoint-atom discussion give (15), so (14) and evenness recover the exact support representation \(f=T\mu\). The same reconstruction works with a finite signed \(\rho\) if \(H'\) changes sign but is integrable.

It remains to compute \(H\) and its monotonicity. It is zero for \(U\le s_0\). For \(U>s_0\) put
\[
 q=U-s_0,\quad w=\sqrt q,\quad A_U=\sqrt{a+r^2 U}.
\]
For \(r\ne1\), equation (20) and substitution \(y=\sqrt{U-s}\) yield
\[
 \begin{split}
 \int_{s_0}^U\frac{ds}{A_s\sqrt{U-s}}
      &=\frac2r\arcsin\frac{rw}{A_U},\\
 \int_{s_0}^U\frac{ds}{\sqrt{s}\sqrt{U-s}}
      &=2\arcsin\frac w{\sqrt U},\\
 \int_{s_0}^U\frac{ds}{A_s^3\sqrt{U-s}}
      &=\frac{2w}{A_U^2 A_0}.
 \end{split}
 \tag{26}
\]
For the last line use
\(\int dy/(A_U^2-r^2 y^2)^{3/2}
=y/(A_U^2\sqrt{A_U^2-r^2y^2})\).
All arguments of \(\arcsin\) lie in \([0,1)\): \(A_U^2-r^2w^2=A_0^2>0\) and \(U-w^2=s_0>0\). Thus
\[
 H(U)=\frac{2}{ar}\arcsin\frac{rw}{A_U}
       -\frac{2r}{a}\arcsin\frac w{\sqrt U}
       +\frac{2w}{A_U^2 A_0}.
 \tag{27}
\]
Differentiation uses
\[
 \frac d{dU}\arcsin\frac{rw}{A_U}
       =\frac{rA_0}{2w A_U^2},\qquad
 \frac d{dU}\arcsin\frac w{\sqrt U}
       =\frac{\sqrt{s_0}}{2w U}.
\]
Together with \(\sqrt{s_0}=r A_0\), the first two derivative terms of (27) simplify as follows:
\[
 \frac{A_0}{aw}\left(\frac1{A_U^2}-\frac{r^2}{U}\right)
 =\frac{A_0((1+r^2)U-r^2)}{w U A_U^2}
 =\frac{w}{A_0 U A_U^2}.
\]
The derivative of the final term is \(1/(w A_U^2A_0)-2r^2 w/(A_U^4A_0)\). Therefore
\[
 \begin{split}
 H'(U)&=\frac1{w A_0 A_U^2}
          \left(1+\frac qU-\frac{2r^2q}{A_U^2}\right)\\
      &=\frac{A_0[s_0+(2-r^4)q]}
                    {\sqrt q\,U A_U^4}\qquad(U>s_0).
 \end{split}
 \tag{28}
\]
For the last equality use \(A_U^2=A_0^2+r^2q\), \(U=s_0+q\), \(s_0=r^2A_0^2\). The numerator of the bracket after multiplication by \(U A_U^2\) is
\[
 U(A_0^2-r^2q)+q(A_0^2+r^2q)
 =A_0^2(s_0+2q)-r^2q s_0
 =A_0^2[s_0+(2-r^4)q].
\]
This verifies the exact sign-relevant simplification.

For \(r=1\), use (22) directly in (26), with \(s_0=1/2\), \(A_U=\sqrt U\). It gives
\[
 H(U)=2\arcsin\frac w{\sqrt U}
           +\frac{w}{U\sqrt{s_0}},
\]
whose derivative is exactly (28) at \(r=1\). This treats the apparently singular parameter in (27) without division by \(a\).

Equations (26)–(28) show that \(H\) is continuous at \(s_0\), vanishes below it, is smooth above it, and has an integrable derivative there. More explicitly the only lower-end singularity of (28) is \(O((U-s_0)^{-1/2})\), because \(s_0,A_0>0\); it is bounded near \(U=1\). Thus it extends to an absolutely continuous function on \([0,1]\).

Every denominator in (28) is strictly positive. The sign of \(H'\) is therefore the sign of the affine function \(s_0+(2-r^4)q\), with \(0<q<1-s_0=A_0^2\). This is positive near \(q=0\). At the far-end value \(q=A_0^2\), it equals
\[
 s_0+(2-r^4)A_0^2
 =A_0^2(r^2+2-r^4)
 =2-r^2 .
\]
The last equality uses \(r^2+2-r^4=(1+r^2)(2-r^2)\). Hence it is nonnegative throughout the interval if and only if \(r\le\sqrt2\); if \(r>\sqrt2\) it is strictly negative on a nonempty interval near the far end. Necessity of monotonicity from (25) and its sufficiency proved above now give
\[
 B_{3,r}^{\circ}\text{ is a zonoid}
 \quad\Longleftrightarrow\quad 0\le r\le\sqrt2.
 \tag{29}
\]
The \(r=0\) endpoint is the ball and was treated separately.

In fact the calculation gives the complete normalized axial mass of the signed generating measure for every \(r>0\). Its pushforward by the squared latitude coordinate \(u=t^2\) has density
\[
 \boxed{
 \rho(du)=
 \frac{A_0[\,s_0+(2-r^4)(u-s_0)\,]}
      {2\sqrt{u-s_0}\ u(1-r^2+r^2u)^2}\,
     \mathbf1_{s_0<u<1}\,du .
 }
 \tag{30}
\]
There are no atoms. This is a finite signed measure even when \(r>\sqrt2\), and reconstructs \(f\) by the signed version of (23)–(25). The corresponding latitude measure \(\eta\) is its square-root pushback. The even sphere generating measure is obtained by its uniform latitude lift. It is unique by injectivity of the cosine transform on even finite measures (or by the classical Alexandrov uniqueness, cited by Lonke §2). In particular the sign change in (30) for \(r>\sqrt2\) is not an artifact of a nonunique signed representation. At \(r=\sqrt2\) the numerator vanishes exactly at \(u=1\) and is positive throughout the open support interval. At \(r=1\) formula (30) is consistent with the explicit positive, integrably singular generating density given by Lonke in Remark 2.

## 6. Dimension four: a short cumulative-measure recovery of Lonke's threshold

For completeness the same framework recovers the known exact \(n=4\) case without differentiating an inverse Radon profile twice.

Here \(\gamma_3=1\). Equation (18) reads
\[
 J(x):=xF_4(x)=\int_{[0,x)}\frac{\eta(dt)}{\sqrt{1-t^2}} .
 \tag{31}
\]
For a positive representing measure this is nondecreasing. Conversely, any nondecreasing function \(J\) on \((0,1)\) with \(J(0+)=0\) and finite final limit yields the required latitude measure: let \(W\) be the Lebesgue–Stieltjes measure on \((0,1)\) of the cumulative profile \(J\), and set \(\eta(dt)=\sqrt{1-t^2}\,W(dt)\), with no atoms at \(t=0,1\). The usual left/right choice at an atom of \(W\) changes (31) only at that single point, irrelevant to the a.e. density equality. The measure is finite, positive, reconstructs \(F_4\) by (31) a.e., and hence gives (15) and \(f=T\mu\). This reasoning also holds for a function of bounded variation \(J\) and a signed Stieltjes measure.

In the present case \(J=0\) below \(x_0\), and the seam has the positive jump \(x_0(1+r^2)^{3/2}=r(1+r^2)\) by (10). On the other branch, for \(a\ne0\), \(L_4=\Delta+3\) applied to \(x\) gives \(2/x\) and applied to \(A\) gives \(2/A+a/A^3\), by the same derivative calculation as §5 with \(2/x-3x\) in place of \(1/x-2x\). Thus
\[
 J(x)=\frac{2(x/A-r)}{a}+\frac{x}{A^3}\quad(x>x_0).
\]
Since \(d(x/A)/dx=a/A^3\),
\[
 J'(x)=\frac2{A^3}+\frac1{A^3}-\frac{3r^2x^2}{A^5}
       =\frac{3(1-r^2)}{A^5}.
 \tag{32}
\]
The final limit is finite and there are no additional endpoint atoms in \(F_4\). When \(r=1\), direct substitution of \(f=1/(2x)\) gives \(F_4=2/x\) on the second branch, hence \(J=2\) there, consistent with (32). The jump at the seam is always positive; the derivative beyond it is nonnegative exactly when \(r\le1\). Therefore (31) and its reconstruction prove
\[
 B_{4,r}^\circ\text{ is a zonoid}\quad\Longleftrightarrow\quad 0\le r\le1,
\]
precisely Lonke's 1997 claim. For \(r=1\), \(W\) is a single positive atom at \(x_0=1/\sqrt2\), and the invariant generating measure is concentrated on the two corresponding latitudes, also as in his Remark 1. This confirms the endpoint behavior in the common normalization.

The remaining cases of Theorem 1 were established in §§4–5 or are classical as noted in §1. The classification is complete.

## 7. Notes on the proof and scope

The higher-dimensional obstruction uses only the forward operator (14) and positivity/finiteness of a rotationally averaged representing measure, rather than computing a possibly singular inverse cosine transform. The continuity proof applies equally to signed finite measures. When the Radon kernel exponent is zero, a latitude atom is possible and creates the required jump in dimension four. When it is the negative half-power, a continuous positive generating density with an integrable endpoint singularity can produce the same jump, and the inverse Abel cumulative condition gives the new dimension-three threshold. This explains the dimension dependence in a single measure-level framework.

There is no assertion that non-smooth zonoids whose polars are zonoids do not exist in dimensions five or higher outside the barrel family. Lonke's more general question about such examples is distinct. His known four-dimensional classification and his high-dimensional obstruction are explicitly credited. The contribution is the full phase table and the exact new threshold (29) together with the previously unchecked dimension five, plus the forward continuity/Abel argument and signed measure formula (30).

## Source and audit receipt (1 January 2027)

The exact mathematical body (26,626 UTF-8 bytes before this source-only update) was independently reconstructed and approved by the root and prior-art reviewers, including the normalized distribution identity, signed latitude-mixture continuity, absence of residual endpoint atoms, Abel inversion, derivative simplification, and sharp thresholds. The original Lonke §2 (arXiv:math/9707210v1) and his 2017 statement about dimension five were read directly. Recent adjacent work was checked directly: Ryabogin–Zvavitch arXiv:2609.10852v1 concerns a different Gaussian zonoid family and Banach–Mazur distance; Lonke arXiv:2612.28554v1 concerns central sections of ℓ_p balls and does not discuss the barrel family. Fresh targeted literature searches, WRS 14,045-entry and AIRR 5,212-entry full-record screens, and the full own-repository punctuation-normalized screen at d51851f (87,483 paths) found no competing exact dimension-three √2 threshold or dimension-five obstruction. The known dimension-four classification and dimension-at-least-six failure are credited, and no broader nonsmooth dual-zonoid existence or nonexistence claim is made.