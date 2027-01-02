# Proper equivariant encodings for convex bodies: exact injective-extension criteria for centroid and projection operators

January 2, 2027. Companion to the Gardner AIM 2013 §6 intersection-body extension manuscript [G]. Complete mathematical proof, independently reconstructed. It does not assert existence of any new valuation or identify any of the classical operators themselves as injective on arbitrary nonsymmetric bodies.

## 1. Statements

Write \(\mathcal K^n\) for full-dimensional compact convex bodies in \(\mathbb R^n\), with the Hausdorff topology, and \(\mathcal K^n_{os}\) for its origin-symmetric subclass. We consider continuous maps \(F:\mathcal K^n\to\mathcal K^n_{os}\), translation invariant and equivariant under the natural linear action of the operator being extended, with the exact injection criterion
\[
              F(K)=F(L)\iff L=\pm K+b\quad(b\in\mathbb R^n).
                                                                         \tag{1}
\]
Such a map agrees with a given classical operator \(Z\) on \(\mathcal K^n_{os}\) and is called here an injective extension. We do not require it to continue the ordinary formula for \(Z\) on nonsymmetric inputs.

Recall for fixed finite \(p\ge1\), up to an arbitrary fixed positive dimension- and \(p\)-dependent normalization,
\[
\begin{split}
 h_{\Gamma_p K}(u)^p
     &=\frac{c_{n,p}}{|K|}\int_K|u\cdot x|^p\,dx,\\
 h_{\Pi_p K}(u)^p
     &=c'_{n,p}\int_{S^{n-1}}|u\cdot v|^p
                          h_K(v)^{1-p}\,dS_K(v).
\end{split}                                                         \tag{2}
\]
Here \(S_K\) is the usual surface area measure; the second definition requires \(0\) in the interior when \(p>1\). Set \(c'_{n,1}=1/2\) for the classical projection body if desired. Other fixed positive normalizations do not change the theorem. These are the Lutwak–Yang–Zhang normalized centroid and projection operators [LYZ], with their exact linear covariances
\[
              \Gamma_p(TK)=T\Gamma_p K,\qquad
              \Pi_p(TK)=|\det T|^{1/p}T^{-T}\Pi_p K.                  \tag{3}
\]

**Theorem 1.** For every dimension \(n\ge2\), the following are exact existence criteria for injective extensions (1) of the operators (2), agreeing on every origin-symmetric convex body and having the respective action (3):
\[
\begin{array}{c|l}
 \Gamma_p & p\notin2\mathbb N\\
 \Pi_p & p\notin2\mathbb N,\quad p\ne n,\quad (p,n)\ne(1,2).
\end{array}                                                         \tag{4}
\]
Here all \(p\) are real and finite, \(p\ge1\), and \(2\mathbb N=\{2,4,6,\ldots\}\). The same criteria hold for the polar versions of the two operators, with the corresponding transformed covariance. In the affirmative cases the extension can be chosen to have closed image among full-dimensional origin-symmetric convex bodies and to induce a proper topological embedding of the quotient of \(\mathcal K^n\) by translations and reflection in the origin.

The prior Gardner construction [G] gave the distinct affirmative extension of the intersection-body operator in dimensions \(n\ge3\), and the planar obstruction. The proper embedding and closed-image assertion also holds for that exact construction. The proof of (4) generalizes the coding and separates the regularities of the various operators' outputs. The negative cases in (4) are obstructions already on symmetric inputs (except for the planar \(p=1\) onto obstruction).

## 2. Two tools from the Gardner construction, and a planar analytic-code variant

We import the following proved lemmas of [G] (immutable parent pin to be inserted after publication).

* For \(n\ge3\), for every real continuous function \(f\) on \(S^{n-1}\) there is an even analytic code \(g_f:S^{n-1}\to(0,1)\), continuous in \(f\) into \(C^2\) with uniform \(C^2\) bound, commuting with the orthogonal group, nonconstant exactly when \(f\) is nonconstant, and
\[
                        g_f=g_{\widetilde f}
   \iff \widetilde f=f\ \text{or}\ \widetilde f(u)=f(-u).              \tag{5}
\]
This was proved by assigning disjoint even harmonic degrees to homogeneous Cartan powers of each spherical harmonic and cross-products of odd harmonics, using the integral domain \(\mathbb C[x]/(\sum x_i^2)\).

* Fix distinct \(t_j\in(0,1)\) dense there, every tail dense, with positive \(w_j\), \(\sum_jw_j=1\), \(w_{j+1}/w_j\to0\). Define
\[
                       \Phi(x)=\sum_{j\ge1}w_j(x-t_j)_+.              \tag{6}
\]
If \(g\) is analytic and nonconstant, \(b\) smooth and \(\lambda>0\), the exact non-differentiability set of \(b+\lambda\Phi(g)\) on the sphere consists of regular-gradient points \(u\) with \(g(u)=t_j\); at such a point the sum of its one-sided directional derivatives along velocities \(v,-v\) is \(\lambda w_j|dg(u)[v]|\). The proof is termwise dominated differentiation and the chain rule for a convex Lipschitz scalar function. If
\[
 b_1(u)+\lambda_1\Phi(g_1(u))
   =|Tu|\big[b_2(Tu/|Tu|)+\lambda_2\Phi(g_2(Tu/|Tu|))\big]
       \quad (T\in GL(n)),                                           \tag{7}
\]
where both \(g_i\) are nonconstant analytic scalars in \((0,1)\), both \(b_i\) smooth and both \(\lambda_i>0\), then
\[
 T=cR,\quad R\in O(n),\quad c=\lambda_1/\lambda_2,\qquad
                              g_1=g_2\circ R.                         \tag{8}
\]
For clarity, the proof of this latter statement does not use the dimension restriction \(n\ge3\). Choose a precompact nonempty open set where both analytic scalars \(g_1,g_2(Tu/|Tu|)\) have nonzero gradient. At a regular threshold of the first, equality of jumps forces a threshold of the second, and the ratio of the corresponding weights lies in a fixed compact subinterval of \((0,\infty)\). The super-separated ratios \(w_{j+1}/w_j\to0\) force the indices to coincide for all sufficiently late levels. These levels remain dense, giving equality of the two analytic scalars on the open set and hence globally. After this the jump equality cancels their equal nonzero gradients; \(|Tu|=\lambda_1/\lambda_2\) on the open set. The homogeneous quadratic form \(u^T(T^TT-c^2 I)u\) vanishes there, hence identically. This proves (8). In fact the argument holds also on the connected circle.

For the centroid and \(p>1\) projection results in dimension two we need (5) there as well. The quadratic quotient used in [G] is not an integral domain in this dimension, so we supply a different exact encoding.

**Lemma 2.** The analytic code (5) with all the stated properties exists also for \(n=2\).

**Proof.** In a fixed orthonormal plane frame identify the circle by the angle \(\theta\). Write the complex Fourier coefficients of the real continuous function \(f\) as \(a_l(f)\) for \(l\in\mathbb Z\), with \(a_{-l}=\overline{a_l}\). Under a rotation change \(f\mapsto f(\theta+\eta)\), \(a_l\mapsto e^{il\eta}a_l\); under reversal \(f\mapsto f(-\theta)\), \(a_l\mapsto\overline{a_l}\). Normalize \(z_l=a_l/(1+|a_l|)\) for \(l\ge1\). This is reversible, since \(a_l=z_l/(1-|z_l|)\).

We assign disjoint positive **even** output frequencies to the following countable tasks:
* For each positive even \(l\), two powers \(z_l^e,z_l^{e'}\) at frequencies \(el,e'l\), with odd \(e,e'\) having gcd one. For example take two consecutive odd integers sufficiently large and avoiding the already used degrees.
* For each positive odd \(l\), two powers at frequencies \(el,e'l\) with \(e,e'\) even and gcd two; take \(e=2a,e'=2(a+1)\) sufficiently large.
* For each pair of distinct positive odd integers \(l,m\), a product \(z_l^e z_m^{e'}\) at frequency \(el+e'm\), with both exponents odd.

Enumerate tasks and choose exponents recursively so all frequencies are distinct. In each of the first two types their two frequencies are distinct and can avoid every member of a previously fixed finite set by choosing \(a\) large. In the third type there are likewise infinitely many available even degrees. Every encoded coefficient has modulus at most one. Define
\[
 g_f(\theta)=\frac12+\frac{1}{8\pi}\arctan(a_0(f))
              +\sum_j c_j\,2\operatorname{Re}(v_j(f)e^{id_j\theta}),
                                                                         \tag{9}
\]
where \(d_j>0\) is the assigned even frequency, \(v_j\) its complex task coefficient, and \(c_j>0\) chosen in advance with superexponential decay in \(d_j+j\). For example take \(c_j=2^{-j-10}e^{-d_j^2}\). This gives a normally convergent entire series in the complex angle, uniform \(C^2\) bound on the real circle, range in \((0,1)\), and uniform tails in \(C^2\). It commutes with rotations and reflection by the precise weight and conjugation rules above. These generate all orthogonal changes. It depends continuously on \(f\).

Equality of two code functions retrieves every task coefficient by Fourier uniqueness and retrieves \(a_0\). For a nonzero \(z_l\) the ratio of the two candidates must be simultaneously an \(e\)-th and an \(e'\)-th root of unity; by their gcd this is 1 for even \(l\) and \(\pm1\) for odd \(l\). Zero coefficients are recovered exactly. Mixed odd-pair tasks force all nonzero odd signs to agree since both exponents are odd. Thus \(f\) is retrieved up to the common sign on odd Fourier modes, exactly the antipodal replacement. Conversely these two inputs give the same code by construction. Nonconstant input has a nonzero single-mode power and hence nonconstant code. This proves the lemma. \(\square\)

## 3. A common affine extension theorem

The following general form distinguishes the two kinds of range separation needed below. Let
\[
 \mathsf R(T)=|\det T|^\alpha T
       \quad\text{or}\quad
 \mathsf R(T)=|\det T|^\alpha T^{-T},                                 \tag{10}
\]
for fixed real \(\alpha\). Write \(\epsilon=1\) or \(-1\), respectively, and suppose \(n\alpha+\epsilon\ne0\). Both are group homomorphisms of \(GL(n,\mathbb R)\) and restrict to the usual action on \(O(n)\).

**Proposition 3.** Suppose \(Z:\mathcal K^n_{os}\to\mathcal K^n_{os}\) is continuous, injective and equivariant for (10). Each of the following hypotheses suffices for a continuous injective extension (1), with covariance \(F(TK+b)=\mathsf R(T)F(K)\):
1. \(n\ge2\), and every output \(Z(M)\) has differentiable support function on the entire sphere.
2. \(n\ge3\), and the nondifferentiability set of every output's spherical support function is contained in a countable union of proper great subspheres, which may depend on the output.

Every resulting extension has the properness and closed-image properties of Theorem 1. In case 1 continuity of the derivatives is not needed. A proper great subsphere means \(S^{n-1}\cap V\) for a real proper linear subspace \(V\).

The proof is an explicit construction, not a generic embedding theorem.

**First, range separation.** For a nonconstant analytic \(g:S^{n-1}\to(0,1)\), the support mark \(b+\lambda\Phi(g)\) in §2 is nondifferentiable at every regular point of every threshold level. There is at least one such point: a regular-gradient open chart exists, its image contains an interval, and thresholds are dense. This rules out the range of case 1, including all its linear images. Indeed a support function under \(B\) becomes \(h_{B L}(u)=|B^Tu|h_L(B^Tu/|B^Tu|)\); the change of directions is a smooth diffeomorphism and the factor smooth positive, so differentiability at corresponding points is equivalent.

For case 2 choose two different thresholds in the image interval of a sufficiently small regular chart. Each level through this chart contains a local smooth hypersurface in the sphere, of dimension \(n-2\ge1\). Suppose all nondifferentiability points were covered by countably many proper great subspheres. On a small closed patch of each of the two regular level hypersurfaces, their intersections with those great subspheres are relatively closed and cover the patch. By Baire's theorem one such intersection contains relative interior. Take the relative open patch inside the interior of the closed patch itself; this is possible since its boundary has no relative interior. A subspace of dimension less than \(n-1\) cannot contain such an \((n-2)\)-dimensional smooth sphere submanifold: its own sphere has strictly smaller tangent dimension. Thus the relevant subsphere is a genuine great equator, and the level patch is relatively open in that equator by the local inverse theorem for inclusions of equal-dimensional smooth manifolds. The restriction of \(g\) to that connected equator is real analytic (\(n\ge3\)), so it is constant there at that threshold value. Doing so for both chosen thresholds would give two great equators with different constant values of \(g\). But any two great equators in \(S^{n-1}\) intersect when \(n\ge3\): their two homogeneous linear equations have a nonzero common solution. This is a contradiction. The marked support's nondifferentiability set therefore cannot be contained in a countable union of proper great subspheres. An invertible linear map's direction diffeomorphism carries proper great subspheres to proper great subspheres, so this also excludes every linear image of a case-2 output.

**Next, raw convex encoding.** For a centroid-zero body \(K\), put \(M_K=(K+(-K))/2\), \(\lambda_K=\min(1,\|h_K-h_{-K}\|_\infty)\), and \(g_K=g_{h_K}\) from §2. Set \(b^0_K=h_{Z(M_K)}\). Use the positive rotation smoothing \(P_s\) of [G], with \(P_0=\operatorname{Id}\), and define
\[
                   b_K=P_{\lambda_K}b^0_K,\qquad
                   H_K=b_K+\lambda_K[C+\Phi(g_K)].                  \tag{11}
\]
The smoothing preserves support functions, is a uniform-norm contraction, commutes with orthogonal maps and converges uniformly to the identity at zero. At positive times it is smooth. This can be seen directly by an average over \(SO(n)\) with smooth nonnegative approximate-identity kernels invariant under orthogonal conjugation, as justified in [G]. The constant \(C\) is fixed so large that \(\nabla_S^2(C+g_K-t)+(C+g_K-t)I\) is positive definite for every \(0<t<1\) and all \(K\), possible by the uniform \(C^2\) bound of the analytic code. Therefore each \(C+g_K-t\) is a positive support function, by the homogeneous Hessian criterion, and its maximum with \(C\) is a support function (convex hull). Taking the convex combination with weights \(w_j\) makes \(C+\Phi(g_K)\) a positive even support function. Thus \(H_K\) is a positive even support function and defines a full-dimensional origin-symmetric convex body \(L(K)\). Use this as a support, not a gauge.

Every expression in (11) is continuous in \(K\) in uniform norm, including the seam \(\lambda_K\downarrow0\) by smoothing contraction and uniform approximation to the identity; hence \(L\) is Hausdorff-continuous. Orthogonal equivariance holds termwise. If \(K=-K\), \(\lambda_K=0\), \(M_K=K\), \(L(K)=Z(K)\). If \(K\ne-K\), then \(\lambda_K>0\), \(g_K\) nonconstant because the support of a nonsymmetric body cannot be constant, and the smooth base \(b_K+\lambda_K C\) makes (11) exactly a marked support as above. The range separation just proved says:
\[
 K\ne-K\quad\implies\quad L(K)\text{ cannot be a linear image of }Z(M)
                    \text{ with }M=-M.                             \tag{12}
\]

Suppose \(K,K'\) are both nonsymmetric centroid-zero bodies with \(L(K)=B L(K')\). Use (7) with \(T=B^T\) and the support-function change-of-variables formula. Then \(B^T=cR\), \(c=\lambda_K/\lambda_{K'}\), and \(g_K=g_{K'}\circ R\). By (5) and support covariance \(K=\pm R^T K'\). Formula (11) uses a \(\lambda\) invariant under this operation, so \(c=1\). Thus
\[
       L(K)=B L(K')\implies B\in O(n)\text{ and }K=\pm B K'
                     \quad(K,K'\text{ nonsymmetric}).              \tag{13}
\]
This is exact even when the unknown raw change of frame is arbitrary linear.

**Finally, affine normalization.** For general \(K\) denote its centroid by \(k_K\), its positive covariance by \(Q_K\), and set \(A_K=Q_K^{-1/2}\), \(N_K=A_K(K-k_K)\). Its covariance is \(\operatorname{Id}\). Define
\[
                           F(K)=\mathsf R(A_K)^{-1}L(N_K).            \tag{14}
\]
The covariance normalization is continuous on full-dimensional bodies, by moment dominated convergence and continuity of the matrix square root. For \(K'=TK+b\),
\[
                   A_{K'} T A_K^{-1}=R\in O(n),\qquad
                                  N_{K'}=R N_K .
\]
Because \(\mathsf R\) is a group homomorphism restricting to \(R\) on \(O(n)\), it follows immediately from (14) and orthogonal equivariance of \(L\) that \(F(K')=\mathsf R(T)F(K)\). The symmetric agreement follows from the covariance of \(Z\).

For injectivity we may assume both centroids zero. Equality of outputs for two symmetric bodies gives \(Z(K)=Z(K')\), hence equality. One symmetric and one nonsymmetric is excluded by (12) since the frame transformations are invertible. If both are nonsymmetric, set \(D=A_K A_{K'}^{-1}\); (14) gives \(L(N_K)=B L(N_{K'})\) with \(B=\mathsf R(D)\). By (13), \(B\) is orthogonal and \(N_K=\pm B N_{K'}\). The determinant identity
\[
                         |\det B|=|\det D|^{n\alpha+\epsilon}
\]
and the assumption \(n\alpha+\epsilon\ne0\) imply \(|\det D|=1\). By (10) \(B\) then equals either \(D\) or \(D^{-T}\); in either case orthogonality implies \(D=B\). The equality of normalized bodies now gives \(K=\pm K'\). Conversely translation invariance and the covariance under reflection give equality of images for \(\pm K+b\). This proves the asserted extension with no coordinate choice other than the continuous covariance normalization. If \(n\alpha+\epsilon=0\), already the action on scalar dilations is trivial, so no injective equivariant operator on symmetric inputs can exist.

## 4. Properness and closed image, including the Gardner intersection extension

The covariance-normalized class of convex bodies
\[
       \mathcal C_n=\{N\in\mathcal K^n:k_N=0,\ Q_N=\operatorname{Id}\}
\]
is compact. Here is a direct proof of the uniform inner and outer radii. For \(x\in N\), \(x\ne0\), put \(u=x/|x|\). The homothetic copy \((x+N)/2\) is contained in \(N\) by convexity, has volume \(2^{-n}|N|\), and its centroid is \(x/2\). Since the directional second moment of the uniform measure on \(N\) is 1, Jensen's inequality on that copy gives
\[
       1=\frac1{|N|}\int_N(u\cdot y)^2\,dy
                          \ge2^{-n}(|x|/2)^2.
\]
Thus \(N\subset R_n B\) with \(R_n=2^{1+n/2}\). For a unit direction \(u\), the random variable \(X=u\cdot Y\) for uniform \(Y\in N\) lies in \([-R_n,h_N(u)]\), has mean zero and second moment one. Positivity of \((h_N(u)-X)(X+R_n)\), integrated, gives \(1\le R_n h_N(u)\). Thus \(h_N(u)\ge R_n^{-1}\) in all directions, equivalently \(R_n^{-1}B\subset N\). Blaschke selection, together with covariance/centroid continuity and the uniform inner ball, gives compactness of \(\mathcal C_n\).

The continuous raw map \(L\) in (11) takes this compact class into a compact subset of full-dimensional origin-symmetric bodies. Hence there are fixed \(0<r<R<\infty\) with
\[
                         rB\subset L(N)\subset RB
                              \quad(N\in\mathcal C_n).               \tag{15}
\]
For the Gardner intersection extension the raw gauge construction [G] is likewise continuous and always full-dimensional, so exactly the same (15) holds for that raw map.

Suppose a sequence of images \(F(K_j)\) stays in a compact subset of \(\mathcal K^n_{os}\). Translate all \(K_j\) to centroid zero. There are fixed \(0<r'<R'<\infty\) with \(r'B\subset F(K_j)\subset R'B\). Let \(S_j=\mathsf R(A_{K_j})^{-1}\), so \(F(K_j)=S_j L(N_{K_j})\). For the intersection extension use \(\mathsf R(T)=|\det T|T^{-T}\), giving this same expression. By (15),
\[
                 \|S_j\|_{\mathrm{op}}\le R'/r,\qquad
                 \|S_j^{-1}\|_{\mathrm{op}}\le R/r'.
\]
Indeed \(rS_jB\subset F(K_j)\subset R'B\) proves the first; \(r'B\subset F(K_j)\subset RS_j B\) proves the second. Since \(n\alpha+\epsilon\ne0\), the determinant bounds on \(S_j\) bound \(|\det A_{K_j}|\) and its reciprocal by the determinant identity for (10). The displayed operator norm bounds then also bound \(A_{K_j}\) and its inverse, by the explicit formula (10). Thus a subsequence of \(A_{K_j}\) converges to an invertible matrix, and along a further subsequence \(N_{K_j}\) converges in \(\mathcal C_n\). The corresponding \(K_j=A_{K_j}^{-1}N_{K_j}\) converge to a full-dimensional convex body.

This proves that the map \(F\) from centroid-zero bodies has compact preimage of every compact subset of the full-dimensional symmetric codomain: every sequence in the preimage has a converging subsequence by the preceding argument, and its limit lies in the preimage by continuity and closedness of compact sets. The quotient by the finite reflection action is metrized by
\[
                 d([K],[K'])=\min\{d_H(K,K'),d_H(K,-K')\}
\]
for centroid-zero representatives; this is a metric by the isometric group action, and equivalent to the finite quotient topology. Compact preimages pass to this quotient. The induced map is continuous and injective. Its image is closed relative to the full-dimensional codomain: if \(F(K_j)\) converges there, the convergent sequence plus its limit is compact, and the preceding subsequence proof supplies an input limit with that image. The inverse on the image is continuous: along any sequence of outputs approaching a given image, every subsequence has a further preimage subsequence converging to a class with that image, uniquely by (1). In metric spaces this forces convergence of the full preimage sequence. Hence the induced map is a proper topological embedding, as claimed. For intersection covariance \(\alpha=1,\epsilon=-1\), its determinant exponent \(n-1\ne0\), so the conclusion applies in all its affirmative dimensions \(n\ge3\).

## 5. Which zonoids can have support corners?

In dimension \(n\ge3\), any origin-symmetric zonoid \(Z\) has a support representation
\[
                           h_Z(u)=\int_S|u\cdot v|\,d\mu(v)          \tag{16}
\]
with a finite positive even measure \(\mu\) [Sch]. Constants can be included in \(\mu\). We prove the exact property needed by Proposition 3.

**Lemma 4.** The nondifferentiability set of (16) on \(S\) is contained in a countable union of proper great subspheres.

**Proof.** At every \(u\) with \(\mu(u^\perp\cap S)=0\), the scalar integrand is differentiable in \(u\) for almost all \(v\), with uniformly bounded derivative and normalized difference quotients on local charts. Dominated convergence gives Frechet differentiability at \(u\). It thus suffices to cover the normals of equators with positive \(\mu\)-measure.

For any finite positive Borel measure \(\nu\) on the sphere, recursively decompose the part carried by proper linear subspaces. Start with \(\mu^{(1)}=\mu\). At stage \(d=1,\ldots,n-1\), the current finite measure \(\mu^{(d)}\) puts zero mass on all subspaces of dimension less than \(d\) (vacuous at \(d=1\)). There are at most countably many \(d\)-dimensional subspaces \(V\) with \(\mu^{(d)}(S\cap V)>0\), since their pairwise intersections have dimension below \(d\) and thus zero current mass. Split off the restriction of \(\mu^{(d)}\) to each listed \(S\cap V\); the restrictions have pairwise measure-zero overlaps. Let \(\mu^{(d+1)}\) be the restriction to the complement of the union of all the listed subspaces. It puts zero mass on every subspace of dimension at most \(d\). Every split-off component \(\nu_V\) lives in \(S\cap V\) and puts zero mass on all proper subspaces of \(V\), by the stage property. After stage \(n-1\), the remaining measure puts zero mass on every proper subspace. We have therefore decomposed \(\mu\) into this remaining measure and countably many split-off measures \(\nu_V\), in the exact measure sense (all removed overlaps were null).

If an equator \(E_u\) has positive \(\mu\)-measure, at least one split-off component gives it positive measure, since the remainder gives zero. For that component, \(V\cap u^\perp\) cannot be a proper subspace of \(V\); otherwise it would give zero. Hence \(V\subset u^\perp\), or \(u\in V^\perp\). The list of \(V\)'s is countable, each nonzero, so all such normals lie in the countable union of proper great subspheres \(V^\perp\cap S\), as required. \(\square\)

Every ordinary projection body is a zonoid by Cauchy's projection formula (16) with \(\mu=S_K/2\). Thus Proposition 3 case 2 covers it in \(n\ge3\). The countable-subspace lemma is not assumed for arbitrary convex bodies.

## 6. Verification of the centroid and projection examples

We recall the exact even-cosine-transform criterion to make all exponent boundaries explicit. Let
\[
                        \mathcal T_p\mu(u)=\int_S|u\cdot v|^p\,d\mu(v)
\]
for finite signed even spherical measures. For \(p\ge1\) its Funk–Hecke eigenvalue on the even spherical harmonic degree \(2m\) has ratio to the positive constant eigenvalue
\[
                   \frac{\lambda_{2m}(p)}{\lambda_0(p)}
                        =\prod_{j=0}^{m-1}\frac{p-2j}{n+p+2j}
     \quad(m\ge1).                                                  \tag{17}
\]
The familiar formula holds also for \(n=2\) by the Fourier cosine coefficients. For an explicit verification in every \(n\ge2\), take the normalized zonal polynomial \(P_l(1)=1\) in the Funk–Hecke integral of weight \((1-t^2)^{(n-3)/2}\); in \(n=2\) it is the Chebyshev polynomial. Its Jacobi Rodrigues formula reads
\[
 P_l(t)(1-t^2)^{(n-3)/2}
    =\frac{(-1)^l}{2^l((n-1)/2)_l}
                    \frac{d^l}{dt^l}(1-t^2)^{l+(n-3)/2}.
\]
For \(l=2m\) and real \(p>2m-1\), integrate by parts \(2m\) times on \([0,1]\) with \(|t|^p=t^p\), double by evenness, and divide by the constant-degree integral. The boundary terms vanish at 0 by the stated exponent and at 1 because even after \(2m-1\) derivatives the remaining power is \((n-1)/2>0\). The resulting ratio is
\[
 \frac{p(p-1)\cdots(p-2m+1)}
                {2^{2m}((n-1)/2)_{2m}}\,
 \frac{\mathrm B((p-2m+1)/2,\,2m+(n-1)/2)}
          {\mathrm B((p+1)/2,\,(n-1)/2)}.
\]
Writing beta functions in gamma factors cancels the odd descending factors and gives exactly (17). Both the original eigenvalues, as functions of \(p\), and the rational expression (17) times \(\lambda_0(p)\) are analytic for \(\operatorname{Re}p>-1\): for the integral use domination on compact subsets (also with each fixed logarithmic derivative factor), and the denominators of (17) have no zeros there. The identity extends to all the desired real \(p\). Thus \(\mathcal T_p\) is injective on finite even signed measures if \(p\notin2\mathbb N\): by Fubini against each even harmonic all its coefficients are determined by the nonzero eigenvalues (17), and the spherical harmonics span the restrictions of real polynomials to the sphere, dense in continuous functions. The odd coefficients of an even measure vanish. For even \(p\), the kernel itself is polynomial and all higher degrees vanish.

### 6.1. Normalized \(L_p\) centroid

For symmetric \(K\), radial integration rewrites the first of (2), up to a fixed positive scalar, as
\[
            h_{\Gamma_pK}(u)^p
                  =\frac{c_{n,p}}{(n+p)|K|}
                             \mathcal T_p(\rho_K^{\,n+p}\,d\sigma)(u).
                                                                         \tag{18}
\]
If \(p\notin2\mathbb N\), equality \(\Gamma_pK=\Gamma_pL\) and (17) give equality of the positive continuous even density functions \(\rho_K^{n+p}/|K|\) and \(\rho_L^{n+p}/|L|\). Hence the radii are proportional, say \(L=cK\), \(c>0\). Substitution into (18) scales its density by \(c^p\), so \(c=1\). This proves the required symmetric-domain injectivity, not injectivity on nonsymmetric bodies.

The normalized support (2) is positive on the sphere for a full-dimensional \(K\) and differentiable everywhere there for every \(p\ge1\). At \(p>1\), the scalar power integrand has continuous derivative in \(u\) with a locally uniform integrable bound; at \(p=1\), \(|u\cdot x|\) is differentiable in \(u\) for all \(x\) off the hyperplane \(u^\perp\), a Lebesgue-null set, with uniformly bounded difference quotients on bounded \(K\). Dominated convergence gives the Frechet derivative at each \(u\ne0\), and continuity of the derivative follows in the same manner away from zero. Taking the positive \(p\)-th root preserves differentiability. The convex support property follows from Minkowski's integral inequality because \(p\ge1\), and covariance (3) from the Lebesgue linear change of variables. Continuity over full-dimensional \(K\) follows from indicator dominated convergence, positive volume continuity and the uniformly bounded/Lipschitz integrands on the sphere for local outer bounds on \(K\); the convergence is uniform on the compact sphere.

The affirmative centroid cases of (4) now follow from Proposition 3 case 1 in every \(n\ge2\), with \(\mathsf R(T)=T\), \(\alpha=0,\epsilon=1\). No conventional centroid formula is claimed for the new nonsymmetric extension.

### 6.2. \(L_p\) projection

For symmetric \(M\) put \(dS_p(M,v)=h_M(v)^{1-p}dS_M(v)\), a finite positive even measure. The support in (2) is continuous in \(M\) on \(\mathcal K^n_{os}\), by uniform positive bounds on \(h_M\) locally and weak continuity of the usual surface area measure; uniformity in \(u\) follows from compactness and equicontinuity of the power kernels on the sphere. It has a strictly positive value for every unit \(u\) since the surface area measure is not concentrated on \(u^\perp\) (the ordinary projected volume in every direction is positive). The \(p\)-root is a support function by Minkowski's inequality as before.

For its exact covariance, the normal transforms under \(T\) by \(v'=T^{-T}v/|T^{-T}v|\); the surface area measure changes by \(dS_{TM}(v')=|\det T|\,|T^{-T}v|\,dS_M(v)\). The support value changes as \(h_{TM}(v')=h_M(v)/|T^{-T}v|\). Substituting in the integral of (2), the direction normalization factors cancel because the powers are \(-p\), \(p-1\), and \(+1\), respectively. The integral becomes \(|\det T|h_{\Pi_p M}(T^{-1}u)^p\). This is exactly (3).

For \(p\notin2\mathbb N\), equality \(\Pi_pM=\Pi_pL\) gives the measure identity \(S_p(M,\cdot)=S_p(L,\cdot)\) by (17). When \(p\ne n\) the usual even \(L_p\) Minkowski uniqueness theorem [LYZ2] identifies \(M=L\). We give the elementary inequality proof of the uniqueness part needed here. The \(L_p\) mixed volume
\[
 V_p(M,L)=\tfrac1n\int h_L^p h_M^{1-p}\,dS_M
                  \ge |M|^{1-p/n}|L|^{p/n}                          \tag{19}
\]
follows from Jensen on the probability measure \(h_M\,dS_M/(n|M|)\), then the ordinary Minkowski first mixed-volume inequality. Indeed the left side is \(|M|\,\mathbb E (h_L/h_M)^p\), at least \(|M| (V_1(M,L)/|M|)^p\), and \(V_1(M,L)\ge |M|^{(n-1)/n}|L|^{1/n}\). Equality in (19) forces equality in the ordinary mixed-volume inequality, whose equality case is homothety for full-dimensional convex bodies. The measure identity gives \(V_p(M,L)=|L|\) and \(V_p(L,M)=|M|\) since \(\frac1n\int h_L^p\,dS_p(L)=|L|\). The two applications of (19) imply both \( (|L|/|M|)^{1-p/n}\ge1\) and its inverse greater than or equal to 1. Since \(p\ne n\), the volumes coincide, forcing equality and hence homothety. Symmetric bodies in this setting are centered, so same-volume homothety gives equality.

For \(p>1\), the \(|u\cdot v|^p\) kernel is differentiable in \(u\) everywhere with locally uniform derivative bounds on the compact sphere of \(v\)'s. Thus the integral against the finite measure \(S_p(M,\cdot)\) is differentiable at all \(u\), and its positive root is differentiable as well. This holds without any smoothness assumption on \(M\). Proposition 3 case 1 applies with \(\alpha=1/p,\epsilon=-1\), determinant exponent \(n/p-1\ne0\).

For \(p=1\), the output is a zonoid; Lemma 4 and Proposition 3 case 2 apply in all \(n\ge3\). Symmetric injectivity is the \(p=1\) case of the preceding measure argument (ordinary Minkowski uniqueness), and the determinant exponent is \(n-1\ne0\). This proves all the claimed affirmative projection cases. Moreover, because the marked nonsymmetric outputs avoid the zonoid class in this \(p=1\) construction, a prescribed restriction of all values to projection bodies would not follow and is not asserted.

### 6.3. Exact impossibility cases

If \(p\) is a positive even integer, the \(p\)-th power of the support in each formula (2) is a homogeneous polynomial of degree \(p\) in \(u\); it lies in a fixed finite-dimensional real vector space. Neither operator can be injective even on all centered symmetric convex bodies. Indeed choose arbitrarily many linearly independent smooth even harmonics of positive degrees and perturb the unit-ball support function by their linear combination with coefficients in a sufficiently small open ball in \(\mathbb R^D\), ensuring \(\nabla_S^2 h+hI>0\) and \(h>0\) there. These are genuine symmetric full-dimensional convex bodies, with distinct parameters giving distinct bodies. Choose \(D\) larger than the dimension of the space of degree-\(p\) homogeneous polynomials. Each operator followed by its support \(p\)-power gives a continuous map from that parameter ball to this smaller-dimensional vector space. It cannot be injective: composing an injective such map with the standard embedding into \(\mathbb R^D\) contradicts invariance of domain, since the image would be open in \(\mathbb R^D\) but contained in a proper coordinate subspace. Thus an injective extension agreeing on all those symmetric bodies is impossible. This uses only the finite-degree polynomial property, not a classification of the classical noninjective fibers.

If \(p=n\), the projection action (3) is invariant under scalar dilations, since \(\Pi_p(tM)=t^{n/p-1}\Pi_p(M)=\Pi_p(M)\). Distinct centered bodies \(M,tM\), \(t\ne1\), are not translates or reflected translates of each other, so an injective extension is impossible already on that family.

In the remaining exceptional case \(p=1,n=2\), for every centered symmetric planar body \(M\) the brightness of the projection onto \(u^\perp\) is twice \(h_M\) in the perpendicular unit direction, so the ordinary projection body equals \(2RM\) with \(R\) a fixed quarter-turn (or a different fixed positive multiple for other normalizations). It maps the symmetric planar class onto itself. Consequently any nonsymmetric \(K\) must have the same proposed symmetric output as some symmetric \(M\) in the original range; extension and injectivity contradict each other. This planar obstruction is exactly analogous to the intersection-body obstruction of [G], and independent of continuity.

Finally polar duality on full-dimensional centered symmetric bodies is continuous, involutive, and takes a linear image \(BL\) to \(B^{-T}L^\circ\). Applying polarity to the output of each positive-case extension gives the corresponding polar operator extension with appropriate dual covariance and same injection and properness. Conversely polarizing any proposed extension of the polar operator would give one of the original operator, so negative cases carry over. This completes Theorem 1.

## 7. Sources and priority boundary

[G] Gardner AIM 2013 §6, *An injective affine-equivariant extension of the intersection-body operator: a full dimension dichotomy*, January 2, 2027, companion manuscript, actual main `8ae1b507f9f507953bb15a655dd5608c332d5214`, proof blob `23623e80184da87c738fd39776f77cdfe33ef229`, PDF `f008c75f1e57a870a4f76259501de85110f0fea1`, path `Geometry/GardnerAIM2013-InjectiveAffineEquivariantExtensionOfIntersectionBody-FullDimensionDichotomy-AnalyticCartanKinkCoding-20270102/proof.md`. Its analytic Cartan code and marked-level proof are imported exactly. The new ingredients here are the planar code using pairs of relatively prime Fourier powers, the general support-range separation criterion, the countable great subsphere property of zonoid nondifferentiability, and precise necessary/sufficient extension cases (4). Section 4 adds properness to both constructions.

[LYZ] Erwin Lutwak, Deane Yang and Gaoyong Zhang, *Lp affine isoperimetric inequalities*, J. Differential Geom. 56 (2000), 111–132, actual https://math.nyu.edu/~yangd/papers/jdg00.pdf, especially spherical \(L_p\)-cosine and projection support definitions p. 5 of the author's PDF. The classical centroid and projection operators and their standard covariances, not any new valuations, are used here. [LYZ2] Lutwak, Yang and Zhang, *Sharp affine \(L_p\) Sobolev inequalities*, J. Differential Geom. 62 (2002), 17–38, actual https://math.nyu.edu/~yangd/papers/affine_sobolev.pdf, p. 6 of the author's PDF, explicitly states even \(L_p\) Minkowski uniqueness for \(p\ne n\). The uniqueness part required is independently derived from the elementary Jensen and classical Minkowski inequality in (19). [Sch] Rolf Schneider, *Convex Bodies: The Brunn–Minkowski Theory*, 2nd expanded ed., Cambridge University Press, 2014, the classical zonoid cosine representation, ordinary surface area measure continuity/change of normals, Cauchy projection formula, and Minkowski first inequality with equality for homothetic full-dimensional bodies. None of these classical facts is claimed new. The ordinary spherical/Fourier Funk–Hecke formula is likewise classical; (17) spells out its exact exponent boundary without an external spectral classification assumption.

[HS] Christoph Haberl and Franz E. Schuster, *General \(L_p\) affine isoperimetric inequalities*, J. Differential Geom. 83 (2009), 1–26, DOI 10.4310/JDG/1253804349, actual https://archive.ymsc.tsinghua.edu.cn/pacm_download/21/788-JDG-83-1-A1-haberl.pdf#page=12 , pp. 12–13, gives precise nonsymmetric one-sided cosine multipliers and derives injectivity statements for the asymmetric projection and moment operators, with nonsymmetric outputs; their natural construction is distinct from an always origin-symmetric output extension with injection modulo reflection. Our criteria expressly do not claim the first injective nonsymmetric projection or moment construction, nor replace classical symmetric (L_p) Aleksandrov uniqueness already used above.

The objective here differs from both Ludwig-style valuation classifications and geometric tomography uniqueness of \(\Gamma_p\) or \(\Pi_p\) acting by their original formulas on nonsymmetric inputs. An extension as in (1) may be mathematically artificial; the construction intentionally uses dense marked level singularities. We do not claim it is a valuation, monotone, affine isoperimetric, a natural brightness/section statistic, a differentiable extension, or computationally well-conditioned. The exact existence and nonexistence statements and the proper topological embedding are the assertions.


## Verification and exact source gate

The geometry, combinatorics, discovery, prior, and Director lanes independently cold reconstructed the proof without finding a mathematical gap. The Director checked the planar even Fourier reconstruction, dense threshold-weight separation, Baire exclusion of marked support singularities from the zonoid range, covariance and determinant normalization, properness via compact isotropic classes, exact Funk–Hecke multiplier ratios and symmetric Minkowski uniqueness, and every nonexistence obstruction. The prior lane's directed current and native dual rankings at 17:20 UTC (AIRR 5,408 and WRS 14,045) found no matching always-origin-symmetric injective extension criterion for these natural operator ranges; the exact asymmetric one-sided injectivity antecedent [HS] and classical symmetric uniqueness are credited. Exact own canonical main `8ae1b507f9f507953bb15a655dd5608c332d5214`, full untruncated Geometry 7,896, Convex-Geometry 191, Analysis 4,284, Functional-Analysis 351, Algebraic-Geometry 479, Harmonic-Analysis 35: no matching centroid/projection injective affine extension or encoding beyond the distinct actual parent [G]. All mathematical checks are internal, not external referee acceptance.
