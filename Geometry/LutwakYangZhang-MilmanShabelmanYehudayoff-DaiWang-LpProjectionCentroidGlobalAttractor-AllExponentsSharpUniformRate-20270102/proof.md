# Global attraction and sharp uniform local rates for the polar \(L_s\)-projection–centroid iterations, every finite \(s\ge1\)

January 2, 2027. A dynamical consequence of the recently resolved exact projection–centroid fixed-point problem, using a strict polar-volume Lyapunov inequality and a direct nonsmooth spectral argument.

## 1. Results and exact dependency

Let \(n\ge3\), \(1\le s<\infty\), \(B=B_2^n\), \(\kappa_n=|B|\). Convex bodies have nonempty interior; when an origin-dependent map is applied, the origin is assumed interior. The normalized \(L_s\)-projection and \(L_s\)-centroid operators are denoted \(P_s=\widehat\Pi_s\) and \(G_s=\widehat\Gamma_s\), with scalar factors chosen so that each fixes \(B\). Write \(T_s(K)=P_s(K)^\circ\). The normalization is harmless for fixed or periodic points up to dilations, and is made explicit in §2.

Consider both composite maps
\[
 F_s=G_s T_s,\qquad H_s=T_s G_s.
 \tag{1}
\]
Here composition notation reads right to left. Each is homogeneous of degree \((s-n)/s\), sends bodies to full-dimensional centered symmetric bodies, and is linearly covariant up to a scalar factor. Write
\[
 W_s(K)=\frac{\kappa_n^{1/n}}{|F_sK|^{1/n}}F_sK,\qquad
 \widetilde W_s(K)=\frac{\kappa_n^{1/n}}{|H_sK|^{1/n}}H_sK
\]
for the actual volume-normalized maps, in the original ambient coordinates. Similarly use \(N(K)\) for volume-and-scalar-covariance normalization by the unique positive-definite linear map when \(K=-K\); put \(\delta(K)=\|h_{N(K)}-1\|_\infty\). This is an affine-class distance near ellipsoids, invariant under \(GL(n)\) on centered symmetric bodies. We define the precise normalizer in §4.

**Theorem 1 (global attraction, using the known exact classifications [MSY, DW]).** For every initial full-dimensional origin-containing convex body, the sequence \(W_s^m(K)\) converges in Hausdorff metric to a centered ellipsoid of volume \(\kappa_n\). The same is true for \(\widetilde W_s^m(K)\). In particular there are no nonellipsoidal periodic points up to dilation of either composite. This is global convergence in a fixed coordinate system, not merely a subsequential limit or convergence modulo affine transformations. The limit ellipsoid may depend on the initial body and the chosen order. We need no smoothness or strict curvature on the initial body.

For \(s\ne2\) set
\[
 q_{n,s}=\frac{(3n+s+8)(s-2)^2}{(n+s)(n+s+2)^2}.
 \tag{2}
\]
Then \(0<q_{n,s}<1\). For every \(q\) with \(q_{n,s}<q<1\), there exist constants \(C,\varepsilon>0\) depending on \(n,s,q\) such that for either composite and every symmetric initial \(K\) satisfying \(\delta(K)\le\varepsilon\),
\[
 \delta(W_s^mK)\le C q^m \delta(K),\qquad
 \delta(\widetilde W_s^mK)\le C q^m \delta(K)
 \quad (m\ge0).
 \tag{3}
\]
The threshold is sharp for such a uniform local estimate: no \(q<q_{n,s}\) works on any affine neighborhood, even for smooth strictly positively curved symmetric bodies. When \(s=2\), each image of either composite is a centered ellipsoid immediately, since the \(L_2\) centroid and projection operators are quadratic-form ellipsoids. We make no endpoint claim \(q=q_{n,s}\) for \(s\ne2\).

**Theorem 2 (uniform global rate on symmetric affine classes).** With the exact classifications [MSY, DW], the estimates (3) in fact hold, with a possibly larger \(C=C_{n,s,q}\), for every full-dimensional symmetric \(K\), without the smallness hypothesis on \(\delta(K)\). For arbitrary nonsymmetric origin-containing input they hold after its first symmetric image with that image's initial distance. In fixed ambient coordinates the global ellipsoid limits in Theorem 1 have error \(O_K(q^m)\) in Hausdorff metric.

The only nonclassical global input is the **exact fixed-point classification**. For \(s=1\), Milman–Shabelman–Yehudayoff [MSY, §9(1), equation (9.1)] give the forward-order classification by their variational argument; for all \(s>1\), Dai–Wang [DW, Theorem 1.1] state and prove exactly the forward classification. In addition [MSY, §9(3), equation (9.4)] gives the reverse-order classification for all \(s\in[1,\infty)\) with its variational argument sketched, yielding the forward one by elementary intertwining as explained below. Lin–Xing [LX, actual v2 Theorem 1.1] prove the range \(1<s<n\) by another approach. We invoke these reported classifications as dependencies, not claim a first fixed-point proof. The local rates and the entire strict Lyapunov inequality below do not require [MSY]. The global convergence uses [MSY, DW] only to identify the limit set after the Lyapunov argument. This is separate from the distinct Petty problem for \(T_1\) alone (whose fixed-point classification does not imply its global attraction). In contrast, \(G_s\) is an essential factor in our strict monotonicity argument.

## 2. Exact operators and the strict polar-volume Lyapunov inequality

Let \(\omega\) denote normalized spherical measure. Write \(\mu_s=\int |u\cdot v|^s\,d\omega(v)>0\), independent of unit \(u\), and define the normalized cosine transform
\[
 C_s f(u)=\mu_s^{-1}\int_{S^{n-1}} |u\cdot v|^s f(v)\,d\omega(v).
\]
For measures use the same kernel with the measure in place of \(f\,d\omega\). It is symmetric and preserves constants. Let \(S(K,\cdot)\) be ordinary surface area measure, and \(S_s(K,\cdot)=h_K^{1-s} S(K,\cdot)\). The normalized projection support is
\[
 h_{P_s K}^s(u)=\frac1{n\kappa_n}C_s(S_s(K,\cdot))(u).
 \tag{4}
\]
Indeed \(S_s(B)=n\kappa_n\,\omega\). The \(L_s\) centroid support satisfies
\[
 h_{G_s K}^s(u)=\frac{\kappa_n}{|K|} C_s(\rho_K^{n+s})(u).
 \tag{5}
\]
This follows from direct radial integration of the classical centroid definition as the normalized \(s\)-th root of \(|K|^{-1}\int_K |u\cdot x|^s dx\). Equations (4)–(5) fix the normalization precisely. Both define convex support functions by Minkowski's integral norm inequality, are even, and have positive minimum on the sphere for an actual full-dimensional body. In (4) surface area measure is not supported in any great subsphere: otherwise the Cauchy brightness in some direction would vanish, contradicting full dimension. The weight \(h_K^{1-s}\) is strictly positive bounded. Thus \(P_sK\), its polar, and \(G_sK\) have interiors and are symmetric. Weak area-measure continuity and uniform support convergence prove continuity of (4) on origin-containing full bodies, uniformly in \(u\) because the kernel family is uniformly continuous on a compact product. Formula (5) and continuous polarity give the same for all other operators. The usual affine covariance follows either by change of variables in (5) or by the transformation of \(L_s\) surface area in (4):
\[
 G_s(AK)=A G_s(K),\qquad
 P_s(AK)=|\det A|^{1/s} A^{-T}P_sK,\qquad
 T_s(AK)=|\det A|^{-1/s}A T_sK .
 \tag{6}
\]
For clarity (4)'s transformation can be verified at almost every boundary point: under \(A\), normal \(\nu\) becomes \(A^{-T}\nu/|A^{-T}\nu|\), surface area multiplies by \(|\det A|\,|A^{-T}\nu|\), and the new support at that normal is \(h_K(\nu)/|A^{-T}\nu|\). The kernel numerator acquires \(|A^{-T}\nu|^{-s}\), so the powers cancel, leaving (6), valid by the area formula for arbitrary convex boundaries. The centroid formula follows simply by change of variables in its defining integral. In particular \(F_s\) and \(H_s\) are \(SL(n)\)-equivariant, and their homogeneous degrees are \(1-n/s\), from (6) with scalar \(A\).

Let \(K=-K\) have volume \(\kappa_n\), and \(L=W_s(K)\), also of volume \(\kappa_n\). We show
\[
 |T_s L|\ge |T_s K|,\qquad
 |T_s L|=|T_s K|\ \Longleftrightarrow\ L=K.
 \tag{7}
\]
This is the essential strict new monotonicity. No upper inequality for projection volumes is needed to obtain it.

Use the exact ordinary Minkowski first inequality and Jensen's inequality to obtain the \(L_s\) inequality
\[
 \int h_L^s h_K^{1-s}\,dS_K
 = n|K|\int(h_L/h_K)^s\,d\nu_K
 \ge n|K|\left(\frac{V(K[n-1],L)}{|K|}\right)^s
 \ge n|K|^{1-s/n}|L|^{s/n}
 \tag{8}
\]
where \(d\nu_K=h_K\,dS_K/(n|K|)\) is a probability measure by the volume formula. Equality in the ordinary Minkowski first inequality for full-dimensional convex bodies holds precisely for homothetic bodies, allowing translations. In our centered symmetric equal-volume setting, equality in (8) therefore forces \(L=K\), including \(s=1\). Since \(\int h_L^s\,dS_s(L)=\int h_L\,dS_L=n|L|\), the equal-volume condition yields
\[
 \int h_L^s\,dS_s(L)\le\int h_L^s\,dS_s(K),
 \tag{9}
\]
strict unless \(L=K\).

Set \(a_K=h_{P_s K}^s>0\) and \(a_L=h_{P_s L}^s>0\). The exact radial function of \(T_s K\) is \(a_K^{-1/s}\), and (5), together with the positive scalar normalization to \(L\), gives
\[
 h_L^s = c_K C_s(a_K^{-(n+s)/s})
\]
with \(c_K>0\) independent of direction. Apply (4) and the symmetric cosine kernel to (9): after cancellation of the common positive constants this says
\[
 \int (a_L-a_K)a_K^{-(n+s)/s}\,d\omega\le0,
 \tag{10}
\]
strict unless \(L=K\). For the strictly convex scalar function \(\varphi(x)=x^{-n/s}\) on \(x>0\), the supporting-tangent inequality gives
\[
 \begin{aligned}
 |T_s L|-|T_s K|
 &=\kappa_n\int [\varphi(a_L)-\varphi(a_K)]\,d\omega\\
 &\ge-\frac{n\kappa_n}{s}\int(a_L-a_K)a_K^{-(n+s)/s}\,d\omega\ge0.
 \end{aligned}
 \tag{11}
\]
Both integrals are finite by positive continuous supports. The last inequality is strict whenever \(L\ne K\), by (10). Conversely if \(L=K\) everything agrees. This proves (7) exactly. It is a discrete improvement step for the polar \(L_s\) projection-volume functional, not a differentiability assumption on a shape flow.

The general scale- and affine-invariant Lyapunov functional is
\[
 \Psi_s(K)=|T_s K|\,|K|^{(n-s)/s}.
 \tag{12}
\]
Its invariance follows from (6): \(|T_s(AK)|=|\det A|^{1-n/s}|T_sK|\), while \(|AK|=|\det A|\,|K|\). On the prescribed-volume family this differs from \(|T_sK|\) only by a fixed positive constant. Thus (7) applies also after any volume-preserving affine normalization.

## 3. Compactness, global entry, and exact known zero set

For a symmetric full-dimensional body \(K\) let \(N(K)=A(K)K\), where
\[
 A(K)=\left(\frac{\kappa_n}{|K|}\right)^{1/n}
       (\det\Sigma_K)^{1/(2n)}\,\Sigma_K^{-1/2},
 \tag{13}
\]
and \(\Sigma_K=|K|^{-1}\int_K xx^Tdx\). This is positive definite, uniquely volume-normalizing and making the covariance scalar among positive-definite maps, as follows immediately by squaring the equation \(A\Sigma_K A=cI\). If \(K'\) is a linear image of \(K\), the two normalized representatives differ by an orthogonal map: the connecting map takes a positive scalar covariance to a positive scalar covariance, and their volumes agree, hence its singular values all equal 1. This proves the affine invariance of \(\delta(K)=\|h_{N(K)}-1\|_\infty\).

The set \(\mathcal C\) of symmetric volume-\(\kappa_n\), scalar-covariance bodies is compact in Hausdorff metric and uniformly bounded above and below by positive dimensional multiples of \(B\). Indeed a centered John ellipsoid gives a linear image \(K'\) between \(B\) and \(\sqrt nB\). Such images have bounded volume above and below, and their covariance eigenvalues are bounded above and below by dimensional constants: integrate \(x\cdot u\) squared over the inner ball and compare the outer volume, and use the outer ball for the upper bound. Consequently the normalizer matrices (13) and inverses are uniformly bounded on all those \(K'\). Their normalized representatives, up to rotation, constitute \(\mathcal C\). Compactness now follows from Blaschke selection with the two-sided ball bounds and the closed normalization conditions (volume and covariance continuous by radial integration). No shape degeneracy survives this gauge.

Set \(V=N\circ W_s\) on \(\mathcal C\); equivalently \(V=N\circ F_s\), since positive scalar normalization is absorbed into \(N\). Its affine covariance up to the orthogonal change just proved makes it the induced dynamical map on affine classes. It is continuous on the compact set \(\mathcal C\). By (7) and (12),
\[
 \Psi_s(VK)\ge\Psi_s(K),\qquad
 \Psi_s(VK)=\Psi_s(K)\Longleftrightarrow W_s K=K.
 \tag{14}
\]
In the equality assertion note the stricter right side: if the affine-normalized next body happened to agree merely up to rotation or linear map, the affine-invariant Lyapunov functional would be unchanged, and (7) then forces actual equal-volume equality. There is no extra affine-periodic exception.

We now import the stated exact classification [MSY, §9(3), equation (9.4)]: if \(J\) is origin-containing and \(T_sG_s J=cJ\) for \(c>0\), then \(J\) is an origin-centered ellipsoid, for every \(1\le s<\infty\). The paper proves the reverse order for all \(s\); by homogeneity this suffices here. Indeed if \(G_sT_s K=cK\), put \(J=T_sK\), so
\[
 T_s G_s J = T_s(cK)=c^{1-n/s}T_sK=c^{1-n/s}J.
\]
Thus \(J\) is an ellipsoid by [MSY], and \(K=c^{-1}G_s J\) is as well, by (6) and the ball normalization. Alternatively use [MSY, §9(1), equation (9.1)] directly at \(s=1\), and [DW, Theorem 1.1] directly for all \(s>1\); we take those forward statements as our primary dependency, rather than relying solely on the sketched reverse argument in [MSY, §9(3)]. This imports and credits the exact forward classification, not a new proof. Conversely centered ellipsoids are fixed up to dilation by exact covariance (6). In \(\mathcal C\) the only centered ellipsoid is \(B\). Hence the equality locus of (14) is exactly \(B\).

For every initial \(K\in\mathcal C\), the Lyapunov sequence \(\Psi_s(V^mK)\) is nondecreasing and bounded by continuity on the compact \(\mathcal C\). Its single-step differences tend to zero. Any cluster point \(K_*\in\mathcal C\) of the orbit then satisfies \(\Psi_s(VK_*)=\Psi_s(K_*)\) by continuity. Therefore every cluster point is \(B\), proving \(V^mK\to B\) in Hausdorff metric. In fact entry into any specified small open neighborhood of \(B\) is uniform in the initial symmetric affine class. On the closed complement \(\delta(K)\ge\varepsilon>0\), the continuous function \(\Psi_s(VK)-\Psi_s(K)\) has a strictly positive minimum, provided the complement is nonempty. Since the entire Lyapunov range is bounded, the number of steps outside this neighborhood is uniformly bounded; in particular a first entry occurs by a uniform finite time. This uniform-entry argument will combine with the local block contraction proved below. It is not claimed that the single-step distance \(\delta\) is globally decreasing.

The proof so far treats the forward affine-normalized composite. The reverse order will follow by exact intertwining after normalization. The argument also shows that no nonellipsoidal dilation-periodic forward orbit exists, since a periodic Lyapunov sequence would be constant; the reverse order then follows either by intertwining or its global convergence. Nonsymmetric bodies enter the symmetric class after one image.

## 4. Nonsmooth analytic input: one-step projection bound and uniform directional limit

Here is a direct local argument, independent of the global classification and of any \(C^2\) hypothesis on the input. For \(\eta\to0+\) consider arbitrary symmetric \(K\) between \((1-O(\eta))B\) and \((1+O(\eta))B\), and put \(f=(h_K-1)/\eta\), \(r=(\rho_K-1)/\eta\). Both are uniformly bounded because of these inclusions. Constants below for one-step bounds are dimensional and \(s\)-dependent once the actual closeness \(\|h_K-1\|_\infty\) is less than a fixed small constant.

We need an elementary fact about the projection kernel \(g_u(v)=|u\cdot v|^s\). For any \(s\ge1\), \(g_u+(s-1)\) is the restriction of a convex degree-one homogeneous function to the sphere, hence a support function. For \(s=1\) it is the support of a segment. For \(s>1\) use polar angle \(\theta\) about \(u\), so \(g=|\cos\theta|^s\). At every point off the equator, the spherical curvature matrix \(\nabla^2g+gI\) has longitudinal eigenvalue
\[
 s(s-1)|\cos\theta|^{s-2}\sin^2\theta+(1-s)|\cos\theta|^s
\]
and the remaining transverse eigenvalues \((1-s)|\cos\theta|^s\). All are bounded below by \(-(s-1)\). At the equator \(g\) is \(C^1\) for \(s>1\), with integrable second derivative (the possible singularity has power \(s-2>-1\)); no negative singular derivative remains. Thus the homogeneous extension of \(g+s-1\) has distributionally nonnegative Hessian away from zero and is convex on every segment avoiding zero; by continuity this holds also for segments through zero, approximating with transverse parallel segments. It is even and finite, so indeed is a support function. Equivalently one can restrict to great circles and use the nonnegative distributional \(\theta\)-second derivative plus the support itself. In particular each \(g_u\) is the difference of two support functions of uniformly bounded bodies, and its distributional spherical Laplacian is a finite signed measure with total variation uniformly bounded in \(u\). The same conclusions for \(s=1\) follow from the support function of a segment (with equator trace measure). 

By the mixed-volume representation \(\int g_u\,dS_K=nV(K[n-1],L_u)-(s-1)nV(K[n-1],B)\) with \(h_{L_u}=g_u+s-1\), monotonicity in the first \(n-1\) entries and the near-ball sandwich give
\[
 \int g_u\,dS_K-\int g_u\,dS_B=O(\eta)\quad\text{uniformly in }u.
 \tag{15}
\]
The factor \(h_K^{1-s}=1+O(\eta)\) changes the integral by \(O(\eta)\), since surface area is bounded by monotonicity and \(g_u\le1\). By (4) and the nonzero ball normalization, \(h_{P_s K}=1+O(\eta)\) uniformly and hence also \(T_sK\) is uniformly near \(B\) at the same scale. This proof uses only support closeness, not any monotonicity assertion for the weighted \(L_s\)-projection body itself. Centroid closeness follows directly from (5), using radial and volume bounds; normalization \(N\) remains \(I+O(\eta)\) by the volume/covariance formulas. Thus the preliminary one-step linear sup bound holds for both composites.

Suppose now along a sequence \(\eta_l\to0\) that \(f_l=(h_{K_l}-1)/\eta_l\to F\) **uniformly** for a continuous \(F\). Then \(r_l\to F\) uniformly as well. Indeed \(r_l\le f_l\), while the exact radial minimization
\[
 \rho_{K_l}(u)=\min_{\substack{v\in S^{n-1}\\u\cdot v>0}}\frac{h_{K_l}(v)}{u\cdot v}
\]
attains its minimum at a \(v\) with \(\operatorname{dist}(u,v)=O(\sqrt{\eta_l})\): the choice \(v=u\) gives an upper bound \(1+O(\eta_l)\), and the numerator is at least \(1-O(\eta_l)\), forcing \(u\cdot v\ge1-O(\eta_l)\). Thus \(r_l(u)\ge\inf_{\operatorname{dist}(u,v)\le C\sqrt{\eta_l}} f_l(v)\), which converges uniformly to \(F(u)\) by uniform convergence and the uniform continuity of \(F\). Conversely if \(r_l\to F\) uniformly then \(f_l\to F\) uniformly by the corresponding exact support maximization \(\max_v \rho(v)u\cdot v\), in which the maximizing direction is likewise within \(O(\sqrt{\eta_l})\). This also shows that any equicontinuous bounded support or radial family at the rescaled level transfers its uniform subsequential limits to the other representation.

We claim that under this uniform convergence the exact projection-support first variation is, in uniform norm,
\[
 \frac{h_{P_s K_l}-1}{\eta_l}\longrightarrow
 \frac1s C_s\bigl((\Delta+n-s)F\bigr).
 \tag{16}
\]
For smooth \(F\), this is the standard surface-area linearization at the ball followed by the weight \(h_K^{1-s}\). We prove it for arbitrary continuous \(F\) and nonsmooth \(K_l\).

First, approximate \(F\) uniformly by smooth spherical functions \(F_\epsilon\), with error at most \(\epsilon\). For fixed \(\epsilon\), \(1+\eta_l F_\epsilon\) is the support of a smooth strictly curved convex \(K_{l,\epsilon}\) when \(l\) is large, since its curvature matrix tends to the identity for fixed \(F_\epsilon\). Both bodies are between fixed near-ball dilations, and their support functions differ by at most \((\epsilon+o(1))\eta_l\). Because their supports are bounded below by \(1/2\), one then lies between dilations \(1\pm O((\epsilon+o(1))\eta_l)\) of the other. For each \(g_u\) the mixed-volume difference representation just used, monotonicity and homogeneity show
\[
 \left|\int g_u\,dS_{K_l}-\int g_u\,dS_{K_{l,\epsilon}}\right|
 \le C_{n,s}(\epsilon+o(1))\eta_l ,
 \tag{17}
\]
uniformly in \(u\); the mixed volumes with bounded \(L_u\) and \(B\) are uniformly bounded. For fixed smooth \(F_\epsilon\), the surface-area density of \(K_{l,\epsilon}\) is the determinant of \(I+\eta_l(\nabla^2F_\epsilon+F_\epsilon I)\). Its first variation is \((\Delta+(n-1))F_\epsilon\) times spherical area density. Thus the unweighted part of (16) follows by letting \(l\) tend to infinity and then \(\epsilon\) to zero. Indeed integration by parts puts \(\Delta\) on the kernel \(g_u\), a finite signed measure uniformly bounded as above; hence \(C_s((\Delta+(n-1))F_\epsilon)\) converges uniformly to the same continuous convolution with \(F\). Distributional notation is legitimate because it is defined this way; rotations of the fixed finite signed measure act continuously on continuous functions.

The weight contribution is
\[
 \frac1{\eta_l}\int g_u(h_{K_l}^{1-s}-1)\,dS_{K_l}
 =(1-s)\int g_u f_l\,dS_{K_l}+O(\eta_l).
\]
Since \(f_l\to F\) uniformly, weak convergence \(S_{K_l}\to n\kappa_n\omega\) gives the desired limit \((1-s)n\kappa_n\int g_u F\,d\omega\), uniformly in \(u\), by the compact continuous kernel-test family and bounded measures. Adding the two contributions shifts \(n-1\) to \(n-s\) and the normalization (4) plus the first-order scalar \(s\)-th root gives (16). This proves the uniform limit without assuming any curvature regularity of the actual \(K_l\). Its polar counterpart has the negative limit (first radial, then support by the exact envelope), since \(\rho_{T_sK_l}=1/h_{P_sK_l}\).

For the centroid map (5) we have the even simpler expansion:
\[
 \frac{h_{G_sK}-1}{\eta}
 =\frac{n+s}{s} C_s(r)-\frac{n}{s}\,\overline r+O(\eta)
 \tag{18}
\]
uniformly, where \(\overline r=\int r\,d\omega\). This follows by Taylor expansion of the radial powers and volume, using their uniform boundedness. It holds whether or not the inputs have a limit. In particular the rescaled support perturbations of \(G_s\) applied to **any** uniformly near-ball sequence are relatively compact in uniform norm at this scale: the continuous cosine kernel on the compact sphere product makes \(C_s r_l\) uniformly bounded and equicontinuous for uniformly bounded \(r_l\), while the scalars \(\overline r_l\) are bounded. The error is uniformly \(O(\eta_l)\), so Arzelà–Ascoli gives relative compactness. The projection bound (15) means this compactness applies as well to the entire forward composite \(F_s=G_sT_s\). A first iterate thus enters a compact space of rescaled perturbations even if the starting scaled supports have arbitrary fine nonsmooth spikes. This obviates any assumption of a \(C^0\) Fréchet derivative at arbitrary rough inputs.

## 5. Normalization, exact harmonic spectrum, and the uniform local sharp rate

For a fixed starting sequence \(K_l\in\mathcal C\) with \(\eta_l=\|h_{K_l}-1\|_\infty\to0+\), all fixed finite iterates \(V^mK_l\) of the forward normalized map \(V=N\circ F_s\) are \(O(\eta_l)\)-near the ball, by the one-step bounds of §4. Use the same \(\eta_l\) as denominator at each fixed step.

We need the exact linear effect of \(N\) on a support perturbation with a uniform limit \(F\). The previous radial/support comparison transfers this to the radial function. Radial integration gives
\[
 \frac{|K_l|}{\kappa_n}=1+n\eta_l\overline F+o(\eta_l),\quad
 \Sigma_{K_l}=\frac1{n+2}I+
 \eta_l\left(n\int F(u)uu^T\,d\omega(u)-\frac{n}{n+2}\overline F I\right)+o(\eta_l).
 \tag{19}
\]
Hence \(A(K_l)=I+\eta_l M+o(\eta_l)\) for a symmetric matrix \(M\). The exact support transformation under \(A\) is \(h_{AK_l}(u)=|A^Tu|h_{K_l}(A^Tu/|A^Tu|)\). The angular shift is \(O(\eta_l)\), and uniform convergence of the rescaled perturbations to continuous \(F\) makes the resulting normalized error \(o(1)\). Thus the new limit is \(F+u^TMu\). Exact volume/scalar covariance normalization forces its mean and degree-two harmonics to vanish, by (19), and the added quadratic has only degrees zero and two. It follows that this limit is the orthogonal projection \(QF\) to degrees other than zero and two. If \(F\) itself lacks these degrees, \(M=0\). The same result holds for radial limits. On even functions \(Q\) keeps exactly degrees at least four.

By the compactness in (18) for the forward composite, after passing to a subsequence its first unnormalized support perturbations converge uniformly; the normalizing operation just described then gives a uniform limit \(F_1\) for the normalized radial and support perturbations, with \(QF_1=F_1\), even, and \(\|F_1\|_2\le C_{n,s}\) by the one-step bound. We do not assume the zeroth perturbations converge.

For any late step with a uniform even mean-zero normalized limit \(F_a\), (16) gives the unnormalized polar-projection limit \(-s^{-1}C_s((\Delta+n-s)F_a)\), which has zero mean since \(F_a\) does. Formula (18) therefore gives the next forward composite limit
\[
 \mathcal A_s F_a=-\frac{n+s}{s^2} C_s^2(\Delta+n-s)F_a .
 \tag{20}
\]
This formula commutes with the harmonic decomposition (rotationally invariant zonal transforms). It preserves the absence of degrees zero and two. Consequently normalization leaves the leading limit unchanged, and for every fixed late step we get
\[
 F_{a+1}=\mathcal A_s F_a,\qquad QF_a=F_a.
 \tag{21}
\]
Every preceding assertion is uniform convergence of rescaled perturbations, using §4, not just distributional convergence.

For precise spectrum, denote \(\lambda_k=k(k+n-2)\), and let \(c_{s,k}\) be the multiplier of \(C_s\) on real spherical harmonics of degree \(k\). The normalized cosine transform has zero odd multipliers and \(c_{s,0}=1\). For even \(k\ge0\),
\[
 c_{s,k+2}=\frac{s-k}{n+s+k}\,c_{s,k}.
 \tag{22}
\]
This standard Funk–Hecke multiplier relation follows, for example, by the Rodrigues formula for normalized Gegenbauer polynomials and beta integration against \(|t|^s(1-t^2)^{(n-3)/2}\). To verify all nonnegative even integers and all real \(s\ge1\) without an endpoint hidden in integration by parts: for fixed even \(k\), set \(b=(n-1)/2\). The normalized zonal polynomial satisfies \(P_k(t)(1-t^2)^{b-1}=(-1)^k[2^k(b)_k]^{-1}(d/dt)^k(1-t^2)^{b+k-1}\), with \((b)_k\) the rising factorial. For \(s>k+1\), integrating Rodrigues \(k\) times and evaluating the beta integral gives
\[
 c_{s,k}=\frac{s(s-1)\cdots(s-k+1)}{2^k(b)_k}
 \frac{\mathrm B((s-k+1)/2,b+k)}{\mathrm B((s+1)/2,b)}.
\]
The beta/gamma recursion gives \(c_{s,k+2}/c_{s,k}=(s-k)/(n+s+k)\). Equivalently the resulting rational product gives \(c_{s,k}=s(s-2)\cdots(s-k+2)/((n+s)(n+s+2)\cdots(n+s+k-2))\), starting \(c_{s,0}=1\). Both the integral and this rational expression are real analytic in \(s>-1\) (differentiate the integrable power \(|t|^s\) with log factors on compact subintervals), so the identity extends throughout \(s>-1\). This also correctly handles even positive integer \(s\) where all sufficiently high multipliers vanish.

On degree \(k\) even, (20) has eigenvalue
\[
 A_{s,k}=\frac{(n+s)(\lambda_k+s-n)c_{s,k}^2}{s^2}.
 \tag{23}
\]
In particular \(c_{s,2}=s/(n+s)\), \(A_{s,2}=1\), as required by affine covariance. For \(k\ge2\) even with nonzero \(c_{s,k}\), the ratio \(A_{s,k+2}/A_{s,k}\) is
\[
 \frac{\lambda_{k+2}+s-n}{\lambda_k+s-n}
 \left(\frac{s-k}{n+s+k}\right)^2 .
\]
It is strictly less than one: the positive-denominator comparison is exactly
\[
 \begin{aligned}
&(\lambda_k+s-n)(n+s+k)^2-(\lambda_{k+2}+s-n)(s-k)^2\\
&=(n+2k)\{(n+2s)(\lambda_k+s-n)-2(s-k)^2\}.
\end{aligned}
\]
The bracket equals
\[
 s\,[2k(k+n)-n]+(n-2)k^2+n(n-2)k-n^2 .
\]
For \(n\ge3,k\ge2,s\ge1\), even replacing \(s\) by 1 gives a positive lower bound: the expression is increasing in \(s\) and \(k\) on this range and at \(k=2,s=1\) is \(n^2+3n>0\). Thus the ratio is strictly less than one, including the zero next term if \(s=k\). All later terms then vanish by (22). The first retained even degree after affine normalization is four, so the \(L^2\) operator norm of \(\mathcal A_s\) on that subspace is exactly
\[
 A_{s,4}= \frac{(3n+s+8)(s-2)^2}{(n+s)(n+s+2)^2}=q_{n,s}<1 .
 \tag{24}
\]
It equals zero only for \(s=2\).

There is in addition a uniform smoothing bound
\[
 \|\mathcal A_s F\|_\infty\le C_{n,s}\|F\|_2 .
 \tag{25}
\]
To see this, \(C_s(\Delta+n-s)\) is convolution by the finite signed zonal measure given by the spherical Laplacian of the kernel plus \((n-s)\) times the kernel, established in §4. Its \(L^2\to L^2\) norm is bounded by the total variation: for a fixed north pole use the lift to \(SO(n)\) with Haar measure and the zonal-kernel measure, or equivalently apply Minkowski's integral inequality for the average of rotated evaluation functions; the bound follows by invariance. In more detail, the signed zonal measure at the north pole determines an integral over rotations mapping that pole to \(v\), using conditional Haar probability on its stabilizer. Right convolution by this finite signed measure on the rotation group has \(L^2\) norm at most its mass by Minkowski and Haar invariance, and descends to the claimed spherical bound. The second normalized cosine transform \(C_s\) maps \(L^2\) to \(L^\infty\) by Cauchy–Schwarz and the square-integrable bounded kernel. This proves (25), including \(s=1\) where the first kernel has an equatorial measure. 

Thus for every fixed \(m\ge2\), the uniformly convergent rescaled perturbations along the extracted subsequence yield
\[
 \lim_{l\to\infty}\frac{\delta(V^m K_l)}{\delta(K_l)}
 =\|F_m\|_\infty\le C_{n,s} q_{n,s}^{m-2}\|F_1\|_2
 \le C'_{n,s}q_{n,s}^{m-2}.
 \tag{26}
\]
The bound is independent of the extraction and of the fixed \(m\); choose a subsequence approaching any limsup and extract within it to conclude that (26) is a universal limsup upper bound. For \(s\ne2\) and \(q>q_{n,s}\), choose a fixed \(m_0\) such that the last bound is less than \(q^{m_0}\). Then all sufficiently near normalized bodies satisfy \(\delta(V^{m_0}K)\le q^{m_0}\delta(K)\) by contradiction to (26) along a violating sequence tending to \(B\). Shrink the neighborhood so the finitely many intermediate iterates remain near the sphere by the one-step bound. Actual block iteration, followed by the at most \(m_0-1\) remaining steps, proves the forward estimate (3). This is a uniform nonlinear contraction, not a claim about a formal linearization only.

Sharpness follows by starting with smooth support \(1+\tau Y\), where \(Y\ne0\) is an even degree-four harmonic and \(\tau\downarrow0\). It is strictly curved for small \(\tau\). Its normalization has first-order support and radial limits \(Y\), since \(QY=Y\). From the uniform directional expansions (16),(18),(19), now valid from step zero, every fixed \(m\) has limit \(A_{s,4}^mY=q_{n,s}^mY\) in uniform norm. A putative uniform estimate with \(q<q_{n,s}\), divided by \(\tau\) then taken to \(\tau\to0\) for every fixed \(m\), would give \(q_{n,s}^m\|Y\|_\infty\le C q^m\|Y\|_\infty\), impossible. For the reverse order the linearized operators in (16) and (18) commute on harmonics, so the same smooth test gives the same sharp limit after normalization. For \(s=2\), both (4) and (5) are positive definite quadratic forms in \(u\), so both composites are already ellipsoids. No limiting spectral argument is needed in that case.

## 6. Global uniform rates, reverse order, and the actual fixed-coordinate limits

On centered symmetric affine classes, volume normalization of each operator separately preserves its compositions exactly up to the scalar already removed at the end, by homogeneity. Explicitly let \(X=N_{\rm vol}\circ T_s\) and \(Y=N_{\rm vol}\circ G_s\) where \(N_{\rm vol}(L)=\kappa_n^{1/n}|L|^{-1/n}L\); then \(W_s=YX\) and \(\widetilde W_s=XY\) as exact same-frame maps, since scaling the intermediate body changes the next homogeneous image only by a positive scalar. Hence
\[
 \widetilde W_s^m=X W_s^{m-1}Y\quad(m\ge1).
 \tag{27}
\]
By (6) both \(X,Y\) are determinant-absolute-one equivariant. Their induced maps on symmetric affine classes obey uniform one-step near-ball bounds on \(\delta\) by §4 and (13). The forward estimate (3) therefore implies the reverse estimate (3) after choosing the initial neighborhood smaller to admit the first \(Y\) image, using the last \(X\) bound in (27) and enlarging the constant to adjust the single lost exponent. The \(m=0\) case is automatic. The sharp reverse test was independently given above.

For global uniformity when \(s\ne2\), the compact normalized family \(\mathcal C\) has bounded \(\delta\). By §3 every normalized forward orbit has a first entry into the local estimate's neighborhood by a universal time \(M\). If the initial \(\delta\) is below a sufficiently small threshold, its rate already obeys (3). Otherwise its \(\delta\) is at least a fixed positive threshold. The universal bound on \(\delta\) along the compact normalized orbit and the uniform entry time, followed by the local estimate, give a single enlarged prefactor \(C_{n,s,q}\) in (3) for all symmetric bodies: for \(m<M\) use the bounded \(\delta\) and the positive lower initial threshold, and for \(m\ge M\) use the local estimate from the entry time \(a\le M\), absorbing \(q^{-M}\). Thus Theorem 2's forward uniform global bound is proved. For reverse order, its first \(Y\) image is in a symmetric affine class; if the input is local we already have (3); otherwise input \(\delta\) has a positive lower bound, the transformed normalized affinely symmetric class is in \(\mathcal C\), and the global forward bound in (27) followed by the final \(X\) local bound gives the uniform reverse estimate for large \(m\). The finitely many remaining \(m\)'s are bounded by compactness of \(\mathcal C\). This proves the stated uniform global rate for both orders. No uniform dependence on the initial origin-asymmetry is asserted for nonsymmetric inputs.

We conclude the actual convergence in fixed ambient coordinates, not just modulo affine equivalence. Let \(L_a=W_s^a K\) after volume normalization of a symmetric initial body (the general input starts after one step). Define the actual normalized representatives by applying \(A\) from (13) at each step as follows: choose \(K_0=N(K)\), \(K_{a+1}=A_{a+1} W_s(K_a)\), \(A_{a+1}=A(W_s(K_a))\), so \(K_a\in\mathcal C\). Write \(L_a=B_aK_a\), with \(|\det B_a|=1\). Covariance (6) gives the exact recurrence
\[
 B_{a+1}=B_a A_{a+1}^{-1}.
 \tag{28}
\]
Here the same covariance, not contragredience, applies because the projection is followed by polarity. By the already proved geometric estimate \(\delta(K_a)=O_K(q^a)\) and the one-step bounds, \(A_{a+1}=I+O_K(q^a)\). Their inverses have the same bound for all large \(a\). Thus the product in (28) and its inverse converge, with tails \(O_K(q^a)\), by the elementary norm estimates for products of \(I+\) summable errors. Explicitly the partial products are bounded by the exponential of the sum of error norms; their differences over tails are at most a bounded factor times that tail sum. Apply the same argument to the inverse products. There is a nonsingular limit \(B_\infty\) with determinant absolute value one. As \(K_a\to B\) at geometric Hausdorff rate, the support identity \(h_{B_aK_a}(u)=h_{K_a}(B_a^Tu)\) shows
\[
 d_H(L_a,B_\infty B)\le \|B_a\|\delta(K_a)+\|B_a-B_\infty\|
 =O_K(q^a).
 \tag{29}
\]
This proves actual volume-normalized ellipsoid convergence for the forward order, with no orientation drift hidden by the gauge.

For the reverse order, (27) expresses its actual \(m\)-step body as \(X\) applied to the forward orbit starting at \(YK\), which converges in the fixed frame to a centered ellipsoid \(E\) of the prescribed volume. Since \(X(E)=E\) for such ellipsoids by (6), continuity implies the same reverse limit \(E\). To obtain the asserted rate, write \(E=B_\infty B\) with \(|\det B_\infty|=1\), and conjugate the forward bodies by \(B_\infty^{-1}\), giving near-ball Hausdorff error \(O_K(q^m)\). The one-step bound for \(X\) in §4 and exact determinant-one covariance show the same error order after applying \(X\) and restoring coordinates. This proves (29) for reverse order as well. For nonsymmetric initial bodies the first image is symmetric and volume-normalized, so the arguments apply from that step. The starting shape need not contain a large centered ball, only an interior origin as stipulated.

Finally, an exact dilation-periodic orbit for a homogeneous map becomes an exact periodic orbit after volume normalization; the proven global convergence forces every term to equal the limit ellipsoid (periodic sequences with a limit are constant). For \(s=2\), immediate ellipsoid images already give the same conclusion. This completes the claimed global and local results.

## 7. References and exact scope

- [MSY] Emanuel Milman, Shahar Shabelman and Amir Yehudayoff, *Fixed and periodic points of the intersection body operator*, Inventiones Mathematicae 241 (2025), 509–558, DOI https://doi.org/10.1007/s00222-025-01342-z, actual arXiv:2408.08171. Its §9(3), equation (9.4) proves that \(T_s G_s J=cJ\) iff \(J\) is a centered ellipsoid for all \(s\in[1,\infty)\), by its variational centroid argument and Campi–Gronchi shadow-system equality. We use that exact classification and explicitly credit it (its §9 discussion sketches the variational proof; the forward §9(1) and [DW] statements serve as primary dependencies); no new first fixed-point classification is asserted. The distinct intersection-body periodic theorem is likewise prior and is not our subject.
- [DW] Jin Dai and Tuo Wang, *A positive solution to the \(L^p\) projection centroid conjecture*, actual arXiv:2605.20840 (2026), Theorem 1.1 establishes that \(G_s T_sK=cK\) implies \(K\) is an origin-symmetric ellipsoid for \(s>1\). This independently supports the forward fixed-point theorem but our global argument can use [MSY] with the simple order-interchanging relation. 
- [LX] Youjiang Lin and Sudan Xing, *Fixed Point Rigidity of the Operator \(\Gamma_p\Pi_p^\ast\) and the LYZ Conjecture*, actual arXiv:2605.25666v2, May 31, 2026. Its exact Theorem 1.1 states \(n\ge3,\ 1<p<n\), despite some broader search summaries, and credits the known classical case. We do not import any scope outside its actual theorem.
- [I] Mohammad N. Ivaki, *The second mixed projection problem and the projection centroid conjectures*, JFA 272 (2017), 5144–5161, actual arXiv:1610.07331v3, Theorem 1.2 treats local \(C^2\) fixed points of the second classical projection–centroid composite and a nonsmooth radial local fixed-point result for the reverse composite. This is a direct antecedent to the local fixed-point question, not the global dynamics or uniform nonsmooth rates.
- [SZ] C. Saroglou and A. Zvavitch, *Iterations of the projection body operator and a remark on Petty's conjectured projection inequality*, JFA 272 (2017), 613–630, actual arXiv:1511.03381; [OM] Oscar Ortega-Moreno, *Iterations of Minkowski valuations*, JFA 284 (2023), 109887, arXiv:2112.03729. These ordinary projection/valuation dynamical results are distinct; the present composite includes \(G_s\) essentially for the strict functional improvement. Our related top-order ordinary/polar projection local dynamics use a different, harder nonsmooth compactness estimate, necessitated by the missing centroid smoothing (immutable parent main 442910e0931dfd419c5290574a628bce052809fc, proof blob 6ce9f5ba1843d420675cfba1cb796ccf74317182); the present proof is direct and does not require that parent.
- Classical first mixed-volume inequality, exact equality case, weak surface-area convergence, Blaschke compactness, John ellipsoid, polar formulas and Funk–Hecke theory are used with their usual full-dimensional hypotheses. We proved the simple \(L_s\)-Minkowski inequality (8) needed here directly from the ordinary one. The variational applications in [MSY] are not re-proved; they are the explicitly named global dependency.

Scope: global dynamics and globally uniform affine-class entrance and rates for both orders, dimension \(n\ge3\), finite \(1\le s<\infty\), arbitrary full-dimensional origin-containing convex bodies. Sharp local exponent (24) is a uniform neighborhood threshold, not an endpoint assertion or exact pointwise asymptotic for every orbit. No global attraction of the standalone polar projection operator, no first projection-centroid exact fixed theorem, and no claim regarding the \(s=\infty\) limit follow. **Final verification and prior scope, January 2, 2027, 16:47 UTC.** Independent mathematical reconstruction by the prior, discovery, combination and director lanes (four cold HARD assessments): strict same-volume weighted Minkowski/convex-power Lyapunov identity, compact normalized class and uniform entrance, nonsmooth kernel support decomposition and mixed-volume uniform directional limit, centroid first-step compactness, covariance gauge, beta-cosine spectral formula and strict sign comparison, bounded signed-kernel and final smoothing, sharp block contraction, exact reverse-order intertwining and fixed-frame summable matrix products all reconstructed without a mathematical gap. These checks use the explicitly named MSY/DW exact classifications. Exact independent current direct and native title/abstract screening at 16:39–16:40 UTC (5,406 AIRR records and 14,045 complete cached WRS titles; live WRS unavailable) found no matching all-exponent global dynamics or uniform spectral threshold. The nearest Hexagon Dec 2026 ordinary centroid paper explicitly excludes projection and polar composites. Actual DW arXiv:2605.20840 PDF has no iteration occurrence; actual LX v2 gives the precise (1<s<n) fixed classification, not a dynamical theorem; actual MSY §9 gives the known exact fixed/periodic classifications credited above. Independent director complete untruncated own-tree gate at canonical commit 4f984530 included Geometry (7,801 paths), Convex-Geometry (191), Analysis (4,284) and Functional-Analysis (351): no matching dynamics under the projection-centroid or polar-centroid aliases. The nearest own static projective-POLAR centroid Santaló and projected-centroid rigidity results are not dynamical. This is a scoped prior check, not priority or external acceptance. Proof frozen after these checks.
