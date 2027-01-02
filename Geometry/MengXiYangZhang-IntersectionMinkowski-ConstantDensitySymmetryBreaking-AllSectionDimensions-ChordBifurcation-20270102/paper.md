# Constant-density nonuniqueness of intersection and cone intersection measures in every section dimension

## Abstract

The uniqueness questions for intersection and cone intersection measures ask whether the prescribed measure determines a convex body up to the appropriate equivalence. Previous work has established failure of ordinary uniqueness for sufficiently large indices, with arbitrary prescribed data. We prove a stronger symmetry-breaking statement: for every dimension n≥2, every section dimension 1≤k<n, and every q above an explicit quadratic threshold, the positive constant density of the Euclidean ball is also the intersection measure of a nonball origin-symmetric convex body. The analogous constant cone intersection measure is nonunique above a smaller explicit threshold. The proof computes the exact second variation of mean-normalized ellipsoids by affine Grassmannian covariance and then uses compact variational maximization. For chord measures (k=1) we additionally establish a local branch of nonball uniformly convex solutions with exactly the ball's constant data at a calculated spherical degree-two eigenvalue crossing. The local branch is a distinct result, not merely the prior general nonuniqueness consequence of a failed Brunn–Minkowski inequality.

## 1. Source and precise statements

Xinfa Meng, Dongmeng Xi, Deane Yang and Gaoyong Zhang, *Intersection Measures and Their Minkowski Problems*, arXiv:2612.03201v1 (2026), https://arxiv.org/html/2612.03201v1, define, for convex K in real n-space,
\[
W_{k,q}(K)=\int_{G(n,k)}\int_{E^\perp}
|K\cap(z+E)|_k^q\,dz\,d\nu(E)
\tag{1}
\]
for q>0, where ν is rotation-invariant probability on the linear Grassmannian. Its degree of homogeneity is \(d=n+k(q-1)\). Their Theorem 5.1 gives the two-sided Wulff derivative for every continuous function f, and Corollary 4.8 gives the Euler identity:
\[
\left.\frac d{dt}\right|_0 W_{k,q}([h_K+tf])=\int f\,dF_{k,q}(K),\qquad
\int h_K\,dF_{k,q}(K)=d W_{k,q}(K).
\tag{2}
\]
The measures F are rotation covariant, as follows from the rotational invariance of (1) and uniqueness in (2). Their cone intersection measure is \(G_{k,q}(K)=h_K F_{k,q}(K)/d\). Questions §7.2 and §7.4 explicitly concern uniqueness of ordinary and cone intersection measures. The ordinary chord case k=1 is also asked for remaining indices in Haizhong Li, Yao Wan and Yijia Zhang, *Brunn-Minkowski inequalities for chord integrals*, arXiv:2611.34385v2, §10 Problem 10.4. That paper's high-index Brunn–Minkowski counterexamples do not by themselves exhibit a nonball with constant prescribed data. A separate previous repository theorem, Meng–Xi–Yang–Zhang intersection Minkowski concavity/uniqueness equivalence and all-section nonuniqueness, already established arbitrary-data nonuniqueness for large indices. This antecedent is credited and not repeated as a novelty claim here.

Let B denote the unit ball, σ spherical probability, and set
\[
C=\frac{k(n-k)}{n-1},\quad s=q-1,\quad d=n+ks.
\]
For p=0 or p=1 define \(s_p(n,k)\) as the unique positive root of
\[
C s(s-n)-(n+p)(n+ks)=0.
\tag{3}
\]
Equivalently,
\[
s_p(n,k)=\frac{Cn+k(n+p)+
\sqrt{(Cn+k(n+p))^2+4Cn(n+p)}}{2C}.
\tag{4}
\]
It satisfies \(s_p>n\), and \(s_0<s_1\).

**Theorem A.** Let n≥2 and 1≤k<n. If \(q>1+s_1(n,k)\), there is a full-dimensional origin-symmetric convex body K, not a ball, with
\[
F_{k,q}(K,\cdot)=F_{k,q}(B,\cdot).
\]
If \(q>1+s_0(n,k)\), there is a full-dimensional origin-symmetric nonball L with
\[
G_{k,q}(L,\cdot)=G_{k,q}(B,\cdot).
\]
In both cases the common measure is a strictly positive constant times σ. The thresholds are exact for the local degree-two mean-normalized ellipsoid comparison used in the proof; we do not assert global sharpness of the threshold for constant-data nonuniqueness.

**Theorem B.** For k=1 put
\[
q_* = 1+\frac{2n+1+\sqrt{8n^2+8n+1}}2.
\tag{5}
\]
For any fixed Hölder exponent 0<α<1, there is a local C¹ curve \(t\mapsto(q(t),h(t))\) in \(\mathbb R\times C^{2,\alpha}(S^{n-1})\), defined near zero, such that q(0)=q*, h(0)=1, \(h(t)=1+tY+o(t)\) in \(C^{2,\alpha}\) for a nonzero even zonal degree-two harmonic Y, and the convex body with support h(t) satisfies
\[
F_{1,q(t)}(K_t,\cdot)=F_{1,q(t)}(B,\cdot).
\]
For t≠0 sufficiently small, K_t is origin-symmetric, uniformly convex with positive curvature and not a ball. This gives a local symmetry-breaking branch through the spherical solution at an explicit crossing, rather than merely a global existence argument. No sign of q(t)−q* is asserted.

## 2. Exact affine transform and ellipsoid expansion

For an invertible linear map A, write \(J_E(A)=|\det(A:E\longrightarrow AE)|\), using Euclidean measures on the two k-planes. We first establish
\[
\frac{W_{k,q}(AB)}{W_{k,q}(B)}
=|\det A|^{k+1}\int_{G(n,k)}J_E(A)^{q-n-1}\,d\nu(E).
\tag{6}
\]
Here are the two required Jacobians. At E identify the tangent space of the Grassmannian with \(\operatorname{Hom}(E,E^\perp)\) by small graph maps. Under A the derivative of E→AE is
\[
Z\mapsto B_E Z (A|_E)^{-1},\qquad
B_E=P_{(AE)^\perp}A|_{E^\perp}:E^\perp\to (AE)^\perp.
\]
Indeed the first-order normal component of A(e+Ze) is \(B_E Ze\), and the tangential component of the base linear parametrization is \(Ae\). The determinant of this operator on the \(k(n-k)\)-dimensional tangent space is
\[
|\det B_E|^k J_E(A)^{-(n-k)}
=|\det A|^k J_E(A)^{-n}.
\]
The last equality follows because A is block upper triangular in orthonormal decompositions \(E\oplus E^\perp\) and \(AE\oplus (AE)^\perp\), with diagonal factors \(A|_E\), \(B_E\). These tangent inner products are the standard invariant Grassmann metric, so the same determinant is the Haar volume Jacobian. The offset map z→\(P_{(AE)^\perp}Az\) has Jacobian \(|\det B_E|=|\det A|/J_E(A)\). A section volume is multiplied by \(J_E(A)\). Substitution into (1), using the fact that the integral over section offsets for the ball is independent of E, proves (6).

Take \(A_t=e^{tD}\) for nonzero symmetric traceless D. Then \(\det A_t=1\). For the random orthogonal projection P onto the k-plane E,
\[
\log J_E(A_t)
=t\,\operatorname{tr}(PD)+
t^2\operatorname{tr}(PD^2-PDPD)+O(t^3).
\tag{7}
\]
This is the expansion of \(\tfrac12\log\det(P e^{2tD}|_E)\), uniform in E by compactness. We need two elementary projection moments:
\[
\begin{split}
\mathbb E[\operatorname{tr}(PD)]&=0,\\
\mathbb E[(\operatorname{tr}(PD))^2]
&=\frac{2k(n-k)}{n(n-1)(n+2)}\operatorname{tr}D^2,\\
\mathbb E\operatorname{tr}(PD^2-PDPD)
&=\frac{k(n-k)}{(n-1)(n+2)}\operatorname{tr}D^2.
\end{split}
\tag{8}
\]
For verification, diagonalize D. Rotation invariance gives \(\mathbb EP_{ii}=k/n\), \(\mathbb EP_{ii}^2=k(k+2)/[n(n+2)]\) (the second moment of the sum of the first k squared coordinates of a uniform spherical direction). From P²=P the common off-diagonal square is \(\mathbb EP_{ij}^2=k(n-k)/[n(n-1)(n+2)]\) for i≠j. Since \(\operatorname{tr}P=k\), the common mixed diagonal moment satisfies \(n\mathbb EP_{ii}^2+n(n-1)\mathbb EP_{ii}P_{jj}=k^2\). Expanding the trace expressions with \(\sum_iD_{ii}=0\) gives (8) directly: the covariance coefficient of \(\sum_iD_{ii}P_{ii}\) is \(\mathbb EP_{ii}^2-\mathbb EP_{ii}P_{jj}\), and the coefficient of \(\operatorname{tr}(PDPD)\) is \(\mathbb EP_{ii}^2-\mathbb EP_{ij}^2\).

Let \(a=q-n-1=s-n\). Exponentiating (7) with coefficient a and using (6)–(8), we find
\[
\frac{W_{k,q}(A_t B)}{W_{k,q}(B)}
=1+\frac{C a s}{n(n+2)}\operatorname{tr}D^2\,t^2+O(t^3).
\tag{9}
\]
The factor s=a+n comes from the sum of the linear a and quadratic a² terms.

The support of A_tB equals \(|e^{tD}u|\). Put \(f(u)=u\cdot Du\) and \(g(u)=u\cdot D^2u\). Uniformly on the sphere,
\[
h_{A_tB}=1+tf+t^2(g-f^2/2)+O(t^3),\qquad
\log h_{A_tB}=tf+t^2(g-f^2)+O(t^3).
\tag{10}
\]
The spherical second and fourth moments give \(\int f\,d\sigma=0\), \(\int g\,d\sigma=\operatorname{tr}D^2/n\), and \(\int f^2\,d\sigma=2\operatorname{tr}D^2/[n(n+2)]\).

Define \(m_1(K)=\int h_K\,d\sigma\) and \(m_0(K)=\exp(\int \log h_K\,d\sigma)\). The latter is used for nonzero centrally symmetric compact convex sets; its integrability will be verified below. It follows from (10) that, for p=0,1,
\[
m_p(A_tB)=1+\frac{n+p}{n(n+2)}\operatorname{tr}D^2\,t^2+O(t^3).
\tag{11}
\]
Consequently the normalized ellipsoid \(E_t=A_tB/m_p(A_tB)\) obeys
\[
\frac{W_{k,q}(E_t)}{W_{k,q}(B)}
=1+\frac{C s(s-n)-(n+p)d}{n(n+2)}\operatorname{tr}D^2\,t^2+O(t^3).
\tag{12}
\]
This proves that B is not a local maximum at fixed \(m_p=1\) whenever \(s>s_p(n,k)\). Both branches of (3) have opposite signs because its constant term is negative; evaluating at s=n gives a negative number. Increasing p makes the polynomial strictly smaller for s≥0, proving \(s_0<s_1\). The explicit root (4) follows. No second differentiability theorem for nonsmooth W has been used: (12) is a direct smooth ellipsoid computation.

## 3. Existence of a nonball constant-data maximizer

Fix p=0 or1 and q above its threshold; in particular q>1. Consider the collection of nonzero origin-symmetric compact convex sets K with \(m_p(K)=1\). If R=\max_{x∈K}|x| and \(Rv∈K\) for a unit v, symmetry gives
\[
R|u\cdot v|\le h_K(u)\le R.
\tag{13}
\]
For p=1 the mean immediately bounds R above and below by positive dimension-dependent constants. For p=0 the same is true because \(\int\log|u\cdot v|\,d\sigma(u)\) is a finite constant independent of v (the logarithmic singularity at an equator is integrable). In particular \(R\ge1\) and \(R\le \exp(-\int\log|u_1|\,d\sigma)\). The possible zero set of h_K is contained in an equator, so the geometric mean is well-defined via this integrable logarithm. Blaschke selection and continuity of mean support show compactness for p=1. For p=0, a Hausdorff convergent subsequence of these bounded sets cannot converge to {0} since R≥1. The supports converge uniformly, and their logarithms converge almost everywhere off the zero set of the limiting support. Their positive parts are uniformly bounded; by (13) their negative parts are dominated separately by \(|\log|u\cdot v||\) with a varying v. These equatorial logarithms form a uniformly integrable family because their distribution is the same for every v, so the tail integrals vanish uniformly. Vitali convergence implies continuity of the geometric mean and compactness of its normalized class.

The functional W extends continuously to this class, with value zero on lower-dimensional sets. To see this, all section volumes have a common upper bound M depending only on the radius bound. The function x↦x^q on [0,M] is Lipschitz with constant qM^{q−1}. For any two convex sets in this fixed ball and any E,
\[
\int_{E^\perp}\left||K\cap(z+E)|_k-|L\cap(z+E)|_k\right|dz
\le |K\triangle L|_n
\]
by fiber integration. Thus \(|W(K)-W(L)|\le qM^{q-1}|K\triangle L|_n\), which tends to zero under Hausdorff convergence of compact convex sets, including collapse to lower dimension. Moreover \(W(K)\le M^{q-1}|K|_n\), proving the lower-dimensional value. There is therefore a maximizer K in the normalized symmetric class, with positive value at least that of B. By (12) its value is strictly greater than B's value. It is full-dimensional and not a ball, because B is the unique origin-symmetric ball with \(m_p=1\).

The stationarity argument now uses the source's own Wulff variation method (2), with the actual normalization tracked explicitly. In the ordinary case p=1 let f be an arbitrary even continuous function of zero σ mean. Put \(K_t=[h_K+tf]\) for small positive and negative t. The generating function stays positive. The Wulff support inequality yields \(m_1(K_t)\le \int(h_K+tf)d\sigma=1\). Rescaling K_t up to mean one, and using W homogeneity with positive degree d, shows \(W(K_t)\le W(K)\) for both signs of t. Thus (2) gives \(\int f\,dF_{k,q}(K)=0\). The measure F is even by origin symmetry. By subtracting the σ mean of every even continuous test, and splitting an arbitrary test into its even and odd parts, the measure is \(b\sigma\) for some b. Identity (2) with \(\int h_K=1\) gives \(b=dW(K)>0\). Likewise \(F_{k,q}(B)=dW(B)\sigma\). The scaling exponent of F is d−1: it follows by applying (2) to \(W(rK+t f)=r^dW([h_K+(t/r)f])\). Dilation by \((W(B)/W(K))^{1/(d-1)}\) brings the two measures into exact equality, preserving nonball shape.

In the cone case p=0 take any even continuous f of zero σ mean, and \(K_t=[h_K(1+tf)]\) for t small of either sign. The generating function is positive and \(h_{K_t}\le h_K(1+tf)\), hence
\[
\int\log h_{K_t}\,d\sigma\le
\int\log h_K+\log(1+tf)\,d\sigma
\le t\int f\,d\sigma=0.
\]
Consequently \(m_0(K_t)\le1\), and rescaling up again shows \(W(K_t)\le W(K)\). The exact additive perturbation is \(h_K+t(h_Kf)\), so the arbitrary continuous Wulff derivative (2) gives \(\int h_Kf\,dF_{k,q}(K)=0\). Thus \(h_K F_{k,q}(K)=b\sigma\) by symmetry and arbitrary centered tests. Euler identity (2) gives \(b=dW(K)\), hence \(G_{k,q}(K)=W(K)\sigma\). The cone measure scales by degree d, so dilation by \((W(B)/W(K))^{1/d}\) matches exactly \(G_{k,q}(B)=W(B)\sigma\). This proves Theorem A.

In the preceding derivative scaling, the ordinary measure degree d−1 differs from the cone measure degree d. The proof uses the stated source Theorem 5.1 and Euler identity; it does not rely on the apparent sign and scaling typographical inconsistencies in the displayed derivative at the end of source Lemma 6.2. No regularity of these variational maximizers is asserted here.

## 4. Chord measures: an explicit local spherical branch

We now prove Theorem B independently of the maximizer argument. Write \(k=1\), \(q>n+1\), and \(\beta=q-n-1>0\), so \(s=q-1=n+\beta\). The chord-energy identity (Li–Wan–Zhang, arXiv:2611.34385v2, Eq. (1.4), or classical chord integral formula) is
\[
W_{1,q}(K)=c_{n,q}\int_K\int_K |x-y|^\beta\,dx\,dy,\qquad
c_{n,q}=q(q-1)/(n\omega_n)>0.
\tag{14}
\]
For smooth uniformly convex support h, put \(x_h(u)=h(u)u+\nabla_S h(u)\), \(Q_h=\nabla_S^2h+hI\), and
\(U_{\beta,K}(x)=\int_K|x-y|^\beta\,dy\). The first variation of (14), via the normal speed f and the boundary area factor, gives
\[
dF_{1,q}(K)=2c_{n,q} U_{\beta,K}(x_h(u))\det Q_h(u)\,dS(u).
\tag{15}
\]
The factor can also be read from (2)–(14); the elementary shape derivative of (14) is valid here since the kernel and its first derivatives are continuous for the parameters used below. Here dS denotes spherical surface measure rather than σ. Let \(U_0(\beta)=U_{\beta,B}(u)\), independent of unit u.

Define the normalized density equation on a neighborhood of h=1,
\[
\mathcal F(\beta,h)=U_{\beta,K_h}(x_h(\cdot))\det Q_h/U_0(\beta)-1.
\tag{16}
\]
Zero is exactly equality with the ball's chord density at the same q. The equation has trivial branch \(\mathcal F(\beta,1)=0\) for all β in consideration.

### 4.1. Function spaces and differentiability

Fix 0<α<1. Use the real Banach spaces \(X=C^{2,\alpha}\) and \(Z=C^{0,\alpha}\) of sphere functions invariant under all orthogonal transformations fixing a designated axis e and also invariant under the antipodal map. Every h sufficiently close to1 in X is the positive support of an origin-symmetric uniformly convex body; its Q_h is positive definite. Restrict (16) to these invariant spaces, preserved by the equation.

For β in an interval compactly contained in (3,∞), the map \(\mathcal F:\mathbb R\times X\to Z\) is C². An explicit formula avoiding domain variation is the divergence theorem:
\[
U_{\beta,K_h}(x_h(u))
=\frac1{n+\beta}\int_S
|x_h(v)-x_h(u)|^\beta
\bigl(h(v)-x_h(u)\cdot v\bigr)\det Q_h(v)\,dS(v).
\tag{17}
\]
Indeed the divergence in y of \((y-x)|y-x|^\beta\) is \((n+\beta)|y-x|^\beta\). The support parametrization supplies the outer normal v and area determinant in (17). Formula (17) holds for \(C^{2,\alpha}\) positive curvature supports, for instance by the \(C^1\) boundary divergence theorem and the inverse Gauss map.

For details of regularity in (17), the map \(h\mapsto x_h\) is bounded linear from X to \(C^{1,\alpha}\), and \(h\mapsto\det Q_h\) is polynomial from X to \(C^{0,\alpha}\). On bounded z-sets, \((\beta,z)\mapsto|z|^\beta\) and its mixed derivatives through total order three are continuous when β stays in a compact subset of (3,∞): at z=0 they extend by zero for derivatives in z of positive order, with radial bounds of the form \(|z|^{\beta-r}(1+|\log|z||^j)\) for r≤3 and j≤3; the undifferentiated function and β derivatives also extend by zero. Thus substitution of \(C^{1,\alpha}\) functions into this finite-dimensional function is twice continuously differentiable with values in \(C^{0,\alpha}\). More explicitly, derivatives of the composite are obtained by the finite-dimensional chain rule and multiplication. Their continuity in \(C^1\) for the substituted coefficient functions follows from uniform convergence of inputs and their first derivatives, and continuity of the corresponding scalar derivatives through order three. The embedding \(C^1\hookrightarrow C^{0,\alpha}\), the product estimate in \(C^{0,\alpha}\), and the integral Taylor formula then give twice Fréchet differentiability into \(C^{0,\alpha}\). Products with the bounded \(C^{0,\alpha}\) determinant factor and integration in v preserve this regularity. The positive scalar U_0 is C² in β by dominated differentiation. This proves the asserted C² mapping property without invoking a smoothness assertion at the diagonal beyond β>3.

### 4.2. Linearization and exact degree-two crossing

At the sphere, linearizing the potential in a smooth direction f gives
\[
D_h U[f](u)
=\int_S |u-v|^\beta f(v)\,dS(v)
+\nabla U_{\beta,B}(u)\cdot(f(u)u+\nabla_S f(u)).
\tag{18}
\]
The first term is the standard domain first derivative with normal speed f, or follows from direct differentiation of the radial parameterization at the ball; the second is differentiation at the moving argument. Rotational symmetry makes the gradient radial, so its tangential term vanishes. For every f in X directly, the perturbed inverse Gauss map is u+t(fu+∇f). Its radial direction map is C¹-close to the identity and hence a diffeomorphism for small t, by invertible derivative, degree one, and compactness. The radial radius at a fixed direction θ is 1+t f(θ)+O(t²) uniformly, since the inverse angular map differs from θ by O(t) and f is Lipschitz. Integrating along rays and taking the difference quotient therefore proves the domain term in (18) for every f in X, with no smooth approximation in the full Hölder norm required. Define \(T_\beta f(u)=\int_S |u-v|^\beta f(v)dS(v)\), and let κ_l be its scalar multiplier on degree-l spherical harmonics. Existence of the scalar multiplier follows from the spherical Funk–Hecke formula; alternatively rotational covariance and irreducibility of spherical harmonic spaces give the same conclusion. Let \(U_r\) denote the radial derivative of \(U_{\beta,B}\) at unit radius. Translation invariance of the potential at the translated boundary gives \(U_r=-\kappa_1\), using \(f(u)=a\cdot u\) in (18). Dilation of the ball and argument gives \(U_r+\kappa_0=(n+\beta)U_0\). Thus
\[
U_0=\frac{\kappa_0-\kappa_1}{n+\beta}.
\tag{19}
\]
Since the first derivative of det Q at the unit sphere is \(\Delta_S f+(n-1)f\), the real self-adjoint linearization \(L_\beta=D_h\mathcal F(\beta,1)\) has eigenvalues
\[
\Lambda_l(\beta)=n-1-l(l+n-2)+\frac{\kappa_l-\kappa_1}{U_0}.
\tag{20}
\]
In particular \(\Lambda_0=n-1+n+\beta>0\), \(\Lambda_1=0\).

We calculate the first two κ ratios exactly. Fix u=e1 and let t=u⋅v. Under surface probability, t has density proportional to \((1-t^2)^{(n-3)/2}\) on (−1,1), including n=2. Weighting it by \(|u-v|^\beta=(2-2t)^{\beta/2}\), the variable x=(1−t)/2 has Beta law \(((n-1+\beta)/2,(n-1)/2)\). Evaluating the degree-one zonal harmonic t and the normalized degree-two harmonic \((nt^2-1)/(n-1)\) using the first two Beta moments gives
\[
\frac{\kappa_1}{\kappa_0}=-\frac{\beta}{\beta+2n-2},
\qquad
\frac{\kappa_2}{\kappa_0}=
\frac{\beta(\beta-2)}{(\beta+2n-2)(\beta+2n)}.
\tag{21}
\]
Substitution into (19)–(20) yields
\[
\Lambda_2(\beta)=-(n+1)+\frac{\beta(n+\beta)}{\beta+2n}.
\tag{22}
\]
Its derivative is strictly positive for β>0; directly the derivative of the rational term has numerator \(\beta^2+4n\beta+2n^2\) over \((\beta+2n)^2\). Its unique positive zero corresponds to s=n+β solving \(s(s-n)=(n+1)(s+n)\) and hence is precisely (5). At n=2, β*=4; for n≥2 one has β*≥4, since at β=4 the expression in (22) is nonpositive (equality only at n=2).

To bound all higher degrees at this crossing, nonnegativity and symmetry of the kernel imply its L² operator norm is at most κ0, by the weighted Cauchy–Schwarz/Schur bound, so \(\kappa_l\le\kappa_0\). Equations (19)–(20) then give
\[
\Lambda_l(\beta)\le n-1+n+\beta-l(l+n-2)=n+s-1-l(l+n-2).
\tag{23}
\]
For the positive root s* in (5) one has \(s_*\le3n\): evaluating \(s^2-(2n+1)s-n(n+1)\) at 3n gives \(2n(n-2)\ge0\). Hence every l≥4 has \(\Lambda_l(\beta_*)\le4n-1-4(n+2)<0\). In the even zonal spaces only l=0,2,4,… occur, and each zonal harmonic space is one-dimensional. This last statement also holds at n=2, where the stabilizer of the axis includes reflection and selects the cosine harmonics. The kernel of the restricted linearization is therefore exactly the span of the degree-two zonal harmonic Y. There are no additional even zonal zero modes.

### 4.3. Lyapunov–Schmidt construction

Write \(X=\mathbb RY\oplus X_0\) and \(Z=\mathbb RY\oplus Z_0\) using spherical L² orthogonality, and let Q denote the bounded projection onto Z_0. The linear operator \(L_{\beta_*}\) is a compact perturbation from X to Z of the sphere Laplacian plus a constant: the zero-order and integral terms factor through the compact embedding \(C^{2,\alpha}\hookrightarrow C^{0,\alpha}\), and the integral term is bounded on the latter because the kernel has bounded first derivatives and the sphere is compact. The Laplacian on the invariant even spaces is Fredholm of index zero by the usual spherical Schauder solvability (or by restriction of the solution on the full sphere followed by averaging the symmetry group). Thus L has index zero. Its kernel is the one-dimensional space just identified by its L² harmonic expansion, and self-adjointness implies its range is contained in Z_0. The index gives equality of the range with Z_0. Its restriction \(X_0\to Z_0\) is therefore a bounded bijection with bounded inverse.

Apply the Banach implicit function theorem to
\[
Q\mathcal F(\beta,1+tY+w)=0,\qquad w\in X_0.
\]
Near (β*,0,0) this uniquely gives a C² function w=w(t,β) with \(w(0,\beta)=0\), since \(\mathcal F(\beta,1)=0\). Moreover \(\partial_t w(0,\beta)=0\) for nearby β: differentiation at t=0 gives the projected linear equation, and \(QL_\beta Y=0\) because Y is a harmonic eigenfunction at every β. The complement linearization remains invertible by continuity. Set
\[
g(t,\beta)=\langle \mathcal F(\beta,1+tY+w(t,\beta)),Y\rangle_{L^2}/\|Y\|_2^2.
\]
It is C² with g(0,β)=0. Consequently \(\widetilde g(t,\beta)=\int_0^1\partial_t g(rt,\beta)dr\) is C¹, and \(g=t\widetilde g\). At t=0 its value is \(\Lambda_2(\beta)\). Formula (22) yields \(\partial_\beta\widetilde g(0,\beta_*)\ne0\). The scalar implicit function theorem gives a C¹ curve β(t), β(0)=β*, with \(\widetilde g(t,\beta(t))=0\). Setting \(h(t)=1+tY+w(t,\beta(t))\) solves the full equation (16).

Since \(w(0,\beta)=0\) and \(w_t(0,\beta_*)=0\), this support satisfies \(h(t)=1+tY+o(t)\) in X. For t≠0 its Y projection is exactly tY and hence it is not constant, so the associated origin-symmetric body is not a ball. Positive definiteness of Q persists by X-closeness. Finally put \(q(t)=n+1+\beta(t)\). Equation (16) is exactly (15) relative to the ball at the same index, and proves Theorem B.

## 5. Scope and antecedents

The source questions §7.2 and §7.4 are in the actual December 2 manuscript arXiv:2612.03201v1. The source's Theorem 5.1 two-sided arbitrary-continuous Wulff variation, Corollary 4.8 Euler identity and Lemma 6.2 variational idea are explicit antecedents. Li–Wan–Zhang arXiv:2611.34385v2 establish positive chord uniqueness in specified ranges and large-index Brunn–Minkowski counterexamples; the present work does not re-claim those results. The separate existing Dec31 general nonuniqueness/regularity repository work is also explicitly prior; immutable source https://github.com/blakestone-x/math/blob/f98e37e8e9ab5e9466f1c8b8f2fe7546b18f232b/Geometry/MengXiYangZhang-IntersectionMinkowski-ExactConcavityUniquenessEquivalence-AllSectionNonuniqueness-20261231/paper.md . In contrast, the present result addresses the positive *constant* data of a ball, in all section dimensions above (3), with exact normalization and a distinct local chord branch at (5). The thresholds for global constant-data nonuniqueness may be nonoptimal. The cone and ordinary measures are not conflated. No claim of arbitrary-index local bifurcation for k>1, external review, or formal verification is made.

## Independent verification and exact prior scope

Independent cold reconstruction of the 24,930-byte mathematical version by two peer readers and the director found no gap: affine Grassmann and offset Jacobians, projection trace moments, exact mean-normalized ellipsoid sign, log-mean compactness and Wulff stationarity with both measure degrees, chord divergence-potential differentiability, exact Beta harmonic multipliers and higher-mode exclusion, Fredholm complement and scalar Lyapunov–Schmidt branch. The December 31 predecessor was read directly at its immutable pin: its §3 proves the ordinary arbitrary-data support-budget maximization, and §5 proves large-q arbitrary-data nonuniqueness, not the spherical constant-data or cone conclusion. The actual source §7.2 and §7.4 and full arbitrary-continuous two-sided Theorem 5.1 were verified; Li–Wan–Zhang v2 §10 Problem 10.4 was checked and the known BM failures are expressly credited. Fresh 09:05 UTC raw WRS (14,045 records) and AIRR (5,368 records) sweep of intersection/chord Minkowski or measure with constant density, bifurcation and isotropic aliases gave no exact match; focused current direct search similarly found the source and adjacent negative-p variable-data results, not the ordinary and cone constant-density conclusions or local chord branch. This is scoped screening, not a claim of global priority.
