# Local dynamics and sharp return stability for every lower-order ordinary and polar projection body without smoothness

January 2, 2027. A companion to [P], using its nonsmooth projection-volume compactness via exact finite Steiner interpolation rather than a curvature-density linearization.

## 1. Statements

Let \(n\ge3\), \(p=n-1\), \(B=B_2^n\), and \(\kappa_d=|B_2^d|\). Fix an integer \(1\le i<p\). For \(p\)-dimensional intrinsic volumes in the convention
\[
 |C+tB_2^p|=\sum_{k=0}^p \kappa_{p-k} V_k(C)t^{p-k},
\]
write \(\Pi_i K\) for the order-\(i\) projection body, whose support function is \(V_i(P_{u^\perp}K)\) at \(u\in S^{n-1}\). This is a classical Minkowski valuation and yields a full-dimensional origin-symmetric body whenever \(K\) is full-dimensional. Normalize
\[
 M_i(K)=\frac{\Pi_i K}{V_i(B_2^p)},\qquad M_{i,+}(K)=M_i(K),\qquad M_{i,-}(K)=M_i(K)^\circ.
\]
Both fix \(B\), and have respective homogeneous degrees \(i,-i\). For \(L\) with nonempty interior put \(N(L)=(\kappa_n/|L|)^{1/n}L\) (positive volume normalization about the origin), and let \(V_\pm=N\circ M_{i,\pm}\) for this fixed \(i\). Unlike top-order projection, these operators are not asserted to respect affine classes. Only rotations, origin-preserving scalar dilations, and their classical translation invariance on the input are used.

**Theorem 1.** Let \(q_i=i/(n-1)\). For each fixed \(q_i<q<1\), there exist \(\varepsilon,C>0\) depending on \(n,i,q\) such that every origin-symmetric convex body \(K\) with \(|K|=\kappa_n\) and \(\delta(K)=\|h_K-1\|_\infty\le\varepsilon\) satisfies
\[
 \delta(V_\pm^a K)\le C q^a\delta(K)\qquad(a\ge0).
 \tag{1}
\]
No smoothness or curvature-density hypothesis is imposed. The same local attraction holds following a translation of a nonsymmetric initial body sufficiently close to \(B\), because the first image is symmetric and remains close; raw volume-normalized iterates converge to the centered Euclidean ball, not just an affine class. The threshold \(q_i\) is sharp for an estimate uniform over a neighborhood and all \(a\), even for smooth symmetric positive-curvature inputs. We do not assert a uniform endpoint bound at \(q=q_i\).

For a convex body \(K\) containing the origin in its interior use the scale-invariant centered projective distance
\[
 D(K,L)=\operatorname{osc}_{S^{n-1}}\log(h_K/h_L)
       =\operatorname{osc}_{S^{n-1}}\log(\rho_K/\rho_L).
\]
The equality holds because either pair of extreme ratios gives the same optimal two-sided dilational inclusions. Write \(d(K)=D(K,B)\). For a fixed integer \(j\ge1\), set \(e_{j,\pm}(K)=D(M_{i,\pm}^j K,K)\). These definitions concern actual centered bodies and not Banach–Mazur equivalence.

**Theorem 2.** For every fixed \(n,i,j\) in the above range there are positive constants \(\varepsilon',c,C'\) such that for every origin-containing convex \(K\), symmetric or not,
\[
 d(K)\le\varepsilon'\quad\Longrightarrow\quad
 c\,d(K)\le e_{j,\pm}(K)\le C'\,d(K).
 \tag{2}
\]
In particular \(B\), up to dilation, is an isolated positive centered return point of every finite iterate, including the polar iterations, in this nonsmooth neighborhood. The order in (2) cannot be improved. No global fixed-point classification is claimed for \(i>1\).

**Theorem 3 (degree one, global).** For \(i=1\), both volume-normalized maps converge from every full-dimensional initial convex body to \(B\); after the first step, all iterates are symmetric, and every geometric rate \(q>1/(n-1)\) holds with a prefactor depending on the initial body. The nonpolar degree-one harmonic formula and its fixed-point consequence are classical, so the relevant additional conclusion is the polar iteration and its uniform local rate and return estimate.

The antecedents [OM], [OMS], and [S] below are credited explicitly. In particular the degree \(i\) Funk multipliers and the ordinary smooth dynamics are not new. The new assertion is nonsmooth local uniform attraction and sharp threshold, for both signs, and the centered return residual. The first projection-volume compactness and envelope estimates needed here were proved in [P] for top order; the finite interpolation below transfers the exact difficult estimates to lower orders.

## 2. Finite Steiner interpolation gives the full lower-order analytic input

Use normalized spherical measure, and write \(R\) for Funk averaging over equators. For \(t\ge0\), orthogonal projection commutes with Minkowski addition of \(tB\). Put
\[
 L_t=(K+tB)/(1+t),\qquad H_k(K)=h_{\Pi_k K}/V_k(B_2^p)
\]
for \(1\le k\le p\), and \(H_0(K)=1\). The unit \(p\)-ball has \(V_k(B_2^p)=\binom pk\kappa_p/\kappa_{p-k}\), by its exact Steiner expansion. Therefore on the sphere,
\[
 (1+t)^p H_p(L_t)
   = \sum_{k=0}^p \binom pk t^{p-k} H_k(K).
 \tag{3}
\]
Here \(H_p=h_{\Pi K}/\kappa_p\). Fix the \(p+1\) distinct nonnegative numbers \(t=0,1,\ldots,p\). Evaluating a polynomial of degree at most \(p\) at these points gives an invertible Vandermonde system. Each function \(H_i(K)-1\) is consequently a fixed finite real linear combination, depending only on \(p,i\), of the functions \(H_p(L_t)-1\); the constants \((1+t)^p\) and \(\binom pi\) are absorbed. This is a pointwise identity for all convex bodies, not an asymptotic formula.

We recall the following exact consequences of [P, §§3–5 and §7], already proved and independently audited there. If \(\eta_l\downarrow0\), \(K_l\) is symmetric and lies between \((1-O(\eta_l))B\) and \((1+O(\eta_l))B\), put \(f_l=(h_{K_l}-1)/\eta_l\), \(r_l=(\rho_{K_l}-1)/\eta_l\), and \(g_{p,l}=(H_p(K_l)-1)/\eta_l\). Then:

(a) \(g_{p,l}\) is relatively compact in \(L^2\), without curvature-density or differentiability assumptions (the low/high harmonic estimates in [P, Lemma 2]).

(b) \(f_l,r_l\) are uniformly bounded, with Lipschitz constants \(O(\eta_l^{-1/2})\); if either converges in \(L^2\), they both converge to the same \(F\). If \(f_l\to F\) in \(L^2\), then for every fixed \(c\),
\[
 {\mathcal L}_{c\sqrt{\eta_l}}f_l\to |F|\text{ in }L^2,\qquad
 {\mathcal L}_s f(u)=\sup_{\operatorname{dist}(u,v)\le s}|f(v)|.
 \tag{4}
\]
This is the Vitali local-envelope lemma and the exact radial/support minimizing and maximizing envelopes from [P, §§3,5]; the support-to-radial direction follows by applying the same local-envelope estimate to the negative support perturbation.

(c) When \(f_l,r_l\to F\) in \(L^2\), the exact radial volume bounds on hyperplane shadows imply \(g_{p,l}\to pRF\) in \(L^2\). At all stages, regardless of a limit, they give
\[
 |g_{p,l}(u)|\le C_p R{\mathcal L}_{c\sqrt{\eta_l}} f_l(u).
 \tag{5}
\]
The multiplier \(C_p\) needs only an absolute near-ball sandwich (like \(B/2\subset K_l\subset2B\)); the radius coefficient \(c\) may depend on the fixed \(O(\eta_l)\) constant. The same signed and envelope statements for the polar image follow by taking its radial function \(1/H_p(K_l)\), and then the support maximizing envelope. The rotation-shift inequality
\[
 \sup_{\operatorname{dist}(v,u)\le s} R({\mathcal L}_t F)(v)
 \le R({\mathcal L}_{s+t}F)(u)
 \tag{6}
\]
follows by a rotation moving \(u\) to \(v\) with every spherical displacement at most \(\operatorname{dist}(u,v)\).

(d) \(R^2\) has a positive normalized zonal kernel proportional to \((1-(u\cdot v)^2)^{-1/2}\), integrable on sphere dimension \(p\ge2\). This kernel is in \(L^{4/3}\) uniformly in either variable, since the local radial power is \(s^{p-1-4/3}\). Minkowski's inequality yields \(R^2:L^1\to L^{4/3}\), and Hölder yields \(R^2:L^4\to L^\infty\). Interpolate with parameter \(2/3\) to obtain \(R^2:L^2\to L^4\), and hence
\[
 \|R^4 F\|_\infty\le C_p'\|F\|_2 .
 \tag{7}
\]
The exact Funk multipliers are 1 on constants, zero on odd degrees, and
\[
 r_{2k}=(-1)^k
 \frac{1\cdot3\cdots(2k-1)}{p(p+2)\cdots(p+2k-2)} ,
 \qquad k\ge1.
 \tag{8}
\]
In particular the norm of \(iR\) on even mean-zero \(L^2\) is precisely \(i/p\), attained at degree two.

These top-order estimates can be transferred rigorously. For each of our finitely many \(t\)'s, \(L_{l,t}\) has support perturbation \(f_l/(1+t)\) at the same denominator \(\eta_l\). It satisfies the required near-ball sandwich. If \(f_l\to F\), its radial perturbation also converges to \(F/(1+t)\) by (b). Formula (3) and (a) now show that
\[
 g_{i,l}=(H_i(K_l)-1)/\eta_l
 \quad\hbox{is relatively compact in }L^2.
 \tag{9}
\]
Indeed the finite family of top-order perturbations is precompact jointly. If \(f_l\to F\) in \(L^2\), the left side of (3), after subtracting its ball value and dividing by \(\eta_l\), converges for each \(t\) to \(p(1+t)^{p-1}RF\) by (c). Since
\[
 p(1+t)^{p-1}=\sum_{k=1}^p k\binom pk t^{p-k},
\]
Vandermonde inversion gives the exact signed limit
\[
 g_{i,l}\to iRF\quad\hbox{in }L^2.
 \tag{10}
\]
No interchange of differentiability and interpolation is needed.

Finally applying triangle inequality to the same finite interpolation and (5) for each \(L_{l,t}\), enlarging the radius coefficient to the maximum of finitely many, gives
\[
 |g_{i,l}|\le C_{n,i}R{\mathcal L}_{c\sqrt{\eta_l}} f_l .
 \tag{11}
\]
Here the multiplicative constant depends only on \(n,i\), because the top-order \(C_p\)'s in (5) do and the interpolation matrix and \(t\)'s are fixed. The radius coefficient can depend on the fixed near-ball closeness constant. The polar support estimate follows as before: its radial perturbation is \(-g_{i,l}/H_i(K_l)=-g_{i,l}+O(\eta_l)\) uniformly; (b) and (6) give the bound (11) for its support perturbation, possibly increasing \(C_{n,i},c\) and adding \(O(\eta_l)\). Both actual images are convex bodies at Hausdorff distance \(O(\eta_l)\) of the ball by simple sandwich and homogeneity. Thus if \(g_{i,l}\) converges, their support and radial perturbations tend to \(g_{i,l}\)'s limit for ordinary and its negative for polar (by (b)). Unlike a hypothetical expansion in uniform norm, (9) permits arbitrary fine spikes at the input.

## 3. Exact volume normalization and first-step compactness

Let \(\delta(K)=\|h_K-1\|_\infty\). For every symmetric volume-normalized \(K\) sufficiently near \(B\), monotonicity and homogeneity of intrinsic volumes imply
\[
 (1-\delta)^i B\subset M_i(K)\subset (1+\delta)^i B.
\]
Polarity reverses the inclusions and reciprocates the endpoint dilations. Volume normalization changes either result only by a scalar \(1+O_{n,i}(\delta)\); this follows by comparing volumes with the enclosing balls. In particular a fixed \(A=A_{n,i}\) gives
\[
 \delta(V_\pm K)\le A\delta(K)
 \tag{12}
\]
for all sufficiently near symmetric normalized \(K\). For nonsymmetric initial volume-normalized bodies close to \(B\) the same inclusion argument holds, without invoking any symmetric compactness estimate; the first image is centered symmetric by definition.

For any sequence \(L_l\) within \(O(\eta_l)\) of \(B\) whose rescaled radial perturbations converge in \(L^2\) to \(G\), direct radial integration gives
\[
 |L_l|/\kappa_n=\int_{S^{n-1}}\rho_{L_l}^n\,d\omega
 =1+n\eta_l\overline G+o(\eta_l).
\]
Consequently the normalization scalar is \(s_l=1-\eta_l\overline G+o(\eta_l)\). The rescaled radial perturbations of \(s_lL_l\) tend to \(G-\overline G\). The support perturbations have the same limit by (b), whenever the bodies are symmetric. If \(\overline G=0\), this normalization changes each support function by \(o(\eta_l)\) uniformly, since the unnormalized supports are uniformly bounded near 1. Hence it incurs no leading envelope error at a late step.

Now take any sequence \(K_l\) of symmetric volume-normalized bodies with \(\eta_l=\delta(K_l)>0\) tending to zero. Fix a finite number of iterates, all taken with the same denominator \(\eta_l\). By (12), at step \(a\) the near-ball closeness is \(O(A^a\eta_l)\) for every fixed \(a\). Denote their normalized support and radial perturbations by \(f_l^{(a)}\), \(r_l^{(a)}\). The zeroth perturbation may fail to be precompact. By (9), however, the first unnormalized projection support perturbation is relatively compact in \(L^2\). For polar, its radial perturbation is its negative plus \(O(\eta_l)\). Apply (b) and the preceding volume-normalization limit to extract a subsequence such that
\[
 f_l^{(1)},r_l^{(1)}\to F_1\text{ in }L^2,\quad
 \overline F_1=0,\quad \|F_1\|_2\le A .
 \tag{13}
\]
All these functions are even. For each later fixed step, applying (10), polarity as appropriate, (b), and the volume-normalization limit, gives
\[
 F_{a+1}=\pm iRF_a,\qquad
 f_l^{(a)},r_l^{(a)}\to F_a,\qquad
 \|F_a\|_2\le A q_i^{a-1} .
 \tag{14}
\]
The scalar normalizer at every late step \(a+1\), \(a\ge1\), is \(1+o(\eta_l)\), since \(R\) preserves means. Thus (11) transfers to
\[
 |f_l^{(a+1)}|\le C_{n,i}R\mathcal L_{c_a\sqrt{\eta_l}}f_l^{(a)}+o(1)
 \tag{15}
\]
uniformly, with multiplicative constant independent of the fixed step number. Radius coefficients may depend on that number. The error tends to zero for each fixed number of steps; this is all that is needed below.

## 4. Uniform smoothing and contraction

Apply four successive late estimates (15), moving each local supremum past the corresponding Funk average by (6). For fixed \(m\ge5\) one obtains
\[
 |f_l^{(m)}|\le C_{n,i}^4 R^4\mathcal L_{b_m\sqrt{\eta_l}} f_l^{(m-4)}+o(1)
 \tag{16}
\]
uniformly, where \(b_m<\infty\) for each fixed \(m\). This uses only four passes; in particular their multiplicative constant is independent of how large the fixed \(m\) is. The local-sup and averaging operations have sup-norm error control, so the accumulated error is still \(o(1)\).

By (4), (7) and (14), the right side in sup norm has limsup at most \(C_{n,i}^4 C_p'\|F_{m-4}\|_2\). Therefore
\[
 \limsup_{l\to\infty} \frac{\delta(V_\pm^m K_l)}{\delta(K_l)}
 \le C_{n,i}'' q_i^{m-5}
 \tag{17}
\]
with constant independent of \(m\). Though the intermediate convergence was along an extracted subsequence, the upper bound is independent of the extraction. For an arbitrary input sequence apply it to any subsequence approaching its limsup and extract within that subsequence. This proves (17) as a universal local limsup bound.

Given \(q>q_i\), fix a block length \(m_0\ge5\) large enough that the right side in (17) is strictly smaller than \(q^{m_0}\). Then there is a single neighborhood on which \(\delta(V_\pm^{m_0}K)\le q^{m_0}\delta(K)\). Otherwise a violating sequence tending to \(B\) would contradict (17). Shrink this neighborhood to ensure the finite intermediate steps obey (12). Iterating blocks gives the bound at multiples of \(m_0\); applying (12) at the remaining at most \(m_0-1\) steps proves (1), with a fixed prefactor independent of \(K\) and \(a\).

For sharpness, take a nonzero degree-two real spherical harmonic \(Y\) and \(h=1+\tau Y\) with \(\tau>0\) sufficiently small. These are even smooth strictly curved support functions, since their curvature matrices are positive perturbations of the identity. Volume normalization gives rescaled radial and support perturbations tending to \(Y\) in \(L^2\), and the support convergence is uniform because the scalar is \(1+o(\tau)\). In particular the initial perturbation has zero mean to first order. For every fixed \(m\), the same proof of (10) and (14) now applies starting at step zero with known \(Y\), showing
\[
 \frac{\rho_{V_\pm^m K_\tau}-1}{\tau}
 \longrightarrow (\mp q_i)^m Y\quad\hbox{in }L^2 .
\]
Here the upper sign corresponds to ordinary projection, for which \(r_2=-1/p\). Radial \(L^2\) deviations are bounded by the support sup deviation (both radial and support lie between the same enclosing balls). A uniform estimate with \(q<q_i\) would therefore imply \(q_i^m\|Y\|_2\le C q^m\|Y\|_\infty\) for every fixed \(m\) after letting \(\tau\to0\), impossible as \(m\to\infty\). This proves the sharp threshold.

## 5. Every finite return has a linear residual

First observe the exact projective metric bound
\[
 D(M_{i,\pm}K,M_{i,\pm}L)\le i D(K,L)
 \tag{18}
\]
for arbitrary full-dimensional \(K,L\) containing the origin. Indeed the optimal ratios \(a,b\) satisfy \(aL\subset K\subset bL\), and \(\log(b/a)=D(K,L)\). Monotonicity and degree \(i\) give \(a^iM_i L\subset M_i K\subset b^i M_i L\), while polarity reverses the bounds and reciprocates both factors. This proves (18). The metric is invariant under independently scaling either argument, and satisfies the triangle inequality by log-oscillation subadditivity. Thus (18) holds for \(V_\pm\), and \(D(M_{i,\pm}^jK,K)=D(V_\pm^j NK,NK)\) by homogeneity after each scalar normalization.

On equal-volume bodies near the ball, \(D(K,B)\) and \(\delta(K)\) are comparable by fixed numerical factors: the support of the normalized body has min \(\le1\le\) max (otherwise its volume would differ), the extreme log ratios control \(\|h-1\|_\infty\) near 1, and the oscillation is between one and two times the maximum absolute log. Thus a symmetric sufficiently near normalized \(K\) satisfies
\[
 D(V_\pm^m K,B)\le C_0 q^m D(K,B)\qquad(m\ge0)
\]
by (1). If \(K\) is not symmetric, its first image is symmetric and \(D(V_\pm K,B)\le iD(K,B)\) by (18). Near-ball comparability and the volume normalization show it enters the required neighborhood. Taking a larger fixed prefactor, the same estimate then holds for every origin-containing \(K\) with \(D(K,B)\) sufficiently small after normalization, including \(m=0\).

Fix \(j\ge1\). Choose a positive integer \(b\) so large that \(C_0 q^{jb}<1/2\). Abbreviate \(W=V_\pm^j\), \(K_0=NK\) and \(d=D(K_0,B)\). We have
\[
 \tfrac12 d\le D(K_0,W^b K_0)
 \le\sum_{\ell=0}^{b-1}D(W^\ell K_0,W^{\ell+1}K_0)
 \le\sum_{\ell=0}^{b-1}i^{j\ell}D(K_0,WK_0) .
\]
The first inequality is the reverse triangle inequality and the long return contraction, the second the triangle inequality, and the last the iterated bound (18). This gives a positive constant \(c_{n,i,j}\) for (2). Conversely
\[
 D(K_0,WK_0)\le D(K_0,B)+D(WK_0,B)\le (1+i^j)d
\]
again by (18) and \(WB=B\). This proves the upper half, and proves the linear order for all finite returns. In particular a smaller-order upper bound \(O(d^{1+\gamma})\) or a stronger lower bound comparable to \(d^\beta\), \(0<\beta<1\), is impossible as \(d\to0\), for example along the nonball degree-two examples of §4. No differentiability of \(K\) is used in this return proof.

## 6. Global degree-one convergence by strict projective oscillation

For \(i=1\), the mean-width formula for \(V_1\) in the \(p\)-dimensional hyperplane gives the exact support identity \(H_1(K)=Rh_K\) with the normalization in §1. Its ordinary harmonic iteration and fixed-point uniqueness are classical. The following proof applies equally to polarity and gives a global conclusion for both signs.

For positive continuous \(h\) on the sphere not constant, let its minimum and maximum be \(a<b\). Since \(R\) is a probability average,
\[
 a\le Rh(u)\le b.
\]
If \(Rh\) had both minimum \(a\) and maximum \(b\), there would be unit normals \(u,v\) such that \(h\) is identically \(a\) on \(u^\perp\cap S^{n-1}\) and identically \(b\) on \(v^\perp\cap S^{n-1}\). This follows from continuity and full equatorial support. But two such equators intersect on a nonempty sphere since \(n\ge3\), which contradicts \(a<b\). Thus at least one of the two extreme inequalities is strict, and
\[
 D(M_1K,B)=\log\frac{\max Rh_K}{\min Rh_K}<D(K,B)
\]
for a nonball origin-containing \(K\). The polar map has exactly the same distance to \(B\), because polarity exchanges optimal centered radii and reciprocates them. Scalar volume normalization also leaves it unchanged. Hence every nonball step under either \(V_+\) or \(V_-\) strictly decreases \(D(K,B)\). This is a strict decrease, not necessarily a uniform factor far from the ball.

Start after the first step of any full-dimensional input; the image is symmetric, full-dimensional, and volume-normalized. Along either iteration its distances \(d_a=D(K_a,B)\) decrease to some \(d_*\ge0\). Since \(|K_a|=\kappa_n\), their supports satisfy \(\exp(-d_0)\le h_{K_a}\le\exp(d_0)\) by the extreme ratio and volume comparison. Blaschke compactness therefore gives a subsequence converging in Hausdorff distance to a full-dimensional symmetric \(K_*\) of the same volume. Projection bodies and polarity are continuous on this compact annulus, and so is \(D(\cdot,B)\). The subsequential limits of \(d_a\) and \(d_{a+1}\) both equal \(d_*\), so \(D(K_*,B)=D(V_\pm K_*,B)=d_*\). Strict decrease makes \(d_*>0\) impossible. Thus \(d_a\to0\), and the equal-volume comparison implies Hausdorff convergence to \(B\). Once the orbit enters Theorem 1's neighborhood, the sharp local geometric threshold applies, giving every \(q>1/p\) with a constant depending now on the initial body. This proof requires no uniform control over all large-aspect-ratio inputs. For \(i>1\), this strict projective argument is not available, and we do not assert global convergence.

## 7. Sources, comparison, and scope

[P] B. Stone, *Sharp linear Banach–Mazur stability for polar projection fixed points and two-step returns*, January 2, 2027. Actual immutable proof https://github.com/blakestone-x/math/blob/6daa3c7bebb65185dd4c5a3568e5d06927ab6748/Geometry/PettyZhangChen-PolarProjectionFixedPointSharpLinearBanachMazurStability-AllConvexBodies-TwoIterates-20270102/proof.md (blob 257509cf55df1988d841aff6b50389ebdf766250). We use only its nonsmooth near-sphere analytic lemmas (projection compactness, radial/support local envelopes, Funk multipliers and kernel). Those estimates were audited independently. Its global top-degree affine stability theorem is a different conclusion and its imported Zhang/Chen exact return classifications are not needed here. The four-pass block contraction is the same strategy as our separate top-order ordinary/polar iteration companion (actual main 442910e0931dfd419c5290574a628bce052809fc, proof blob 6ce9f5ba1843d420675cfba1cb796ccf74317182), where volume AND covariance must be normalized, leading to a different sharp threshold \(3/(n+1)\) and ellipsoid rather than ball limits.

[OM] Oscar Ortega-Moreno, *Iterations of Minkowski valuations*, JFA 284 (2023), article 109887, DOI https://doi.org/10.1016/j.jfa.2023.109887, actual arXiv:2112.03729. Its definition of projection body of order \(i\) is precisely \(h_{\Pi_i K}(u)=V_i(K|u^\perp)\). Its Theorem 1 specifically treats \(C^\infty_+\)-regular homogeneous even Minkowski valuations on a smooth \(C^2\) neighborhood and credits earlier first-order results. A smooth generator makes one image smooth by convolution, so the corresponding nonsmooth entry argument is comparatively direct for these regular generators. The valuation \(\Pi_i\) here has the nonsmooth cosine generator instead. The present lower-order ordinary dynamics extends the neighborhood to arbitrary Hausdorff-close convex bodies and gives a sharp uniform exponential threshold; polarity and finite-return residuals are additional assertions.

[OMS] Oscar Ortega-Moreno and Franz E. Schuster, *Fixed points of Minkowski valuations*, Advances in Mathematics 392 (2021), 108017, DOI https://doi.org/10.1016/j.aim.2021.108017, arXiv:2104.11552. They develop local ordinary fixed-point rigidity for sufficiently regular even Minkowski valuations, and first-degree multiplier results. We credit this prior and do not claim the ordinary local fixed-point phenomenon itself as first. 

[I] M. N. Ivaki, *The second mixed projection problem and the projection centroid conjectures*, JFA 272 (2017), 5144–5161, actual arXiv:1610.07331. Theorem 1.1 addresses the named second mixed projection problem in a \(C^2\) neighborhood; its proof (published p. 5156) also obtains finite even ordinary-iterate uniqueness for suitable local neighborhoods. Theorem 1.2 concerns distinct projection-centroid composites. The manuscript explicitly establishes local uniqueness of ball solutions for lower mixed degrees. This is a direct antecedent to the ordinary-return aspect, not a nonsmooth quantitative residual. The previous local rigidity is not claimed as new. The classical global chain of Lutwak intrinsic-volume projection inequalities already follows from the top-order Petty nonpolar inequality, as [OM, introduction] explicitly recalls; we make no new global volume-inequality claim.

[S] R. Schneider's classical degree-one projection-body work and global ordinary fixed-point uniqueness, credited in the introductions of [OM, OMS]; first-order harmonic/stability literature likewise predates this theorem. The exact identity \(H_1=Rh\), its harmonic spectrum, and ordinary degree-one convergence are classical. Section 6 gives a self-contained argument also covering the polar degree-one dynamics, using only the exact positive equatorial average and compactness.

The \(i=p\) case is intentionally excluded: the degree-two mode has absolute multiplier one and ellipsoid orbits require affine covariance normalization. Dimension two likewise is not covered. No general nonsmooth Minkowski valuation theorem is inferred from the specific Steiner interpolation, no global \(i>1\) classification follows here, and no claim of external acceptance is made.

**Final verification and prior scope, January 2, 2027, 16:48 UTC.** Four independent cold HARD mathematical reconstructions by prior, discovery, combination and director lanes verified exact finite Steiner interpolation, precompactness and signed lower-order Funk limit, uniform four-pass envelope and block rate, sharp degree-two witness, all finite return residuals by projective metric and normalized long contraction, and the global degree-one strict intersecting-equator argument. No mathematical gap identified using the independently audited near-ball lemmas in the immutable parent [P]. Independent direct and native prior screening at 16:31–16:34 UTC included both lower-order nonsmooth local dynamics and exact centered residual claims, and the separately queried degree-one global polar iteration; 5,406 AIRR and 14,045 complete cached WRS records, live WRS unavailable. No matching exact nonsmooth sharp local rates/return or global degree-one polar iteration was located. Actual Ivaki JFA2017 and [OM, OMS] previous smooth local uniqueness and iteration, and classical degree-one ordinary results are credited. Independent director canonical own-tree gate at d28b6a865 (untruncated Geometry 7,798, Convex-Geometry 191, Analysis 4,284, Functional-Analysis 351) found only the adjacent top-order parent, own intersection iteration and projection volume/area works, not this exact lower-degree dynamics. Scoped prior screen, not priority or external acceptance. Proof frozen after these checks.
