# A single giant edge has an exact \(n^{3/4}\) total-variation crossover under geometric-median closure

**Review status:** Independently internally mathematically audited; original frozen source SHA256 `63c6bfac2f60577abf04dd9d278d76592124080ba4d66cb67ea52cd3a8524690`. No external peer review or settled priority.

December 26, 2026. Companion to the Cantarella–Chapman–Reiter–Shonkwiler original source Conjecture22 theorem, arXiv:1806.00079, J. Phys. A 51 (2018) no.43, 434002, DOI 10.1088/1751-8121/aade0a, and our positive-effective-count dominant-edge radial law companion (17778B). This theorem treats a distinct regime not covered by positive effective count or Lindeberg-only assumptions: one edge may grow faster than √n, causing c_n→0 and almost all squared weight to concentrate in that edge. We find an exact crossover at giant length order n^{3/4}, including a nontrivial normal-likelihood TV limit inside the window. This is one source program, not an additional named-problem count. Direct prior screen exact source and authors, geometric median closure with one dominant/giant length and TV/mid-scale n^{3/4}; only original and adjacent CoBarS arXiv2310.19134 (distinct Möbius closure reweighting) surfaced. No external priority or validation claim.

## 1. Statement

Fix d≥2. Consider n=m+1 edges, lengths \(w_1=L_m>0\), \(w_2=\cdots=w_{m+1}=1\), with
\[
a_m=L_m/m\longrightarrow0.
\]
Let P_m be the original source common-shift geometric-median closure subprobability, and Q_m normalized induced Riemannian volume on the actual edge-vector closed manifold, as in the previously audited proofs. Put
\[
\ell_m=\sqrt m\,a_m^2=L_m^2/m^{3/2},\qquad
\sigma_d^2=\frac{d^2}{2(d-1)^3(d+2)}.
\]
Then acceptance mass P_m(M_m)→1. Along every sequence with \(\ell_m\to\ell\in[0,\infty]\),
\[
d_{\rm TV}\big(P_m/P_m(M_m),Q_m\big)\longrightarrow
\begin{cases}
2\Phi(\ell\sigma_d/2)-1,&\ell<\infty,\\
1,&\ell=\infty,
\end{cases}
\tag{1}
\]
where Φ is the standard normal cdf. Equivalently the distance minus \(2\Phi(\ell_m\sigma_d/2)-1\) tends zero for every such array by compactness of the extended interval.

Thus all \(L_m=o(m^{3/4})\) are asymptotically unbiased, even if \(L_m\gg\sqrt m\) and c_m→0; \(L_m\sim b m^{3/4}\) gives the explicit limit \(2\Phi(b^2\sigma_d/2)-1\); \(m^{3/4}\ll L_m=o(m)\) is asymptotically singular. No claim for giant size comparable to m, multiple giants in this regime, corrected scaled median, increasing d or finite-n equality.

## 2. Two natural product reference laws with exactly matched mean

By rotation invariance the first closed direction \(v_1=e\) is uniform on the sphere under all rotationally invariant measures here; conditional on e the small m directions obey
\[
\sum_{i=2}^{m+1} v_i=-L_m e=-m a_m e.
\tag{2}
\]
For fixed e and \(|x|<1\), define the ray density relative to uniform sphere probability σ
\[
q_x(v)=J(x,v)=\frac{r^{d-1}}{\sqrt{1-|x|^2+(x\cdot v)^2}},\qquad
r=\sqrt{1-|x|^2+(x\cdot v)^2}-x\cdot v.
\tag{3}
\]
The earlier exact chart shows this is the probability density of \(v=(U-x)/|U-x|\) for uniform U, inverse \(U=x+r v\); no weight enters this single-coordinate density. It is smooth in x,v for |x|<1, all derivatives uniformly bounded in a fixed compact small-x ball (including log since density bounded away0). Write \(z=e\cdot v\).

Let \(\xi=\xi(a)\ge0\) choose \(x_0=\xi e\) so the mean under q_{x0} is exactly −a e. Existence and expansion near a=0 follow from the smooth inverse function theorem: ray map symmetry implies its mean is \(-M(\xi)e\) with M odd and \(M'(0)=(d-1)/d>0\), by derivative of \(v=(U-\xi e)/|U-\xi e|\) at zero. Hence
\[
\xi(a)=\frac d{d-1}a+O(a^3).
\tag{4}
\]
Similarly the von Mises–Fisher density
\[
p_a(v)=e^{-\kappa(a) z}/M_0(\kappa(a)),\qquad
M_0(\kappa)=E_\sigma e^{-\kappa z},
\]
has mean −a e for a unique small nonnegative \(\kappa(a)\), with \(\kappa(a)=da+O(a^3)\): mean is derivative of \(\log M_0\), whose derivative slope at zero is E z²=1/d. Write \(q_a=q_{\xi(a)e}\). Both densities converge in every fixed smooth norm to uniform as \(a\to0\), and depend on e only by rotation.

Define two conditional bridge measures on (2): B_p is the product \(p_a^{\otimes m}\) conditioned on the exact sum −ma e; B_q is the analogous product \(q_a^{\otimes m}\) conditioned at the same mean. Include e itself uniform for the full polygon law. These are the precise coarea probability bridges as in main. Because the product likelihood p_a^{\otimes m}/σ^{\otimes m} is constant on (2), B_p is exactly the original unit-direction zero weighted-sum bridge B for the full n-edge polygon. More explicitly, condition first direction e and apply coarea with the remaining independent small directions. The normalizing total sum density at zero equals the independent small-sum density at −L_m e by rotational invariance, and e uniform; exact disintegration at this potentially critical value follows by splitting the m small directions into two large blocks as in the main proof. On each block the sum map has critical values only finitely many signed-sum-radius spheres, null against the other block's continuous density; collinear-block subfibers have smaller dimension than the full regular fiber. The same weighted coarea relation holds when the product density of small directions is p_a or q_a; positive smooth density introduces no new critical set. Joint marginal/equality formulas below use this exact version of the bridge, not an unspecified generic conditional law.

## 3. Uniform local CLT and conditional moment controls for the product references

We give the needed triangular-array estimates explicitly. For either smooth sphere density \(r_a=p_a\) or \(q_a\), let \(V\sim r_a\) and \(\mu_a=EV=-a e\). Its covariance tends I/d as a→0. For independent m copies, the centered sum \(S_m=\sum(V_i-\mu_a)\) has, for m sufficiently large, a continuous density \(p_{S_m}\) satisfying
\[
\sup_y\left|m^{d/2}p_{S_m}(\sqrt m\,y)
-\left(\frac d{2\pi}\right)^{d/2}e^{-d|y|^2/2}\right|\to0 .
\tag{5}
\]
This is the same Fourier LLT as in the main bounded case, now with smooth densities tending uniformly with derivatives to uniform. Details: the centered characteristic function near zero has quadratic term \(-t^\top\operatorname{Cov}(V)t/2\) after log and uniformly bounded third-order remainder, and modulus ≤e^{-c|t|²} for small t because covariance uniformly positive. On any compact annulus away from zero, strict gap below one uniformly for a small follows convergence of densities to uniform. At large frequency the spherical Fourier integral with a smooth amplitude has bound C(1+|t|)^{-(d-1)/2}, uniformly in a. This classical fixed-d stationary-phase estimate follows by rotating the frequency to the north pole, partitioning into neighborhoods of the two nondegenerate stationary points of the linear phase on the sphere (quadratic Hessian in tangent coordinates gives the usual \(|t|^{-(d-1)/2}\) bound), and integrating by parts sufficiently many times on the remaining nonstationary patches. Constants use only finitely many smooth derivatives of amplitudes, bounded uniformly here. Split scaled Fourier integral into small unscaled frequencies with Gaussian majorant, fixed annulus with exponentially small product, and tail with this polynomial bound to the mth power, yielding L¹ convergence exactly as before. This proves (5), also uniformly in rotations e. The same estimate applies to half-block sums of sizes m/2+O(1).

Under either typical bridge B_r to \(\sum V_i=m\mu_a\), the law of each half is bounded in density by a constant relative to its independent r_a product: the other half's centered-sum density has supremum O(m^{-d/2}) by (5), and the full centered-sum density at zero has lower bound c m^{-d/2}. This formula is exact by block coarea as above. Consequently, for any scalar/vector/matrix functions \(b_a(v)\) bounded by B_a, the centered sum over the bridge is \(O_{\mathbb P}(\sqrt m B_a)\):
\[
\sum_{i=1}^m[b_a(V_i)-E_{r_a}b_a(V)]
=O_{\mathbb P}(\sqrt m\,B_a).
\tag{6}
\]
Indeed independent half Chebyshev controls each entry with variance≤m B_a², transferred by bounded density ratio then added. This does not assert conditional independence or equality of conditional expectation; no such assertion is needed. In particular empirical unweighted covariance converges to I/d in each bridge.

The actual weighted-edge Riemannian Q_m differs from B=B_p by the same coarea density \(J_w/E_B J_w\) with \(J_w=\sqrt{\det \sum_{i=1}^{m+1}(I-v_iv_i^\top)}\), as in main. Empirical small covariance concentration (6), with single giant direction contributing only one unweighted summand, gives \(J_w/m^{d/2}\to((d-1)/d)^{d/2}\) in probability and L¹ (bounded). Thus
\[
d_{\rm TV}(Q_m,B_p)\to0.
\tag{7}
\]

We also need a conditional scalar CLT for an even bounded smooth function h below. If h satisfies \(\operatorname{Cov}_\sigma(V,h(V))=0\), then under B_p (with a→0)
\[
m^{-1/2}\sum_{i=1}^m(h(V_i)-E_{p_a}h)
\Rightarrow N(0,\operatorname{Var}_\sigma h).
\tag{8}
\]
Proof by mixed Fourier inversion at the exact conditioning level as in main. For fixed θ,z, the characteristic product of centered \(V-\mu_a\) and centered \(h-Eh\) at frequencies z/√m and θ/√m has Gaussian limit with zero cross covariance by the hypothesis and smooth density convergence. For inversion in z, choose small fixed unscaled t neighborhood. Symmetrization with an independent copy bounds the modulus of
\[
E\exp(i[t\cdot(V-\mu_a)+\theta(h-Eh)/\sqrt m])
\]
by \(\exp(-c|t|^2+C_\theta/m)\) in that neighborhood: use \(1-\cos u\ge c_0u^2\) on bounded small |u|, and variance of \(t\cdot V+\theta h/\sqrt m\) at least \(c_1|t|^2-C_\theta/m\) via \((x+y)^2\ge x^2/2-y^2\) on centered variables. This gives an integrable Gaussian majorant after taking the product and scaling. On compact unscaled annuli the perturbation \(e^{i\theta h/\sqrt m}\) tends uniformly to1 and the strict gap remains. On large frequencies the same stationary-phase bound holds with this smooth amplitude (derivatives uniformly bounded). Thus mixed Fourier integrals converge L¹ as before. Exact coarea Fubini at level zero for the complex-weighted product follows by the same two-block argument, since mixed block densities continuous by these bounds. Dividing the mixed integral by its θ=0 version in (5), the limiting Gaussian z integral cancels and leaves the characteristic of the scalar normal in (8). This proof requires no unproved relative rare-event probability: the bridge is at the mean by construction.

## 4. Original median closure is asymptotically the mean-matched ray bridge B_q

We use the exact original common-shift inverse chart from main, valid for arbitrary positive finite-n lengths. For clarity fix the directional coordinate v_1=e and subject small directions to (2). With \(r_i(x,v_i)\) as in (3), \(J_i=q_x(v_i)\), \(H(x,v)=\sum_i(w_i/r_i)(I-v_iv_i^\top)\), its density relative to B (the uniform small-sum bridge) is
\[
p_{\rm small,unif}(-L_m e)\int_{|x|<1}\det H(x,v)\prod_{i=1}^{m+1}J_i(x,v_i)\,dx .
\]
This is the prior two-coordinate coarea transformation, requiring only positive weights and noncollinearity. The exact density of B_q relative to B is \(\prod_{i=2}^{m+1}q_a(v_i)\) times the ratio of normalizing small-sum densities \(p_{\rm small,unif}(-L_m e)/p_{\rm small,q}(-L_m e)\). Rotational invariance makes these factors independent of e. Therefore the original submeasure density relative to B_q is exactly
\[
 f_m(v)=p_{\rm small,q}(-L_m e)
 \int_{|x|<1}\det H(x,v)\,J_1(x,e)
 \prod_{i=2}^{m+1}\frac{q_x(v_i)}{q_{x_0}(v_i)}\,dx ,
 \qquad E_{B_q}f_m\le1.
\tag{9}
\]
Here \(x_0=\xi(a)e\) so small-sum q denominator is its typical center. The unit sphere direction for the giant remains uniform as part of B_q; no artificial conditioning on e is needed beyond rotational symmetry. The exact coarea normalization for B and B_q at every e follows from §2.

Restrict (9) to x=x_0+t/√m, |t|≤R fixed; this lies within unit ball for large m. Write s(v)=∇_x log q_x(v)|_{x=x_0} (score) and K(v)=∇²_x log q_x(v)|_{x=x_0}. Since q_x is normalized for all x, E_{q_{x0}}s=0 by differentiation under integral. Uniform smoothness and expansion at x=0:
\[
s(v)=-(d-1)v+O(\xi),\qquad
K(v)=-(d-2)I-vv^\top+O(\xi).
\]
For the Hessian expression expand \(\log q_x(v)=-(d-1)x\cdot v-(d-2)|x|^2/2-(x\cdot v)^2/2+O(|x|^3)\) directly from (3). The conditional constraint fixes \(\sum v_i=m E_{q_a}v\). Thus, summing the centered score, the \(-(d-1)v\) part cancels identically, and (6) applied to bounded residual s+(d−1)v=O(ξ) gives
\[
m^{-1/2}\sum_{i=2}^{m+1}s(v_i)=O_{\mathbb P}(\xi)=o_{\mathbb P}(1).
\]
Similarly (6) and \(\xi\to0\) give \(m^{-1}\sum K(v_i)\to-[(d-2)+1/d]I=-((d-1)^2/d)I\). Uniformly bounded third derivatives give total Taylor remainder O_R(m^-1/2). Hence under B_q, uniformly compact t,
\[
\sum_{i=2}^{m+1}\log\frac{q_{x_0+t/\sqrt m}(v_i)}{q_{x_0}(v_i)}
\longrightarrow-\frac{(d-1)^2}{2d}|t|^2
\]
in probability. This key cancellation works for every a→0, not just moderate deviations. Also \(H/m\to((d-1)/d)I\) uniformly in local t because the small empirical matrix converges, all r_i→1 uniformly (x_0→0), and the giant coefficient L_m/m=a→0. \(J_1(x,e)\to1\). Equation (5) gives
\[
m^{d/2}p_{\rm small,q}(-L_m e)\to(d/(2\pi))^{d/2}.
\]
The local density in (9) therefore converges in B_q probability to
\[
L_R=\left(\frac d{2\pi}\right)^{d/2}\left(\frac{d-1}d\right)^d
\int_{|t|\le R}e^{-(d-1)^2|t|^2/(2d)}dt,
\]
whose limit as R→∞ is 1 by Gaussian integration. The local mass-saturation argument (again no uncontrolled chart-boundary tail): f_m≥local density, E f_m≤1, thus \(\liminf E\min(1,f_m)\ge L_R\); send R→∞ to get min expectation→1. Consequently E f_m→1, \(E|f_m-1|\to0\) via \(|f-1|=1+f-2\min(1,f)\), and original normalized P_m differs from B_q in TV by o(1). This establishes acceptance and permits reducing (1) entirely to the comparison of B_p and B_q.

## 5. Explicit quadratic residual between mean-matched products

Use (4), κ(a)=da+O(a³), and the same log-ray expansion. With z=e·v,
\[
\log(q_a/p_a)(v)=a^2 h(v)+O(a^3)
\quad\text{uniformly in }v,\qquad
h(v)=-\frac{d^2}{2(d-1)^2}\left(z^2-\frac1d\right).
\tag{10}
\]
Indeed the linear terms differ only by O(a³); the ray quadratic is \(-(d-2)\xi²/2-\xi²z²/2\); vMF normalization contributes \(+\log M_0(\kappa)=da²/2+O(a^4)\). Combining the constant terms gives \(d a²/(2(d-1)^2)\), as claimed. Since h even and Eσh=0, it is uncorrelated with V under σ. The fourth spherical moment \(E_\sigma z^4=3/(d(d+2))\) (e.g. by rotational invariance and squaring Σv_j²=1), and E z²=1/d, give
\[
\operatorname{Var}_\sigma h=\frac{d^2}{2(d-1)^3(d+2)}=\sigma_d^2>0.
\tag{11}
\]

Put \(\lambda_a(v)=\log(q_a/p_a)(v)\). Exact normalization \(E_{p_a}e^{\lambda_a}=1\) determines its mean:
\[
E_{p_a}\lambda_a= -\tfrac12 a^4(\sigma_d^2+o(1)).
\tag{12}
\]
To verify, (10) gives \(\|\lambda_a\|_\infty=O(a²)\), \(E_{p_a}\lambda_a^2=a^4(\sigma_d^2+o(1))\), using p_a→uniform and Eσh²=σ_d². Taylor with uniform remainder \(O(a^6)\) in \(e^{\lambda_a}=1+\lambda_a+\lambda_a²/2+O(a^6)\) yields (12). This bypasses any need to calculate deterministic fourth-order coefficients of the median.

The exact likelihood ratio of the two conditional bridges relative to each other is
\[
\frac{dB_q}{dB_p}(v)
=\frac{p_{\rm small,p}(-L_m e)}{p_{\rm small,q}(-L_m e)}
 \exp\left(\sum_{i=2}^{m+1}\lambda_a(v_i)\right).
\tag{13}
\]
By (5) both normalizing densities at mean asymptotic to the same constant times m^{-d/2}, so the prefactor tends1. The formula holds precisely on the regular closure fiber; the conditional density derivation is exact, including rare geometry of the same mean.

## 6. Finite crossover: conditional likelihood CLT and bounded overlap

Suppose \(\ell_m=\sqrt m\,a²\to\ell<\infty\). By (10), the remainder \(\lambda_a-a²h=O(a³)\) has, under B_p, centered sum \(O_{\mathbb P}(\sqrt m\,a³)=o_{\mathbb P}(1)\) by (6). Apply the conditional CLT (8) to h with (11):
\[
\sum_{i=2}^{m+1}(\lambda_a(v_i)-E_{p_a}\lambda_a)
=a²\sum_{i=2}^{m+1}(h(v_i)-E_{p_a}h)+o_{\mathbb P}(1)
\Rightarrow N(0,\ell²\sigma_d²).
\]
The mean term mEλ tends \(-\ell²\sigma_d²/2\) by (12). The log prefactor of (13) tends zero. Therefore under B_p, the log likelihood ratio converges to Gaussian \(N(-s²/2,s²)\), \(s=\ell\sigma_d\); when ℓ=0 this is constant0. The bounded continuous overlap function min(1,e^t) then gives
\[
d_{\rm TV}(B_q,B_p)
=1-E_{B_p}\min(1,dB_q/dB_p)
\longrightarrow1-E\min(1,e^{Y})=2\Phi(s/2)-1
\]
for \(Y\sim N(-s²/2,s²)\). For s>0 the last identity follows by splitting \(Y\ge0\) and \(Y<0\): \(\mathbb P(Y\ge0)=\Phi(-s/2)\), and exponential tilting changes its mean to \(+s²/2\), so \(Ee^Y1_{Y<0}=\Phi(-s/2)\); s=0 follows directly. No uniform-integrability assumption for unbounded likelihood ratios is needed, only bounded overlap. Combine §4 and (7) for first case of (1).

## 7. Above the crossover: a conditional empirical quadratic discriminator

Suppose \(\ell_m\to\infty\) while a→0. By (10) and smooth limiting p_a,
\[
E_{q_a}h-E_{p_a}h
=E_{p_a}(h(e^{\lambda_a}-1))
=a²(\sigma_d²+o(1)).
\]
Indeed \(e^{\lambda_a}-1=a²h+O(a³)\) uniformly, \(E_{p_a}h²\to\sigma_d²\). Thus the mean separation of this empirical statistic is positive of order a². Under each respective bridge, its empirical average \(m^{-1}\sum h(v_i)\) differs from that product expectation by \(O_{\mathbb P}(m^{-1/2})\) by (6). Since \(a²\sqrt m\to\infty\), using the midpoint of the two deterministic product expectations as threshold distinguishes B_q from B_p with probability tending one under the former and zero under the latter. This test is measurable on the full polygon even with random e, since h depends on \(v_1\cdot v_i\); rotations preserve estimates. Therefore TV→1. Combine (7) and §4 for final case of (1). Compactness of \([0,\infty]\) gives the uniform sequential interpretation for arbitrary \ell_m.

## Scope and novelty boundary

This proof uses the source original common-shift geometric median and actual Euclidean induced edge-vector metric. It explains why one dominant edge can remain unbiased far beyond the earlier c-positive regime: the first-order closure bias is deterministic along the single giant direction, and the first surviving random mismatch is a centered quadratic harmonic, accumulating at exactly \(\sqrt m\,a²\). The two matched-mean bridge construction provides exact TV, not just moments. All Fourier estimates are at typical centers of the specially matched references; no assumed moderate-deviation estimate or global Laplace tail. No claim when \(L_m/m\) fails to vanish, for multiple giant sublinear edges jointly, or for the corrected scaled median beyond Lindeberg. No external review or settled priority.