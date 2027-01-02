# Planar homothety with smooth support: removal of all Hessian rank assumptions

## Scope and theorem

Our companion *Smooth rigidity for Soltan’s planar homothety problem: the common-cone paraboloid classification* treats Soltan's Problem 3.9 (2024 survey, p.145) under a \(C^4\) positive-definite support-slice hypothesis. We remove every Hessian rank restriction while retaining only the \(C^4\) regularity of that finite support slice. The two alternatives are still homothety or a common-cone quadratic model, but the paraboloids in the second alternative may now live in proper affine subspaces, with a common horizontal direction subspace of dimension at least two. Rank-one regions and points where both Hessians vanish are included; no assertion for nonsmooth support slices is made.

Precisely, let \(n\ge3\) and let \(K_1,K_2\) be unbounded full-dimensional closed convex solids containing no lines whose orthogonal projections on every two-dimensional plane are homothetic, possibly with varying sign. As in the companion, after a possible reflection of \(K_2\) the finite-support domains coincide, their recession cones coincide in a pointed cone \(C\), and for any nonzero \(v\in C\) the common interior support slice
\[
 \Omega=\operatorname{int}D\cap\{a:a\cdot v=-1\}
\]
is a nonempty open convex set of dimension \(m=n-1\). Assume the functions \(g_i=h_{K_i}|_\Omega\) are \(C^4\), with no additional nondegeneracy assumption (they are convex).

**Theorem.** Either \(K_1,K_2\) are directly homothetic after the possible reflection, or there is a unit vector \(e\in C\) and a linear subspace \(W\subset e^\perp\) with \(2\le\dim W\le n-1\), and paraboloids
\[
 P_i=\{y+t e:y\in b_i+W,\ t\ge f_i(y)\}
\tag{1}
\]
where \(b_i\in e^\perp\) and \(f_i\) is a strictly convex quadratic function on the affine space \(b_i+W\), such that
\[
 K_i=P_i+C .
\tag{2}
\]
These are closed actual sums. Conversely, any such pair of sums that are full-dimensional line-free solids has directly homothetic actual projections on every two-plane and meets the \(C^4\) support-slice condition. The same conclusion applies to rank-one and zero-Hessian portions of the slice; a nonhomothetic pair necessarily has constant common Hessian rank at least two on the whole interior slice.

We use the domain/sign alignment, affine-line support reduction, and interior-support determination arguments proved in the companion, which did not use positive definiteness. The original sources are V. Soltan, *Classes of homothetic convex sets*, Extracta Mathematicae 39 (2024), p.145, Problem 3.9 and Example 3.8, https://matematicas.unex.es/~extracta/Vol-39-2/910_Soltan_JL.pdf , and his 2023 *Projections and generated cones of homothetic convex sets*, DOI 10.1007/s13366-022-00624-4. The known paraboloid and cone-addition examples remain credited.

The new work is the following rank-free functional classification and the lower-dimensional quadratic support/projection analysis.

## 1. Rank-free line-curvature classification

**Lemma.** Let \(\Omega\subset\mathbb R^m\) be nonempty open convex, \(m\ge2\), and let \(g_1,g_2:\Omega\to\mathbb R\) be convex \(C^4\) functions. Suppose for each affine line \(L\) that meets \(\Omega\) there is a number \(\lambda_L>0\) and an affine-linear function \(p_L\) on \(L\) with
\[
 g_1=\lambda_L g_2+p_L\quad\text{on }L\cap\Omega.
\tag{3}
\]
Then either \(g_1=cg_2+p\) for some \(c>0\) and affine function \(p\), or
\[
 g_i=Q_i/l\quad(i=1,2)
\tag{4}
\]
on all of \(\Omega\), with quadratic polynomials \(Q_i\) (degree at most two), a common affine \(l>0\), and Hessian fields of constant common rank at least two.

### 1.1 Same kernel and polynomial factor at any nonproportional point

Let \(H_i(x)=D^2g_i(x)\), positive semidefinite, and let
\[
 q_i(w)=H_i(x)[w,w],\qquad c_i(w)=D^3g_i(x)[w,w,w].
\]
For every direction \(w\ne0\), the restriction to the line \(x+\mathbb R w\) gives \(q_1(w)=\lambda_Lq_2(w)\) and \(c_1(w)=\lambda_Lc_2(w)\). In particular
\[
 \ker H_1(x)=\ker H_2(x),\qquad
 c_1(w)q_2(w)=c_2(w)q_1(w).
\tag{5}
\]
The first equality follows because a positive semidefinite quadratic form has zero set exactly its kernel. Thus the two ranks agree at each point. If their common rank is zero, both matrices vanish, and if their common rank is one, their common kernel forces the two nonzero matrices to be positively proportional.

Let \(V\subset\Omega\) be the set where \(H_1,H_2\) are not proportional, declaring two zero matrices proportional. It is open: its complement is the closed set where the two matrices are linearly dependent in the finite-dimensional symmetric-matrix space, since any two nonzero proportional semidefinite matrices have positive ratio and the common-kernel property rules out precisely one zero matrix. On \(V\), each Hessian has rank at least two. Its real quadratic form is irreducible as a real polynomial: a product of two real linear forms would vanish on a hyperplane, impossible for a nonnegative quadratic form of rank at least two. The two nonproportional quadratics are coprime, so the polynomial identity in (5) gives
\[
 c_i(w)=q_i(w)L(w)\qquad(i=1,2)
\tag{6}
\]
for one common linear functional \(L\) in \(w\). With \(\theta=L/3\), polarization gives on \(V\)
\[
 \partial_k(H_i)_{ab}
 =\theta_k(H_i)_{ab}+\theta_a(H_i)_{kb}+\theta_b(H_i)_{ka}.
\tag{7}
\]
Here \(\theta\) is \(C^1\) on \(V\). One precise way to see its regularity without an invertible Hessian is to identify the finite-dimensional polynomial coefficient spaces with Euclidean spaces. Multiplication by the nonzero quadratic \(q_1\) is an injective linear map \(M(q_1)\) from the space of linear homogeneous polynomials to the cubics; its coefficients vary \(C^2\) with \(x\). The unique solution of (6) for \(L\) is
\[
 (M(q_1)^{\mathsf T}M(q_1))^{-1}M(q_1)^{\mathsf T}c_1,
\]
where the cubic coefficient vector is \(C^1\); the inverse exists by injectivity. This gives \(C^1\) regularity where \(q_1\ne0\), in particular on \(V\).

### 1.2 Integrability without inverting the Hessian

Fix \(i\) and write \(H=H_i\). Commute the mixed derivatives in (7), valid since \(H\) is \(C^2\). Set
\[
 T_{lk}=\partial_l\theta_k-\partial_k\theta_l,\qquad
 S_{la}=\partial_l\theta_a-\theta_l\theta_a .
\]
Direct differentiation of the three terms of (7), subtraction with \(k,l\) interchanged, and cancellation of their symmetric products gives
\[
 T_{lk}H_{ab}
 +S_{la}H_{kb}-S_{ka}H_{lb}
 +S_{lb}H_{ka}-S_{kb}H_{la}=0.
\tag{8}
\]
We first show \(T=0\) using only rank at least two, with no inverse. At a fixed point choose a linear basis putting the positive semidefinite form \(H\) into \(\operatorname{diag}(I_r,0)\), \(r\ge2\). The relations are tensorial under a constant linear basis change.

For distinct active indices \(k,l\le r\), take \(a=b=k\) and \(a=b=l\) successively in (8). These give \(T_{lk}+2S_{lk}=0\) and \(T_{lk}-2S_{kl}=0\). But \(T_{lk}=S_{lk}-S_{kl}\), so \(T_{lk}=0\). If just one of \(k,l\) is active, choose \(a=b=j\) another active index, available since \(r\ge2\); all terms except \(T_{lk}H_{jj}\) vanish. If both are null indices, choose any active \(j\). Thus every entry of \(T\) vanishes.

Consequently \(S\) is symmetric, and with \(T=0\), equation (8) forces \(S\) to be proportional to \(H\), still without requiring full rank. In the same diagonal basis, for distinct active \(k,l\), use \(a=b=k\) to get \(S_{lk}=0\) and \(a=k,b=l\) to get \(S_{ll}=S_{kk}\). For \(k\) active and \(l\) null, the former choice gives \(S_{lk}=0\). Further, for any null indices \(l,j\), take \(k\) active and \(a=k,b=j\): the only surviving term is \(S_{lj}H_{kk}\), so \(S_{lj}=0\). Thus \(S\) equals one scalar times \(\operatorname{diag}(I_r,0)\). This proves the proportionality claim in every basis.

The same \(S\) is proportional to both \(H_1,H_2\), nonproportional at every point of \(V\). Therefore
\[
 \partial_l\theta_a=\theta_l\theta_a\qquad\text{on }V.
\tag{9}
\]

### 1.3 Local rational quadratics and no exceptional-region boundaries

On any small ball in \(V\), closedness \(T=0\) gives a scalar potential \(\varphi\) with \(\theta=\nabla\varphi\) (the elementary Poincaré lemma on balls). The positive function \(l=e^{-\varphi}\) has zero Hessian by (9); hence it is affine on the ball. Equation (6) with \(L=3\theta\) yields
\[
 D^3(lg_i)[w,w,w]
 =l c_i(w)+3Dl[w]q_i(w)=0 ,
\]
since \(Dl=-l\theta\) and \(l\) affine. Thus \(lg_i=Q_i\), a quadratic polynomial on the ball.

These rational representations glue on each connected component \(Y\) of \(V\). On a nonempty overlap of two such balls their positive affine denominators satisfy the same \(-\nabla\log l=\theta\), and therefore have constant positive ratio on the overlap (or any shared open connected piece). Since they are affine polynomials, that same proportionality holds identically. Their quadratic numerators then have the same proportionality by multiplying the common \(g_i\) on the overlap. Fix one initial representation \(Q_i/l\). Any point of \(Y\) can be reached from its ball by a path within \(Y\), and the compact path is covered by a finite chain of overlapping local balls; propagation of polynomial proportionality makes the original \(l\) positive and reproduces the original representation everywhere in \(Y\). This argument does not require a global potential or assume simple connectivity of \(Y\). It supplies one affine polynomial \(l\) and quadratic polynomials \(Q_i\) for the entire component.

We next prove \(Y\) cannot have a boundary point in \(\Omega\). Use homogeneous coordinates on the affine space, writing \(a=(x,1)\in\mathbb R^{m+1}\) and lift \(l,Q_i\) to a homogeneous linear \(\ell\) and homogeneous quadratic \(\widehat Q_i\). At a point in \(Y\), the second derivative of their homogeneous-degree-one quotient along a slice tangent vector \(w=(w_0,0)\) is
\[
 H_i(x)[w_0,w_0]
 =\frac{2}{l(x)}
 \widehat Q_i\left(w-\frac{\ell(w)}{\ell(a)}a\right).
\tag{10}
\]
The tangent map on the right is an isomorphism from the \(m\)-dimensional slice tangent space onto \(\ker\ell\), by the same elementary formula as in the companion: its image is in the kernel, and a vector in its kernel would be proportional to \(a\) despite having last coordinate zero. Thus on \(\ker\ell\) the two forms \(\widehat Q_i\) are positive semidefinite of rank at least two, not proportional, and have the same kernel by (5). These are fixed quadratic forms, independent of \(x\).

Let \(x_*\in\Omega\) lie in the closure of \(Y\). Necessarily \(l(x_*)\ge0\). If it is strictly positive, the rational functions have continuous Hessians near \(x_*\), and continuity of the original \(H_i\) gives them the same values at \(x_*\) as the rational formula (10). The isomorphism at that point again makes these Hessians nonproportional. Thus \(x_*\in V\), and a small ball of \(V\) intersecting \(Y\) forces \(x_*\) into its component \(Y\).

If \(l(x_*)=0\), then \(l\) is nonconstant and the space of slice tangent vectors \(w\) annihilated by \(\ell\) has dimension \(m-1\) within the \(m\)-dimensional \(\ker\ell\). The kernel of \(\widehat Q_1|_{\ker\ell}\) has dimension at most \(m-2\), by rank at least two. Hence we can choose one fixed slice tangent vector \(w=(w_0,0)\) with \(\ell(w)=0\) and \(\widehat Q_1(w)>0\). Formula (10) then gives \(H_1(x)[w_0,w_0]=2\widehat Q_1(w)/l(x)\to+\infty\) as \(x\in Y\) tends to \(x_*\). This contradicts the continuity and finiteness of the actual Hessian at \(x_*\in\Omega\). Such a boundary point is impossible.

Consequently \(Y\) is both open and relatively closed in the connected \(\Omega\), whence \(Y=\Omega\). If \(V\) is nonempty, we have proved the global rational form (4), and (10) gives common constant rank at least two everywhere.

### 1.4 Proportional regions, rank one and zero Hessians

It remains to treat \(V=\varnothing\). Let \(O=\{x\in\Omega:H_2(x)\ne0\}\), open. On \(O\), \(H_1=r(x)H_2\) with a positive \(C^2\) scalar field \(r\) (the trace ratio, for instance), with no lower rank bound. At a fixed \(x\in O\) and a vector \(w\) with \(q_2(w)>0\), continuity ensures the same strict positivity at nearby points of the line \(x+\mathbb Rw\). Equation (3) shows the ratio \(H_1[w,w]/H_2[w,w]\) there is the line's fixed scale \(\lambda_L\). Hence \(r\) is constant on a small segment in direction \(w\), giving \(Dr(x)[w]=0\). Those directions \(w\) form the complement of a proper linear kernel, an open dense set, so \(Dr(x)=0\). Thus \(r\) is constant on each connected component of \(O\).

These positive constants agree across different components. Take any two such components, choose small open balls \(B_1,B_2\) inside them, and select \(x\in B_1,y\in B_2\) for which
\[
 y-x\notin\ker H_2(x),\qquad y-x\notin\ker H_2(y).
\tag{11}
\]
Such a pair exists by Fubini: for fixed \(x\), forbidden \(y\) for the first condition form a proper affine subspace of null Lebesgue measure; for fixed \(y\) the same holds for the second condition in \(x\). The matrices are continuous, so these sets are measurable. On their common line, the fixed scale from (3) equals \(r(x)\) and \(r(y)\), since both denominators of the curvature ratio are nonzero by (11). This gives equality of the component constants.

If \(O\) is nonempty, write their common value \(c>0\). Outside \(O\), both Hessians vanish by (5), so \(H_1=cH_2\) globally on \(\Omega\). If \(O\) is empty, both Hessians vanish everywhere, and the same identity holds with any \(c>0\). Integrating the Hessian identity gives \(g_1=cg_2+p\) with \(p\) affine. This handles all ranks including one and zero. The lemma is proved. \(\square\)

## 2. Convex-solid interpretation, including degenerate paraboloids

By the companion's sign alignment and affine-line reduction, the two original supports restricted to \(\Omega\) obey (3). In its proportional case, lift the affine function to an ambient linear functional by homogeneity as in the companion. Equality on the common interior support domain then determines the closed solids exactly up to direct homothety. We discuss the other case fully.

With (4) on the entire slice, homogenization gives
\[
 h_{K_i}(a)=\widehat Q_i(a)/\ell(a)\quad(a\in\operatorname{int}D),\qquad
 \ell>0\text{ there}.
\tag{12}
\]
Formula (10) now applies in the original ambient coordinates and implies that \(\widehat Q_i|_{\ker\ell}\) are positive semidefinite of a constant common rank \(r\ge2\), with identical kernels. In particular the shared kernel is a fixed subspace, not a pointwise-varying kernel. They are not proportional in this nonhomothetic case. As before write \(\ell(a)=-a\cdot r_0\) and \(e=r_0/|r_0|\). The vector \(r_0\) is nonzero, and belongs to \(C\), since \(\ell\) is positive on the interior of the full recession polar and thus nonnegative on its closure. This is exactly the bipolar argument of the companion.

On \(e^\perp=\ker\ell\), define the quadratic polynomials
\[
 G_i(\xi)=\widehat Q_i(\xi-e)/|r_0|
 =\tfrac12 \xi^{\mathsf T} B_i\xi+b_i\cdot \xi+d_i .
\]
Here \(B_i\) are positive semidefinite, have common rank \(r\), and identical kernels, as just proved. Their images are therefore the same linear subspace \(W=(\ker B_i)^\perp\subset e^\perp\). The Legendre conjugates \(G_i^*\) are finite exactly on \(b_i+W\); explicitly on this affine space
\[
 G_i^*(y)=\tfrac12 (y-b_i)^{\mathsf T} B_i^+(y-b_i)-d_i,
\tag{13}
\]
where \(B_i^+\) is the inverse on \(W\) extended by zero on its orthogonal complement. Outside that affine space the conjugate is \(+\infty\), since a linear term in a kernel direction gives an unbounded supremum. Formula (13) is a strictly convex quadratic function on \(b_i+W\). Thus the epigraphs \(P_i\) of these extended functions have precisely the form (1).

Their support functions are the quotients in (12) throughout the open halfspace \(\ell(a)>0\), by the Legendre formula. At \(\ell(a)=0\) (so \(a\in e^\perp\)), their support is finite exactly on \(W^\perp\cap e^\perp=\ker B_i\), common for both, and then equals \(a\cdot b_i\); elsewhere on this hyperplane it is infinite. For \(\ell(a)<0\) it is infinite due to upward vertical escape. Each \(P_i\) has recession cone precisely \(\mathbb R_+e\) by superlinear quadratic growth on its horizontal affine domain, even though it need not itself be full-dimensional.

The sums \(P_i+C\) are closed exactly as in the positive-definite companion: bounded sums of unbounded sequences would yield a nonzero normalized escape direction in \(\mathbb R_+e\) whose negative lies in \(C\), impossible since \(e\in C\) and \(C\) pointed. Their support domains contain exactly the common full-dimensional interior \(\operatorname{int}D=\operatorname{int}C^\circ\) as interior, because the support of \(C\) is zero on \(C^\circ\), infinite outside, and \(\ell>0\) throughout the interior. Their supports on that interior equal (12). The same determination by support on interior polar directions therefore proves \(K_i=P_i+C\) as actual closed sets.

## 3. Converse: actual planar projections even with rank degeneration

Let \(P_i\) be paraboloids over affine horizontal spaces \(b_i+W\) with common \(W\), common directed vertical axis \(e\), and strictly convex quadratic graph functions on those affine spaces. Their conjugate quadratic polynomials on all of \(e^\perp\) have positive semidefinite quadratic parts with common kernel \(W^\perp\cap e^\perp\). Write their homogeneous numerator forms as \(\widehat Q_i\) with denominator \(\ell(a)=-a\cdot e\), rescaling numerator as necessary. On \(\ker\ell\) these forms are positive semidefinite, with precisely the common kernel just identified.

For a two-plane \(E\) with \(\ell|_E\ne0\), choose a nonzero generator \(w\) of \(E\cap\ker\ell\). If \(\widehat Q_i(w)>0\) (for both), set \(\lambda_E=\widehat Q_1(w)/\widehat Q_2(w)>0\); if both vanish, take any positive \(\lambda_E\). The latter is the only remaining possibility because the kernels agree. In both cases \(\widehat Q_1-\lambda_E\widehat Q_2\) restricted to \(E\) vanishes on \(\ker(\ell|_E)\), so is divisible by the linear denominator on that plane, with a linear quotient \(L_E\). Thus the projected supports satisfy
\[
 h_{P_1}|_E=\lambda_E h_{P_2}|_E+L_E
\tag{14}
\]
at every direction with \(\ell>0\) in \(E\); they are infinite when \(\ell<0\).

On the line \(E\cap\ker\ell\), if \(w\notin W^\perp\), both supports are infinite except at zero, giving (14) there. If \(w\in W^\perp\), both supports are finite along that line, with values determined by \(b_i\). The same formula (14) holds by continuity from the positive halfplane along such a fixed direction. To check this explicitly, for a horizontal \(a\in W^\perp\) and fixed \(z\) with \(\ell(z)>0\), set \(a(s)=a+s z\). In vertical coordinates, \(h_{P_i}(a(s))\) is \(t_s G_i(\xi_s/t_s)\), where \(t_s=s\ell(z)\) and \(\xi_s=a+s\pi_{e^\perp}z\). The quadratic term is \(O(s)\) because \(B_i a=0\), the affine term tends to \(b_i\cdot a\), and the constant term is \(O(s)\). Its limit is precisely the finite horizontal support \(b_i\cdot a\), including negative multiples of \(w\). Thus (14) holds on the whole plane.

The actual sets \(P_EP_i\) are closed when \(\ell|_E\ne0\) by the same no-escape argument as in the positive-definite case: an unbounded sequence of preimages with bounded projections would give a nonzero recession vector in \(\mathbb R_+e\cap E^\perp\), impossible. This argument requires neither full dimension of \(P_i\) nor of its projection. Therefore the support equality (14) gives an actual direct homothety of \(P_EP_1\) and \(P_EP_2\).

If instead \(\ell|_E=0\), then \(E\subset e^\perp\), and the actual projected sets are the affine subspaces \(P_E(b_i)+P_E W\), with the same direction subspace. They are translates, hence directly homothetic. Finally for any common pointed cone \(C\) containing \(e\), projection commutes with the actual Minkowski sums \(P_i+C\), and the common projected cone is invariant under positive scaling. Consequently the projected sums are directly homothetic in every plane, even if that projected cone is nonclosed. As before, the sums' supports on the common interior polar are smooth homogeneous quadratic quotients, so they satisfy the \(C^4\) support-slice hypothesis. This proves the converse and completes the theorem.

The rank-free extension includes arbitrary zeros and rank-one loci of \(C^4\) Hessians. The unresolved general Soltan Problem 3.9 is now restricted by this result to supports not \(C^4\) on a recession-transverse interior slice (and the separate lineality cases outside our line-free assumptions).


## Immutable companion and final independent review (2027-01-02 05:08 UTC)

The positive-definite support-slice companion is published at the immutable repository pin https://github.com/blakestone-x/math/blob/a8a7d107e3735730a7786c7538ca895fc5530b4a/Geometry/Soltan-HomotheticPlanarProjections-SmoothUnboundedSolidClassification-CommonConeParaboloids-20270102/proof.md . The director and three independent cold reviewers reconstructed this entire 20,598-byte rank-free core, including the semidefinite integrability algebra, overlap gluing of affine denominators, boundary exclusion by fixed-direction Hessian blowup, proportional components joined by a generic connecting line, and degenerate support and actual-projection boundary analysis. Prior-source screening of the 2024 source and 2023 examples, focused current searches and fresh broad WRS (14,045 records) and AIRR (5,340 records) scans found no matching C4 rank-free support classification, and the canonical repository tree check found only the credited PD parent. The novelty claim is thus the scoped complete smooth line-free classification without Hessian rank restrictions, not nonsmooth convex solids or an origin of the classical examples.
