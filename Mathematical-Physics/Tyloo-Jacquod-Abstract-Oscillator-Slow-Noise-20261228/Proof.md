# Slow colored-noise response of heterogeneous damped oscillators: exact counterexample to an inertia-independence conjecture

Candidate, independent mathematical and priority audit required. Pure abstract finite-dimensional linear stochastic oscillator model. No actual infrastructure configurations, operating recommendations, experiments or engineering policy conclusions are analyzed.

## 1. Source and precise target

Melvyn Tyloo and Philippe Jacquod, Primary Control Effort under Fluctuating Power Generation in Realistic High-Voltage Power Networks, IEEE Control Systems Letters 5(3) (July 2021), 929–934, DOI10.1109/LCSYS.2020.3006966, arXiv:2006.16888v1, https://arxiv.org/pdf/2006.16888. Direct final published PDF hosted by author https://www.melvyntyloo.com/_files/ugd/b1772c_83bb1ec9933b4e9892b9b186c882eec4.pdf, printed p932 following Eq11 explicitly states that the long correlation time leading performance should not depend on inertia even outside the constant damping-to-inertia-ratio assumption used in the derivation, and calls this a conjecture numerically tested. This is the exact asymptotic mathematical statement addressed; the numerical observations and proportional-ratio theorem are not contradicted. The opening text contains an inconsistent “depends on inertia only when” phrase, but Eq11, abstract and p932 explicit conjecture remove ambiguity.

We give an exact two-oscillator counterexample with independent single-coordinate stationary Gaussian colored forcing, positive damping, positive unequal masses and positive spring coupling, as in the source. Slow-correlation limit genuinely differs at leading coefficient, not just finite-time correction. General formula identifies the exact leading coefficient as a projected-angle white-noise response, with universal inertia independence under equilibrium-proportional covariance, and the exact all-covariance invariance criterion among diagonal masses. Classical linear systems transfer, Lyapunov covariance and fluctuation-dissipation sum rules credited as prior mathematical tools. Current direct source title/author/ID and heterogeneous colored-noise inertia correction searches returned source and related work, no exact toy counterexample/general criterion identified. Repo exact 2006.16888 query zero before work. Specialty registry coverage incomplete; no first-priority guarantee.

## 2. Model and theorem

Consider abstract real coupled oscillator linearization

 M θ'' + D θ' + L θ = ξ(t),

where M diagonal nonnegative (allow zero), D diagonal positive, L symmetric nonnegative with ker L=span{1}. Connected spring Laplacian is one case; assume exactly this kernel. Noise ξ is centered stationary Gaussian with E ξ(t)ξ(t')^T=C exp(−|t−t'|/τ), C positive semidefinite; source independent coordinates correspond diagonal C. Let x=D^{1/2}θ, mass A=D^−1/2 M D^−1/2, stiffness K=D^−1/2 L D^−1/2. Let u=D^{1/2}1/||D^{1/2}1||, P=I−uu^T, Σ=D^−1/2 C D^−1/2. Then

 A x''+x'+Kx=f(t),    E f(t) f(t')^T=Σ exp(−|t−t'|/τ),

and the source Eq7 quadratic relative-velocity metric is the long-time average expected ||P x'||², because subtracting weighted mean velocity is exactly projection in these coordinates.

Write R(s)=(K+sI+s²A)^−1 and B(s)=P R(s) (removable value at s=0). Let K^+ be inverse of K on u⊥ and zero on u. The mean metric Μ(τ) is

 Μ(τ)= (1/(2π)) ∫_R [2τ ω²/(1+τ²ω²)] tr[B(iω) Σ B(iω)^*] dω.

Define G_A=(1/π)∫_R B(iω)^*B(iω)dω. Then exact slow-correlation asymptotics

 Μ(τ)= tr(G_A Σ)/τ − tr(K^+ Σ K^+)/τ² + o(τ^−2).       (1)

This holds also with zero masses under the stated damping and kernel. Generally G_A≠K^+, so the leading coefficient depends on A. If Σ=cI (physical C=cD), then tr(G_A Σ)=c tr K^+ for every A, exactly inertia-independent at leading order. If A commutes K, then G_A=K^+, recovering source Eq11 for all Σ (in particular proportional M,D). Conversely, in the stated diagonal mass class and u positive on all coordinates, G_A=K^+ (equivalently this leading coefficient equals the proportional-ratio formula for every positive semidefinite Σ) implies A=a I. Thus universal all-covariance identity iff proportional damping/inertia, not asserted for every independent diagonal covariance individually. Source conjecture for independent-coordinate perturbation already fails with explicit positive masses below.

## 3. Stable projected transfer and spectral formula

For s≠0 with Re s≥0, polynomial matrix K+sI+s²A is invertible. A putative null vector z gives by Hermitian inner product scalar k+s d+s²m=0 with k=z* K z≥0, d=||z||²>0, m=z* A z≥0. If m=0 the root s=−k/d nonpositive real, if m>0 quadratic roots have nonpositive real part with real part strictly negative except possible zero when k=0. In no case is nonzero root in closed right half-plane. At s=0 work in decomposition span u and u⊥. The kernel block is s+s²u^T A u; offdiagonal blocks O(s²); complement K|u⊥+sI+s²PAP invertible near0. Schur complement is s(1+O(s)), so R has simple pole uu^T/s and B=P R has removable limit B(0)=K^+. In particular B stable rational transfer with all finite poles strictly left-plane. For s=iω, ω≠0,

 ||(K−ω²A+iωI)z||·||z|| ≥ |Im(z*(K−ω²A+iωI)z)|=|ω| ||z||²,

so ||R(iω)||≤1/|ω|. Thus B proper strictly with O(1/|ω|) decay on this line. By rationality it is strictly proper, its causal impulse kernel is finite sums of decaying exponential-polynomial terms; B∈L² frequency. This works for arbitrary zero masses because argument directly polynomial regularity, no inverse A required.

Projected velocity transfer H(s)=sB(s) is stable proper (possible direct feedthrough in zero-mass components). It is the response of P x' to f, as can see by Laplace transform at zero initial condition; uniform angle shift pole cancels. Stationary output is defined by stable filter convolution, including constant direct feedthrough if present. With noise started at time zero, homogeneous projected transients and omission of negative-time forcing decay in mean square exponentially (stable finite rational impulse kernel plus feedthrough, stationary forcing bounded second moments). Thus the long observation expected time-average metric equals stationary output second moment. Stationary OU-type covariance has spectral density 2τΣ/(1+τ²ω²); standard linear filter spectral formula gives displayed integral. No need for joint realization when C singular; use linear image of standard independent OU. This is mathematical source mean metric, not claiming individual sample paths or nonlinear stability.

Let F(ω)=tr(B(iω)ΣB(iω)^*), continuous bounded near0 and O(ω^-2) infinity. Multiply metric by τ to get

 τΜ(τ)=(1/π)∫ F(ω) [1−1/(1+τ²ω²)] dω.

Dominated convergence gives leading tr(G_AΣ). For correction, set z=τω in second integral; τ times that integral tends ∫ F(0)/(1+z²) dz/π=F(0) by boundedness and DCT. B(0)=K^+, so F(0)=tr(K^+ΣK^+). This proves exact second term (1). First coefficient is white forcing projected angle variance times2. For positive definite A, equivalently use stable state (q=P x, v=x')∈u⊥×R^n, equations q'=Pv, A v'=−Kq−v+f. Its finite-dimensional white-noise Lyapunov covariance gives G_A coefficient with output q, no arbitrary-density assumptions. Next example uses this equivalence.

## 4. Exact two-oscillator counterexample to the source's independent-noise conjecture

Take two abstract oscillator coordinates, D=I, spring stiffness b>0, L=K=b[[1,−1], [−1,1]], M=A=diag(m1,m2)>0. Use stationary Gaussian colored input only first coordinate, with covariance C=diag(1,0) exp(−|t−t'|/τ), satisfying source independent-coordinate noise hypothesis. Set q=x1−x2, v_i=x_i'. Then relative projected angle norm²=q²/2. In the white forcing covariance computation corresponding to leading coefficient, the stable equations are

 dq=(v1−v2)dt,
 m1 dv1=(−v1−bq)dt+dW,
 m2 dv2=(−v2+bq)dt,

where W standard Brownian. Let stationary moments A_q=E q², B_q=E q v1=E q v2 (equality from q² stationarity), S1=E v1²,S2=E v2²,C_v=E v1v2. Exact Itô stationarity identities give

 S1=1/(2m1)−bB_q,        S2=bB_q,
 C_v=bB_q (m1−m2)/(m1+m2),
 m1(S1−C_v)=B_q+b A_q,
 m2(C_v−S2)=B_q−b A_q.

Adding last two and substituting yields

 B_q= [1/2]/[2+b(m1+m2)+b(m1−m2)²/(m1+m2)],
 A_q=1/(4b)−(m1−m2)B_q.

As ||P x||²=q²/2, leading τΜ(τ)=2 E||P x||²=A_q. In particular b=1,m1=2,m2=1 gives

 B_q=3/32, A_q=5/32.

Check other moments S1=5/32,S2=3/32,C_v=1/32; each stationarity equation directly satisfied. Stability of quotient guarantees unique covariance. Source proportional-ratio formula Eq11 for this same stiffness, damping and independent forcing predicts τΜ→1/(4b)=1/4=8/32, because nonzero normalized stiffness eigenvalue2b and first-coordinate squared projection1/2. Actual is5/32, strictly different, even in strict τ→∞ limit with all intrinsic oscillator parameters fixed. Equal masses recover 1/4. Thus exact conjecture as explicitly stated in published p932 is false in its general heterogeneous-mass form. This does NOT challenge the valid proportional-ratio formula or address the authors' particular numerical grid observations. No actual grid, design action or operating implication asserted.

## 5. Universal equilibrium covariance sum rule

Although general independence false, there is an exact structural subclass broader than proportional masses. For real ω≠0, since K,A symmetric real,

 R−R^* = R[(R^*)^−1−R^−1]R^* = −2iω R R^*.

Multiplying P left and right gives B B^*=− Im[P R P]/ω, where imaginary part equals entrywise imaginary part because R is complex symmetric and P real symmetric. Let k(t) be the real causal impulse kernel of the stable strictly proper symmetric transfer P R(s) P; by §3 it is exponentially decaying (polynomial factors allowed), L¹. For finite frequency symmetric interval [-W,W],

 ∫ [−Im(P R(iω)P)/ω] dω =
     ∫_0∞ k(t) [∫_{−W}^W sin(ωt)/ω dω] dt.

Fubini valid for finite W by exponential integrability and sin/ω bounded locally. Inner integral uniformly bounded in W,t by the bounded sine integral and tends π for each t>0. By DCT over t, and L² B guaranteeing integrability of the left as W→∞, obtain

 (1/π)∫_R B(iω) B(iω)^* dω = ∫_0∞ k(t)dt = P R(0) P = K^+,

where last value is projected removable limit. Thus for Σ=cI,

 tr(G_AΣ)=(c/π)∫ tr(B^* B)=c tr K^+,

inertia-independent for every diagonal nonnegative A (indeed any real PSD A). This is standard fluctuation-dissipation type sum rule proved directly, not a novel equilibrium theorem. It identifies the exact noise covariance class that enjoys unconditional independence in this sense, as sufficient not necessarily all such covariance choices individually. Source considers arbitrary individual variances, not just this equilibrium-proportional case.

## 6. Exact universal-covariance classification for diagonal masses

If A commutes K, simultaneous diagonalization with u eigenmode (kernel simple) gives modal scalar resolvents. Then B=P R symmetric and B^*B=B B^*, so sum rule yields G_A=K^+. In particular A=a I (proportional M,D) recovers Eq11 for any covariance. Conversely suppose G_A=K^+. Then for force covariance Σ=uu^T (allowed for all-covariance classification), u^T G_A u=u^T K^+u=0. As G_A integral of nonnegative norm, implies B(iω)u=0 for all ω≠0 by continuity. Thus for any nonzero ω, R(iω)u is a scalar multiple c u, c≠0 by invertibility and nonzero u. Apply inverse polynomial to this identity: c[(iω)u−ω² A u]=u, since K u=0. Project P gives P A u=0. Thus A u parallel u. In original diagonal mass normalization u_i>0 for every i (D positive), A diagonal, so every A_ii same, i.e. M=aD. This proves exact necessity in the universal all-covariances sense. It uses a correlated test covariance only to classify universal robustness of the identity; independent-noise failure already proved separately with exact toy in §4. We make no classification of accidental equalities for particular independent diagonal covariance or particular topology. For arbitrary nondiagonal A PSD, condition A u parallel u alone not asserted sufficient; only commuting condition as above and diagonal equivalence.

## 7. Scope

Exact slow-noise leading and next coefficient for abstract linear oscillators, explicit independent-noise counterexample, background equilibrium forcing sum rule, and universal-covariance diagonal-mass classification. Classical transfer and Lyapunov formulas not priority claims. Source published conjecture corrected mathematically; its numerical and engineering claims not assessed. No operational infrastructure advice, nonlinear failure prediction, or real-world model data used. Independent audits required; no public edits.