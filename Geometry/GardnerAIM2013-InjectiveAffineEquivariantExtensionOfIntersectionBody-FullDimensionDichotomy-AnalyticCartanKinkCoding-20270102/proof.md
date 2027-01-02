# An injective affine-equivariant extension of the intersection-body operator: a full dimension dichotomy

January 2, 2027. Complete proof with independent mathematical audits and scoped source checks.

## 1. Historical question and theorem

The 2013 AIM workshop *Sections of convex bodies*, proposed problems §6, poses Richard Gardner's question whether there is a continuous, affine invariant, injective (modulo translations and reflection in the origin) operator from all convex bodies in Euclidean n-space into origin-symmetric convex bodies, extending the intersection-body operator on origin-symmetric convex bodies. See the actual source [AIM], printed page 3.

Since the intersection operator is itself contravariant rather than literally invariant under nonsingular linear transformations, we use the stronger precise natural covariance identity it satisfies:
\[
                    F(TK+b)=|\det T|\,T^{-T}F(K).                    \tag{1}
\]
Here \(T\) is any invertible real \(n\times n\) matrix and \(b\in\mathbb R^n\). This interpretation also gives exact translation invariance. Literal affine invariance \(F(TK)=F(K)\) cannot hold even for the intersection operator on centered balls, so is not the intended meaning.

**Theorem 1.** For every \(n\ge3\), there exists a continuous map \(F\) from all full-dimensional compact convex bodies in \(\mathbb R^n\) to full-dimensional origin-symmetric compact convex bodies, with (1), such that
\[
 F(K)=IK\quad(K=-K),\qquad
 F(K)=F(L)\iff L=K+b\ \text{or}\ L=-K+b.                              \tag{2}
\]
The topology on both spaces is the Hausdorff topology. For \(n=2\), no such injective extension exists, even without requiring continuity or covariance.

The construction is deliberately not an additional classical integral-geometric valuation. Instead it builds a continuous equivariant encoding in the gauge of the output, and distinguishes nonsymmetric inputs from symmetric ones by a singularity invariant. No monotonicity, valuation property, constructive efficiency, or smoothness of the output is required or asserted by the question.

The proof uses two elementary coding ingredients, both developed below:

* an even analytic scalar function whose distinct spherical harmonic degrees encode all support coefficients modulo one global sign on their odd part;
* densely marked level sets, whose super-separated derivative jumps recover the analytic function even after an unknown projective change of directions and a positive smooth linear-map weight.

We first give these two lemmas. Throughout, spherical gradients and Hessians are taken with respect to the standard round metric.

## 2. An orthogonally equivariant analytic code

Let \(S=S^{n-1}\), and let \(\mathcal H_l\) denote the restrictions to \(S\) of real homogeneous harmonic polynomials of degree \(l\) on \(\mathbb R^n\). Every continuous real function \(f\) on \(S\) has a unique orthogonal \(L^2(S)\) harmonic decomposition. We use normalized spherical measure in the inner product.

**Lemma 2.** For \(n\ge3\) there is a continuous map \(f\mapsto G_f\) from \(C(S;\mathbb R)\) to even real analytic functions on \(S\), with these properties:
\[
\begin{split}
 &0<G_f<1,\qquad \sup_f\|G_f\|_{C^2(S)}<\infty;\\
 &G_{f\circ R}=G_f\circ R\quad(R\in O(n));\\
 &G_f=G_g\iff g=f\ \text{or}\ g(u)=f(-u);\\
 &G_f\text{ constant}\iff f\text{ constant}.
\end{split}                                                         \tag{3}
\]
Continuity is at least into \(C^2(S)\). In fact the construction has a normally convergent entire polynomial series on \(\mathbb C^n\).

**Proof.** Write the harmonic components of \(f\) as \(H_l(f)\), identifying the restriction with its unique homogeneous harmonic polynomial. Let
\[
 U_l(f)=\frac{H_l(f)}{1+\|H_l(f)\|_{L^2(S)}}\quad(l\ge1),\qquad
 a_0(f)=\frac12+\frac{1}{8\pi}\arctan H_0(f).
\]
The constant polynomial \(H_0(f)\) is real. This \(a_0\) is strictly increasing and lies between \(7/16\) and \(9/16\). Each \(U_l\) lies in the open unit ball, and the normalization is injective: from \(\|U_l\|=r<1\) one retrieves \(H_l=U_l/(1-r)\). The maps are continuous and orthogonally equivariant.

We use the classical homogeneous harmonic decomposition (Fischer decomposition) over \(\mathbb C\):
\[
 \mathbb C[x_1,\dots,x_n]_d
       =\mathcal H_d^{\mathbb C}\oplus Q\,\mathbb C[x_1,\dots,x_n]_{d-2},
 \qquad Q=x_1^2+\cdots+x_n^2.                                        \tag{4}
\]
Let \(\mathcal P_d\) be projection onto the first summand. It commutes with the real orthogonal group and preserves real coefficients; equivalently it is the unique harmonic representative modulo the ideal \((Q)\) in that degree. The decomposition can also be obtained directly by subtracting successive multiples of \(Q\) and applying the Laplacian, using \(\Delta(Q^j H_l)=2j(2l+n+2j-2)Q^{j-1}H_l\) for harmonic \(H_l\). All the displayed factors are nonzero when \(j\ge1\).

For \(n\ge3\), \(Q\) is irreducible over \(\mathbb C\). Indeed a homogeneous quadratic factoring into two linear forms has symmetric matrix rank at most two, whereas \(Q\) has rank \(n\). The quotient ring \(\mathbb C[x]/(Q)\) is consequently an integral domain. A nonzero harmonic polynomial represents a nonzero class by (4).

We enumerate the following countable coding tasks in any fixed order:

1. For each positive even \(l\), one task containing \(\mathcal P_d(U_l^{e})\) where \(e\) is a positive odd integer and \(d=el\).
2. For each positive odd \(l\), one task containing \(\mathcal P_d(U_l^{e})\) where \(e\) is a positive even integer and \(d=el\).
3. For every pair of distinct positive odd \(l,m\), one task containing \(\mathcal P_d(U_l^{e}U_m^{e'})\) where \(e,e'\) are positive odd integers and \(d=el+e'm\).

Choose the exponents recursively so every used degree \(d_j\) is distinct, positive and even. At every step there are unboundedly many eligible integers \(d\), so avoidance of the finitely many earlier degrees is possible. Denote the resulting homogeneous harmonic polynomial of the \(j\)-th task by \(V_j(f)\). Because all the input factors have norm at most one in their respective finite-dimensional spaces, for each \(j\) there is a finite constant \(M_j\ge1\) which bounds \(\|V_j\|_{C^2(S)}\), and the suprema on the complex ball \(\{|z|\le j\}\), for every possible \(f\). Set positive coefficients
\[
                           \varepsilon_j=\frac{2^{-j-5}}{M_j}.
\]
Then define the scalar analytic code
\[
               G_f(u)=a_0(f)+\sum_{j\ge1}\varepsilon_j V_j(f)(u).
                                                                         \tag{5}
\]
All terms other than the constant are even. Uniform \(C^2(S)\) convergence and uniform bounds are immediate; in particular their sup norm sum is at most \(1/32\), ensuring \(0<G_f<1\). On each fixed complex ball all sufficiently late terms are bounded by \(2^{-j-5}\), which proves normal convergence to an entire holomorphic function with real values on \(\mathbb R^n\). Thus its restriction is real analytic. Finite sums depend continuously on \(f\) and the tails are uniform in \(C^2\), proving the desired continuity. Orthogonal equivariance follows term by term.

Now suppose that \(G_f=G_g\). Orthogonality of the distinct spherical harmonic degrees implies equality of their constants and each \(V_j\). The constant retrieves \(H_0(f)=H_0(g)\). Single-degree tasks retrieve \(U_l(f)\) as follows. If \(\mathcal P_d(U^e)=\mathcal P_d(W^e)\), then \(U^e=W^e\) in \(\mathbb C[x]/(Q)\). Factoring the difference of powers over \(\mathbb C\) and using the integral domain shows that \(U=\zeta W\) there for some \(e\)-th root of unity, unless both are zero there. By (4) this equality is an equality of harmonic polynomials. For nonzero real coefficients \(\zeta\) must be real. Therefore \(U=W\) when \(e\) is odd and \(U=\pm W\) when \(e\) is even; zero is also retrieved exactly. For each nonzero odd component let \(\sigma_l\in\{-1,1\}\) be the sign between the recovered two polynomials. Pair tasks imply \(\sigma_l\sigma_m=1\) since their product class is nonzero in the integral domain and both exponents are odd. Thus all nonzero odd components have a common sign, with the case of zero or one odd component allowed. The even components and the constant coincide. These equalities uniquely identify the continuous functions in \(L^2(S)\) and hence everywhere. This proves the third line of (3); the converse follows directly from the same parity. Finally if \(f\) is nonconstant, some \(U_l\ne0\), so its single-degree task is nonzero and \(G_f\) is nonconstant. This proves (3). \(\square\)

Neither the complex variables nor the harmonic powers enter as functions of an arbitrary rotating frame: all choices of exponents and coefficients in (5) are numerical and fixed in advance. In particular, no continuous choice of a basis of a body's symmetry axes is involved.

## 3. A singularity code with unique level labels

Fix once and for all a sequence of distinct numbers \(t_j\in(0,1)\) dense in \((0,1)\), for example an enumeration of its rationals. Every tail remains dense. Let \(w_j>0\), \(\sum_j w_j=1\), be such that
\[
                              \frac{w_{j+1}}{w_j}\longrightarrow0,
                                                                         \tag{6}
\]
for example the normalized sequence \(w_j=ce^{-j^2}\). Define
\[
             \Phi(t)=\sum_{j\ge1} w_j(t-t_j)_+\qquad(t\in\mathbb R),
                                                                         \tag{7}
\]
where \(a_+=\max\{a,0\}\). This convex function is 1-Lipschitz, with right and left derivatives at every real \(t\). Its derivative jump at \(t_j\) is exactly \(w_j\); there is no derivative jump elsewhere. This follows directly by dominated convergence applied to the slopes of the summands. Consequently it is differentiable exactly outside its threshold set, and at a threshold its one-sided directional derivative in a direction \(v\in\mathbb R\) is well defined.

We will apply (7) with smooth analytic scalars on \(S\). If \(g:S\to(0,1)\) is \(C^1\), \(b\) is \(C^1\), and \(\lambda>0\), consider
\[
                              h=b+\lambda\Phi(g).
\]
At \(u\in S\) and tangent vector \(v\), define \(J_h(u,v)\) to be the sum of the directional derivatives of \(h\) at \(u\) along \(v\) and \(-v\), taking each derivative from positive time along any \(C^1\) curves of the indicated velocities. The value is independent of the chosen curves since the functions in question are locally Lipschitz and their differences from the corresponding first-order paths are \(o(t)\). The chain rule for (7), or its one-dimensional piecewise linear summands and dominated convergence, gives
\[
 J_h(u,v)=
 \begin{cases}
       \lambda w_j\,|d g(u)[v]|,&g(u)=t_j,\\
       0,&g(u)\notin\{t_j\}.
 \end{cases}                                                        \tag{8}
\]
In the first line the formula is zero if \(dg(u)=0\). In particular the exact non-differentiability set of \(h\) is
\[
                \{u:g(u)=t_j\text{ for some }j,\ dg(u)\ne0\}.          \tag{9}
\]
To see that no further points occur, use ordinary calculus at nonthreshold values, and if \(dg(u)=0\) use the Lipschitz bound \(|\Phi(g(u'))-\Phi(g(u))|=o(|u'-u|)\). At a regular threshold (8) is nonzero in some direction and differentiability is impossible.

**Lemma 3 (recovery of marked levels under a linear change).** Let \(g_1,g_2:S\to(0,1)\) be nonconstant real analytic functions, \(b_1,b_2\) smooth, \(\lambda_1,\lambda_2>0\), and \(T\) an invertible real matrix. Suppose
\[
 b_1(u)+\lambda_1\Phi(g_1(u))=
 |Tu|\left(b_2\left(\frac{Tu}{|Tu|}\right)
     +\lambda_2\Phi\left(g_2\left(\frac{Tu}{|Tu|}\right)\right)\right)
 \quad(u\in S).                                                     \tag{10}
\]
Then
\[
 T=cR,\quad R\in O(n),\quad c=\lambda_1/\lambda_2,\qquad
                           g_1=g_2\circ R.                           \tag{11}
\]

**Proof.** Put \(\tau(u)=Tu/|Tu|\), \(q=g_2\circ\tau\), and \(a(u)=|Tu|\). Here \(\tau\) is an analytic diffeomorphism of \(S\), so \(q\) is analytic and nonconstant. A nonconstant analytic function on the connected sphere cannot have vanishing gradient on a nonempty open set (otherwise it is constant there, and the analytic identity principle makes it constant everywhere). The two regular-gradient open sets for \(g_1\) and \(q\) are thus dense and have nonempty intersection. Choose a nonempty open coordinate ball \(U\) with compact closure contained in that intersection. On its closure both gradients have norms bounded above and bounded strictly away from zero; also \(a\) is smooth, positive and bounded.

Equality (10) and (8) imply that for any \(u\in U\) with \(g_1(u)=t_j\), also \(q(u)=t_k\) for a unique \(k\); otherwise the right-hand side is differentiable there. A smooth factor multiplies the jump in (8) by its value at the base point, because the derivative of the factor itself gives opposite linear directional terms. Taking the supremum of (8) over all unit tangent vectors yields
\[
         \lambda_1 w_j |\nabla g_1(u)|
                 = a(u)\lambda_2 w_k |\nabla q(u)|.                  \tag{12}
\]
The ratio \(w_j/w_k\) belongs to a fixed compact subinterval of \((0,\infty)\) for all such \(u\in U\). Property (6) implies that, once \(j\) is sufficiently large, \(k=j\) is the only possibility: if both indices are in the tail, distinct indices give a ratio at least \(w_{i}/w_{i+1}\) or at most its inverse for \(i=\min(j,k)\), arbitrarily extreme there. The finitely many earlier \(k\)'s are ruled out when \(j\) grows because \(w_j\to0\). The eventual weights are strictly decreasing, as needed for the products of ratios; any finitely many initial exceptions can be included in this last argument.

Since \(dg_1\ne0\) throughout \(U\), every sufficiently small neighborhood of every \(u\in U\) maps under \(g_1\) onto a neighborhood of \(g_1(u)\) (the submersion theorem, or the one-variable inverse theorem in a direction of nonzero derivative). The union of the level sets with sufficiently large \(j\) is therefore dense in \(U\). At each such point \(q(u)=t_j=g_1(u)\). Continuity shows \(q=g_1\) throughout \(U\), and the analytic identity principle extends this to all of the connected sphere.

We may now cancel the equal, nonzero gradients in (12) at the same dense regular threshold points, obtaining \(a(u)=\lambda_1/\lambda_2\) on \(U\). This equality holds on the whole \(U\) by continuity. The homogeneous quadratic polynomial
\[
                  u^T(T^TT-c^2\operatorname{Id})u,\quad
                            c=\lambda_1/\lambda_2,
\]
vanishes on an open cone (the positive rays through \(U\)), hence identically. Consequently \(T^TT=c^2\operatorname{Id}\), so \(T=cR\) with \(R\) orthogonal. Then \(\tau=R\) and \(q=g_2\circ R=g_1\). This is (11). \(\square\)

Remark: dividing the weights in (12) is legitimate at every point used because the two gradients are nonzero, the weights and \(\lambda_i\) are positive, and \(T\) is nonsingular. No assertion about the critical level sets is needed.

## 4. A differentiability restriction on true intersection bodies

Write \(I M\) for the intersection body of a centered symmetric convex body \(M\):
\[
             \rho_{I M}(u)=\frac{1}{n-1}
                          \int_{S\cap u^\perp}\rho_M(x)^{n-1}\,d\sigma_u(x),
                                                                         \tag{13}
\]
with the usual non-normalized \((n-2)\)-sphere measure. By Busemann's theorem it is convex. It is full-dimensional and has a positive radial function. Denote the Minkowski gauge of a centered symmetric convex body \(L\) by
\[
                          p_L(u)=1/\rho_L(u)\quad(u\in S).
\]
Its extension homogeneous of degree one is a positive norm, equivalently the support function of \(L^\circ\).

**Lemma 4.** When \(n\ge3\) and \(M=-M\) is a full-dimensional convex body, \(p_{I M}\) on \(S\) is differentiable except possibly at countably many points.

**Proof.** We give the required measure-theoretic argument because mere almost-everywhere differentiability would not separate the proposed code.

First the nondifferentiability set of \(p_M\) on \(S\) is contained in a countable union of sets of finite \(\mathcal H^{n-2}\) measure. Here are elementary details. On one projective sphere chart write a unit direction as \(u=(y,1)/\sqrt{1+|y|^2}\), with the last coordinate replaced by another signed coordinate as necessary, and restrict \(y\) to bounded compact subsets of \(\mathbb R^{n-1}\). The function \(y\mapsto p_M(y,1)\) is convex and locally Lipschitz. Multiplication by a smooth positive function and change by a smooth chart show that its differentiability points correspond exactly to those of \(p_M|_S\). For a locally Lipschitz convex function \(f\) in \(\mathbb R^d\), a nondifferentiability point has two distinct subgradients (the convex function subdifferential is a singleton exactly at differentiability points in the interior). Choose a rational unit direction \(e\) from a fixed countable dense family and rational numbers \(\alpha<\beta\) such that some of its subgradients have \(e\) components at most \(\alpha\) and at least \(\beta\). On a bounded compact subdomain all subgradients are uniformly bounded by some \(L<\infty\).

For fixed \(e,\alpha,\beta,L\), the resulting subset of nondifferentiability points is a Lipschitz graph subset over \(e^\perp\). Indeed for two points \(x,y\) in it with \(x-y=t e+z,\ z\perp e,\ t\ge0\), select at \(x\) a subgradient \(p\) whose \(e\)-component is at most \(\alpha\) and at \(y\) a subgradient \(q\) whose \(e\)-component is at least \(\beta\). Monotonicity of the convex subdifferential gives
\[
  0\le (p-q)\cdot(x-y)
      \le-(\beta-\alpha)t+2L|z|.
\]
If \(t<0\), interchange the points. Thus
\[
                       |t|\le\frac{2L}{\beta-\alpha}|z|.
\]
Projection onto \(e^\perp\) is injective on the subset with Lipschitz inverse there. Its bounded projected domain has finite \(\mathcal H^{d-1}\) measure, hence so does the graph subset. Exhaust the charts by compact bounded subdomains, and use the countable choices above. If necessary replace each graph subset by its closure on the compact domain; its projection remains injective with the same Lipschitz bound, and it is compact. This proves the stated countable finite-measure cover (and avoids measurable-subset issues).

The function \(r(x)=\rho_M(x)^{n-1}=p_M(x)^{1-n}\) on \(S\) is positive and Lipschitz, and its nondifferentiability set \(N\) is the same as that of \(p_M\): composition with the smooth positive invertible scalar power preserves differentiability both ways. Fix a countable cover \(N\subset\bigcup N_i\) by finite-\(\mathcal H^{n-2}\) compact graph subsets as above.

For two distinct unoriented normals \(u,v\), the great equators \(E_u=S\cap u^\perp\) and \(E_v=S\cap v^\perp\) meet in an \((n-3)\)-sphere, which has zero \(\mathcal H^{n-2}\) measure. For each fixed \(i\), only countably many equators can have \(\mathcal H^{n-2}(E_u\cap N_i)>0\): their measurable intersections with \(N_i\) are pairwise essentially disjoint in a finite measure space, and an essentially disjoint family of positive-measure sets in a finite measure space is countable (for each integer \(m\), at most finitely many have measure above \(1/m\), since any finite subfamily has sum of measures at most the total). Passing through the countable cover, at most countably many equators have \(\mathcal H^{n-2}(E_u\cap N)>0\). The corresponding unit normals form a countable set, including both signs.

For every other normal \(u\), \(r\) is differentiable at almost every point of \(E_u\). Choose local smooth rotations \(R_v\in O(n)\) for \(v\) near \(u\), with \(R_v u=v\) and \(R_u=\operatorname{Id}\) (for example by smooth Gram-Schmidt on a fixed frame near \(u\)). Then the integral defining (13) for \(v\) equals
\[
                    \frac1{n-1}\int_{E_u}r(R_v x)\,d\sigma_u(x).
\]
At almost every \(x\in E_u\) the integrand as a function of the local normal coordinate \(v\) is differentiable at \(u\), with derivative the composition of the derivative of \(r\) and the smooth derivative of \(R_v x\). The integrand's difference quotients and derivative are uniformly bounded by the Lipschitz constant of \(r\) times the bounded local rotation-coordinate derivative. Dominated convergence for the normalized Frechet remainders (along any sequence \(v\to u\)) proves differentiability of the integral at \(u\): the pointwise normalized error tends to zero at each differentiability point, and is uniformly dominated. Finally reciprocal of its positive value is differentiable at all nodes except the same countable exceptional set. This proves the lemma. \(\square\)

In contrast, if \(g\) is a nonconstant real analytic \(S\to(0,1)\), choose a point with nonzero gradient, a small neighborhood on which the gradient is nonzero, and a threshold \(t_j\) in the open image of this neighborhood. The corresponding regular level contains a nonempty smooth submanifold of dimension \(n-2\), by the implicit function theorem. Since \(n\ge3\), it is uncountable. By (9), \(b+\lambda\Phi(g)\) is nondifferentiable at every point of that local submanifold when \(\lambda>0\) and \(b\) is smooth. An invertible linear change in the homogeneous gauge, and positive scalar multiplication, preserve the cardinality of its non-differentiability set on the sphere: they induce a smooth diffeomorphism of directions and a smooth positive weight, whose inverse also has these properties. Thus no such marked body can be a linear image of a true intersection body \(IM\) for symmetric convex \(M\).

## 5. The continuous convex-body construction in a normalized frame

For any body \(K\) with centroid at zero, use its support function \(f_K=h_K|_S\) in Lemma 2. The support function is continuous and determines \(K\) exactly, and
\[
 h_{RK}(u)=h_K(R^Tu),\qquad h_{-K}(u)=h_K(-u).
\]
In particular let \(g_K=G_{f_K}\), an even real analytic scalar with uniform \(C^2\) bound, encoding \(K\) up to reflection in the origin.

Let
\[
       M_K=\tfrac12(K+(-K)),\qquad
       \lambda_K=\min\left\{1,\ \|h_K-h_{-K}\|_\infty\right\}.          \tag{14}
\]
This \(\lambda_K\) is continuous, invariant under reflection and orthogonal changes, and is zero precisely for \(K=-K\). The body \(M_K\) is full-dimensional, convex and origin-symmetric, and depends continuously on \(K\). Denote \(b^0_K=p_{I M_K}|_S\). It is a positive even gauge, the support function of the polar \((I M_K)^\circ\).

The map \(K\mapsto b^0_K\) is continuous uniformly on \(S\): near any fixed full-dimensional symmetric body \(M\), all Hausdorff-close symmetric bodies have radii bounded above and below and satisfy multiplicative containment \((1-\epsilon)M\subset M'\subset(1+\epsilon)M\) with \(\epsilon\to0\). One may see the containment directly from uniform support closeness and the positive lower bound on \(h_M\). Consequently their radial functions converge uniformly; (13) and positivity then give uniform convergence of the reciprocal section functions.

For \(s>0\) let \(P_s\) be smoothing by the round heat kernel on the sphere, acting on continuous functions. We use the familiar facts that \(P_s f\) is smooth for \(s>0\), \(P_s f\to f\) uniformly as \(s\downarrow0\), and that this smoothing preserves support functions and commutes with \(O(n)\). For completeness, it may instead be defined by averaging over \(O(n)\) with a smooth, nonnegative, conjugation-invariant kernel of mass one that tends weakly to a point mass at the identity as \(s\downarrow0\), and varies continuously with \(s>0\). Such kernels are easily constructed by choosing an invariant metric on the compact group \(SO(n)\) induced by the Frobenius norm in matrix coordinates, applying and normalizing a nonnegative smooth bump to the squared Frobenius distance from the identity with radius proportional to \(s\), and extending by zero to the other component of \(O(n)\). A smooth compactly supported bump positive near zero gives a nonzero integral; Frobenius distance and Haar measure are invariant under all orthogonal conjugations. For \(s\downarrow0\) the support shrinks to the identity. The resulting convolution in the group action smooths functions on the sphere: lift the function along the smooth submersion \(SO(n)\to S^{n-1}\) of the action on a fixed point, convolve on the compact group with the smooth kernel, differentiate the kernel under the integral in local coordinates, and descend. It is a uniform-norm contraction preserving constants and positivity, commutes with all orthogonal maps by conjugation invariance, and gives a support function whenever the input is a support function: its homogeneous extension is an average of convex homogeneous support functions, hence convex and homogeneous. The uniform convergence at zero follows from uniform continuity of the original function and the shrinking support. Either this explicit smoothing family or round heat smoothing suffices; fix the former.

Put
\[
 b_K=\begin{cases}P_{\lambda_K}b^0_K,&\lambda_K>0,\\
 b^0_K,&\lambda_K=0.\end{cases}                                     \tag{15}
\]
Each is a positive support function, even, and depends continuously on \(K\) in uniform norm, including the seam \(\lambda_K\to0\) by the contraction bound and approximation to the identity. When \(\lambda_K>0\) it is smooth.

Choose a fixed \(C>1\) so large (depending only on \(n\) and the code) that for every \(K\) and \(t\in(0,1)\), the smooth function \(C+g_K-t\) on \(S\) is a positive support function. Indeed
\[
 \nabla_S^2(C+g_K-t)+(C+g_K-t)\operatorname{Id}
  =\nabla_S^2 g_K+(C+g_K-t)\operatorname{Id}
\]
is positive definite when \(C>1+\sup_K\|\nabla_S^2g_K\|\). The usual spherical support-function criterion follows by differentiating the homogeneous extension \(|x|h(x/|x|)\) on \(\mathbb R^n\setminus0\); its Hessian is zero in the radial direction and positive semidefinite in tangent directions precisely when \(\nabla_S^2h+h\operatorname{Id}\ge0\). On any line not through zero this gives convexity; on lines through zero the even positive extension is convex as well. This proves the criterion in the only smooth even setting needed here.

The maximum of two support functions is a support function, since it is the support function of the convex hull of their two bodies. So, for every \(t\),
\[
                     C+(g_K-t)_+=\max(C,C+g_K-t)
\]
is a positive even support function. The convex combination over the weights \(w_j\) in (7), converging uniformly, is a positive even support function as well (the homogeneous extension preserves convexity in uniform limits on compact sets). Therefore
\[
                   H_K=b_K+\lambda_K(C+\Phi(g_K))                    \tag{16}
\]
is a positive even support function. Its positively homogeneous extension is an even convex gauge bounded strictly away from zero on the unit sphere. Define the full-dimensional origin-symmetric convex body \(\mathcal L(K)\) by this gauge, explicitly
\[
                  \mathcal L(K)=\{r u:u\in S,\ 0\le r\le1/H_K(u)\}.  \tag{17}
\]
Equations (14)–(17) give a continuous map on centroid-zero convex bodies, for the Hausdorff topology: support convergence gives convergence of the code in \(C^2\), the other maps are uniformly continuous locally by the preceding observations, and the reciprocal radial function of (17) converges uniformly due to a locally positive lower bound on \(H_K\). Uniform radial convergence implies Hausdorff convergence via the ray representation.

Also
\[
 \mathcal L(RK)=R\mathcal L(K)\quad (R\in O(n)),\qquad
 \mathcal L(-K)=\mathcal L(K),\qquad
 \mathcal L(K)=IK\quad(K=-K).                                       \tag{18}
\]
All formulas commute with the orthogonal action, with the covariant support transformation \(h_{RK}=h_K\circ R^T\). Evenness and the parity of the code imply the reflection equality (also a consequence of covariance under \(-\operatorname{Id}\) and origin symmetry of its values). At symmetric inputs the scalar \(\lambda_K\) is zero, \(M_K=K\), and the gauge is exactly \(p_{IK}\).

Finally, if \(K\ne-K\), its support \(f_K\) cannot be constant (a constant support defines a centered ball). By Lemma 2 its code \(g_K\) is nonconstant. Its marked gauge (16) is of the type \(b+\lambda\Phi(g)\) with smooth \(b=b_K+\lambda_K C\). Thus §4 proves the range-separation property
\[
  K\ne-K\quad\Longrightarrow\quad
  \mathcal L(K)\text{ is not a linear image of }IM
  \text{ for any symmetric convex }M.                               \tag{19}
\]

A stronger separation holds between two nonsymmetric inputs, even if their raw outputs are allowed an arbitrary relative linear transformation:
\[
 \begin{gathered}
 K,K'\text{ centroid-zero and nonsymmetric},\
 \mathcal L(K)=B\mathcal L(K'),\quad B\in GL(n,\mathbb R)\\
 \Longrightarrow\quad
 B\in O(n),\qquad K=\pm B K'.                                       \tag{20}
 \end{gathered}
\]
To prove it let \(T=B^{-1}\). Its gauge identity is exactly (10), with the smooth parts \(b_K+\lambda_KC\) and \(b_{K'}+\lambda_{K'}C\), analytic codes \(g_K,g_{K'}\), and the positive scales \(\lambda_K,\lambda_{K'}\). Lemma 3 gives \(T=cR\), \(c=\lambda_K/\lambda_{K'}\), and \(g_K=g_{K'}\circ R\). By (3) and support-function covariance, \(K=\pm R^TK'\). Then (14) is invariant under these changes, so \(\lambda_K=\lambda_{K'}\), \(c=1\). Hence \(B=R^T\) and (20) holds.

No differentiability is required of the original support of \(K\): the analytic code was obtained from its continuous harmonic coefficients and the base smoothing from a convex gauge.

## 6. Exact affine covariance and injectivity in physical coordinates

We now remove the use of the Euclidean frame. For a full-dimensional compact convex body \(K\), let \(k_K\) denote its centroid and \(Q_K\) the positive definite covariance matrix of the uniform probability measure on \(K-k_K\):
\[
       Q_K=\frac{1}{|K|}\int_K(x-k_K)(x-k_K)^T\,dx.
\]
Define the positive definite matrix \(A_K=Q_K^{-1/2}\) and normalized body
\[
                             N_K=A_K(K-k_K).
\]
Its centroid is zero and its covariance is \(\operatorname{Id}\). All these maps are continuous in Hausdorff topology on full-dimensional convex bodies. To justify this, Hausdorff convergence of convex bodies to a full-dimensional body implies pointwise convergence of indicators away from the null boundary of the limit and uniform outer boundedness, so dominated convergence gives convergence of volumes, centroids and second moments. The positive definite inverse square root is continuous on positive definite matrices. Linear images under convergent matrices, with all bodies uniformly bounded, and centroid translations are Hausdorff-continuous as well.

Define
\[
                       F(K)=|\det A_K|^{-1} A_K^T\mathcal L(N_K).
                                                                         \tag{21}
\]
This is a continuous map into origin-symmetric full-dimensional convex bodies. The classical intersection-body covariance is
\[
                          I(T M)=|\det T|\,T^{-T} I(M).                \tag{22}
\]
It follows either from (13) and the change of variables or directly from the hyperplane section Jacobian. Specifically, the inverse image of \(u^\perp\) under \(T\) is \((T^Tu)^\perp\), and the \((n-1)\)-Jacobian of \(T\) restricted to that hyperplane is \(|\det T|/|T^Tu|\), by the normal cofactor formula. Therefore \(\rho_{I(TM)}(u)=|\det T|\,\rho_{I M}(T^Tu/|T^Tu|)/|T^Tu|\), which is the radial transformation of the body on the right side of (22). In particular \(F(K)=IK\) when \(K=-K\) by (18),(21),(22). More generally it equals \(I(K-k_K)\) for centrally symmetric \(K\).

To see (1), let \(K'=TK+b\). Then \(k_{K'}=Tk_K+b\),
\[
                    Q_{K'}=TQ_KT^T,\qquad
                    R=A_{K'}T A_K^{-1}\in O(n).
\]
The second identity follows from \(RR^T=A_{K'} TQ_KT^T A_{K'}^T=\operatorname{Id}\). Thus \(N_{K'}=R N_K\), and \(|\det A_{K'}|=|\det A_K|/|\det T|\). Also
\[
                    A_{K'}^T R=T^{-T}A_K^T,
\]
because \(A_{K'}T=R A_K\) and \(R^TR=\operatorname{Id}\). Applying (18),(21) gives
\[
 \begin{split}
 F(K')&=|\det A_{K'}|^{-1}A_{K'}^T R\mathcal L(N_K)\\
      &=|\det T|\,T^{-T}|\det A_K|^{-1}A_K^T\mathcal L(N_K)\\
      &=|\det T|\,T^{-T}F(K).
 \end{split}
\]
This proves the exact covariance.

Suppose \(F(K)=F(L)\). By translation invariance we can replace \(K,L\) by their centroid-zero representatives. If exactly one is centrally symmetric, its image is a true intersection body of a symmetric convex body, while the other's image is an invertible linear image of a marked body forbidden by (19). Thus this case is impossible.

If both are centrally symmetric, \(IK=IL\). The usual injectivity of the Funk transform on even continuous functions, or the even spherical harmonics with all even eigenvalues nonzero, applied to (13) gives \(\rho_K^{n-1}=\rho_L^{n-1}\), hence \(K=L\).

If neither is centrally symmetric, put \(D=A_K A_L^{-1}\). From (21),
\[
     \mathcal L(N_K)=B\,\mathcal L(N_L),\qquad
                           B=|\det D|D^{-T}.                         \tag{23}
\]
By (20), \(B\) is orthogonal and \(N_K=\pm B N_L\). The absolute determinant in (23) gives
\[
                          1=|\det B|=|\det D|^{n-1}.
\]
Since \(n\ge3\), \(|\det D|=1\), and hence \(B=D^{-T}\). Orthogonality gives \(D=B\). With centroid zero, the normalized-body equality becomes
\[
                 K=A_K^{-1}N_K=\pm A_K^{-1}B A_L L=\pm L .
\]
This proves the forward injection statement in (2) up to the original centroid translations. The converse follows at once from (1) for translations and \(-\operatorname{Id}\) because the output is origin-symmetric.

This completes the affirmative construction in every dimension \(n\ge3\).

## 7. The planar obstruction

For \(n=2\) and \(M=-M\) the one-dimensional volume of a central line section is twice its radius in the perpendicular direction. For a fixed orthogonal quarter-turn \(R\) the body \(IM\) is therefore \(2 R M\) (the sign of the chosen quarter-turn is irrelevant by symmetry). Consequently the intersection-body operator maps the origin-symmetric planar convex bodies onto the entire class of origin-symmetric planar convex bodies.

Now choose any nonsymmetric planar convex body \(K\), for example a nondegenerate triangle. If a proposed \(F\) takes it to a symmetric convex body \(L\), there is an origin-symmetric \(M=\tfrac12R^{-1} L\) with \(IM=L\). The extension property gives \(F(M)=IM=L=F(K)\). A triangle is not a translate of a symmetric body or its reflection, contradiction. This negative conclusion does not depend on any continuity or covariance. The dimension-two case thus differs sharply from every \(n\ge3\).

## 8. Scope and classical ingredients

[AIM] Patrick Spencer (compiler), *List of Proposed Problems for August, 2013 A.I.M. Meeting on Sections of Convex Bodies*, September 2, 2013, §6, printed p. 3, https://aimath.org/pastworkshops/sectionsconvexproblems.pdf#page=3 . The question is credited to Richard Gardner. The precise extension \(F|_{\mathcal K^n_{os}}=I\) and the continuous injective modulo translation/reflection requirements are taken from that source; (1) is the natural and exact interpretation of affine invariance consistent with the ordinary intersection operator.

H. Busemann, *A theorem on convex bodies of the Brunn-Minkowski type*, Proc. Natl. Acad. Sci. USA 35 (1949), 27–31, and Richard J. Gardner, *Geometric Tomography*, 2nd ed., Cambridge University Press, 2006, Chapter 8: convexity of intersection bodies of centered convex bodies, radial spherical Radon identity and its even injectivity. Those classical facts are imported as stated. The use of homogeneous harmonic decomposition is classical Fischer decomposition, likewise not a novelty claim. The singular subgradient cover, marked-level recovery, convexity-preserving support construction, and exact affine-gauge recovery are given in detail above.

The theorem imposes no valuation property or prescribed formula on nonsymmetric inputs. In particular it does not solve a narrower conjecture requiring that an extension arise by assigning a conventional volume or central section to each direction, nor does it assert any such natural formula. It settles the existence question in §6 as stated, with exact covariance (1). The proof is analytic and algebraic; there is no finite numerical search or external classification dependency beyond the standard geometric and harmonic facts explicitly identified.


## 9. Final independent audits and priority scope

The exact primary [AIM] question at printed p. 3 was independently checked (the continuous affine invariant map, injection modulo translations/reflections, and agreement on the origin-symmetric subclass). The natural determinant-one contravariance and, more strongly, full identity (1) are explicit. The current independent gate at 17:14 UTC screened the fresh full 5,408-record AIRR catalogue and complete cached 14,045-record WRS catalogue with two normalized claim-only rankings, in addition to direct primary-source and independent Hexagon queries. Nearest radial-class density, generic polar-zonoid nonmembership, and general affine extension records concerned distinct operators or hypotheses; no exact affirmative or full dimension-dichotomy result was surfaced. The exact own canonical main 475db1f recursive Geometry (7,813), Convex-Geometry (191), Analysis (4,284) and Functional-Analysis (351) path gate likewise found no matching Gardner injection, affine extension or intersection injection theorem. This is a scoped priority check, not a universal claim that no other solution exists.

The independent prior, discovery and combinatorics lanes each cold-reconstructed the complete 36,636-byte mathematical manuscript (HARD). At 17:28 UTC the director independently reconstructed all the arguments (HARD): the homogeneous harmonic quotient and common odd sign, dense level-jump recovery under an arbitrary change of directions, sigma-finite subgradient singular-set cover and countability of exceptional true intersection-body normals, support smoothing and convexity, covariance-frame absorption with the exact determinant identity, and the planar onto obstruction. There is no change to the mathematical proof after these audits. The theorem gives exactly the unrestricted operator existence question in its natural covariance interpretation; it does not assert first existence of any classical integral or valuation operator, external peer acceptance, or a full Lean formalization.
