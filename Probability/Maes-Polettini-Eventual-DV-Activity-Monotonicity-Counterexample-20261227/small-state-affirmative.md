# Three-state complex K2 positivity and universal eventual entropy convexity and dynamical-activity descent for up to four states

Private proof candidate, 27 December 2026. Independent cold review required. Companion to the preceding positive-rational sixteen-state persistent counterexample, same source program, not a separate named solve. Direct Polettini–Esposito arXiv:1304.6262v1, PRE88 012112 (2013), DOI10.1103/PhysRevE.88.012112, https://arxiv.org/pdf/1304.6262, §I.A, §III.B and Appendix A final paragraph (physical page 10, printed p10): they explicitly report unsuccessful numerical search for a three-state complex-spectrum generator with nonpositive K2 in Eq(A10). We prove strict positive definiteness, not just no numerical counterexample. Section III.B asks whether eventual convexity/activity monotonicity always recovers; the preceding 16-state companion answers no generally. Here every irreducible chain on at most four states has affirmative eventual behavior, including all initial probabilities, real defective generators, complex dominant pairs, and the exact tie between a real mode and a complex pair. Maes–Netočný–Wynants arXiv:1102.2690 Theorem III.1 sufficient global strict normal-response criterion and four-state transient example credited; there is no contradiction to their transient counterexample. No assertion that N=5 is the minimum counterexample; we only now know minimum≥5 and ≤16 from the exact preceding witness. Direct source and conventional searches of 3-state complex K2 positivity, 4-state eventual DV activity, sector and current authors returned source and sector literature, no exact matching full result. Live repository current main bf76c8af47bc3da1e454b13dcee840a4f8b14724; broad Polettini Esposito entropy complex spectrum search no files. Provisional priority; further specialist checks requested. Stationary circulation cycle decomposition and sector bounds are classical, explicitly credited (e.g. C. Landim and T. Xu, *Metastability of finite state Markov chains*, ALEA 13 (2016) 725–751, §4 Lemma 4.1 and Corollary 4.3, https://alea.math.cnrs.fr/articles/v13/13-29.pdf; proof of precise elementary coefficient included). This is a pure finite Markov theorem, no device inference.

## 1. The statements

Let L be a finite irreducible continuous-time Markov generator on N≤4 states, π its unique positive stationary probability, and p_t any initial probability evolving under master equation. Write H(p)=Σ p_i log(p_i/π_i) and I(p)=−inf_{h>0}Σ p_i (Lh)_i/h_i, exact occupation-measure Donsker–Varadhan rate functional. If p_0≠π, then there is finite T(p_0,L) such that
\[
 H''(p_t)>0,\quad I'(p_t)<0\qquad(t\ge T).
\tag{1}
\]
Here primes are time derivatives along actual p_t, not density derivatives. No uniform T over all initial states is claimed. For stationary p both derivatives vanish identically. N=1 trivial.

For N=3 with a nonreal conjugate pair of nonzero eigenvalues, additionally the quadratic near-equilibrium entropy curvature and activity descent forms are *strictly positive definite* (with descent sign reversed). The form K2 of Polettini–Esposito Eq(A10) itself is positive definite, resolving their stronger numerical observation. In particular a sufficiently small neighborhood of stationary probability has strict H''>0 and I'<0 at every nonequilibrium point in it. No claim exact global nonlinear positive entropy curvature at arbitrary probability far from equilibrium.

## 2. Stationary sector bound, exact quadratic reductions

Use the real Hilbert space of centered densities/functions with inner product ⟨f,g⟩_π=Σπ_i f_i g_i. Choose orthonormal coordinates. A=L* on this space, and write A=−B+C with B=−(L+L*)/2 symmetric positive definite, C skew-symmetric. Irreducibility gives B>0 from the stationary Dirichlet form.

For N≥2, set κ_N=cot(π/N) (0 for N=2). The elementary sector bound is
\[
 \|B^{-1/2}CB^{-1/2}\|_{\rm op}\le \kappa_N.\tag{2}
\]
To prove it, the stationary directed edge flows π_i q_ij form a balanced finite directed weighted network. Repeatedly find a directed simple cycle in the remaining positive flow support, subtract its smallest edge flow uniformly around that cycle, and remove zero edges. A nonzero remaining balanced flow always contains a directed cycle (follow successive positive outgoing edges), hence finite procedure exhausts flow. A length-ℓ simple cycle satisfies ℓ≤N (length2 allowed). Its generator form in unweighted coordinate sum is shift−identity on those vertices; discrete Fourier eigenangles 2πk/ℓ satisfy |sinθ|≤cot(π/ℓ)(1−cosθ) for nonzero angle. This is the Hermitian matrix inequality κ_ℓ B_cycle±i C_cycle≥0 on the full complex function space using its unweighted cycle form; outside cycle entries zero. The original stationary inner-product forms are sums of these cycle forms weighted by nonnegative extracted flows, with possible reversed skew sign because using L* instead of L irrelevant to both signs. Since κ_ℓ≤κ_N, summing gives κ_N B±i C≥0. Congruence by B^−1/2 proves (2) (skew real K has iK Hermitian, eigenvalues ± pairs). No assumption of reversible support or positive rates beyond irreducibility.

Here are exact local Taylor reductions, also proved in preceding companion; reproduce for standalone clarity. Let x=p/π−1, so x'=A x. Entropy H=||x||²/2+O(||x||³), analyticity near x=0, hence
\[
 H''=2\langle -Bx,Ax\rangle+O(\|x\|^3)
     =2x^T[B^2-\operatorname{sym}(BC)]x+O(\|x\|^3). \tag{3}
\]
Set y=A x. The exact DV functional is analytic near π with
\[
 I=\tfrac14\langle y,B^{-1}y\rangle+O(\|x\|^3),\quad
 I'=\tfrac12\langle B^{-1}y,A y\rangle+O(\|x\|^3).
\tag{4}
\]
For the expansion, take h=e^v centered, maximize −Σπ_i(1+x_i)q_ij(e^{v_j−v_i}−1). Strict concavity in centered v follows from connected rate support and positive p; Hessian at (0,0) is −2B, gradient zero. Analytic IFT critical point v=−(1/2)B^-1 A x+O(x²), globally maximizing by concavity. Taylor substitution gives (4). Derivatives of remainder are justified by analyticity and bounded linear flow, including second derivative for entropy. Equivalently writing z=B^-1 y, the leading derivative I′=−(1/2)z^T[B²+sym(BC)]z. Indeed A y=A B z and z^T A Bz=−z^T B²z+z^T C Bz=−z^T[B²+sym(BC)]z. Signs of C reversed relative to L cause no issue. Both formulas use exact I near stationarity not a changed process.

All centered eigenvalues have strictly negative real part. If all active eigenvalues real, let −a<0 be slowest active eigenvalue and k maximal Jordan power there; x(t)=e^−at t^k(v+o(1)) with nonzero real eigenvector Av=−av. This includes multiple blocks with equal eigenvalue by sum of nonzero leading vectors in independent generalized eigenspaces. Then y(t)=−a e^−at t^k(v+o(1)). In (3), ⟨−Bv,Av⟩=a⟨v,Bv⟩>0; in (4), corresponding ⟨B^-1 v,Av⟩=−a⟨v,B^-1v⟩<0. Cubic errors negligible. Thus eventual strict (1) whenever leading behavior real and faster complex modes, if any, negligible (or absent). This already handles arbitrary N with only active real spectrum, all Jordan degeneracies.

## 3. Complex two-plane and the N=3 source observation

If a complex pair −a±iω is active, its real invariant plane E has, in a suitable orthonormal basis,
\[
 A_E=-D+C_E,\quad D=\operatorname{diag}(a-b,a+b),\quad
 C_E=\begin{pmatrix}0&c\\-c&0\end{pmatrix},\quad 0\le b<c.
\tag{5}
\]
Orthogonal basis diagonalizes symmetric compression, orientation chosen c>0; trace=−2a, ω²=c²−b²>0. Let Δ=det D=a²−b²>0. Compression of (2)'s sector form to E yields c²≤κ_N² Δ. Since N≤4 gives κ_N≤1, bc<c²≤Δ. The symmetric entropy leading matrix restricted to E is
\[
 D^2-\operatorname{sym}(D C_E)
 =\begin{pmatrix}(a-b)^2&bc\\bc&(a+b)^2\end{pmatrix},
\]
with determinant Δ²−b²c²>0 and positive diagonal. Thus strict positive entropy curvature on E. This uses invariance A E⊂E, so ⟨Bx,Ax⟩ on E involves only D, regardless of B's off-plane part.

For N=3 the centered space is E itself; DV descent matrix with opposite off diagonal −bc has same positive determinant, and B^-1 y∈E. Thus both strict forms positive definite. More strongly κ_3=1/sqrt3 gives Δ≥3c². Since b<c,
\[
 a^2\ge b^2+3c^2>(b+c)^2.
\]
Now A_E² has symmetric part (a²+b²−c²)I−2a times its symmetric traceless part (up to basis sign); minimum eigenvalue is (a−b)²−c²>0. The K2 of Polettini–Esposito Appendix A Eq(A10), expressed in real stationary Hilbert coordinates, is exactly A²+(A^T)²=2 sym(A²) up to congruence by the complex eigenbasis (G is that basis's Gram matrix). To verify explicitly, if U columns are eigenvectors and AU=UΛ, then U*[(A^T)²+A²]U=(Λ*)² U*U+U*U Λ²; Λ=−Υ+iΩ up to source sign/conjugation convention, square and adjoint match Eq(A10). Congruence by invertible U preserves positive definiteness. Therefore K2 itself positive definite in the exact complex-spectrum case; this is stronger than positivity of total K=K1+K2. This directly resolves their reported three-state numerical observation. In N=2 complex pair impossible, N=1 trivial. With (3),(4) and strict forms on full centered space, (1) for N=3 complex and also local pointwise strict near stationarity.

## 4. N=4: dominant complex pair, correct DV transported metric

The mean-zero space is 3-dimensional, complex pair simple and additional real eigenvalue −d<0. Choose orthonormal decomposition E⊕E^\perp with E as above, F=E^\perp dimension1. Invariance forces lower-left block A_FE=0, therefore C_FE=B_FE and C_EF=−B_EF. Write v=B_EF as a real column. Then
\[
 B=\begin{pmatrix}D&v\\v^T&d\end{pmatrix},\quad
 C=\begin{pmatrix}C_E&-v\\v^T&0\end{pmatrix},\quad
 A=\begin{pmatrix}-D+C_E&-2v\\0&-d\end{pmatrix}.
\tag{6}
\]
The remaining real eigenvalue is −d by triangularity. Sector κ_4=1 gives B+iC≥0. Its Schur complement on positive last diagonal d yields D−2vv^T/d+i C_E≥0 (offdiag complex factor 1−i times conjugate 1+i). Define τ=v^T D^−1 v/d. Determinant of this two-dimensional Hermitian matrix is Δ(1−2τ)−c², so
\[
 c^2/\Delta+2\tau\le1,\qquad \tau\ge0. \tag{7}
\]
In particular τ<1/2 as c>0.

To evaluate DV derivative on E it is **not** legitimate to assume B^-1 E=E. Instead top-left compression of B^-1 is W^-1 with W=D−vv^T/d>0 (Schur complement). For y∈E, A y=A_E y also ∈E. Equation (4) requires strict negative definiteness of the symmetric part of W^-1 A_E, equivalently of A'=W^-1/2 A_E W^1/2. We show exactly this.

Rescale time by sqrtΔ, so Δ=1 without loss (all rates divided by sqrtΔ, and v,d likewise, τ invariant). Then a=sqrt(1+b²), 0≤b<c≤1. Define c_eff as the scalar offdiag amplitude of skew part of A'. Its absolute value is
\[
 |c_{\rm eff}|=\frac{|c\,\operatorname{tr}W+2b W_{12}|}{2\sqrt{\det W}}.
\]
Indeed A_E W−W A_E^T is the skew 2×2 matrix with upper-right entry c trW+(d_2−d_1)W12, where d_1=a−b,d_2=a+b; congruence by W^-1/2 rescales skew amplitude by 1/sqrt(det W). Here W11+W22≤2a, |W12|=|v_1v_2|/d≤τ sqrt(d_1 d_2)/2=τ/2 by arithmetic-geometric mean, det W=1−τ. Thus
\[
 |c_{\rm eff}|
 \le c(a+\tau/2)/\sqrt{1-\tau}.
\]
For u=c²∈(0,1] and 0≤τ≤(1−u)/2, one has u(1+τ/2)^2≤1−τ. To see it, the left minus right is increasing in τ, and at τ=(1−u)/2 it reduces after multiplication by 16 to u³−10u²+17u−8=(u−1)²(u−8)≤0. Since a≥1, the above gives c_eff²≤a². The real similar matrix A' has trace−2a and determinant det A_E=1+c². Its symmetric part has trace−2a and determinant det A'−c_eff²≥1+c²−a²=c²−b²>0 (for 2×2 matrix symmetric+skew, determinant total=det sym+c_eff²). Hence symmetric part strictly negative definite. This proves correct leading DV sign on E for every 4-state complex plane, even when B^-1 transports it outside E, no equal-rate assumption.

Therefore when complex pair is strictly slowest active mode, all initial with nonzero pair component satisfy (1): x(t)=e^−at(P cosωt+Q sinωt)+o(e^−at), where P,Q independent real plane vectors for any nonzero pair component; norm of leading periodic ellipse bounded below uniformly, so strictly signed forms overwhelm faster modes/cubic errors. The same argument if real eigenvalue has zero initial projection even if slower or tied. If real eigenvalue strictly slowest active, §2 applies.

## 5. N=4 exact tie of real and nonreal decay rates

The remaining case d=a and both real and complex modes active. Must handle mixed leading terms; it is not enough to prove strict forms on E alone.

Again Δ=1 normalized. From (6),(7), tr B=3a and det B=d det D(1−τ)=a(1−τ), so
\[
 \frac{\det B}{a^3}=\frac{1-\tau}{1+b^2}
 \ge \frac{1+c^2}{2(1+b^2)}>1/2
\tag{8}
\]
since complex b<c. Let K=λ_max(B)/λ_min(B)≥1. For three positive eigenvalues of sum 3a and extreme ratio K, product is at most 4K a³/(1+K)²: writing minimum t and maximum Kt, middle=3a−(K+1)t, optimize Kt²[3a−(K+1)t] over positive t, maximum at t=2a/(K+1). Thus (8) gives 4K/(1+K)²>1/2, hence K<3+2sqrt2.

We now prove both full-space quadratic forms B²±sym(BC) are positive definite. Let U=B^-1/2 C B^-1/2 skew of norm≤1 by (2). Upon congruence with B^-1, the perturbing form's quadratic value at unit real z equals
\[
 z^T B^{-1}\operatorname{sym}(BC)B^{-1} z
 = z^T C B^{-1}z
 = \langle B^{1/2}z,U B^{-1/2}z\rangle.
\]
Skew U annihilates in quadratic form the component of B^{1/2}z parallel to B^-1/2 z, and its norm ≤1. As the two vectors have inner product 1, absolute value is at most sqrt(⟨z,Bz⟩⟨z,B^-1z⟩−1). The ordinary Kantorovich inequality gives product ≤(K+1)^2/(4K). For completeness, with smallest eigenvalue l and largest m, each eigenvalue t satisfies t+lm/t≤l+m; weighted average in eigenbasis yields X+lm Y≤l+m where X=⟨z,Bz⟩, Y=⟨z,B^-1z⟩, then XY≤(l+m)^2/(4lm). Thus perturbation magnitude ≤(K−1)/(2sqrt K)<1. Both congruent matrices I±perturbation positive definite. By (3),(4), strict signs hold for every sufficiently small nonzero centered x, including the full mixed tie. No spectral limiting phase needs to be excluded. All 4-state cases are now covered.

Finally every finite irreducible continuous-time chain has positive p_t for t>0 and converges to π, and e^{tA} invertible as a linear map so nonzero x never hits exactly zero at finite time. Therefore local strict estimates along the above spectral cases prove (1) for any p_0≠π, including initial boundary of simplex.

## 6. Exact scope

Three-state complex K2 itself strictly positive, resolving the stronger source observation; local exact entropy curvature and DV derivative also strict. Four-state eventual recovery for all irreducible chains and all initial probabilities; exact real-complex tie and correct Schur-complement DV metric indispensable. Invariant-plane result in §4 is not a claim that full quadratic forms are always positive in 4-state complex systems with unequal rates. In all-real spectra, eventual individual trajectory behavior, not uniform over initial conditions, as source already notes in simple real case; Jordan extension included for completeness.

The prior 16-state exact positive rational counterexample is unchanged and establishes failure at large N; these together bound minimum state number between 5 and 16, without deciding exact minimum. No claim global all-time signs, uniform common onset T, all-N complex K2 positive, semidefinite higher-N classification, or established priority. Audit critical: sector via stationary circulation, K2 congruence, Schur sign factor2τ, metric W^-1 and c_eff inequality, d=a exact tie determinant/condition bound and skew-Kantorovich estimate. No public edits.
