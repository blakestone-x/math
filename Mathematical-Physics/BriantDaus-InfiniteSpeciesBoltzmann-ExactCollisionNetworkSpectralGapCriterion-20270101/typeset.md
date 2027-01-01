# A uniform cross-collision coercivity estimate and the exact spectral-gap criterion for infinite-species Boltzmann mixtures

Blake Stone — 1 January 2027

## Abstract

Briant and Daus's 2016 multispecies Boltzmann paper, Remark 3.7(2), explicitly asks whether its velocity spectral-gap theorem extends to infinitely many species. We give an affirmative answer for arbitrary summable concentrations, uniformly comparable positive molecular masses and uniformly nondegenerate cutoff hard-potential collision kernels. More generally we allow a continuum of species and a symmetric measurable collision network. The velocity linearized operator has a positive spectral gap on the orthogonal complement of its exact kernel if and only if (i) the total collision strength of each active species is essentially bounded below and (ii) the scalar weighted species network has a positive Poincaré gap modulo its own kernel. The Boltzmann gap is comparable, with constants independent of the number and concentrations of species, to the minimum of these two quantities. The lower bound is the hard-potential weighted coercivity estimate requested in the finite-species source. A uniform two-species estimate using only CROSS collisions is the key: the Hermite tensor decomposition of Gaussian angular resampling gives a gap with no self-collision assumption; an elementary high-velocity scattering argument provides the weighted estimate. This is a theorem about the homogeneous velocity linearization, not an assertion about the full nonlinear or spatially inhomogeneous infinite-species Boltzmann equation.

## 1. Exact source, model and result

Briant–Daus [1], *The Boltzmann equation for a multi-species mixture close to global equilibrium*, arXiv:1601.00326v3, 29 June 2016, Theorem 3.3 proves a coercivity estimate in the velocity Hilbert space with hard-potential weight \(\langle v\rangle^\gamma\), \(\gamma\in[0,1]\), for a finite mixture of any positive molecular masses. Their proof splits off the mono-species collision forms (Lemma 3.4) and estimates the cross terms on the remaining hydrodynamic subspace (Lemma 3.5). The constant in their estimate depends on the number of species and on the masses and collision kernels. The directly checked Remark 3.7(2), printed p.19 of v3, explicitly leaves extension of Theorem 3.3 to \(N\to\infty\) open.

The finite-mixture same-mass spectral-gap results of Daus–Jüngel–Mouhot–Zamponi [2], including both compactness and constructive proofs, and the finite-mixture unequal-mass estimates in [1], are antecedents. We do not claim a first multispecies spectral gap. The difference here is a coercivity estimate on the two-species CROSS form for which neither species has to have a nonnegligible concentration or self-collision rate, and the exact infinite-network criterion it implies.

Let \((S,\pi)\) be a standard Borel probability space with measurable mass \(m:S\to[m_-,m_+]\), where \(0<m_-\le m_+<\infty\). A countable mixture with concentrations \(c_i>0\), \(\sum_i c_i=1\), is represented by \(\pi(\{i\})=c_i\); there is no lower bound on \(c_i\). A finite nonunit total concentration just rescales time. Work at common equilibrium temperature 1 and mean velocity 0, without loss for the model below. Write \(G(dx)=(2\pi)^{-3/2}\exp(-|x|^2/2)\,dx\), and \(x=\sqrt{m(s)}\,v\). The equilibrium at species s is \(M_s(v)\,dv=G(dx)\). A relative density perturbation \(h_s(x)\) corresponds to \(f_s(v)=M_s(v)h_s(\sqrt{m(s)}v)\); for a discrete concentration \(c_s\) the density perturbation in the source normalization is \(c_s f_s\). Thus the Hilbert norm below is exactly the source \(L^2(\mu^{-1})\) norm (the notation \(L^2(\mu^{-1/2})\) in [1] specifies multiplication by the half-weight inside the squared norm).

Let \(w:S\times S\to[0,\infty)\) be a symmetric measurable collision-strength kernel and put
\[
d(s)=\int_S w(s,t)\,\pi(dt),\qquad d(s)\le D<\infty\quad\text{almost everywhere}.
\tag{1}
\]
The strength of a species can be zero; set \(S_+=\{s:d(s)>0\}\), and suppose \(\pi(S_+)>0\) except in the trivial all-zero case. Let \(b_{s,t}:[-1,1]\to[0,\infty)\) be symmetric in s,t, jointly measurable and uniformly bounded by B. For almost every pair with \(w(s,t)>0\), assume the uniform angular overlap condition
\[
\inf_{\omega,\omega'\in \mathbb S^2}
 \int_{\mathbb S^2}
 \min\{b_{s,t}(\omega\cdot z),b_{s,t}(\omega'\cdot z)\}\,d\sigma(z)
 \ \ge\kappa>0.
\tag{2}
\]
Here and throughout \(d\sigma\) is normalized spherical probability measure. Versions of angular densities satisfying these estimates can be selected; an essential-infimum version in \((\omega,\omega')\) is equally sufficient. In particular, this holds for common isotropic cutoff kernels or any uniformly bounded family uniformly dominating one angular profile with strictly positive overlap. The isotropic Maxwell and hard-sphere cases are included. We do not assume a positive lower bound for each pair strength \(w(s,t)\). We require (2) for active cross pairs, not just for self collisions, and this is an explicit additional uniformity condition relative to the full finite-species hypotheses of [1].

Fix \(\gamma\in[0,1]\). For two species with masses \(m=m(s),n=m(t)\), define
\[
a=\sqrt{\frac{m}{m+n}},\quad b=\sqrt{\frac{n}{m+n}},\quad
 Z=aX+bY,\quad W=bX-aY,\quad
 \mu_{m,n}=\frac{mn}{m+n}.
\tag{3}
\]
The scalar b in (3) is not the angular density \(b_{s,t}\). With independent standard Gaussian X,Y, the center variable Z and relative variable W are independent standard Gaussians in three dimensions. In physical coordinates \(W=\sqrt{\mu_{m,n}}\,(v-v_*)\). A collision keeps Z and the radius \(|W|\) fixed and changes its direction to \(\omega'\):
\[
 X'=aZ+b|W|\omega',\qquad
 Y'=bZ-a|W|\omega'.
\tag{4}
\]
Let \(\omega=W/|W|\) off the null set \(W=0\); its value there is immaterial. The velocity quadratic form, in an ordered-pair convention, is
\[
\begin{split}
\mathcal D(h)={1\over4}\int_{S^2}w(s,t)\,\pi(ds)\pi(dt)
\int G(dX)G(dY)\int d\sigma(\omega')\,
 &\mu_{m,n}^{-\gamma/2}|W|^\gamma b_{s,t}(\omega\cdot\omega')\\
 {}\times |h_s(X')+h_t(Y')&-h_s(X)-h_t(Y)|^2.
\end{split}
\tag{5}
\]
In the outer integral \(S^2=S\times S\), distinct from the sphere \(\mathbb S^2\). This is the standard linearized collision form from detailed balance, including the physical relative-speed factor; for a discrete mixture it is exactly the usual ordered-pair form with angular measure converted to probability and the resulting constant absorbed in w. We use real functions in proofs; complexification follows by summing real and imaginary parts. Define
\[
\mathcal H=L^2(S\times\mathbb R^3,\pi\otimes G),\qquad
\|h\|_\gamma^2=\int_S\int \langle X\rangle^\gamma |h_s(X)|^2\,G(dX)\pi(ds),
\quad \langle X\rangle=\sqrt{1+|X|^2}.
\tag{6}
\]
This weight is uniformly equivalent to the source physical weight \(\langle v\rangle^\gamma\) because the masses are in a fixed compact positive interval.

The scalar species network form and its nullspace are
\[
\mathcal E_w(F)=\frac12\int_{S\times S}w(s,t)|F(s)-F(t)|^2\,\pi(ds)\pi(dt),
\quad
\mathcal I_w=\{F\in L^2(\pi):\mathcal E_w(F)=0\}.
\tag{7}
\]
By (1) this is a bounded nonnegative quadratic form, and \(\mathcal I_w\) is closed. Its gap modulo its full nullspace is
\[
\lambda_w=\inf_{F\notin\mathcal I_w}
  \frac{\mathcal E_w(F)}{\operatorname{dist}_{L^2(\pi)}(F,\mathcal I_w)^2}.
\tag{8}
\]
If \(\mathcal I_w=L^2(\pi)\), the infimum is over the empty set and we set \(\lambda_w=+\infty\). This includes a single species and purely diagonal collision strengths. No irreducibility is required. For an irreducible network, meaning precisely \(\mathcal I_w=\{\text{constants}\}\), (8) is the usual scalar Poincaré gap.

Define the active degree \(d_*=\operatorname{ess\,inf}_{s\in S_+} d(s)\), relative to \(\pi\) restricted to \(S_+\). The exact Boltzmann kernel \(\mathcal K\) consists of arbitrary \(L^2\) functions on inactive species, and on \(S_+\) of
\[
 h_s(X)=A(s)+\sqrt{m(s)}\,U(s)\cdot X+E(s)(|X|^2-3),
\tag{9}
\]
where \(A\in L^2(S_+,\pi)\), and each component of U and E belongs to the restriction of \(\mathcal I_w\) to \(S_+\). Equivalently these coefficient functions can be extended by zero on the inactive set to lie in \(\mathcal I_w\). Uniform mass bounds ensure ordinary and mass-weighted \(L^2\) coefficient spaces agree as sets. If the network is irreducible and active almost everywhere, this kernel is arbitrary concentration of each species plus common physical momentum and common energy coefficients. In a disconnected network the exact zero-difference subspace is used; we do not need a measurable enumeration of graph components.

Let \(P_{\mathcal K}\) be orthogonal projection in \(\mathcal H\) and
\[
 \lambda_{\rm Bol}=\inf_{h\in\operatorname{Dom}\mathcal D\setminus\mathcal K}
 \frac{\mathcal D(h)}{\|h-P_{\mathcal K} h\|_0^2}.
\tag{10}
\]

**Theorem.** The maximal finite form (5) is a densely defined closed nonnegative quadratic form on \(\mathcal H\), and its kernel is exactly (9) with the inactive convention above. The associated self-adjoint nonnegative operator is the homogeneous linearized collision operator with sign reversed. There are positive finite constants \(c,C\), depending only on \(m_-,m_+,\gamma,B,\kappa\) (not on the species space, concentrations, w, D or graph), such that
\[
\begin{split}
 \mathcal D(h)&\ge c\,\min\{d_*,\lambda_w\}
      \|h-P_{\mathcal K} h\|_\gamma^2
       \quad\text{if }\min\{d_*,\lambda_w\}>0,\\
 c\,\min\{d_*,\lambda_w\}
 &\le\lambda_{\rm Bol}\le C\,\min\{d_*,\lambda_w\}.
\end{split}
\tag{11}
\]
The first assertion includes finiteness of the indicated weighted norm for every h in the form domain. Consequently a positive spectral gap exists exactly when \(d_*>0\) and \(\lambda_w>0\). When all species are inactive the form is identically zero and there is no nontrivial orthogonal complement to its kernel; this case is excluded from (10)–(11).

For arbitrary finite or countably infinite mixture with uniformly comparable masses, complete cross strengths \(0<w_-\le w(s,t)\le w_+<\infty\) (including all pairs in a continuous species space), and angular profiles as above, \(d_*\ge w_-\) and \(\lambda_w\ge w_-\). Thus (11) gives the velocity coercivity constant independent of the number of species and with no lower bound on their concentrations. This is an infinite-species extension of [1, Theorem 3.3] under the stated uniform comparable-mass and collision-profile assumptions. Even self-collisions may be removed in many cases; the exact replacement condition is (8) and \(d_*>0\), not a diagonal lower bound. The graph gap criterion also gives precise negative examples when one of these quantities vanishes.

The proof proceeds by a uniform pair estimate, established without borrowing a self-collision spectral gap.

## 2. Angular overlap, pair conventions and pair invariants

For measurable \(f:\mathbb S^2\to\mathbb R\), at each fixed Z and relative radius the overlap bound gives
\[
\begin{split}
\kappa |f(u)-f(v)|^2
 &\le 2\int_{\mathbb S^2}\min\{b_{s,t}(u\cdot z),b_{s,t}(v\cdot z)\}
 (|f(u)-f(z)|^2+|f(v)-f(z)|^2)\,d\sigma(z).
\end{split}
\]
Integrating in independent uniform u,v and bounding each term by its own angular density gives
\[
\frac{\kappa}{4}\iint |f(u)-f(v)|^2\,d\sigma(u)d\sigma(v)
 \ \le\ \iint b_{s,t}(u\cdot v)|f(u)-f(v)|^2\,d\sigma(u)d\sigma(v)
 \ \le\ B\iint |f(u)-f(v)|^2\,d\sigma(u)d\sigma(v).
\tag{12}
\]
The calculation applies first to square-integrable functions, then to general nonnegative integrals of differences by truncation of f on the sphere. Gaussian Z and radius disintegration makes (12) applicable to (5) for almost every radius. In particular all angular profiles can be reduced to normalized uniform scattering at the cost of fixed constants. The factor \(\mu_{m,n}^{-\gamma/2}\) is also bounded above and below uniformly. Our core pair estimates thus concern
\[
D^\gamma_{m,n}(h,g)=\frac12
\mathbb E\,|W|^\gamma |h(X')+g(Y')-h(X)-g(Y)|^2,
\tag{13}
\]
where X,Y are independent standard Gaussian and (4) uses an independent uniform direction conditional on Z,W. Equivalently draw an independent Haar rotation \(R\in SO(3)\), put \(W'=RW\), and use \(X'=aZ+bW'\), \(Y'=bZ-aW'\). This version has precisely the same pair law because \(RW\) is uniform on the sphere of radius \(|W|\) for each fixed W. The pre/post map \((X,Y,R)\mapsto(X',Y',R^{-1})\) preserves \(G\otimes G\otimes\mathrm{Haar}\) and \(|W|\), since for fixed R it is an orthogonal change of Gaussian variables and Haar is inverse-invariant.

The pair Hilbert space is \(L^2(G)\oplus L^2(G)\). Define
\[
\mathcal K_{m,n}=\{(A+\sqrt m\,U\cdot X+e(|X|^2-3),
 A'+\sqrt n\,U\cdot Y+e(|Y|^2-3)): A,A',e\in\mathbb R,\ U\in\mathbb R^3\}.
\tag{14}
\]
Every such pair has collision difference zero by momentum and energy conservation in (3)–(4). Let \(P_{m,n}\) denote its unweighted orthogonal projection. We prove, with constants uniform in m,n in the mass interval,
\[
  c_0\|(h,g)-P_{m,n}(h,g)\|_\gamma^2
  \le D^\gamma_{m,n}(h,g)
  \le C_0\|(h,g)-P_{m,n}(h,g)\|_\gamma^2
\tag{15}
\]
for every pair in the unweighted Hilbert space, with the weighted norm of the direct sum and extended nonnegative integrals. There is no assumption on a collision form involving two h particles or two g particles in (15).

## 3. Uniform Maxwell cross gap by Gaussian tensor powers

Let \(F(X,Y)=h(X)+g(Y)\). For \(\gamma=0\), the conditional mean projection
\[
  PF=\mathbb E_R F(aZ+bRW,bZ-aRW)
\tag{16}
\]
is the conditional expectation onto functions of Z and \(|W|\) by spherical uniformity and independence of Z,W. In particular it is an orthogonal projection on \(L^2(G\otimes G)\). Conditional on Z and \(|W|\), W and the new direction are independent uniform directions, hence
\[
  D^0_{m,n}(h,g)=\|F-PF\|_{L^2(G\otimes G)}^2
            =\|F\|^2-\langle F,PF\rangle.
\tag{17}
\]
Species constants do not change this form, so remove each constant when analyzing the gap. Then the map \((h,g)\mapsto F=h(X)+g(Y)\) is an isometry onto the additive subspace, since the summands have mean zero and X,Y are independent.

For standard three-dimensional Gaussian measure, the k-th homogeneous Hermite chaos is the span of the degree-k multivariate Hermite polynomials, orthogonal to lower degrees. These finite-dimensional spaces exhaust \(L^2(G)\). They are isometrically identified (with standard normalization) with symmetric k-tensors on \(\mathbb R^3\); the Hermite generating function \(\exp(t\cdot X-|t|^2/2)\) verifies that orthogonal linear changes of the underlying Gaussian variables preserve each chaos, and that the compression from a transformed coordinate block with coefficient A to an original coordinate block is its symmetric tensor power \(A^{\otimes k}\) up to transpose, depending on the tensor convention. Indeed conditional on X, the transformed coordinate \(AX+BY\) gives the generating function \(\exp((A^\top t)\cdot X-|A^\top t|^2/2)\), because \(AA^\top+BB^\top=I\). Taking degree-k coefficients proves the assertion, including its Hilbert norm normalization.

From (3)–(4), the blocks of the two-coordinate collision rotation are
\[
 X'=(a^2 I+b^2R)X+ab(I-R)Y,\qquad
 Y'=ab(I-R)X+(b^2 I+a^2R)Y .
\tag{18}
\]
Thus on the k-th pair additive chaos (\(k\ge1\)), the compression of P has four blocks equal to the Haar averages of the symmetric tensor powers of the indicated \(3\times3\) blocks or their transposes. The finite Hilbert space matrices depend continuously on a,b. All k share this structure.

We next show their operator norms tend to zero as \(k\to\infty\), uniformly in m,n. For the off-diagonal block \(B_R=ab(I-R)\), write \(\theta\in[0,\pi]\) for the rotation angle. Then \(\|B_R\|\le2ab\sin(\theta/2)\le\sin(\theta/2)\). Haar rotation has no atom at angle \(\pi\); for example its unit-quaternion representation by uniform points of the three-sphere gives this immediately. Therefore
\[
\left\|\int B_R^{\otimes k}\,dR\right\|\le
 \int \sin(\theta/2)^k\,dR\longrightarrow0
\tag{19}
\]
uniformly in a,b. The same holds for a transpose.

For the diagonal block \(A_R=a^2I+b^2R\), write u for its unoriented rotation axis, distributed uniformly in direction independently of \(\theta\) by the rotational invariance of Haar measure (the identity rotation is null). Let \(P_u=uu^\top\). A direct multiplication gives
\[
 A_R^\top A_R=r(\theta) I+(1-r(\theta))P_u,\qquad
 r(\theta)=1-2a^2b^2(1-\cos\theta)\in[0,1].
\tag{20}
\]
Here a,b are uniformly bounded away from zero, so for \(\theta\ge\theta_0>0\) the value of r is bounded by \(r_0<1\) independent of masses. Jensen's inequality in the tensor Hilbert space gives
\[
\left\|\int A_R^{\otimes k}\,dR\right\|^2
 \le \left\|\int (A_R^\top A_R)^{\otimes k}\,dR\right\|.
\tag{21}
\]
The right side may be bounded on the full tensor space; restriction to symmetric tensors only decreases the norm. On angles at least \(\theta_0\), (20) is bounded in positive-matrix order by \(r_0 I+(1-r_0)P_u\). Tensor products preserve this inequality for positive operators, by telescoping one factor at a time. On the small-angle region, the tensor norm is at most 1. Accordingly
\[
\left\|\int (A_R^\top A_R)^{\otimes k}\,dR\right\|
 \le \mathbb P(\theta<\theta_0)
     +\left\|\int_{\mathbb S^2} (r_0I+(1-r_0)P_u)^{\otimes k}\,d\sigma(u)\right\|.
\tag{22}
\]

For completeness the last expression has an elementary bound that is crucial to uniformity. On the j-fold tensor space put
\[
T_j=\int_{\mathbb S^2} P_u^{\otimes j}\,d\sigma(u).
\]
For \(j\ge1\) this is the Gram operator of \(u\mapsto u^{\otimes j}\). Equivalently its nonzero operator norm equals that of the associated integral operator on \(L^2(d\sigma)\) with kernel \((u\cdot v)^j\): factor through the map \(z\mapsto\langle z,u^{\otimes j}\rangle\) and use \(\|A^\ast A\|=\|AA^\ast\|\). By the Schur test and \(|u\cdot v|\) having the uniform distribution on [0,1] for fixed u,
\[
 \|T_j\|\le\int |u\cdot v|^j\,d\sigma(v)=\frac1{j+1}.
\tag{23}
\]
For \(j=0\) the same bound is 1. Expanding the tensor power in (22) over subsets of the k factors, integrating the common u, applying (23) on each selected subset and using the triangle inequality gives the upper bound
\[
\sum_{j=0}^k {k\choose j}r_0^{k-j}(1-r_0)^j\frac1{j+1}
=\frac{1-r_0^{k+1}}{(k+1)(1-r_0)}
\le\frac1{(k+1)(1-r_0)} .
\tag{24}
\]
The exact equality is obtained by integrating the binomial expansion of \((r_0+(1-r_0)t)^k\) from 0 to 1. For arbitrary small \(\delta>0\), choose \(\theta_0\) with \(\mathbb P(\theta<\theta_0)<\delta\); this is possible by absence of an atom at 0. Keep that angle fixed and take k large. Equations (21)–(24) show the diagonal averages tend to zero uniformly. The same proof with a,b exchanged applies to the other diagonal block. A transpose makes no difference to the estimate (the blocks are normal and the Haar inverse is uniform). Together with (19) this proves the entire two-by-two block compression of P tends to zero in operator norm uniformly.

In particular there is a finite integer \(k_0\), depending only on the compact mass-ratio bounds, for which the compression norm is at most \(1/2\) for all \(k\ge k_0\). This cutoff can be chosen explicitly using (19) with rotation angles separated from \(\pi\), and (22)–(24) with angles separated from zero. A row-sum bound for the two-by-two block operator then controls its norm.

For the remaining finitely many chaoses, we identify the nullspace exactly instead of assuming that no higher-degree collision invariant occurs. If a pair of polynomials h,g has zero form (17), then its polynomial \(F(X,Y)\) is invariant under every rotation of W at fixed Z. Indeed its difference vanishes almost everywhere in X,Y,R; the polynomial dependence in X,Y and continuity in R, together with full Gaussian and Haar supports, imply equality everywhere. In physical coordinates write \(H(v)=h(\sqrt m\,v)\) and \(G_1(w)=g(\sqrt n\,w)\). Tangential differentiation at fixed center and relative radius gives
\[
 \frac{\nabla H(v)}{m}-\frac{\nabla G_1(w)}{n}
       \quad\hbox{parallel to }v-w\qquad(v\ne w).
\tag{25}
\]
To see this, a first-order collision velocity displacement is \(\delta v=(n/(m+n))q\), \(\delta w=-(m/(m+n))q\) with arbitrary \(q\perp v-w\). Thus the derivative along every such q vanishes, which is precisely (25). Let \(w\to v\) along each possible direction. The left side is continuous in v,w, and the limiting vector must be parallel to every direction, hence zero. Therefore the two mass-divided gradients agree as a common vector field \(V(v)\). Now (25) implies \(V(v)-V(w)\) is parallel to v−w. Taking difference quotients shows that \(DV(v)\) sends each vector to its own span, whence \(DV(v)=c(v)I\) (apply to coordinate directions and their sums). Since the field is smooth, its off-diagonal derivatives vanish, so each component of V depends only on the corresponding coordinate. Equality of the three diagonal derivatives for all choices of coordinates then forces a single constant c. Consequently \(V(v)=U+cv\). Integration gives
\[
 H(v)=A+mU\cdot v+(cm/2)|v|^2,\qquad
 G_1(w)=A'+nU\cdot w+(cn/2)|w|^2 .
\tag{26}
\]
These are exactly (14) up to redefining constants and \(e=c/2\). In particular the only pair polynomials of zero form in degree one are the common momentum modes, in degree two the common energy mode, and in every degree \(k\ge3\) there is no nonzero zero-form polynomial in that homogeneous chaos. Degree zero consists of the two species constants.

For any of the finitely many degrees \(1\le k<k_0\), the quadratic form (17) on the orthogonal complement of this explicit kernel has a strictly positive minimum on the unit sphere. This minimum is uniformly positive in m,n: if not, choose a convergent subsequence of the compact mass-ratio parameter, and a convergent subsequence of unit vectors in the fixed finite-dimensional normalized Gaussian chaos pair. The matrices are continuous in a,b by (18), the kernel spaces (14) depend continuously on the masses, and the limiting vector is unit, orthogonal to the limiting kernel, and has zero form, contrary to (26). This proves a uniform positive constant \(g_0\) for all finite degrees under consideration. The constant is also effectively certifiable when desired: the cutoff \(k_0\) has just been bounded by explicit Haar probability inequalities, and the finitely many normalized Hermite matrix entries of (18) are polynomial in a,b, with fixed Haar polynomial moments. On a given compact positive ratio interval their positive minimum on the polynomial kernel complements can be enclosed to certify a positive bound, or obtained by finite real polynomial optimization with rational outer bounds on the ratio interval. No explicit numerical optimal constant is claimed.

Finally P preserves full total Hermite degree (being an average of orthogonal Gaussian transformations), and the additive chaos decomposition is orthogonal. Sum (17) over the chaos components; the high-degree estimate and finite-degree positive minima give
\[
 D^0_{m,n}(h,g)\ge g_{\rm M}
 \|(h,g)-P_{m,n}(h,g)\|_0^2
\tag{27}
\]
for all \(L^2\) pairs, with \(g_{\rm M}>0\) uniform over the masses. This also proves that (14) is exactly the full \(L^2\) pair kernel without a prior regularity assumption on collision invariants. In particular the argument has not used self collisions at any stage.

## 4. From Maxwell to hard potentials, including the velocity weight

For \(0\le\gamma\le1\) the easy upper bound holds in extended form:
\[
 D^\gamma_{m,n}(h,g)\le C_1(\|h\|_\gamma^2+\|g\|_\gamma^2).
\tag{28}
\]
Indeed the square of the four-term difference in (13) is bounded by four times the sum of squares. The pre/post law and \(|W|\) are invariant under collision. The conditional expectation of \(|bX-aY|^\gamma\) given X=x is at most \(C\langle x\rangle^\gamma\), uniformly in a,b, and similarly conditioning on Y. Subtract any pair invariant, since it does not change the form, to obtain the upper bound of (15).

To obtain an unweighted lower bound for hard potentials, the contribution to \(D^0\) from \(|W|\le\epsilon\) is at most
\[
 C\epsilon^3(\|h\|_0^2+\|g\|_0^2).
\tag{29}
\]
Again bound the four terms separately and use pre/post invariance with the radius event. The conditional law of W given X=x is Gaussian of covariance \(a^2 I\), whose density is bounded uniformly in x and masses. Its probability of the ball of radius \(\epsilon\) is at most \(C\epsilon^3\). Conditioning on Y gives the analogous statement because b is bounded away from zero. This proves (29). Apply it to \((h,g)-P_{m,n}(h,g)\). Choose fixed \(\epsilon\in(0,1)\) so small that \(C\epsilon^3<g_{\rm M}/2\), using (27). On \(|W|>\epsilon\), its gamma power is at least \(\epsilon^\gamma\). Hence
\[
 D^\gamma_{m,n}(h,g)\ge \frac12 g_{\rm M}\epsilon^\gamma
 \|(h,g)-P_{m,n}(h,g)\|_0^2 .
\tag{30}
\]

We now establish a separate uniform high-velocity bound that gives the full requested weight, not just an unweighted gap. We claim for general \(L^2\) pairs
\[
 D^\gamma_{m,n}(h,g)+C_2(\|h\|_0^2+\|g\|_0^2)
 \ge c_2(\|h\|_\gamma^2+\|g\|_\gamma^2)
\tag{31}
\]
with extended nonnegative integrals. For \(\gamma=0\) this is immediate; the following works also at zero.

Use the Haar rotation representation of (13). Restrict to the event
\[
 \mathcal A_X=\{|X|\ge R_0,\ |Y|\le1,\ 
       |W\cdot RW|\le\tfrac12|W|^2\}.
\tag{32}
\]
Here \(R_0\) is a large fixed constant chosen using only the mass-ratio bounds. On this event \(|W|\ge c|X|\). The conditional probability of the angular condition given X,Y with \(W\ne0\) is \(1/2\), by the uniformity of \(RW/|W|\) on the sphere.

We require two deterministic estimates on (32). Since \(|W/b-X|=a|Y|/b\le C\), the unit vectors of W and X differ by at most \(C'/|X|\) for large \(|X|\). Orthogonality of R and the angular condition imply
\[
 |X\cdot RX|/|X|^2\le 1/2+C''/|X|\le 3/4
\tag{33}
\]
by increasing \(R_0\) uniformly. In (18), the terms proportional to Y are bounded by a fixed constant. For the X terms, using \(a^2+b^2=1\), (33), and the lower mass-ratio bound gives
\[
\begin{split}
 |a^2X+b^2RX|^2/|X|^2
 &\le a^4+b^4+(3/2)a^2b^2=1-\tfrac12 a^2b^2,\\
 |ab(X-RX)|^2/|X|^2 &\le (7/2)a^2b^2\le 7/8.
\end{split}
\tag{34}
\]
Thus a fixed \(r<1\) can be chosen such that, after enlarging \(R_0\) to absorb the bounded Y terms,
\[
 |X'|\le r|X|,\qquad |Y'|\le r|X|
   \quad\text{on }\mathcal A_X.
\tag{35}
\]
The total normalized Gaussian squared radius is conserved. In particular each of the complementary new coordinates, using the OTHER inequality in (35), has a lower bound:
\[
 |X'|\ge s_0 |X|,\qquad |Y'|\ge s_0|X|,
  \qquad s_0=\sqrt{1-r^2}>0.
\tag{36}
\]
The bounds are compatible: r can be close enough to one. Analogous estimates hold for the event \(\mathcal A_Y\) obtained by exchanging X,Y and a,b, with the same uniform choices after taking the worse constants.

On \(\mathcal A_X\), the elementary scalar inequality \(|u+v|^2\ge \tfrac12|u|^2-|v|^2\) (which follows from \(2|uv|\le \tfrac12 |u|^2+2|v|^2\)) followed by bounding a square of three terms by three times their squared sum gives
\[
 |h(X')+g(Y')-h(X)-g(Y)|^2
 \ge \tfrac12 |h(X)|^2-3(|g(Y)|^2+|h(X')|^2+|g(Y')|^2).
\tag{37}
\]
The positive term integrated with \(|W|^\gamma 1_{\mathcal A_X}\) is bounded below by a constant times
\(\int_{|x|\ge R_0}|x|^\gamma |h(x)|^2\,G(dx)\).
This follows from the lower bound on \(|W|\), the fixed positive probability of \(|Y|\le1\), and the conditional angular probability \(1/2\).

Each of the three negative integrals in (37), weighted by \(|W|^\gamma1_{\mathcal A_X}\), is bounded by a constant times an unweighted squared norm. For \(g(Y)\), use \(|Y|\le1\) and \(|W|^\gamma\le C(1+|X|^\gamma)\), and integrate X with its Gaussian law. For \(h(X')\), apply the exact measure-preserving pre/post substitution from §2, keeping the transformed event. Its indicator implies \(|Y'|\ge s_0 |X|\ge s_0|X'|\) by (35)–(36). Also
\(|W|^\gamma=|W'|^\gamma\le C(|X'|^\gamma+|Y'|^\gamma)\) for positive gamma (or 1 if gamma zero). We may discard all the other event constraints. Conditional on the new X'=x, the relevant integral in Y' is bounded by
\[
 \int_{|y|\ge s_0|x|}
 C(1+|x|^\gamma+|y|^\gamma)\,G(dy)\ \le C',
\tag{38}
\]
uniformly in x. The bound follows, for example, by \( |x|\le |y|/s_0\) on the set and the finite fixed Gaussian moment. This yields the required bound \(C'\|h\|_0^2\); exchanging the two new coordinates gives the bound for \(g(Y')\) from the other part of (36). Measure preservation used here is exact for Haar R and every mass ratio; after dropping constraints no dependences on R remain. These arguments show in particular that the negative terms in (37) are integrable even for merely unweighted \(L^2\) h,g. Thus the integrated inequality is justified when the positive term is infinite by the elementary extended inequality with an integrable negative part (or by truncating the restricted integration and monotone convergence).

Keeping just (32) in the nonnegative full form, (37)–(38) prove
\[
 D^\gamma_{m,n}(h,g)\ge
 c\int_{|x|\ge R_0}|x|^\gamma |h(x)|^2G(dx)
 -C(\|h\|_0^2+\|g\|_0^2).
\tag{39}
\]
Use \(\mathcal A_Y\) for the analogous inequality for g and average the two. The missing bounded-velocity parts of the weights are controlled by unweighted squared norms, so (31) follows.

Apply (31) to the residual pair after subtracting its projection (14). The unweighted norm term on the left is bounded by a uniform constant times its unchanged collision form by (30). This proves the lower bound of (15), including finiteness of the weighted residual whenever the form is finite. The proof of the uniform weighted CROSS pair estimate is complete.

## 5. Global collision form, closedness and exact kernel

We first justify the operator interpretation when S is infinite. The collision measure in (5), including its nonnegative weight, is a finite measure: by the compact mass bounds, the uniform upper angular bound and (1), its total mass is at most \(C\int d(s)\,\pi(ds)\le CD\), using a fixed Gaussian moment. Its old-coordinate marginals on \(S\times\mathbb R^3\) are absolutely continuous with respect to \(\pi\otimes G\); this follows directly by integrating t,Y and the new angle, with finite conditional upper bound \(C d(s)\langle X\rangle^\gamma\). Its new-coordinate marginals have the same property by detailed balance: after (3) the old and new angular variables have symmetric kernel \(b_{s,t}(\omega\cdot\omega')\), Gaussian Z and relative radius are unchanged, and (4) changes back orthogonally. Thus for a.e.-equivalence classes in \(\mathcal H\) the four evaluated functions in the collision difference are well-defined almost everywhere in collision measure.

Define the linear operator from \(\mathcal H\) to the \(L^2\) of this collision measure given by half the collision difference in (5), with domain the set where the difference is square integrable. To see closedness, suppose \(h_j\to h\) in \(\mathcal H\) and the differences converge in the collision \(L^2\) space. Pass to a subsequence with \(h_j\to h\) almost everywhere in \(\pi\otimes G\); by the four absolutely continuous marginals the differences converge almost everywhere to the difference of h. A further subsequence of the collision \(L^2\) convergence converges almost everywhere to its limit. The two limits agree, so the difference of h is its \(L^2\) limit. This proves the operator is closed, and its squared norm form, precisely (5), is closed in the form norm. The domain is dense, as bounded measurable functions are in it by finiteness of collision measure and are dense in \(\mathcal H\). The representation theorem for closed nonnegative forms gives a nonnegative self-adjoint operator. For bounded test perturbations and test functions where the integrals are absolutely defined, polarization and the pre/post and species symmetries give the usual linearized Boltzmann weak action; (5) is thus its canonical self-adjoint form realization. In particular the proof does not require an infinite matrix of collision operators to converge in an inappropriate unweighted operator norm.

Since w is nonnegative, \(d(s)=0\) implies its row is zero almost everywhere, and symmetry gives corresponding zero columns modulo product-null sets. Thus inactive species genuinely do not participate in (5). For now consider active species.

For each h write its unweighted single-species Gaussian orthogonal decomposition
\[
 h_s(X)=A_s+u_s\cdot X+e_s(|X|^2-3)+r_s(X),\quad
  r_s\perp\operatorname{span}\{1,X_1,X_2,X_3,|X|^2-3\},
\tag{40}
\]
where \(A_s=\int h_s\,dG\), \(u_{s,j}=\int X_j h_s\,dG\), and \(e_s=\tfrac16\int(|X|^2-3)h_s\,dG\). We used the Gaussian identities \(E X_i X_j=\delta_{ij}\), \(E(|X|^2-3)^2=6\), and orthogonality by parity. All coefficients are measurable and square-integrable in s by Fubini and Cauchy–Schwarz. Put
\[
 U_s=u_s/\sqrt{m(s)}.
\tag{41}
\]
The unweighted squared residual after projection of the pair (40) onto (14) is exactly
\[
 \|r_s\|_0^2+\|r_t\|_0^2+
  \frac{m(s)m(t)}{m(s)+m(t)}|U_s-U_t|^2
  +3|e_s-e_t|^2.
\tag{42}
\]
Indeed the two constants project independently; the linear coefficients minimize \(m(s)|U_s-U|^2+m(t)|U_t-U|^2\) over common U, giving the reduced-mass factor; and the quadratic coefficients minimize \(6(|e_s-e|^2+|e_t-e|^2)\), giving the last term. The microscopic residuals are unchanged by the pair projection.

The weighted pair residual norm controls both \(\|r_s\|_\gamma^2+\|r_t\|_\gamma^2\) and (42), up to fixed constants. The second is immediate from the weight being at least 1. For the first, let Q denote the orthogonal projection onto the five-dimensional single-species polynomial space in (40). It is bounded on \(L^2(\langle X\rangle^\gamma G)\) because each coefficient is an unweighted Gaussian inner product against a fixed polynomial and each resulting polynomial has finite weighted norm. Explicitly the coefficient is bounded by the unweighted \(L^2\) norm and hence the weighted norm times the polynomial's unweighted norm; summing finitely many coefficients proves a fixed bound. Therefore \(I-Q\) is also bounded on the weighted space. Applying \(I-Q\) to each component of the pair residual gives exactly \(r_s,r_t\), proving the first control whenever the pair residual is weighted; otherwise the extended inequality is automatic. Combining the two controls by averaging, together with (12), (15), (42) and the mass-ratio comparability, gives
\[
\begin{split}
 \mathcal D(h)\ge c_3\int_{S\times S}w(s,t)\big[
 \|r_s\|_\gamma^2+\|r_t\|_\gamma^2+
 |U_s-U_t|^2+|e_s-e_t|^2\big]\pi(ds)\pi(dt).
\end{split}
\tag{43}
\]
Here the inactive rows/columns are zero; to avoid any ambiguity, the integrals of the possibly infinite velocity norms can equivalently be written separately over active species as \(\int_{S_+} d(s)\|r_s\|_\gamma^2\,d\pi(s)\) by Tonelli. In particular, with constants changed,
\[
 \mathcal D(h)\ge c_4\left(
  \int_{S_+}d(s)\|r_s\|_\gamma^2\,d\pi(s)
       +\sum_{j=1}^3\mathcal E_w(U_j)+\mathcal E_w(e)\right).
\tag{44}
\]

This inequality yields the kernel asserted in (9). If \(\mathcal D(h)=0\), the positivity \(d(s)>0\) on the active set forces \(r_s=0\) almost everywhere there, and each coefficient field \(U_j,e\) belongs to \(\mathcal I_w\). Inactive species are unrestricted. Conversely for such an h, the active pair almost surely has equal U and e under measure \(w(s,t)\pi(ds)\pi(dt)\) since its coefficient fields have zero differences in (7). Hence almost every active pair lies in the pair kernel (14), its collision difference vanishes, and (5) is zero. This also proves that this precisely described vector space is closed, since it is the nullspace of a closed quadratic form (or directly using the finite Gaussian decomposition and closed coefficient spaces). No assertion about a specific countable measurable graph decomposition is needed.

## 6. Uniform global lower bound and necessity of both graph parameters

On inactive species the orthogonal projection onto \(\mathcal K\) leaves h unchanged, so its residual is zero. On the active set the residual in (40) after global projection has the same microscopic \(r_s\); its constants vanish; its linear coefficient has the form \(\sqrt{m(s)}(U_s-U_s^*)\), where \(U^*\) is the orthogonal projection of U onto the zero-difference subspace for the inner product with measure \(m(s)\pi(ds)\); and its energy coefficient is \(e_s-e_s^*\), where \(e^*\) is the ordinary \(L^2(\pi)\) coefficient projection. These projections exist because mass-weighted and unweighted norms are equivalent and the coefficient subspaces are closed. We may extend coefficient fields on active species by zero off it; their graph differences are unchanged because the inactive rows vanish. The unrestricted coefficient space on inactive species splits off orthogonally in both norms.

Let \(F^*\) be the mass-weighted projection of a scalar F onto \(\mathcal I_w\). Then, since \(m_-\le m(s)\le m_+\),
\[
 \int m(s)|F-F^*|^2\,d\pi
 =\inf_{G_1\in\mathcal I_w}\int m(s)|F-G_1|^2\,d\pi
 \le m_+\operatorname{dist}_{L^2(\pi)}(F,\mathcal I_w)^2 .
\tag{45}
\]
The same bound applies with restriction to active species and to every momentum component. Finite Gaussian polynomial weighted norms, the triangle inequality and (45) yield
\[
 \|h-P_{\mathcal K} h\|_\gamma^2
 \le C_3\left[
  \int_{S_+}\|r_s\|_\gamma^2\,d\pi
 +\sum_{j=1}^3\operatorname{dist}_{L^2(\pi)}(U_j,\mathcal I_w)^2
 +\operatorname{dist}_{L^2(\pi)}(e,\mathcal I_w)^2\right].
\tag{46}
\]
If \(d_*>0\) and \(\lambda_w>0\), then (44) bounds the first term by \(C d_*^{-1}\mathcal D\) and the remaining terms by \(C\lambda_w^{-1}\mathcal D\). In the convention \(\lambda_w=\infty\) all such distances vanish. This proves the weighted lower inequality in (11), including its interpretation for any form-domain h that may not itself have finite unweighted-degree velocity weight on inactive species. If either parameter is zero, the unweighted lower bound in (11) is just nonnegativity.

For the necessity and matching upper scale, first note from the simple pair upper estimate (28), the physical factor in (5) and the angular upper bound that
\[
 \mathcal D(h)\le C_4\int_{S}d(s)\|h_s\|_\gamma^2\,d\pi(s)
\tag{47}
\]
whenever the right side is finite (and as an extended bound in general). Take a fixed nonzero degree-three Hermite polynomial \(H_3(X)\), for example \(X_1^3-3X_1\), and \(h_s(X)=F(s)H_3(X)\) where F is a nonzero scalar function supported on active species. Its global kernel projection is zero because its local coefficients in (40) vanish and it is zero on inactive species. Both \(\|H_3\|_0\) and \(\|H_3\|_\gamma\) are finite positive constants. Therefore
\[
 \frac{\mathcal D(h)}{\|h-P_{\mathcal K} h\|_0^2}
 \le C_5\frac{\int_{S_+}d(s)|F(s)|^2\,d\pi}{\int_{S_+}|F(s)|^2\,d\pi}.
\tag{48}
\]
The right side can approach \(C_5d_*\) by choosing F to be the indicator of positive-measure subsets of \(\{s\in S_+:d(s)<d_*+\epsilon\}\). All these tests are in the form domain by (1),(47). Thus \(\lambda_{\rm Bol}\le C_5d_*\), and if active degrees approach zero in essential infimum no positive spectral gap is possible, even if one imagined that strong self collisions of common species would help.

For the other condition use a pure energy-coefficient test \(h_s(X)=F(s)(|X|^2-3)\), with \(F\notin \mathcal I_w\). Its unweighted squared global residual is exactly \(6\operatorname{dist}_{L^2(\pi)}(F,\mathcal I_w)^2\), including the inactive convention. For each pair subtract the collision-invariant common energy coefficient \((F(s)+F(t))/2\) independently in (13) and (5). The remaining pair is \(((F(s)-F(t))/2)(|X|^2-3)\) and its negative counterpart in Y. Apply (28) to it; the weighted fixed-polynomial norm is finite. Therefore
\[
 \mathcal D(h)\le C_6\mathcal E_w(F),\qquad
 \frac{\mathcal D(h)}{\|h-P_{\mathcal K} h\|_0^2}
 \le C_7\frac{\mathcal E_w(F)}{\operatorname{dist}(F,\mathcal I_w)^2}.
\tag{49}
\]
The test is in the finite form domain since \(F\in L^2(\pi)\), \(\mathcal E_w\) bounded by (1). Taking the infimum over \(F\notin\mathcal I_w\) gives \(\lambda_{\rm Bol}\le C_7\lambda_w\) whenever this class is nonempty. If it is empty, the upper bound by \(d_*\) alone is exactly what (11) requires. The estimates (48),(49) together with the lower bound complete the proof of (11). By the spectral theorem the velocity linearized semigroup on \(\mathcal K^\perp\) decays in \(\mathcal H\) with the exact spectral-gap rate (10); the estimate has no hidden dependence on a spatial mode or time mesh.

## 7. Consequences, examples and exact limitations

**Countably infinite complete mixtures.** Suppose each \(m_i\) is in a fixed compact positive interval, \(c_i>0\) sum to one, and every pair collision strength is between fixed positive lower and upper bounds. Then the scalar form (7) dominates \(w_-\operatorname{Var}_\pi(F)\), since \(\frac12\iint|F(s)-F(t)|^2d\pi(s)d\pi(t)=\operatorname{Var}_\pi F\). Its kernel is constants, \(d_*\ge w_-\), and (11) has a uniform positive lower bound. There is no restriction on the rate at which \(c_i\to0\); in particular no minimal concentration enters. This directly removes the growing-N degeneracy of the finite-species proof in [1] in this uniform model. The same is true for an arbitrary continuous probability distribution of species labels and masses in the stated interval. For nonunit total concentration C, using its normalized distribution in (5) and in the velocity Hilbert norm shows the operator rates acquire a factor C, as in the ordinary Boltzmann linearization; normalize before applying the theorem.

**No self-collision hypothesis.** On a countable complete off-diagonal network with strength 1 off the diagonal and strength 0 on the diagonal, \(d(i)=1-c_i\). For at least two positive concentrations, \(\sup_i c_i<1\) (indeed the largest individual mass of a countable probability distribution is attained). The species graph form is exactly \(\operatorname{Var}_\pi(F)\), because the omitted diagonal terms vanish, so the gap is 1. Consequently (11) is positive even with all self collisions absent. This illustrates precisely why a method using only the mono-species coercivities would fail on some allowed networks.

**Vanishing-degree obstruction.** Let \(S=\mathbb N\), \(c_i=2^{-i}\), equal masses, isotropic angular profile, and \(w(i,j)=1/(ij)\). Then \(d(i)=i^{-1}\sum_j c_j/j>0\) but \(d_*=0\). Every pair is coupled, so \(\mathcal I_w\) consists of constants, but the linearized velocity gap is zero by (48). Thus mere positivity of each pair kernel, without quantitative degree control, cannot ensure an all-infinite-mixture analogue of the finite-species theorem.

**Bottlenecks despite large degree.** Let \(S=\mathbb N\), again \(c_i=2^{-i}\). Give each diagonal strength \(w(i,i)=1/c_i\) so that the contribution to every d is 1, and add off-diagonal strengths \(w(i,j)=1/(ij)\) for \(i\ne j\). Then \(1\le d(i)\le2\). The graph is irreducible. However \(F_i=1_{\{i\}}\) has \(\mathcal E_w(F_i)\le c_i/i\) while \(\operatorname{Var}_\pi F_i=c_i(1-c_i)\), so \(\lambda_w=0\). All angular profiles may be isotropic and masses equal. Equation (49) proves zero Boltzmann gap: arbitrarily weak interspecies energy equilibration persists despite fast same-species equilibration. This example uses unbounded w on diagonal but bounded total degree, fully permitted by (1). Together the two examples distinguish the microscopic-rate obstruction and the macroscopic collision-network obstruction.

The direct [1] assumptions for finite families also allow angular nondegeneracy only in same-species kernels, arbitrary nonuniform mass ratios and arbitrarily weak pair parameters. Our infinite-species result uses the quantitative overlap and mass interval explicitly and does not claim a uniform extension without appropriate hypotheses. It proves an iff criterion within that class even when pair strengths are substantially nonuniform, and handles disconnected and inactive species via their actual kernel. It neither asserts the nonlinear infinite-species Cauchy theory nor derives a spatially inhomogeneous hypocoercive gap: adding transport requires separate estimates involving the species-wise concentration fields. The finite-species compactness and coercivity theory [1]–[2] and newer finite/polyatomic/reactive mixture work remain antecedents. The proof above uses elementary Gaussian chaos invariance, angular rotation, bounded collision frequencies and the closed form method rather than assuming an existing infinite-mixture limit.

## References and exact source scope

[1] M. Briant and E. S. Daus, *The Boltzmann equation for a multi-species mixture close to global equilibrium*, arXiv:1601.00326v3, 29 June 2016, https://arxiv.org/pdf/1601.00326v3 . Actual hypotheses (H1)–(H4), source physical elastic collision law (1.2), velocity form (3.9), Theorem 3.3 and Lemmas 3.4–3.5, and Remark 3.7(2), printed p.19. The finite-species result and the explicit infinitely-many-species question are credited.

[2] E. S. Daus, A. Jüngel, C. Mouhot and N. Zamponi, *Hypocoercivity for a linearized multispecies Boltzmann system*, arXiv:1504.05416, https://arxiv.org/abs/1504.05416 , SIAM Journal on Mathematical Analysis, DOI 10.1137/15M1017934. Finite same-mass multispecies collision-gap theory is credited.

[3] A. Bondesan and B. Q. Tang, *Explicit spectral gap estimates for the linearized Boltzmann operator modeling reactive gaseous mixtures*, SIAM Journal on Mathematical Analysis, DOI 10.1137/24M1702763, https://epubs.siam.org/doi/full/10.1137/24M1702763 . Recent adjacent finite reactive-mixture estimates, not an infinite-species network criterion.

[4] R. J. Alonso, M. Čolić and I. M. Gamba, *The Cauchy problem for Boltzmann bi-linear systems: the mixing of monatomic and polyatomic gases*, Journal of Statistical Physics 191 (2024), 9, DOI 10.1007/s10955-023-03221-4, https://link.springer.com/article/10.1007/s10955-023-03221-4 . Continuous internal energy within a polyatomic species is distinct from the arbitrary continuum of labels here.

Current focused searches of the actual [1] named question, infinite/countable/continuum species spectral gap, cross-only coercivity and collision-network conditions found the cited finite-species and continuous-internal-energy antecedents, not the precise infinite-species theorem or graph iff criterion above. An own-repository broad author/semantic search and raw WRS/AIRR title/semantic checks likewise found no corresponding entry. This scope gate is not a certainty of historical priority; it explicitly distinguishes the already established finite multispecies theory from the uniform cross-pair argument and countable/continuum network result. Independent mathematical and source audits requested before release.
