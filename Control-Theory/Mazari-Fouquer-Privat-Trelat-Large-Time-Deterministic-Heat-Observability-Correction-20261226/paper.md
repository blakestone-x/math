# Candidate correction: large-time deterministic heat observability is a coupled infinite-horizon minimization, not a first-mode bathtub

Mathematical manuscript, 26 December 2026. Two independent internal cold mathematical audits passed; original research priority provisional. Not formally verified or externally peer reviewed. Exact frozen audit source SHA256: f7648f3f3d2c7ef5daaffa91311235726090c9a44e6939caea5baf6a2b4cc5b8.

## Primary source and exact normalization

Idriss Mazari-Fouquer, Yannick Privat, Emmanuel Trélat, *Large-time optimal observation domain for linear parabolic systems*, arXiv:2402.03980v1, https://arxiv.org/abs/2402.03980, Ann. Inst. H. Poincaré C Anal. Non Linéaire 43 (2026), 345–370, DOI 10.4171/AIHPC/152, definitive published PDF https://ems.press/content/serial-article-files/52315.

The published equations (1)–(3) use the evolution ∂_t y+Ay=0 and the deterministic observability constant
C_T(a)=inf_{u≠0} [∫_0^T ∫_Ω a(x)|e^{-tA}u(x)|² dx dt]/||e^{-TA}u||².

The source takes the infimum over D(A_0). In the self-adjoint setting of our argument this agrees with the infimum over the entire L² spectral space: finite eigenfunction truncations lie in D(A_0), and numerator and the strictly positive denominator converge for each nonzero fixed u. Our explicit counterexamples themselves have finite eigenfunction support.
In particular the denominator is the FINAL state, not the initial state. With u=Σ_j a_j φ_j and real eigenvalues λ_j, it is Σ_j exp(-2λ_jT)|a_j|². The source's equivalent Eq. (8), using final-state coefficients b_j=a_j exp(-λ_jT), has ∑|b_j|²=1 and observation e^{+λ_j t} after reversing time. The factor γ_1(T)=(exp(2λ_1T)-1)/(2λ_1). These facts are essential.

For a simple positive first eigenvalue and normalized ground state φ_1, its σ_1(a) is ∫a|φ_1|². Write admissible relaxed set U_L={0≤a≤1, ∫a=L|Ω|}, 0<L<1; optimized value δbar_T=sup_{a∈U_L} C_T(a). Theorem 1, p.350, Eq. (9) asserts lim δbar_T/γ_1(T)=max_{a=1_ω} σ_1(a); Eq. (10) asserts exponential L¹ convergence of relaxed maximizing observation weights to the unique first-mode bathtub under H_L. Both assertions fail for ordinary Dirichlet heat on (0,π), as below. This interval satisfies the source assumptions H1 (orthonormal complete eigenbasis, finite multiplicities, eigenvalues→∞), H2 (analytic eigenfunctions), H_L (ground superlevel boundary gradient nonzero, every L strictly between zero and one). The eigenvalues are j² and φ_j=√(2/π)sin(jx), j≥1; λ_1=1. Positive first-mode level(1−L) is regular because its endpoints lie strictly between 0 and π/2 and between π/2 and π.

The published proof has a directly inspectable erroneous endpoint minimization: Eq. (22), pp.362–363, gives a second branch ψ(ε)=(1−ν)(1−ε)γ_{p_0}(T) for ε∈(ε_{ν,T,L},1]; its infimum is zero, because ε=1 is allowed (even without the endpoint the limit is zero). Eq. (23), p.364, uses instead its value at the LEFT endpoint ε_{ν,T,L}, which is the supremum of that decreasing branch, not its infimum. Thus the printed comparison from Eq. (21) to (23) cannot establish a positive lower bound. This is not the foundation of our counterexample: the independent fixed-initial-state tests below are conclusive.

Prior gate: exact arXiv ID returned zero results in current blakestone-x/math connector code search. Ordinary targeted searches of the exact paper title, ID, authors with correction/counterexample/erratum, and specialty-site indexed search did not identify a matching correction. Direct definitive published version and preprint v1 agree. Direct comprehensive independent specialty catalog coverage is unavailable; prior remains provisional. Classical observability and bathtub results are not claimed new.

## 1. Fixed initial state test and general upper bound

Let A positive selfadjoint on real L²(Ω), compact resolvent, simple first eigenvalue λ_1>0<λ_2, normalized φ_1, and bounded measurable Ω. Write E_T(a,u)=∫_0^T ⟨a e^{-tA}u,e^{-tA}u⟩dt and E_∞ analogously. Define
F_T(a)=2λ_1 exp(-2λ_1T) C_T(a),
F_∞(a)=2λ_1 inf_{u∈L², ⟨u,φ_1⟩=1} E_∞(a,u).
Since C_T/γ_1(T)=F_T/(1−exp(-2λ_1T)), these are asymptotically equivalent.

If a_T→a weak* in L∞, choose ANY FIXED u with ⟨u,φ_1⟩=1. Then
exp(2λ_1T)||e^{-TA}u||²=1+Σ_{j≥2}|u_j|² exp(-2(λ_j−λ_1)T)→1.
The numerator E_T(a_T,u)→E_∞(a,u): the spatial function ∫_0^∞|e^{-tA}u|²dt belongs to L¹, norm ≤||u||²/(2λ_1), and the omitted tail is bounded by exp(-2λ_1T)||u||²/(2λ_1). Therefore limsup F_T(a_T)≤2λ_1 E_∞(a,u), whence
limsup F_T(a_T)≤F_∞(a).                                         (A)
Finite sums suffice by dense approximation and bounded quadratic form E_∞. The equivalent source Eq. (8) test is b_j(T)=exp(-λ_jT)u_j divided by ||e^{-TA}u||: high final coefficients are exponentially small, but their factors exp(+λ_j t) near reversed time t=T compensate exactly. The cross terms are not negligible after the normalization. In particular, for u=φ_1+cφ_j,
2λ_1 E_∞(a,u)=A_1+[4λ_1/(λ_1+λ_j)]c B+[λ_1/λ_j]c² C,
where A_1=∫aφ_1², B=∫aφ_1φ_j, C=∫aφ_j². This is an exact integral of the three exponentials, not a perturbative approximation. For finite T the three coefficients simply have respective extra factors (1−exp(-2λ_1T)), (1−exp(-(λ_1+λ_j)T)), (1−exp(-2λ_jT)), divided by 1+c²exp(-2(λ_j−λ_1)T).

## 2. Eq. (9) is strictly false for every L on the interval

F_∞ is concave and weak* upper semicontinuous (infimum of weak* continuous linear functionals). U_L is weak* compact, sequentially compact since L¹ separable. Hence F_∞ attains maximum. Let S=max_{a∈U_L}∫aφ_1². The bathtub is unique, a*=1_(π/2−Lπ/2, π/2+Lπ/2), since every level set has measure zero. The first-mode test gives F_∞(a)≤∫aφ_1²≤S. At a*, a*φ_1 is not proportional to φ_1 since φ_1 strictly positive a.e., both a* and its complement have positive measure. Completeness gives some j≥2 with B≠0. Choose c of opposite sign to B and sufficiently small nonzero magnitude; the linear negative term dominates quadratic nonnegative term. Thus F_∞(a*)<S. Every other a has ∫aφ_1²<S. Attainment yields max_{a∈U_L}F_∞(a)<S.

For maximizing or arbitrarily near-maximizing a_T, every time subsequence admits a weak* cluster, and (A) gives
limsup δbar_T/γ_1(T) ≤ max F_∞ < S.
This disproves Eq. (9) for all L∈(0,1) on the interval, even allowing the relaxed supremum and without needing existence of finite-T maximizers. The same argument applies to a connected domain with simple positive ground state and unique proper binary bathtub. It does not require the later lower bound.

For an explicit numerical-free instance L=1/2, use j=3, c=1, a*=1_(π/4,3π/4). Direct trigonometric integration gives
S=1/2+1/π, B=−1/π, C=1/2−1/(3π).
The two-mode limiting observation is S−[2/(5π)−C/9], strictly less than S. The bracket is greater than 1/20 using π<4. One can obtain an explicit uniform gap as follows. With f=φ_1² and threshold 1/π, |f(x)−1/π|≥4d(x)/π², where d denotes distance to nearest bathtub endpoint (use |sin(2d)|≥4d/π since 0≤d≤π/4). Let D=||a−a*||₁. The mass constraint yields S−∫af=∫|f−1/π||a−a*|. Since measure{d≤r}≤4r and |a−a*|≤1, layer-cake gives ∫d|a−a*|≥D²/8. Consequently S−∫af≥D²/(2π²). The second-mode spatial weight f_c=φ_1²+(2/5)φ_1φ_3+(1/9)φ_3² has supremum norm strictly below 2. If first-mode deficit≥10^-5, use it. Otherwise D≤π√(2×10^-5)<4√(2×10^-5), so second-mode test is less than S−1/20+8√(2×10^-5)<S−10^-5. Both test limits converge uniformly over 0≤a≤1, by their explicit finite sums. Thus limsup δbar_T/γ_1(T)≤S−10^-5, an explicit gap. (The coarse gap is solely an optional certificate, not an optimized constant.)

## 3. Eq. (10) itself fails for sufficiently small observation fractions

Repeated use of the two-mode test proves only the first claim, not necessarily optimizer variation. A separate finite-mode construction establishes that failure too.

For x_0=π/2, use odd modes K={1,3,5,7,9}. Choose real c_1=1 and c_k (k>1) to minimize
∫_0^∞ |Σ_{k∈K} c_k exp(-k²t) φ_k(x_0)|²dt.
Here φ_k(x_0)=√(2/π)(−1)^((k−1)/2). Absorb the sign into coefficients; the quadratic form is (2/π) times the Cauchy Gram G_{ij}=1/(i²+j²). G positive definite since distinct exponentials linearly independent. Minimization with first coefficient 1 equals the Schur complement, det G/det G_{K\{1}}. The Cauchy determinant identity gives
min temporal energy at x_0 = (2/π)(1/2) P,
P=∏_{k=3,5,7,9}[(k²−1)/(k²+1)]²
 =[(4/5)(12/13)(24/25)(40/41)]² <1/2.
Indeed 2(4·12·24·40)² < (5·13·25·41)² by direct integer comparison (46080 numerator and 66625 denominator; 2×46080²<66625²). Let u be this fixed minimizing finite-mode initial datum. Its time-integrated spatial energy density is continuous, by finite sum formula. For the centered bathtub a*_L,
2 E_∞(a*_L,u)/L →2π E_time(x_0)=2P<1
as L↓0 (interval length πL). Therefore choose any sufficiently small but FIXED positive L such that this test is strictly less than L. On the other hand the constant relaxed density a=L gives exactly
C_T(L)=L min_j γ_j(T)=Lγ_1(T)
by orthonormality and monotonicity of γ_j. If any sequence of relaxed maximizing observation weights converged weak* to a*_L, (A) would give limsup δbar_T/γ_1(T)<L, incompatible with constant density. Hence no such sequence, and in particular the claimed Eq. (10) exponential strong L¹ convergence is impossible. This argument does not assert the constant density is optimal, or require comparison with binary maximizers.

## 4. Correct exact large-time variational theorem for relaxed weights

The following holds in the positive selfadjoint, simple ground setting of §1, with no elliptic observability inequality assumed. Write M=max_{a∈U_L} F_∞(a). Then
lim_{T→∞} sup_{a∈U_L} C_T(a)/γ_1(T)=M,
and every weak* cluster point of any asymptotically maximizing sequence belongs to argmax_{a∈U_L} F_∞(a).
Here asymptotic maximization means normalized deficit→0. This replaces the incorrect first-mode variational limit for these systems. No binary equality, rate, uniqueness or L¹ convergence is asserted.

The upper bound and cluster upper semicontinuity follow from (A) and compactness. For lower, first show that F_T(a)→F_∞(a) for any fixed positive density a≥c>0. The upper is (A). Choose near-minimizing u_T normalized by exp(2λ_1T)||e^{-TA}u_T||²=1, with E_T bounded uniformly (first mode gives a uniform trial, and choose additive errors→0). Orthogonality and a≥c imply
E_T(a,u_T)≥c Σ |u_{T,j}|² (1−exp(-2λ_jT))/(2λ_j).
For sufficiently large T, this bounds Σ |u_{T,j}|²/λ_j by a fixed constant K. Then
Σ_{j≥2}|u_{T,j}|² exp(-2(λ_j−λ_1)T)
 ≤ K sup_{λ≥λ_2} λ exp(-2(λ−λ_1)T)→0.
Consequently |u_{T,1}|²→1. Also by a≤1,
0≤ E_∞(a,u_T)−E_T(a,u_T)
 ≤ (1/2)Σ |u_{T,j}|² exp(-2λ_jT)/λ_j
 ≤(K/2)exp(-2λ_1T).
For large T divide u_T by its first coefficient, real or complex as appropriate. This supplies an admissible F_∞ trial and proves F_∞(a)≤liminf F_T(a). No compactness of u_T is needed.

For arbitrary maximizing density a^∞, mix it with the uniform density: a_η=(1−η)a^∞+ηL, 0<η<1. Then a_η≥ηL and remains admissible. Concavity gives F_∞(a_η)≥(1−η)M+ηF_∞(L)=(1−η)M+ηL. Pointwise convergence for a_η supplies liminf of the optimized values ≥(1−η)M+ηL. Let η↓0. Combined with upper proves convergence. For approximately maximizing sequence, (A) then implies F_∞ at each cluster ≥M, hence equality. F_∞(L)=L follows from orthogonality and λ_1.

## Scope

The counterexample concerns deterministic final-state observability, not randomized or diagonal-in-mode observability. Cross cancellations are admissible even in finite-dimensional initial subspaces. It uses actual standard scalar Dirichlet heat, all source hypotheses, exact source functional/time normalization. We neither infer failure of unrelated Theorems 2–3, nor claim to have proved their statements. Abstract correction restricted to positive selfadjoint simple ground systems and relaxed densities; no general nonselfadjoint system or binary optimizer theorem is asserted. Source attribution and exact theorem numbering above should accompany any independently verified public presentation.
