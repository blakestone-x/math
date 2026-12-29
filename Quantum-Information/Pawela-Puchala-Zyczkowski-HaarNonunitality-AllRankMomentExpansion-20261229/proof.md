# Uniform free-binomial deterministic equivalent and all-order moment expansion for every Haar quantum-channel environment and rank

Private candidate frozen 29 December 2026, before independent audits and final priority gate. Source Łukasz Pawela, Zbigniew Puchała, Karol Życzkowski, *Non-unitality of random quantum channels: semicircle law and finite-size corrections*, arXiv:2612.38953v1 (23 Dec 2026), https://arxiv.org/html/2612.38953v1. Their Eq(8) identifies output with normalized partial trace of Haar rank-d1 projection; Thm1 gives spectral law only when q=d1/(Md2)→0 and θ=d2/(Md1)→finite; Thms3–5 edge fluctuations and Appendix B finite-size moment corrections focus the uniform ensemble M=d1d2. Final §VI explicitly asks finite-size corrections and edge fluctuations for other measures. Here we give all-order **fixed trace-moment corrections** for arbitrary M and rank, and all-rank complete empirical phase diagram. No new edge fluctuations are claimed. Classical unitary Weingarten integration, geodesic/moment-cumulant calculus and fixed-size free block modification are prior, not novel. Direct own exact source ID query in both math+science repos returned zero (29 Dec). Direct external status with prior lane pending.

## 1. Exact theorem

Let d=d2≥2, M≥1, N=Md, and 1≤r=d1<N. Let P=U diag(I_r,0)U* for Haar U∈U(N), with tensor coordinates C^d⊗C^M. Set q=r/N∈(0,1), a=min(q,1−q), θ_eff=1/(M²a)=d/(M min(r,N−r)). Let A=Tr_M(P)/r be the output state at maximally mixed input. The source's X=√(r d M)(A−I_d/d). Define

Y=X/√(1−q)=Tr_M(U D U*),   D=(diag(I_r,0)−qI_N)/√(q(1−q)).

Thus normalized trace tr_d Y=0 identically. For all admissible d,M,r,

E tr_d(Y²)=M²(d²−1)/(M²d²−1),   Y(q) =_law −Y(1−q).

Define β_q as the real law of (B−q)/√(q(1−q)) for Bernoulli(q) B, and let ν_{M,q} be the distribution of M^-1 times the sum of M² freely independent variables with law β_q. Equivalently, its free cumulants are κ_b(ν)=M^{2−b}κ_b(β_q). This is a compactly supported variance-one centered free-binomial law. Write m_j(ν)=∫x^j dν.

For any fixed t≥1, positive integers k_1,…,k_t, total k=Σ k_i≥2, and any fixed L≥0, for d→∞ uniformly in all M,r,

E ∏_{i=1}^t tr_d(Y^{k_i})
 = Σ_{j=0}^L d^{-2j} C_j(M,q;k_1,…,k_t)
   + O_{k,L}( d^{-2(L+1)} max(1,θ_eff)^{k/2−1} ),

where explicit C_j in §4 are finite permutation sums (independent of d except through M,q). In particular
C_0=∏ m_{k_i}(ν_{M,q}),
and every C_j bounded in absolute value by C_{k,j} max(1,θ_eff)^{k/2−1}.
For k=1 or any k_i=1 identity tr Y=0 can be used instead.

Thus for bounded θ_eff every fixed empirical moment differs from m_k(ν_{M,q}) in L² by O_k,Θ(d^-1) (root mean square), and mean discrepancy O(d^-2). No assumptions about relative growth of d,M,r. Variances O(d^-2) imply convergence of all fixed moments in probability and almost surely along Σ d^-2<∞ whenever the deterministic moments have limits.

The full weak spectral phase classification as d→∞ is in §6. This explicitly includes rank fractions bounded away from zero and one and arbitrary M growth. For q→0 and θ_eff bounded reproduces source Thm1, no priority claim on that regime. For fixed M, the free-binomial limit is the classical free block-modification law, subject to exact literature comparison; the new claim is the quantitative uniform all-order expansion including M and q varying simultaneously.

## 2. Weingarten formula including several traces

Let γ∈S_k have t disjoint cycles of lengths k_i, with the cycles consecutive in [k]. For a permutation π write c(π)=number of cycles and |π|=k−c(π), its transposition length. For permutation τ put
m_τ(q)=∏_{C∈cycles(τ)} m_|C|(β_q).
As tr_N D=0, terms where τ has a fixed point vanish. Write d-index i positions and environment-index a positions. Expanding each trace of partial trace gives product (UDU*)_{(i_j,a_j),(i_{γ(j)},a_j)} and sums over all d and M indices, normalized by d^t. The standard complex unitary Weingarten identity for k products gives

E ∏ tr_d(Y^{k_i}) =
Σ_{σ,τ∈S_k} d^{c(γσ)−t} M^{c(σ)} N^{c(τ)} m_τ(q) Wg_N(σ^-1τ).     (1)

To see the loops explicitly, pair each U row j with conjugated row σ(j), enforcing i_j=i_{γσ(j)}, a_j=a_{σ(j)}; column pairing τ creates independent trace cycles of D, each giving N times its scalar moment. Wg inverse Gram kernel is central, inversion-invariant; alternate conventions relabel consistently. Formula valid for N≥k, automatic uniformly as d→∞. All finite dimensions may use exact Haar moment formula with pseudoinverse, but this is not needed for expansion.

For each b≥2,
|m_b(β_q)|≤2^{b/2+1} a^{1−b/2}.
Indeed by complement reduce q=a≤1/2. The two masses are q at √((1−q)/q) and 1−q at −√(q/(1−q)); sum absolute moments ≤q^{1−b/2}+2^{b/2}q^{b/2}≤(1+2^{b/2})q^{1−b/2}. Thus for a derangement τ, with e=k/2−c(τ)=|τ|−k/2≥0,
|m_τ(q)|≤C_k a^{-e}.                                        (2)
Since cτ≥1, e≤k/2−1. This control handles arbitrarily small rank, including r or N−r fixed.

## 3. Elementary uniform Weingarten expansion

For N≥k, Gram matrix on S_k has G_N(σ,τ)=N^{c(σ^-1τ)}=N^k(I+Q_N), where off-diagonal Q_N(σ,τ)=N^{-|σ^-1τ|}, diagonal zero. For N large depending only on k, |Q_N|_∞≤(k!−1)/N<1/2. The inverse is N^-k Σ_{ell≥0}(−Q_N)^ℓ. Consequently

Wg_N(π)=N^{-k−|π|} Σ_{g≥0} w_g(π) N^{-2g},                    (3)

with coefficient w_g(π)=sum of (−1)^ℓ over all tuples (ρ1,…,ρℓ) of nonidentity permutations whose ordered product is π and whose total lengths sum to |π|+2g; empty tuple allowed for π=id, g=0. Triangle inequality forces total length≥|π| and parity gives even excess. Each fixed length has finitely many tuples (ℓ≤total length). Number of tuples with total length s bounded by (2k!)^s times an absolute constant (choose length composition and permutations). Thus power series converges absolutely and its tail after g=G is O_{k,G}(N^{-2(G+1)}) after the prefactor, uniformly in π.

Leading w0(π) is the usual permutation Möbius coefficient. For completeness, along minimum-length tuples prefix products give strict chains from id to π in absolute order, and conversely any such chain gives the tuple of relative factors. The alternating chain sum is μ_abs(id,π). For an interval [τ,σ] with τ≤σ in absolute order, left translation by τ^-1 is a poset isomorphism to [id,τ^-1σ]: triangle equalities imply length additivity both ways. Hence w0(σ^-1τ)=μ_abs(τ,σ), since inversion of a permutation preserves w0 by reversing the tuple and inverting its factors. Within [id,γ^-1] absolute order identifies with the product over γ cycles of noncrossing partition lattices, with each block represented as a cycle in cyclic order of γ^-1. This is the standard geodesic/Nica–Speicher noncrossing correspondence (classical credit). Therefore w0 on geodesic τ≤σ≤γ^-1 is the NC interval Möbius function. This argument needs no unproved Weingarten coefficient formula.

## 4. Uniform diagram bounds and coefficients

Let L0=|σ^-1τ|+|τ| and define
A_0=c(γσ)−t−L0=k−t−|γσ|−L0,
B_0=c(σ)−L0=k−|σ|−L0.
Triangle inequalities L0≥|σ| and |γσ|+|σ|≥|γ|=k−t imply A_0≤0. Parity gives A_0 even because |γσ|+|σ^-1τ|+|τ|≡|γ| mod2. Write A_0=−2h with h≥0 integer. Further |σ|+|σ^-1τ|≥|τ|, so B_0≤k−2|τ|=−2e.

Insert (3) into (1); using N=Md, each diagram becomes
d^{-2h} M^{B_0} m_τ(q) Σ_{g≥0} w_g(σ^-1τ) d^{-2g} M^{-2g}.
Thus the exact coefficients are

C_j(M,q;k_1,…,k_t)=Σ_{σ,τ : τ derangement; h≤j}
 w_{j−h}(σ^-1τ) M^{B_0−2(j−h)} m_τ(q).                     (4)

For every diagram, by (2), M^{B_0} |m_τ|≤C_k M^{-2e}a^{-e}=C_k θ_eff^e≤C_k max(1,θ_eff)^{k/2−1}. Extra M^{-2g}≤1. Fixed j coefficient bound follows. For h≤L use (3) remainder at G=L−h, then each remainder bounded by C_{k,L} d^{-2(L+1)} times same factor because M≥1. For h>L use entire series bounded uniformly and d^-2h≤d^-2(L+1). Finite sum gives theorem remainder. This argument proves uniformity even when q degenerates with d, not merely successive limits. Coefficients are explicit finite integer-weighted sums in M and elementary Bernoulli moments. It also supplies reproducible exact calculation at any order for specified rational q (algebraic square roots if k odd).

## 5. Leading term, true variance, and concentration

A_0=0 iff two triangle inequalities in §4 both equalities, equivalently τ≤σ≤γ^-1 in absolute order. In that case L0=|σ| and B_0=k−2|σ|=2c(σ)−k. This is a product of M^{2−|C|} over cycles C of σ. For each σ geodesic, sum over τ≤σ with w0(σ^-1τ)=μ_NC(τ,σ) and product scalar moments m_τ; adding τ with singleton is harmless since m1=0. By free moment-cumulant Möbius inversion this inner sum equals product of κ_|C|(β_q) over σ blocks. Finally summing σ over geodesic to γ^-1 gives product of moments of ν across traces, exactly C0. This is true for multiple trace cycles without connected-diagram assumptions: equality forces σ and τ independently refine each γ cycle, and NC Möbius factorizes. Distribution ν exists as sum of M² bounded freely independent scalar variables (integer M²), and has variance one.

Exact second moment independently: for centered variance-one D, Haar invariance gives
E(UDU*)_{ij}(UDU*)_{kl} = (N/(N²−1))(δ_ilδ_jk−δ_ijδ_kl/N),
by invariant two-tensor form or k=2 Weingarten, matching zero trace and Tr D²=N. Sum i,j in d and environment a,b in M, normalized by d, yields N/(N²−1)(dM−M²/N)=M²(d²−1)/(M²d²−1). Complement projection maps diag ranks r→N−r, D→−D after conjugation, proving exact symmetry.

Single and double trace version of (4) with L=0, total order 2j in latter, show
E tr Y^j = m_j(ν)+O(d^-2 max(1,θ_eff)^{j/2−1}),
E (tr Y^j)^2 = m_j(ν)^2+O(d^-2 max(1,θ_eff)^{j−1}).
For bounded θ_eff, m_j bounded uniformly via C0 bound or cumulants, so E|tr Y^j−m_j(ν)|²=O(d^-2). Since tr Y^j real, Markov/Chebyshev gives in-probability convergence and Borel–Cantelli along summable sequences; simultaneous all positive integers by countability. For weak convergence if deterministic moments converge to compact law, in-probability follows from subsequence principle and moment method (take a.s. subsubsequence of all countable moments); on summable sequences use same deterministic method pathwise directly.

## 6. Complete subsequential empirical phase diagram

Given d→∞, pass to subsequences so M fixed or M→∞, q and θ_eff converge in extended ranges, plus sign of q−1/2 fixed when needed. If θ_eff bounded, all deterministic moments bounded and all limiting laws below compact:

(A) θ_eff→0. Then M→∞. For b≥2, NC inversion and (2) imply |κ_b(β_q)|≤C_b a^{1−b/2} (each product with m1=0 and c≥1). Therefore higher cumulants of ν obey |κ_b(ν)|≤C_b θ_eff^{b/2−1}→0 for every b≥3, while κ2=1, κ1=0. Hence centered variance-one semicircle. Includes q bounded away0,1 with arbitrarily slow M→∞ and no ratio restriction; original source's q→0 subcase not novel.

(B) θ_eff→θ0∈(0,∞), M→∞. Then a→0. Reduce q=a by complement (reflected law if q→1). For b≥2, as q→0, m_b(β_q)~q^{1−b/2}; for b=2 exact1. NC Möbius inversion: one-block term m_b dominates all other nonzero terms (≥2 blocks give additional factor q^{#blocks−1}); hence κ_b(β_q)~q^{1−b/2}. Thus κ_b(ν)→θ0^{(b−2)/2} for b≥2, and κ1=0. Limit is source ν_θ0, standardized MP variable (MP_θ0−1)/√θ0, atom allowed when θ0>1. For q→1 reflect this law by exact complement. Source only q→0, credited.

(C) M fixed, θ_eff finite ⇒ q→q0∈(0,1), and ν_{M,q} moments converge polynomial/rational-continuously to ν_{M,q0}, the fixed-environment free-binomial law. Classical free block-modification case acknowledged; no novelty there alone.

(D) θ_eff→∞. By complement take q=a→0 (since M≥1). Rank of partial trace of a rank-r projection is ≤Mr (write sum of r vectors, each partial trace rank≤M). Thus empirical Y has at least fraction 1−Mr/d=1−1/θ_eff eigenvalues equal to the scalar −M q/√(q(1−q))=−(θ_eff(1−q))^-1/2→0. Consequently weak empirical convergence to δ0 deterministically (and in expectation, a.s whatever joint law); reflected case identical. Exact second moment tends1 despite weak δ0, so not uniform integrability in expectation. This does not claim divergent fourth moment though it follows by Cauchy if desired; no moment convergence in this regime.

Every sequence has further subsequences satisfying one of these cases (for M finite choose constant subsequence). Thus all possible limiting phase types classified. For the original X multiply by √(1−q) with q limiting; q→1 collapses X to zero weakly even if Y reflected MP or semicircle. Full rank r=N excluded from variance standardization but X≡0 by definition; d=1 trivial output and excluded asymptotic. No edge, local universality or growing moment-order assertion.

## 7. Scope and prior gates

Source exact Thm1 (q→0, θ bounded) and Remark1 (rank-starved example, M=1) prior. Source Eq(8) Haar partial trace identification and Eq(6)-(7) finite moment representation prior; our uniform expansion uses centered projection D to avoid cancellations and controls singular rank fraction explicitly. Source Appendix B uniform-measure corrections not claimed anew. Standard unitary Weingarten, Nica–Speicher noncrossing geometry, free cumulants, and prior fixed-M block modification must be cited. This contribution is the one-shot **uniform arbitrary-rank and arbitrary-environment** all-order finite moment expansion with quantitative matching to free-binomial including changing M and q, and resulting simultaneous phase regimes not covered by their Thm1. Prior gate from direct WRS and older block modification literature still pending, do not publish until independent reviews and source priority complete.