# Entropic B-theorem beyond convexity: exact rank-polytope gradients, graded limit laws, and sharp all-order Gaussian curvature

Blake Stone — January 1, 2027

## Abstract

The recent entropic B-theorem of Liu, Lu, Sun, and Yang establishes convexity of the Rényi entropy of independently dilated log-concave sums. We identify its global affine directions and exact Fenchel domain as the image-subspace rank base polytope, and establish graded limit laws with exponential total-variation and entropy rates. For smooth independent inputs with globally bounded Hessians \(\mu I\le D^2V_i\le MI\), we prove the sharp order-independent Gaussian Hessian comparison with coefficient \(\mu/M\), including min-entropy. This gives the exact Hessian kernel and a global entropy-gradient diffeomorphism at every order. The key is to retain two positive deficits in the source's conditional Stein-kernel square completion and the escort Fisher term. We use the source convexity and conditional identities as inputs; local strict curvature for arbitrary nonsmooth laws is not asserted.

## 1. Source and statements

Let \(X_i\in\mathbb R^{d_i}\), \(1\le i\le k\), be independent random vectors with full-dimensional log-concave probability densities. Let \(L_i:\mathbb R^{d_i}\to\mathbb R^n\) be linear maps, possibly noninjective or zero, such that their image subspaces \(E_i=\operatorname{im}L_i\) span \(\mathbb R^n\). Put \(D=\sum_i d_i\), \(X=(X_1,\ldots,X_k)\in\mathbb R^D\), and define
\[
 L_t=[e^{t_1}L_1\ \cdots\ e^{t_k}L_k],\qquad
 Z_t=L_t X,\qquad
 H_p(t)=h_p(Z_t),\qquad t\in\mathbb R^k.
\tag{1}
\]
All \(L_t\) are surjective. The Rényi differential entropy of a density \(\rho\) is
\[
 h_p(\rho)=\frac{\log\int \rho^p}{1-p}\quad(0<p<\infty,\ p\ne1),\qquad
 h_1(\rho)=-\int\rho\log\rho,\qquad
 h_\infty(\rho)=-\log\|\rho\|_\infty .
\tag{2}
\]
The intrinsic Euclidean measure is used for any relative random vector in a lower-dimensional linear subspace. For the deterministic vector in the zero-dimensional space take entropy zero. The densities in (1) and all nonzero-dimensional graded factors below are log-concave, bounded, and exponentially decreasing at infinity. All the displayed entropies are well-defined and finite.

Liu–Lu–Sun–Yang [1, arXiv:2612.29265v2, December 30, 2026, Theorem 6.1] prove \(H_p\) convex for all \(0<p\le\infty\) under exactly these hypotheses (with no symmetry requirement). They also establish the smooth second-variation lower bound used in §6 below. Pandis [2, Theorem 2.8, Proposition 2.10] independently proves the integer-order and infinite-order convexity in a corresponding symmetric setting (order two needs no symmetry), and approximate convexity at other orders \(p\ge1\). These convexity theorems are not new here.

Define the normalized submodular rank function and its base polytope
\[
 r(S)=\dim\sum_{i\in S}E_i,\qquad
 \mathcal B=\{x\in\mathbb R^k:\ x([k])=n,\ x(S)\le r(S)\text{ for every }S\subseteq[k]\}.
\tag{3}
\]
Here \(x(S)=\sum_{i\in S}x_i\) and \(r(\varnothing)=0\). Define the support function \(\sigma_{\mathcal B}(t)=\max_{x\in\mathcal B}t\cdot x\) and the subspace
\[
 \mathcal L=\operatorname{span}(\mathcal B-\mathcal B)^\perp .
\tag{4}
\]
Thus \(\mathcal L\) consists of directions on which the support function has the same directional slope from both ends, not generally the zero-slope directions. The base can have lower affine dimension, e.g. when the subspaces form a direct sum or some \(L_i=0\).

**Theorem A (global recession, dual domain, affine directions).** For every fixed \(p\in(0,\infty]\),
\[
 |H_p(t)-\sigma_{\mathcal B}(t)|\le C_p\qquad(t\in\mathbb R^k).
\tag{5}
\]
Here \(C_p<\infty\) can depend on the given distributions and maps but not on \(t\). Consequently the positive recession function of \(H_p\) equals \(\sigma_{\mathcal B}\), and its Fenchel conjugate has exact effective domain
\[
 \operatorname{dom}H_p^*=\mathcal B,\qquad
 H_p^*(y)=\sup_t\{y\cdot t-H_p(t)\}.
\tag{6}
\]
It is bounded above and below on this entire (closed) polytope. Every subgradient of \(H_p\) belongs to \(\mathcal B\), and every \(y\in\operatorname{ri}\mathcal B\) is attained as a subgradient at some finite \(t\). These assertions use the source convexity theorem.

For any \(b\in\mathbb R^k\) the function \(s\mapsto H_p(t+s b)\) is affine on all of \(\mathbb R\), for one (equivalently every) basepoint \(t\), if and only if \(b\in\mathcal L\). In geometric terms, if its distinct levels are \(\beta_1>\cdots>\beta_m\) and
\[
 F_j=\sum_{i:b_i=\beta_j}E_i ,
\tag{7}
\]
this is equivalent to \(F_1,\ldots,F_m\) forming a direct sum of \(\mathbb R^n\), allowing zero spaces. The classification is independent of the entropy order. It concerns whole affine lines; for nonsmooth inputs, affinity on shorter intervals may occur along other directions.

The recession bound (5) has the classical covariance/logdet route described in §4; the graded limit constants and rates below are additional.

**Theorem B (directional graded limit, quantitative).** Fix \(t^0\in\mathbb R^k\) and \(b\in\mathbb R^k\) with the distinct levels and groups in (7). Form the filtration and orthogonal grades
\[
 W_j=F_1+\cdots+F_j,\quad W_0=0,\qquad
 V_j=W_j\cap W_{j-1}^{\perp}.
\tag{8}
\]
Write \(P_j\) for orthogonal projection to \(V_j\), \(n_j=\dim V_j\), and
\[
 T_s=\sum_{j=1}^m e^{-s\beta_j}P_j,\qquad
 Y_j=\sum_{i:b_i=\beta_j} e^{t_i^0} P_j L_iX_i,\qquad
 Y=\sum_{j=1}^m Y_j .
\tag{9}
\]
The spaces \(V_j\) are mutually orthogonal and span \(\mathbb R^n\), the nonzero \(Y_j\) have full relative-dimensional log-concave densities in them, and the grade vectors are independent. Under the natural coupling,
\[
 T_s Z_{t^0+s b}\longrightarrow Y\quad\text{almost surely as }s\to+\infty .
\tag{10}
\]
If \(m>1\) and \(\delta=\min_{j<m}(\beta_j-\beta_{j+1})>0\), then the convergence of the full normalized laws has rate
\[
 d_{\mathrm{TV}}\big(\mathcal L(T_s Z_{t^0+s b}),\mathcal L(Y)\big)
 \le C e^{-s\delta}.
\tag{11}
\]
Here \(\mathcal L(\cdot)\) in (11) denotes probability law, not the subspace (4). The entropy expansion for every \(0<p\le\infty\) is
\[
 H_p(t^0+s b)
  =s\,\sigma_{\mathcal B}(b)+\sum_{j=1}^m h_p(Y_j)
     +O(e^{-\theta_p s\delta}),
\tag{12}
\]
where one may take \(\theta_p=1\) for \(1<p<\infty\), any fixed \(0<\theta_p<\min(p,1)\) for \(0<p\le1\), and \(\theta_\infty=1/(n+1)\). Constants may depend on the fixed data and order; the rates are upper bounds, not claimed optimal. If there is only one level, the normalized law is exactly constant, and (12) is an exact equality without error. The assertion for \(s\to-\infty\) is obtained by replacing \(b\) by \(-b\), and uses the opposite filtration. The rates retain validity uniformly when \(t^0\) varies in a fixed compact set with the direction \(b\) held fixed.

**Theorem C (sharp all-order Hessian comparison and gradient inversion).** Suppose the independent densities have smooth potentials \(e^{-V_i}\) satisfying globally
\[
 \mu I\le D^2V_i(x)\le M I,\qquad 0<\mu\le M<\infty .
\tag{13}
\]
For every \(0<p\le\infty\), put \(\mathcal Q(t)=L_tL_t^{\mathsf T}\), \(\Phi(t)=\tfrac12\log\det\mathcal Q(t)\), and \(B_b=\operatorname{diag}(b_iI_{d_i})_i\). The function \(H_p\) is \(C^2\) and
\[
 b^{\mathsf T}D^2H_p(t)b
 \ge\frac{2\mu}{M}\|\mathcal Q(t)^{-1/2}L_tB_bP_{\ker L_t}\|_{\mathrm{HS}}^2
 =\frac{\mu}{M}\,b^{\mathsf T}D^2\Phi(t)b .
\tag{14}
\]
The coefficient \(\mu/M\) is sharp for each prescribed pair and every order (§11). Thus \(H_p-(\mu/M)\Phi\) is convex, giving the corresponding sharp Gaussian Jensen-deficit comparison. The Hessian kernel is exactly \(\mathcal L\) at every point, with locally uniform strict convexity on \(\mathcal L^\perp\). The gradient restricts to a global \(C^1\) diffeomorphism
\[
 \nabla H_p:\mathcal L^\perp\longrightarrow\operatorname{ri}\mathcal B .
\tag{15}
\]
Interpret the zero-dimensional case as a bijection of singletons. For arbitrary nonsmooth input laws only Theorems A–B are asserted.

## 2. Elementary regularity of linear images of a fixed log-concave density

We first establish the estimates needed for the graded law and all entropy orders. Let \(f\) be a full-dimensional log-concave probability density on \(\mathbb R^D\). Choose its usual log-concave upper-semicontinuous representative. There is an interior ball \(B(x_0,r)\) on which \(f\ge c_0>0\). Also there are finite \(C,c>0\) with \(f(x)\le C e^{-c|x|}\). For reference, these elementary facts follow from continuity of \(\log f\) in the interior of its convex essential support. The midpoint of \(x\) and the interior ball gives a fixed-volume set on which \(f\ge\sqrt{c_0 f(x)}\), bounding \(f\) above. The superlevel \(\{f\ge c_0/2\}\) is bounded: otherwise the convex hull of a point in it and the interior ball has unbounded volume while the superlevel has volume at most \(2/c_0\). Along any ray from \(x_0\), log-concavity from \(x_0\) to the first guaranteed exterior-radius level then gives exponential decay; changing constants absorbs the translation. This is also the standard estimate in [1, Lemma 2.1].

### 2.1. Linear total-variation continuity with a quantitative rate

**Lemma.** For a fixed such \(f\), there exists a finite constant \(C_f\) such that for any real invertible \(D\times D\) matrix \(M_0\) sufficiently close to the identity,
\[
 \|\mathcal L(M_0X)-\mathcal L(X)\|_{\mathrm{TV}}
 \le C_f\|M_0-I\|,\qquad X\sim f .
\tag{16}
\]
Consequently if \(A:\mathbb R^D\to\mathbb R^n\) is a fixed surjective linear map and \(A'\) is close to \(A\), then
\[
 \|\mathcal L(A'X)-\mathcal L(AX)\|_{\mathrm{TV}}
 \le C_{f,A}\|A'-A\|.
\tag{17}
\]
We use the convention \(\|\mu-\nu\|_{\mathrm{TV}}=\frac12\int|f_\mu-f_\nu|\) for densities; changing the convention just changes constants.

**Proof.** We first verify the weighted bounded-variation estimate
\[
 \int_{\mathbb R^D}(1+|x|)\,d|Df|(x)<\infty .
\tag{18}
\]
The superlevel sets \(K_u=\{f>u\}\), \(0<u<\|f\|_\infty\), are convex and lie in the Euclidean ball of radius \(R(u)\le c^{-1}\log(C/u)\), by the exponential bound (enlarge \(C\) if needed to keep this bound positive). Their perimeters are bounded by that of the enclosing ball, by monotonicity of perimeter for convex bodies; in dimension one the bound is \(2\). Levels of zero volume make no contribution. Integrating the layer-cake identity \(f=\int_0^{\|f\|_\infty}\mathbf 1_{K_u}\,du\) in distributions and using the finite perimeter measures of these convex sets gives (18), since
\[
 \int_0^{\|f\|_\infty}(1+R(u))\,\operatorname{Per}(K_u)\,du
 \le C'\int_0^{\|f\|_\infty}(1+\log(C/u))^D\,du<\infty.
\]
This is the elementary BV layer-cake/coarea estimate; it includes possible density jumps at support boundaries.

Write \(M_0=I+E\) with \(\|E\|\le 1/2\). Let \(f_\varepsilon=f*\eta_\varepsilon\) with a smooth compactly supported approximate identity. Its weighted gradient integral \(\int(1+|x|)|\nabla f_\varepsilon(x)|\,dx\) is bounded uniformly for \(0<\varepsilon\le1\) by (18), since \(\nabla f_\varepsilon=Df*\eta_\varepsilon\) and the displacement in the convolution is bounded by \(\varepsilon\). Set \(M_\theta=I+\theta E\) for \(0\le\theta\le1\), a uniformly invertible path. By the fundamental theorem of calculus, Fubini, and \(y=M_\theta x\),
\[
 \begin{aligned}
 \int|f_\varepsilon(M_0x)-f_\varepsilon(x)|\,dx
 &\le\int_0^1\int|\nabla f_\varepsilon(M_\theta x)|\,|E x|\,dx\,d\theta\\
 &\le C_D\|E\|\int |y|\,|\nabla f_\varepsilon(y)|\,dy
 \le C_f'\|E\|.
 \end{aligned}
\tag{19}
\]
Since \(f_\varepsilon\to f\) in \(L^1\), and composition with the fixed invertible \(M_0\) preserves \(L^1\) convergence with a determinant factor, (19) passes to \(f\). The density of \(M_0X\) is \(|\det M_0|^{-1}f(M_0^{-1}y)\). Changing variables \(y=M_0x\) and using \(\big||\det M_0|-1\big|\le C_D\|E\|\) and the bounded inverse determinant gives (16).

For (17) let \(A^+=A^{\mathsf T}(AA^{\mathsf T})^{-1}\), so \(AA^+=I\) on the output. Then \(A'=A(I+A^+(A'-A))\), where the matrix on the right is invertible near the identity for \(\|A'-A\|\) small. Total variation contracts under the measurable map \(A\), so applying (16) gives (17). Constants in this estimate are uniform over \(A\) in a compact family of surjective maps, since \(\|A^+\|\) stays bounded. \(\square\)

### 2.2. Uniform density bounds and entropy continuity (including \(p=\infty\))

Suppose \(A\) ranges in a compact family \(\mathcal K\) of surjective linear maps from \(\mathbb R^D\) to \(\mathbb R^n\). The maximum operator norm and inverse positive singular values are bounded uniformly. The density \(\rho_A\) of \(AX\) is log-concave by Prékopa's theorem and the affine-fiber formula
\[
 \rho_A(y)=\frac1{\sqrt{\det(AA^{\mathsf T})}}
  \int_{\ker A} f(A^+ y+u)\,d\lambda_{\ker A}(u).
\tag{20}
\]
The formula follows by the orthogonal decomposition into \(\ker A\) and its orthogonal complement; the restriction to the latter has absolute Jacobian \(\sqrt{\det(AA^{\mathsf T})}\). If \(D=n\), the integral over the zero space has unit mass, as usual.

Because \(A^+y\perp u\), and \(|A^+y|\ge |y|/\|A\|\), the exponential input bound integrated in (20) gives a common bound
\[
 \rho_A(y)\le C_1 e^{-c_1|y|}.
\tag{21}
\]
There is also a uniformly positive lower bound on a ball of fixed radius centered at \(Ax_0\). Indeed for \(y\) with \(|y-Ax_0|\le r/(2\sup_{\mathcal K}\|A^+\|)\), the fiber contains \(x_0+A^+(y-Ax_0)+u\) for all \(u\in\ker A\) with \(|u|\le r/2\), within the input ball \(B(x_0,r)\). Integrating \(f\ge c_0\) on this fiber ball and using the uniform determinant bound in (20) gives the claimed lower bound. The zero-dimensional fiber case also works. These facts show that all \(h_p(AX)\), for a fixed \(p>0\) or \(p=\infty\), are uniformly bounded above and below: use (21) for upper integrability and the positive ball for a lower bound on \(\int\rho_A^p\) and on the essential supremum, and for Shannon entropy use \(|u\log u|\le C_\gamma u^\gamma\) on the bounded range \(0\le u\le C_1\) with \(0<\gamma<1\).

We need quantitative continuity for \(A,A'\) close, in particular near one fixed surjective limit. Put \(d_1=\int|\rho_A-\rho_{A'}|\), which is \(O(\|A-A'\|)\) by (17). For \(1<p<\infty\), \(|a^p-b^p|\le p C_1^{p-1}|a-b|\) yields a difference \(O(d_1)\) in the integrals in (2); their positive lower bound just proved gives the same entropy bound. For \(0<p<1\), \(|a^p-b^p|\le|a-b|^p\). For \(0<\theta<p\), Hölder gives
\[
 \int|\rho_A-\rho_{A'}|^p
 \le d_1^\theta
 \left(\int|\rho_A-\rho_{A'}|^{(p-\theta)/(1-\theta)}\right)^{1-\theta}
 \le C d_1^\theta
\tag{22}
\]
by the common envelope (21). Taking logarithms of the positive moment integrals gives the same rate for \(h_p\). For Shannon \(p=1\), the function \(u\log u\) is Hölder of every exponent \(0<\gamma<1\) on the bounded range; apply (22) with \(\gamma\) in place of \(p\) and any \(0<\theta<\gamma\). Thus the stated rates for finite orders hold.

For order infinity, here is an explicit modulus using the log-concavity rather than assuming uniform convergence of densities. For nearby \(A,A'\) near a fixed full-rank limit, their uniformly positive balls just established have a common fixed-radius subball \(B_*\) (their centers \(Ax_0,A'x_0\) become arbitrarily close). This also works uniformly near any of the compact family, by restricting the closeness accordingly. Write \(\rho,\rho'\) for the two upper-semicontinuous log-concave versions, with essential maxima \(M_1,M_2\) bounded between common positive constants and \(C_1\). Let \(M_1=M_2+\varepsilon\), \(\varepsilon>0\); interchange labels if necessary. Pick \(x\) with \(\rho(x)\ge M_1-\varepsilon/4\) and have \(\rho\ge c_*>0\) on \(B_*\). For \(y\in B_*\) log-concavity gives
\[
 \rho((1-\tau)x+\tau y)\ge (M_1-\varepsilon/4)^{1-\tau}c_*^\tau
 \ge M_1-\varepsilon/4-C_2\tau,\qquad 0\le\tau\le1,
\tag{23}
\]
where \(C_2\) is uniform by the common upper and positive lower bounds on the quantities. Choose \(\tau=c_2\varepsilon\) with positive \(c_2\) small enough that \(\tau\le1\) (since \(\varepsilon\le C_1\)) and \(C_2\tau\le\varepsilon/4\). On the image ball of radius proportional to \(\varepsilon\), the density \(\rho\) is at least \(M_2+\varepsilon/2\), whereas \(\rho'\le M_2\) almost everywhere. Hence \(d_1\ge c_3\varepsilon^{n+1}\). This proves
\[
 |h_\infty(\rho_A)-h_\infty(\rho_{A'})|
 \le C d_1^{1/(n+1)}.
\tag{24}
\]
The argument needs only an approximate maximizing point and uses essential maxima and a positive ball; no differentiability of the density is used. It remains valid when maxima occur at a support boundary. The constants in (21)–(24) are uniform over nearby maps in a compact full-rank family.

## 3. Graded directional limit law and exact entropy constants

Fix \(t^0,b\) and the grading (7)–(9). For an input index \(i\) with \(b_i=\beta_j\), we have \(E_i\subseteq W_j\) and hence \(P_hL_i=0\) for \(h>j\). Thus the \(i\)-th block of the normalized joint map \(A_s=T_s L_{t^0+s b}\) is
\[
 e^{t_i^0}\sum_{h\le j} e^{-s(\beta_h-\beta_j)}P_h L_i
 \ \longrightarrow\ e^{t_i^0}P_jL_i.
\tag{25}
\]
All off-level terms are \(O(e^{-s\delta})\) in operator norm if \(m>1\); if \(m=1\), there are none. With \(A_\infty\) denoting the limiting block map, \(A_\infty X=Y\) in (9), and (25) gives almost sure convergence under the fixed joint input law.

For each \(j\), the projections to \(V_j\) of the subspaces \(E_i\) with \(b_i=\beta_j\) span \(V_j\): this is exactly the projection of \(W_j=W_{j-1}+F_j\) to the orthogonal complement of \(W_{j-1}\) in \(W_j\). Thus \(A_\infty\) is surjective, and the grade vector of positive dimension has a log-concave full-relative density by the linear-image formula. The groups use disjoint collections of independent inputs, so the grade vectors are independent. Apply the linear-map TV estimate (17) to \(A_s,A_\infty\) to obtain (11). Uniformity for \(t^0\) in compact sets follows because \(A_\infty(t^0)\) is a compact full-rank family (the spanning argument holds for every \(t^0\)), and the norm error in (25) has uniform constant there.

The entropy continuity results of §2.2 now give
\[
 h_p(A_sX)=h_p(A_\infty X)+O(e^{-\theta_p s\delta}).
\tag{26}
\]
Because the grade vectors are independent on orthogonal subspaces whose direct sum is the ambient space, (2) gives exact entropy additivity:
\[
 h_p(A_\infty X)=\sum_j h_p(Y_j)
\tag{27}
\]
for every \(p>0\), including \(p=1,\infty\) and zero grades. For finite orders use product integrals (or the independent Shannon variables), and for infinite order the essential supremum of a product density is the product of its essential suprema. Finally \(T_s\) has determinant \(\exp(-s\sum_j\beta_j n_j)\). The linear-change rule \(h_p(TZ)=h_p(Z)+\log|\det T|\), valid for every one of the orders (2), yields
\[
 H_p(t^0+s b)
 =s\sum_j\beta_j n_j+\sum_j h_p(Y_j)
   +O(e^{-\theta_p s\delta}).
\tag{28}
\]
The leading coefficient is \(\sigma_{\mathcal B}(b)\) by the greedy rank calculation below. This proves Theorem B with the announced rates, including \(p=\infty\) without any smooth input or density convergence assumption beyond the proved TV and envelope bounds.

## 4. Uniform rank-polytope support law

The rank function \(r\) of (3) is nondecreasing and submodular. For submodularity, the dimension identity for the spans of two index sets, and the inclusion of the span of their intersection in the intersection of their spans, give \(r(A)+r(B)\ge r(A\cup B)+r(A\cap B)\). The base polytope in (3) is bounded, since for each coordinate \(n-r([k]\setminus\{i\})\le x_i\le r(\{i\})\). It is nonempty by the following standard greedy vectors.

Let \(\pi\) be any permutation with \(t_{\pi(1)}\ge\cdots\ge t_{\pi(k)}\). Write \(S_j=\{\pi(1),\ldots,\pi(j)\}\) and \(g_{\pi(j)}=r(S_j)-r(S_{j-1})\). Submodularity in diminishing returns form implies \(g(T)\le r(T)\) for every set \(T\): when summing the increments \(g_{\pi(j)}\) with \(\pi(j)\in T\), replace the preceding set \(S_{j-1}\) by its subset \(T\cap S_{j-1}\), which only increases the increment, and then telescope. Also \(g([k])=n\). Hence \(g\in\mathcal B\). For any \(x\in\mathcal B\), Abel summation gives
\[
 t\cdot x=n t_{\pi(k)}
     +\sum_{j<k}(t_{\pi(j)}-t_{\pi(j+1)})x(S_j)
 \le n t_{\pi(k)}
     +\sum_{j<k}(t_{\pi(j)}-t_{\pi(j+1)})r(S_j)
 =t\cdot g .
\tag{29}
\]
Thus the support function is
\[
 \sigma_{\mathcal B}(t)=\sum_{j=1}^k
 t_{\pi(j)}[r(S_j)-r(S_{j-1})].
\tag{30}
\]
Ties in the ordering do not matter. Grouping equal entries of \(b\) in this expression gives exactly \(\sum_j\beta_j n_j\) in (28).

To obtain the uniform bound, repeat the grading construction for the sorted single indices of \(t\), now setting
\[
 W_j=\sum_{h\le j}E_{\pi(h)},\quad
 V_j=W_j\cap W_{j-1}^{\perp},\quad
 T(t)=\sum_j e^{-t_{\pi(j)}}P_j .
\]
Then the normalized map \(A(t)=T(t)L_t\) has blocks
\[
 A(t)_{\pi(h)}
 =\sum_{j\le h} e^{t_{\pi(h)}-t_{\pi(j)}}P_jL_{\pi(h)}.
\tag{31}
\]
For a fixed permutation, all displayed scalar coefficients lie in \((0,1]\), and the diagonal terms \(j=h\) have coefficient one. The closure of this matrix family is compact. Every map in the closure is surjective: if \(\sum_j y_j\) with \(y_j\in V_j\) is orthogonal to the range, first the block \(\pi(1)\) forces \(y_1=0\), because \(P_1L_{\pi(1)}\) spans \(V_1\). Inductively, using \(y_1=\cdots=y_{h-1}=0\), the block \(\pi(h)\) forces \(y_h=0\) because \(P_hL_{\pi(h)}\) spans \(V_h\). Zero grades cause no restriction and are harmless. This proves full rank for every matrix with the limiting triangular form, without needing the scalar ratios to satisfy a special algebraic identity. The finitely many permutations therefore give one compact full-rank family covering all normalized maps \(A(t)\).

The uniform entropy bounds of §2.2 apply to \(h_p(A(t)X)\). Also \(\log|\det T(t)|=-\sum_j t_{\pi(j)}\dim V_j=-\sigma_{\mathcal B}(t)\) by (30). It follows that
\[
 H_p(t)-\sigma_{\mathcal B}(t)=h_p(A(t)X)
\tag{32}
\]
is bounded uniformly over all \(t\in\mathbb R^k\). This proves (5).

The uniform bound (5) also follows from classical fixed-dimensional log-concave entropy/covariance bounds [4,5] and Cauchy–Binet expansion of the independent-sum covariance determinant: the maximal exponent in that positive sum of squared column-basis determinants is precisely twice the greedy rank support (30). We explicitly credit this alternate recession argument; the triangular normalization above additionally supplies the distribution limits and exact constants.

## 5. Exact Fenchel domain and affine directions

Take \(p\) fixed and use the convexity of \(H_p\) from [1, Theorem 6.1]. It is finite on all \(\mathbb R^k\), hence continuous. From (5) there is a finite \(C_p\) with \(\sigma_{\mathcal B}-C_p\le H_p\le\sigma_{\mathcal B}+C_p\). For \(y\in\mathcal B\), every \(t\) obeys \(y\cdot t-\sigma_{\mathcal B}(t)\le0\), so \(H_p^*(y)\le C_p\), and \(t=0\) gives \(H_p^*(y)\ge-H_p(0)\). For \(y\notin\mathcal B\), a real separating vector \(u\) has \(y\cdot u>\sigma_{\mathcal B}(u)\). Letting \(t=s u\), \(s\to+\infty\), and using the upper side of (5), the conjugate objective tends to infinity. This proves exact effective domain (6), including its boundary, and the uniform bounds on it. For any subgradient at a finite \(t\), the conjugate objective has finite supremum attained at that \(t\), so the subgradient lies in \(\mathcal B\). The same uniform estimate immediately implies the recession limit
\[
 \lim_{s\to+\infty}\frac{H_p(t+s b)-H_p(t)}{s}=\sigma_{\mathcal B}(b)
\tag{33}
\]
for every fixed \(t,b\).

For \(u\in\mathcal L\), all \(x\in\mathcal B\) have the same \(x\cdot u=a(u)\); thus \(\sigma_{\mathcal B}(t+s u)=\sigma_{\mathcal B}(t)+s a(u)\) for all real \(s\). By (5), the convex function \(s\mapsto H_p(t+s u)-s a(u)\) is bounded above on the entire real line, so it is constant. Therefore
\[
 H_p(t+u)=H_p(t)+a(u)
 \qquad(t\in\mathbb R^k,\ u\in\mathcal L).
\tag{34}
\]
Conversely if \(H_p(t+s b)\) is affine on the entire line, its positive-end slope is \(\sigma_{\mathcal B}(b)\) and its negative-end slope is \(-\sigma_{\mathcal B}(-b)\) by (33). Their equality implies \(x\cdot b\) is constant on \(\mathcal B\), so \(b\in\mathcal L\). This proves the whole-line characterization independent of \(p\).

To translate this into subspace geometry, let the levels of \(b\) and \(F_j\) be as in (7), \(W_j\) as in (8), and \(W_{>j}=F_{j+1}+\cdots+F_m\). Applying (29) to \(b\) and to \(-b\) in the opposite order gives the exact width
\[
 \sigma_{\mathcal B}(b)+\sigma_{\mathcal B}(-b)
 =\sum_{j<m}(\beta_j-\beta_{j+1})
  [\dim W_j+\dim W_{>j}-n]
 =\sum_{j<m}(\beta_j-\beta_{j+1})\dim(W_j\cap W_{>j}).
\tag{35}
\]
The last equality uses \(W_j+W_{>j}=\mathbb R^n\). All weights are strictly positive, so \(b\in\mathcal L\) precisely when every such cut has zero intersection. This is equivalent to all \(F_j\) forming a direct sum. Indeed in any relation \(\sum_j f_j=0\) with \(f_j\in F_j\), each partial sum belongs to both \(W_j\) and \(W_{>j}\); if these intersections vanish every partial sum is zero, and then every \(f_j=0\). Conversely for a direct sum all the cut intersections are zero. This includes the one-level and zero-space cases.

Finally take any \(y\in\operatorname{ri}\mathcal B\). The function \(t\mapsto H_p(t)-y\cdot t\) is invariant under \(\mathcal L\) by (34). Since the affine direction of \(\mathcal B\) is \(\mathcal L^\perp\), there is \(r_y>0\) such that \(y+r_yB_{\mathcal L^\perp}\subset\mathcal B\) if this subspace has positive dimension. Consequently for \(t\in\mathcal L^\perp\),
\[
 H_p(t)-y\cdot t\ge \sigma_{\mathcal B-y}(t)-C_p
                          \ge r_y|t|-C_p .
\]
It attains a minimum on that subspace by continuity and coercivity, hence globally by invariance. If the subspace is zero, any point is a minimum after removal of its prescribed affine part. Thus \(y\in\partial H_p(t)\) at some finite \(t\). This proves all of Theorem A.

## 6. Conditional setup and notation from the source

Fix \(t,b\), abbreviate \(L=L_t\), \(B=B_b\), \(\mathcal Q=LL^{\mathsf T}\), and set \(Z_s=Le^{sB}X\). We work at \(s=0\) and use the source notation at each output \(z\). Let \(\rho=\rho_0\), \(\phi=-\log\rho\), \(g=\nabla\phi\), \(\mathcal H=D^2\phi\). Write
\[
 v(z)=\mathbb E[LBX\mid LX=z],\qquad
 a(z)=\mathbb E[LB^2X\mid LX=z],\qquad
 \mathcal C(z)=\operatorname{Cov}(LBX\mid LX=z),
\]
and \(u=\operatorname{div}v\), \(G=\operatorname{div}a-\operatorname{tr}((Dv)^2)+\operatorname{tr}(\mathcal C\mathcal H)\), \(R=\operatorname{div}(\operatorname{div}\mathcal C)\). This uses their §6.2 definitions. Let \(\nu_p\) be the probability density \(\rho^p/\int\rho^p\) for \(0<p<\infty\); \(\mathbb E_p,\operatorname{Var}_p\) refer to this escort density. Source Lemma 6.4 equation (6.5) gives
\[
 H_p''=\mathbb E_pG+
       (1-p)\left(\frac1p\mathbb E_pR+\operatorname{Var}_p u\right)
 \qquad(0<p<\infty).
\tag{36}
\]
Here \(H_p''\) is the derivative in direction \(b\) at the fixed basepoint.

Let \(T\) be an orthonormal column basis of \(\ker L\) (dimension \(\ell=D-n\)), so \(TT^{\mathsf T}=P_{\ker L}\). If \(\ell=0\), \(L\) is invertible, the entropy is exactly affine along every scale direction by linear change of variables, and the displayed right side of (14) is zero. In that case all image spaces form a direct sum, the rank base is a singleton, and the theorem is immediate. Hence below suppose \(\ell>0\).

The following fixed nonnegative number appears repeatedly:
\[
 \delta_b=\frac{\mu}{M}
       \|P_{(\ker L)^\perp}BT\|_{\mathrm{HS}}^2
 =\frac{\mu}{M}\operatorname{tr}(\mathcal Q^{-1}LBP_{\ker L}BL^{\mathsf T}).
\tag{37}
\]
The equality uses \(P_{(\ker L)^\perp}=L^{\mathsf T}\mathcal Q^{-1}L\) and \(TT^{\mathsf T}=P_{\ker L}\).

At a fixed output \(z\), as in source Lemma 6.5 Step 1, tilt the joint potential by the affine function \(-g(z)\cdot Lx\) and a normalizing constant. This preserves its product form, Hessian bounds, its conditional law on the given fiber, its conditional velocity and acceleration maps and their derivatives at \(s=0\), and the output Hessian. It sets the output score at this fixed point to zero. The pointwise quantities \(G,R,\mathcal H,\nabla u\) in the two comparisons below are unchanged, as the source explicitly observes on printed p.47. Thus we may use the source identities at that point under the assumption \(g(z)=0\). The tilt can be different at different output points; the inequalities we derive are pointwise, so no derivative of this point-dependent choice is taken.

Write \(\bar x=\mathbb E_z X\) on this fiber, and parametrize \(X=\bar x+TY\), where \(Y\) has centered smooth density \(e^{-U(y)}\) on \(\mathbb R^\ell\), \(U(y)=V(\bar x+Ty)+\mathrm{constant}\) for the tilted potential. Its Hessian
\[
 H_U=T^{\mathsf T}H_V T,\qquad H_V=D^2V(\bar x+Ty)
\]
obeys the same (13). Conditional Gaussian tails follow from the lower Hessian bound. The conditional mean and score identity source (6.9) gives \(\mathbb E_z\nabla V(X)=0\).

The source constructs a symmetric positive definite matrix-valued Stein kernel \(\tau(Y)\) for this centered smooth strongly log-concave law using moment coordinates in §3.1. The kernel is bounded above by \(\mu^{-1}I\) under the lower Hessian bound (the source states \(0<\tau\le a^{-1}I\) for its lower Hessian constant \(a\)), and satisfies their Eq. (3.10) integration-by-parts identity. In particular
\[
 \mathbb E_z\tau(Y)=\operatorname{Cov}_z(Y).
\tag{38}
\]
For the latter, take linear coordinate functions in the Stein identity, extending the test class by cutoff using Gaussian tails and the kernel's boundedness (or use the stated integration-by-parts identity directly for linear functions). All terms below are integrable: \(D^2U,D^2V\) are bounded, \(H_U^{-1}\) is bounded, and \(\tau\) is bounded. We use no pointwise *lower* bound on the Stein kernel.

The elementary conditional Fisher-information identity gives
\[
 \operatorname{Cov}_z(Y)\ge M^{-1} I .
\tag{39}
\]
Indeed for every unit fiber vector \(w\),
\(\mathbb E_z[(w\cdot Y)(w\cdot\nabla U(Y))]=1\) and
\(\mathbb E_z(w\cdot\nabla U(Y))^2=\mathbb E_z[w^{\mathsf T}H_Uw]\le M\).
Cauchy–Schwarz proves the scalar variance lower bound, hence (39). These integrations by parts are valid by the conditional Gaussian tails and the linear growth of the score.

## 7. The retained conditional metric deficit

To avoid conflating the entropy order \(p\) with the various source matrices, write \(Q_0=\mathbb E_z[Y\nabla V(X)^{\mathsf T}]\) for their conditional matrix denoted \(Q\). Define the fiber vector field
\[
 F(y)=-T^{\mathsf T}B\nabla V(\bar x+Ty).
\]
The source's §6.1 quadratic functional on such vector fields is
\[
 \mathcal E_U(F)=\mathbb E_z\operatorname{tr}
      (H_U^{-1}\,D_yF\,\tau\,(D_yF)^{\mathsf T}).
\tag{40}
\]
Since \(B\) is scalar on each independent block, it commutes with the block-diagonal Hessian \(H_V\). Hence \(D_y F=-T^{\mathsf T}H_V B T\). The exact square-completion identity used on source printed p.48 reads, for every \(h\in\mathbb R^D\),
\[
 H_V[h]-
 H_U^{-1}[T^{\mathsf T}H_Vh]
 =\min_{\eta\in\mathbb R^\ell}H_V[h-T\eta].
\tag{41}
\]
Here a symmetric matrix in brackets denotes its quadratic form. This equality follows by minimizing a positive definite quadratic, with minimizing vector \(\eta=H_U^{-1}T^{\mathsf T}H_Vh\). For \(h=BTq\), \(q\in\mathbb R^\ell\), (13) now gives the strict quantitative remainder
\[
 \begin{aligned}
 q^{\mathsf T}\{T^{\mathsf T}H_VB^2T
                -(D_yF)^{\mathsf T}H_U^{-1}D_yF\}q
 &=\min_{\eta}H_V[BTq-T\eta]\\
 &\ge\mu\min_\eta |BTq-T\eta|^2
 =\mu|P_{(\ker L)^\perp}BTq|^2.
 \end{aligned}
\tag{42}
\]
The first equality uses the commutation of \(B\) and \(H_V\). In matrix order the residual is therefore at least \(\mu T^{\mathsf T}B P_{(\ker L)^\perp}BT\), a fixed positive semidefinite matrix independent of the fiber point or tilted potential.

Source equation (6.10) identifies the upper term in (40):
\[
 \operatorname{tr}((Q_0BT)^2)\le\mathcal E_U(F)
 \le\operatorname{tr}(Q_0B^2T)
 =\mathbb E_z\operatorname{tr}(\tau T^{\mathsf T}H_VB^2T)
 =\mathbb E_z[\nabla V(X)\cdot B^2X].
\tag{43}
\]
The first inequality is their Lemma 6.2 applied to \(F\). The trace identification follows from their Stein identity (3.10) applied componentwise to \(\nabla V(\bar x+Ty)\), as the source explicitly records. The tilt ensures the required \(\mathbb E_z\nabla V=0\). Define the nonnegative pointwise quantity
\[
 \mathcal D(z)=\operatorname{tr}(Q_0B^2T)-\mathcal E_U(F).
\tag{44}
\]
It is exactly the expectation of the trace of \(\tau\) times the matrix residual in (42), by (40) and (43). Positivity of \(\tau\), (38), and (39) therefore give
\[
 \begin{aligned}
 \mathcal D(z)
 &\ge\mu\,\operatorname{tr}\!\left(
    \mathbb E_z\tau(Y)\,T^{\mathsf T}B P_{(\ker L)^\perp}BT\right)\\
 &\ge \frac{\mu}{M}\,\|P_{(\ker L)^\perp}BT\|_{\mathrm{HS}}^2
 =\delta_b .
 \end{aligned}
\tag{45}
\]
Thus the upper gap in the source's (6.10) admits a uniform quantitative lower bound. This is the new retained metric remainder, and does not rely on an unproved pointwise lower estimate for the Stein kernel.

Two exact consequences follow from the source proof of Lemma 6.5 itself. Step 2 on printed p.48 gives
\[
 \operatorname{div}a-\operatorname{tr}((Dv)^2)
 =\operatorname{tr}(Q_0B^2T)-\operatorname{tr}((Q_0BT)^2)
 \ge\mathcal D(z),
\tag{46}
\]
by the first inequality in (43). Hence
\[
 G\ge\mathcal D(z)+\operatorname{tr}(\mathcal C\mathcal H).
\tag{47}
\]
Step 3 gives a **second** metric deficit in the retained form of the second inequality (6.8). In the notation on printed p.48, choose the vector \(c\) with \(Lc=v-\mathcal H^{-1}\nabla u\), and set \(h=c-BX\) on the centered conditional fiber. The exact equality in that step, before applying Lemma 6.3, is
\[
 G-R-\mathcal H^{-1}[\nabla u]
 =\mathbb E_z H_V[h]
  +\mathbb E_z[\nabla V(X)\cdot B^2X]-\operatorname{Var}_z f_0,
 \qquad f_0=\nabla V(X)\cdot h .
\]
The same application of their Lemma 6.3 gives
\[
 \operatorname{Var}_z f_0
 \le\mathbb E_z H_U^{-1}[T^{\mathsf T}H_Vh]+\mathcal E_U(F).
\]
The source then uses the completion-of-squares upper bound \(H_U^{-1}[T^{\mathsf T}H_Vh]\le H_V[h]\). Instead, retain its exact residual (41) and use (13):
\[
 \mathbb E_z\{H_V[h]-H_U^{-1}[T^{\mathsf T}H_Vh]\}
 \ge \mu\mathbb E_z|P_{(\ker L)^\perp}(c-B\bar x-BTY)|^2
 \ge \frac{\mu}{M}\|P_{(\ker L)^\perp}BT\|_{\mathrm{HS}}^2
 =\delta_b.
\]
The last inequality uses \(\mathbb E_zY=0\), which eliminates the mixed term, and (39). The choice of \(c\) is fixed at this output, so no derivative of it is taken in this conditional variance estimate. The resulting strengthened version of (48) is
\[
 G-R-\mathcal H^{-1}[\nabla u]\ge\mathcal D(z)+\delta_b\ge2\delta_b .
\tag{48}
\]
These identities and inequalities are exactly the source's Step 3 before it discards the two positive terms, with the quadratic residual now retained twice. Although \(\mathcal D(z)\) is defined through a tilt at that point, (46)–(48) are inequalities for the unchanged original pointwise quantities, and (45) is uniform in that tilt. In particular every occurrence of the right side may safely be bounded below by the constant \(\delta_b\); no differentiability or separate global integrability of a point-dependent construction is needed. The source smooth regularity and Gaussian estimates justify integrating the original quantities with respect to each escort density below.

## 8. The conditional velocity term and all finite Rényi orders

We first derive the conditional-velocity estimate. The output negative log Hessian satisfies
\[
 \mathcal H(z)\ge\mu\mathcal Q^{-1}
\]
by normalizing \(L\) to the coisometry \(\mathcal Q^{-1/2}L\) and applying Prékopa to the residual potential after subtracting \(\mu |x|^2/2\). Also the conditional velocity covariance is
\[
 \mathcal C(z)=LB T\,\operatorname{Cov}_z(Y)\, T^{\mathsf T}B L^{\mathsf T}
 \ge M^{-1}L B P_{\ker L}B L^{\mathsf T}
\]
by (39). Hence trace monotonicity for positive semidefinite matrices gives
\[
 \operatorname{tr}(\mathcal C(z)\mathcal H(z))\ge\delta_b .
\tag{49}
\]

The source's integration by parts in the proof of Theorem 6.1, printed p.49, gives exactly
\[
 \frac1p\mathbb E_p R
   =\mathbb E_p[g\cdot \operatorname{div}\mathcal C]
   =p\mathbb E_p \mathcal C[g]-\mathbb E_p\operatorname{tr}(\mathcal C\mathcal H).
\tag{50}
\]
The notation \(\mathcal C[g]\) means \(g^{\mathsf T}\mathcal C g\). We retain one more positive term here. Put \(\mathcal C_0=M^{-1}L B P_{\ker L}B L^{\mathsf T}\), so \(\mathcal C(z)\ge\mathcal C_0\) for every \(z\) by the conditional covariance estimate preceding (49). Under the escort density proportional to \(\rho^p\), integration by parts in the score \(g=\nabla\phi\), with \(\nabla\rho^p=-p\rho^p g\), gives the matrix identity
\[
 p\,\mathbb E_p[g g^{\mathsf T}]=\mathbb E_p\mathcal H .
\]
This is an ordinary coordinatewise integration by parts of \(\partial_a(g_b\rho^p)\); the Gaussian tail and polynomial score/derivative bounds from the source Lemma 6.4 guarantee integrability and vanishing cutoff terms for every \(p>0\). It follows from the marginal Hessian bound in this section that
\[
 p\mathbb E_p\mathcal C[g]
 \ge p\mathbb E_p\mathcal C_0[g]
 =\operatorname{tr}(\mathcal C_0\mathbb E_p\mathcal H)
 \ge \mu\operatorname{tr}(\mathcal C_0\mathcal Q^{-1})
 =\delta_b .
\]
For \(0<p<1\), using nonnegativity of variance, the bracket in (36) is therefore bounded below by \(\delta_b-\mathbb E_p\operatorname{tr}(\mathcal C\mathcal H)\). Insert (47), (45), and (49) to obtain the correctly signed estimate
\[
 \begin{aligned}
 H_p''&\ge\mathbb E_pG+(1-p)(\delta_b-\mathbb E_p\operatorname{tr}(\mathcal C\mathcal H))\\
 &\ge (2-p)\delta_b+p\,\mathbb E_p\operatorname{tr}(\mathcal C\mathcal H)
 \ge 2\delta_b .
 \end{aligned}
\tag{51}
\]
Here both constant lower bounds are used, and neither a covariance identity for non-Gaussian escort laws nor any symmetry assumption is imposed.

For \(p>1\), the sign of \(1-p\) in (36) is reversed. The Brascamp–Lieb variance bound, since the escort negative-log Hessian is \(p\mathcal H\), and the strengthened (48), give
\[
 p\operatorname{Var}_p u
 \le \mathbb E_p\mathcal H^{-1}[\nabla u]
 \le \mathbb E_p(G-R)-2\delta_b .
\]
Therefore
\[
 \frac1p\mathbb E_pR+\operatorname{Var}_p u
 \le \frac{\mathbb E_pG-2\delta_b}{p}.
\tag{52}
\]
Inserting this **upper** bound into (36), and using \(\mathbb E_pG\ge2\delta_b\) by (47), (45), (49), yields
\[
 H_p''\ge \frac1p\mathbb E_pG+\frac{2(p-1)}p\delta_b
 \ge 2\delta_b .
\tag{53}
\]
For \(p=1\), formula (36) gives simply \(H_1''=\mathbb E_1G\ge2\delta_b\). Equations (51)–(53) establish the same order-independent curvature lower bound for every finite order, using both retained metric deficits and the escort Fisher identity.

The equality with half the Gaussian Hessian follows by differentiating \(\mathcal Q_s=Le^{2sB}L^{\mathsf T}\):
\[
 \left.\frac{d^2}{ds^2}\frac12\log\det\mathcal Q_s\right|_{s=0}
 =2\operatorname{tr}(\mathcal Q^{-1}LBP_{\ker L}BL^{\mathsf T})
\tag{54}
\]
This identifies the matrix in (37), and proves convexity of \(H_p-\mu\Phi/M\) for each finite \(p\).

## 9. Infinite-order curvature: limit, joint regularity, and the mode

For each fixed \(t\), the bounded log-concave density \(\rho_t\) satisfies
\(h_p(\rho_t)\to-\log\|\rho_t\|_\infty=h_\infty(\rho_t)\) as \(p\to\infty\). This is the standard \(L^p\)-norm limit and also occurs explicitly in the last part of [1, proof of Theorem 6.1]. The finite-order convex comparison just proved has the fixed coefficient \(\mu/M\). Passing to the pointwise limit in its convex inequality shows
\[
 H_\infty-\frac{\mu}{M}\Phi\quad\text{is convex on }\mathbb R^k.
\tag{55}
\]
The comparison therefore has the same nonvanishing coefficient at every order.

For rigor we check the \(C^2\) regularity of \(H_\infty\) under (13), so (55) is the asserted Hessian bound rather than only a nonsmooth convexity statement. Fix an arbitrary base scale \(t^0\), set \(L=L_{t^0}\), and let \(T\) be an orthonormal kernel basis as before. For a small multivariate scale increment \(w\in\mathbb R^k\) put \(B_w=\operatorname{diag}(w_i I_{d_i})\). In fixed fiber coordinates \((z,y)\) the output density at \(t^0+w\) is
\[
 \rho_{t^0+w}(z)=
 \frac{e^{-\operatorname{tr}B_w}}{\sqrt{\det(LL^{\mathsf T})}}
  \int_{\mathbb R^\ell}
       \exp[-V(e^{-B_w}(L^+z+Ty))]\,dy .
\tag{56}
\]
This is the direct multivariate version of the source's (6.4), using the fixed full-rank \(L\) and its kernel and applying the block scaling to the input. For \(w,z\) varying in compact neighborhoods, differentiating the integrand up to order two in the joint variables \((w,z)\) uses only the jointly smooth block exponentials, the gradient of \(V\) with at-most-linear growth, and its bounded Hessian. It is bounded by a polynomial in \(|z|+|y|\) times a uniform Gaussian upper bound: strong convexity gives \(V(x)\ge c|x|^2-C\) after absorbing the linear term, and the linear map \((z,y)\mapsto e^{-B_w}(L^+z+Ty)\) is uniformly invertible on compact \(w\)-sets. Thus dominated convergence justifies all mixed second derivatives with respect to \(w,z\) and their continuity. This is the same domination as source §6.2, made explicit for all multivariate parameter directions. The density is everywhere strictly positive (the input potentials are finite and smooth on the full space), so \(\phi(t,z)=-\log\rho_t(z)\) is \(C^2\) jointly.

For every \(t\), the strong output Hessian bound established above gives \(D_z^2\phi(t,z)\ge\mu\mathcal Q(t)^{-1}>0\). Thus as a function of \(z\) it has a unique global minimizing mode \(z(t)\), which exists by coercivity from that strong convexity. The critical equation \(\nabla_z\phi(t,z(t))=0\) has invertible derivative in \(z\). The implicit function theorem applied to the jointly \(C^1\) gradient gives \(z(t)\) as a local \(C^1\) function of \(t\); uniqueness makes these local functions agree. The value \(H_\infty(t)=\phi(t,z(t))\) is \(C^2\): its first derivative is \(\partial_t\phi(t,z(t))\) by the critical equation, which is \(C^1\) by joint \(C^2\) regularity and \(z(t)\in C^1\). Applying the Hessian criterion for convexity to (55) gives (14) at infinity.

This proof avoids any unproved interchange of second derivatives with \(p\to\infty\); only pointwise convergence and the convex inequality are passed to the limit, and regularity is proved independently.

## 10. Exact kernel, global gradient diffeomorphism, and limitations

The matrix on the right of (14) vanishes in direction \(b\) exactly if \(L_t B_b\) kills \(\ker L_t\), equivalently there is a linear operator on the ambient output that acts by scalar \(b_i\) on each \(E_i\). Grouping the distinct values of \(b_i\), these spans must form a direct sum (eigenspaces of distinct eigenvalues), and conversely a direct sum permits that operator. By (35) this is exactly \(b\in\mathcal L\).

For \(b\in\mathcal L\), Theorem A gives an actual affine scale line at every basepoint, so its entropy Hessian is zero along that direction. For \(b\notin\mathcal L\), the right-hand side of (14) is strictly positive, now including \(p=\infty\). Thus the Hessian kernel at every point is exactly \(\mathcal L\). On the effective subspace \(\mathcal L^\perp\) it is positive definite, and locally uniformly so by compactness and continuity of the Gaussian trace in (37). This implies injectivity of the gradient on the effective subspace and local invertibility of its differential onto the affine direction of \(\mathcal B\).

Theorem A identifies the exact effective Fenchel domain with the entire rank base polytope and shows every point of its relative interior is realized as a subgradient at a finite scale. In the present \(C^2\) regime this is its gradient; affinity along \(\mathcal L\) allows the preimage to be chosen on \(\mathcal L^\perp\). No boundary point of \(\mathcal B\) can be a gradient at a finite scale: a supporting nonzero \(b\in\mathcal L^\perp\) for such a point would make the directional derivative equal to the maximal positive-end recession slope, while strictly positive curvature along \(b\) from (14) would increase the derivative beyond this slope. This contradicts (33). Hence the gradient image is exactly the relative interior. Local inverse function theorem plus global injectivity and surjectivity gives the claimed global \(C^1\) diffeomorphism for all \(p\), including infinity. All these arguments remain valid when some of the \(L_i\) are zero; such directions simply lie in \(\mathcal L\).

Local strictness is false for general nonsmooth min-entropy. Two independent uniform inputs on \([-1/2,1/2]\), scaled by \(e^{t_1},e^{t_2}\), have convolution maximum equal to \(1/\max(e^{t_1},e^{t_2})\). Hence \(H_\infty(t)=\max(t_1,t_2)\), affine on open dominance half-planes, but with whole-line affine directions only \(b_1=b_2\). Its subgradient image includes the rank-polytope boundary. This distinguishes general Theorems A–B from the smooth inverse theorem.

## 11. Optimality test for each prescribed pair of Hessian bounds

The numerical coefficient \(\mu/M\) in (14) cannot be uniformly increased, even within the fixed pair of bounds \(0<\mu\le M\), for any of the Rényi orders. Take \(n=1\), two scalar independent centered Gaussian inputs of variances \(\mu^{-1}\) and \(M^{-1}\), \(L_1=L_2=1\), and vary \(t=(0,s)\) in its second coordinate. Their potentials satisfy exactly (13). The output is Gaussian of variance \(\mu^{-1}+M^{-1}e^{2s}\), so at every order \(H_p(s)=\frac12\log(\mu^{-1}+M^{-1}e^{2s})+c_p\) with constant \(c_p\). The reference is \(\Phi(s)=\frac12\log(1+e^{2s})\). Direct differentiation gives
\[
 H_p''(s)=\frac{2(\mu/M)e^{2s}}{(1+(\mu/M)e^{2s})^2},\qquad
 \Phi''(s)=\frac{2e^{2s}}{(1+e^{2s})^2}.
\]
Consequently their ratio tends to \(\mu/M\) as \(s\to-\infty\). When \(\mu=M\), it equals one for every finite \(s\), as expected for a jointly isotropic Gaussian. This verifies exact sharpness of the coefficient, not merely the sign or Hessian kernel. This example has a full-dimensional output and a non-affine scale direction; it does not use a vanishing reference Hessian.

## 12. Attribution and scope

[1] Y. Liu, X. Lu, Q. Sun, and K. Yang, *A proof of Dar's conjecture*, arXiv:2612.29265v2, December 30, 2026, https://arxiv.org/pdf/2612.29265v2 . Theorem 6.1 is the all-order multivariate entropic B-theorem; §3.1 Eq. (3.10), §6.1 Lemmas 6.2–6.3, Lemmas 6.4–6.5 and their proof on printed pp.47–48 (Eqs. (6.9)–(6.11)), and the final proof of Theorem 6.1 on printed p.49, supply the conditional and escort identities. PDF viewer page numbering may differ by one. Lemma 2.1 is the standard log-concave exponential-tail estimate. We use these as stated source theorems; no claim of re-proving Dar's conjecture or the source's convexity/matrix estimates is made.

[2] C. Pandis, *Generalized entropic Rogers–Shephard inequalities*, arXiv:2612.43022v1, https://arxiv.org/pdf/2612.43022v1 , Theorem 2.8 and Proposition 2.10. Independent integer/infinite order and approximate other-order entropic B-theorem, credited by [1] itself.

[3] A. Prékopa, *On logarithmic concave measures and functions*, Acta Sci. Math. (Szeged) 34 (1973), 335–343. The standard marginal log-concavity principle used in §§2 and 6.

[4] S. G. Bobkov and M. M. Madiman, *The entropy per coordinate of a random vector is highly constrained under convexity conditions*, IEEE Trans. Inf. Theory 57 (2011), 4940–4954, https://arxiv.org/abs/1006.2883 . Standard fixed-dimensional entropy/mode comparison and relation to isotropic-density estimates.

[5] M. Fradelizi, J. Li, and M. Madiman, *Concentration of information content for convex measures*, arXiv:1512.01490 (and published version). Standard normalized moment and Rényi-order comparison mechanisms for log-concave densities. The usual fixed-dimensional entropy/covariance comparison and Cauchy–Binet already yield a bounded recession comparison as discussed in §4. We do not treat that background mechanism as a new inequality.

The proof of Theorems A–B combines standard rank-greedy and convex-duality facts with the explicit graded triangular normalizations, quantitative BV transfer to TV, and all-order entropy continuity bounds. Theorem C retains the source's two conditional metric deficits and escort Fisher term, giving the sharp order-independent comparison and global gradient inversion. It is distinct from the earlier strong-B seminorm block-volume setting: here the object is differential entropy of arbitrary independently dilated log-concave sums with arbitrary linear image subspaces, nonsymmetric input laws allowed, and all Rényi orders in the global grading theorem. Sharp curvature is established for smooth uniformly strongly log-concave potentials at every Rényi order; local strictness for rough distributions and optimality of the smooth hypotheses are not asserted.

The exact source convexity and its conditional identities are credited; the retained sharp comparison, grading, and gradient characterization are the present results.
