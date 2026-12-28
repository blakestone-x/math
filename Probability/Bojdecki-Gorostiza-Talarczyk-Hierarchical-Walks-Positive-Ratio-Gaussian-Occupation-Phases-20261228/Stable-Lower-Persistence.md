# Hierarchical infinite-variance branching at the lower summable persistence boundary: fresh H=1 oscillatory stable process and equilibrium stable random slope

28 December 2026. Two independent cold mathematical/source audits passed. Lower-boundary companion to the strict intermediate and upper/large stable packets. No new named source count.

## 1. Setting, source and precise scope

Source Bojdecki–Gorostiza–Talarczyk arXiv:1201.5084 §4.5 lines943–953 prescribes offspring z+(1−z)^(1+β)/(1+β), strict intermediate condition γ>1/β−1 and notes persistence sufficient if ∫_0∞Σ(P_tφ)^(1+β)dt<∞ (DGW Appendix). Here study lower equality γ=1/β−1 only when that persistence integrability remains true because of slowly varying ratio correction. It never occurs in pure geometric model at this boundary, which is why this is new general-ratio scope. Prior DGW math/0005231 gives canonical persistence and high-dimensional one-time law; Miłoś 0802.0187 equilibrium stable Euclidean strict intermediate/upper regimes and BGT math/0511739 fresh Euclidean strict intermediate credited in previous companions. No new priority claim on these priors. Direct WRS stable gate: 13,837 versions/100,595 pages, hierarchical branching occupation zero, infinite variance branching 24 pages/21 versions all titles unrelated. Direct Luminary all fields hierarchical branching zero entries (807 paper catalogue). Indexed exact source/title, Diderot etc in strict prior; two internal cold audits passed; historical priority provisional.

As before p=1+β∈(1,2), continuous-time hierarchical motion radius law r_j with r_(j+1)/r_j→a∈(0,1), λ_j=M/(M−1)r_(j+1)+Σ_(k≥j+2)r_k, w0=1−1/M, ν=log M/log(1/a). Branching rate B>0, fixed initial intensity m>0. Assume
          βν=1,    Σ_(j≥1) b_j<∞,    b_j=M^(−βj)/λ_j.         (1)
Here b_(j+1)/b_j→1 and b_j→0. We prove sum criterion is equivalent to the sufficient persistence integral ∫_0∞Σ_x p_s(x)^p ds<∞, and directly establish the canonical equilibrium at full intensity. No assertion that other potential persistence criteria are necessary, and no nonpersistent equilibrium claim.

For n=n(T) via Tλ_n≥1>Tλ_(n+1), θ_T=Tλ_n, define H_l(z) as in strict companion:
 H_l(z)=w0 Σ_(j≥l)M^−j exp(−θ a^j z)−M^−l exp(−θ a^(l−1)z).
For any phase subsequence θ_T→θ∈[1,1/a], fresh Poisson with F_f^p=T^(p+1) M^−βn has the same stable time×shell process as strict companion restricted u≥0:
 X_T(t,φ) ⇒ (Σφ) ξ_θ(t),  ξ_θ(t)=∫_(u≥0,l∈Z) 1_(u≤t)∫_u^t H_l(v−u)dv Z(du,dl).
Control of spectrally positive p-stable measure Z is (mB/p)w0 M^l du, and convention E exp(−∫f dZ)=exp(∫f^p dκ). Joint continuous-path convergence for every finite list of signed finitely supported spatial tests on bounded time intervals. Exact discrete self-similarity ξ(t/a)=_d a^-1 ξ(t) (H=1), no stationary-increment claim for fresh.

For canonical equilibrium define
 J_p(T)=∫_T∞ Σ_x p_s(x)^p ds,
 F_e^p=T^p J_p(T).
Then J_p positive slowly varying→0, and full T→∞ (not only phases)
 X_T(t,φ) ⇒ t(Σφ) S_p,
jointly in C for finite test lists, where S_p single spectrally positive p-stable variable with E exp(-λ S_p)=exp[(mB/p)λ^p], λ≥0. Both normalization and process differ from fresh: F_e^p/F_f^p=J_p(T)/(T M^-βn)→∞. This is an ancient-past equilibrium random stable slope, not a Lévy process or Gaussian law.

## 2. Exact persistence tail and shell heat

Reuse the strict companion spectral identity (proved from hierarchical ball projections):
 p_t(x)=Σ_(j≥k)w0 M^-j e^(−λ_jt)−M^-k e^(−λ_(k−1)t), k=|x|≥1;
 p_t(0)=Σ_(j≥0)w0 M^-j e^(−λ_jt).
Then p_t(x)≤p_t(0)≤C M^-n(t) for t large, and ≤C M^-k for every k≥1. Choose a_-<a<a_+ close with ν_+=log M/log(1/a_+)<p/β and Ma_->1. Relative heat scales for t≤T, both large, M^-n(t)/M^-n(T)≤C(t/T)^-ν_+; for t≥T use ν_->0 analog. The lower persistence proof does not assert βν_->1, which would be false at equality.

For large s, at shell k=n(s), M^n p_s(x) has uniformly positive lower bound: the phase θ_s lies in compact [1,1/a+o(1)], and normalized expression converges uniformly to H_0(1) along any convergent phase subsequence by geometric domination. H_0(1)>0 since all rates in weighted positive sum are strictly below θ a^(-1) and weights sum to 1. Hence for S_p(s)=Σ_x p_s(x)^p,
        c M^-βn(s)≤ S_p(s)≤C M^-βn(s).                     (2)
Upper by sup p_s^β times mass1, lower by shell n(s) cardinality w0 M^n. Also p(s)^β≈M^-βn(s) from same spectrum. The time slice n(s)=j is [λ_j^-1,λ_(j+1)^-1) up to endpoints, length ≍λ_j^-1. Thus the integral of S_p (and of p(s)^β) over this slice is comparable to b_j. This proves equivalence (1) to persistence integrability, and for compact test φ also ∫Σ(P_sφ)^p finite by ℓ¹×L∞ bound. Conversely point test yields necessity for this particular integrability condition, not claimed necessity for arbitrary equilibrium.

For T with index n, 
 J_p(T)≈Σ_(j>n)b_j + O(b_n) in the precise two-sided sense: lower c Σ_(j>n)b_j; upper C Σ_(j≥n)b_j. Since b_(j+1)/b_j→1, every fixed number of subsequent terms is asymptotic to b_n each; therefore b_n=o(Σ_(j>n)b_j). Consequently
      T M^-βn≈b_n=o(J_p(T)), J_p(T)≈Σ_(j≥n)b_j.             (3)
A fixed multiplicative shift T→zT changes n by only O_z(1), so the difference J_p(zT)−J_p(T) bounded in absolute value by O_z(b_n)=o(J_p(T)); hence slow variation and J_p(T)→0. In fact
        sup_(j≥n(T)) b_j / J_p(T)→0.                        (4)
To prove, fix integer L and then T large so the next L terms after every j≥n are ≥b_j/2 (uniform by ratio→1). Then b_j≤2Σ_(i≥n)b_i/L, use (3) and send L→∞. This uniform ancient-past smallness is needed below.

Full-mean canonical μ_m existence follows verbatim strict companion §3 using ∫p(s)^β finite: one-time Poisson Laplace v with initial f=ε indicator x0 yields q=1−e^-ε ≥Σv_R≥q−C q^p for all R; limit derivative shows intensity m, while finite-site tightness follows critical mean bound. Conditional future occupations and final counts from finite initial site restrictions converge by expected omitted mass, so equilibrium stationary. No finite second moment used. See strict companion for exact proof.

## 3. Fresh stable source proof at equality and functional tightness

The strict companion shell estimates (A), linear phase response (6)–(7) on r∈[0,ST], and nonlinear equation (3)–(4) hold without change here because the only requirements for fresh finite horizon are Ma_->1 and M^β a_+^p<1 (βν_+<p), both true. In particular ∑(G_dφ)^p≤C d^p M^-βn(d) for d≥1, and scaled shell tails l→±∞ summable; phase limit stable integral on u≥0. With A=T M^-n/F_f, integrated nonlinear forcing O(1), the error per fixed shell k=n+l divided by A bounded by C[T A^β+M^-k/A]≤C_l(T M^-βn)^(1/p)→0 by (1) and (3). This replaces strict βν>1 with its exact marginal smallness. Product term CT/F_f²→0 since F_f≥ c T^H_- with H_-=(p+1−βν_+)/p>1/p. Thus exact f.d.d. Laplace exponent as claimed.

For tightness redo rather than import the strict infinite-remote-past estimate, which at equality would involve J_p too large. For interval of duration d=δT≥1, fresh ancestors inside and up to d before interval give integrated linear p-power ≤C F_f^-p d^(p+1) M^-βn(d), ≤C δ^(p+1−βν_+). For earlier ancestors only v≤ST matters, since start at0 (S fixed). Bound ≤C F_f^-p d^p∫_d^(ST) p(v)^βdv. For δ≤1 use relative scaling for v≤T and fixed S for v≥T:
 ∫_d^(ST) p(v)^βdv ≤C T M^-βn(T) δ^(1−βν_+),
since βν_+>1, and integrating u^-βν_+ on [δ,1] gives upper bound with stated power. Thus earlier term ≤C δ^(p+1−βν_+). If d<1, bound all earlier terms using finite ∫_0∞p(v)^βdv and ≤C d^p/F_f^p≤C δ^(pH_-); inside term smaller. Product term ≤CF_f^-2 d min(d,1)≤Cδ^(2H_-) as strict companion. For multiplier λ>0 the centered exact negative Laplace log ≤C[λ^p δ^(pH_-)+λ²δ^(2H_-)]. If Y normalized increment has mean0, E(e^-λY−1+λY)=E e^-λY−1. Nonnegative function e^-z−1+z bounded below on |z|≥1. Set λ=1/b for b≥δ^H_-, get P(|Y|≥b)≤C(δ^H_-/b)^p and hence E|Y|^q≤C_q δ^(qH_-) for q<p. Pick qH_->1, get C-tightness. Multi-time positive-cone Laplace uniqueness by tilt and signed decomposition as strict companion. Thus full functional assertion holds; discrete scaling exponent H=(p+1−βν)/p=1 via same shell shift. No use of equilibrium tail in fresh normalization.

## 4. Ancient past equilibrium: exact linear stable slope

Let F=F_e=T J_p(T)^(1/p), q_T(s,x)=F^-1 ψ(s/T,x), ψ≥0 bounded step function with finite spatial support in fixed ball and time support [0,S]. Let ℓ=∫_0^S Σψ(u)du, a_T(r,x)=∫_r^(TS) P_(s-r)q_T(s)ds as before. We show
          ∫_(-∞)^(TS) Σ a_T(r,x)^p dr → ℓ^p.                (5)
For r∈[0,ST], and negative r=−v with 0≤v≤UT any fixed U≥max(S,1), use contraction and G_ST bound (strict (A)):
 ∫ Σ a_T^p ≤C_U T^(p+1) M^-βn /F^p = C_U T M^-βn/J_p(T)→0.
Thus all recent times negligible. For v≥UT, compare a_T(−v,x) with J_p(T)^(-1/p) ℓ p_v(x).

We need uniform ℓ^p difference. From spectral sum differentiating at s>0, 
 |∂_s p_s(x)| ≤(C/s) M^-max(n(s),k), k=|x|, s large.      (6)
Indeed triangle derivative ≤C M^-k/s by λe^-λs≤C/s and geometric weight sum in (2); also ≤C M^-n(s)/s from λe^-λs≤C e^-λs/2 /s and diagonal trace p(s/2)≤CM^-n(s), plus singled negative term. To bound that term for k<n(s), set d=n−k, use λ_(k−1)s≥c a_+^−d and M^-k=M^-n M^d so the double-exponential suppression offsets M^d; for k≥n direct M^-k≤M^-n. At k=0 only positive sum. Summing p-th power over shells yields ||∂_s p_s||_p≤C s^-1 M^(-βn(s)/p). For 0≤z≤ST and v≥UT, n(s) nondecreasing on [v,v+z], integration gives
 ||p_(v+z)−p_v||_p≤C(z/v) M^(-βn(v)/p).
Spatial shifts by a support vertex y affect only fixed finite ball (ultrametric |x−y|=|x| outside), so ||p_s(·−y)−p_s||_p≤C M^-n(s), using 2p(s). Consequently, by integrating test φ and triangle,
 ||a_T(−v)−J_p(T)^(-1/p) ℓ p_v||_p
 ≤ C J_p(T)^(-1/p)(T/v+M^(-n(v)/p)) M^(-βn(v)/p).
Its L^p in space and v≥UT has norm ≤C(1/U+o_T(1)) by (2) and J_p(T). Meanwhile the compared main response has p-th integral ℓ^p J_p(UT)/J_p(T)→ℓ^p for fixed U by slow variation. Minkowski in combined space-time and then U→∞ proves (5); if ℓ=0 test trivial. This also gives O(1) integrated forcing bound. The motion term ∫Σ q_T a_T≤CT/F²=C/[T J_p(T)^(2/p)]→0, since J_p slowly varying.

## 5. Uniform nonlinear ancient-past error

For equilibrium use exact mild (3) of strict companion:
 a−v=∫_r^(TS) P_(s-r)[q_T(s)v_T(s)+(B/p)v_T(s)^p]ds,
0≤v≤a. Recent contribution to ∫v^p negligible as above. For r=−v with v≥UT, fixed U≥max(1,S), write j=n(v), x at k=|x|=j+l for fixed l, and A_v=J_p(T)^(-1/p) M^-j. For first region |x−y|<k, y is same shell k; test support fixed so q_T(s,y)=0. At all s≤TS,
 a_T(s,y)≤C(T/F) M^-k=C J_p(T)^(-1/p) M^-k,
from (2) and total time ≤ST. Integrate first region over duration v+TS≤Cv, yielding C_l v J_p(T)^(-1) M^-pj. Second region |x−y|≥k has kernel ≤C M^-k and integrated total forcing O(1) by (5) and negligible product, so contribution ≤C M^-k. Divide by A_v:
 (a−v_T)(−v,x)/A_v ≤ C_l[v M^-βj / J_p(T)^(β/p) + J_p(T)^(1/p)].
This bound goes to zero uniformly v≥UT for fixed l because v M^-βj≈b_j and sup_(j≥n(T))b_j=o(J_p(T)) by (4). No uniform-in-v phase selection needed.

To dominate all l, for v≥UT, shell k outside support gives a_T≤C J_p(T)^(-1/p)min(M^-j,M^-k), because p_(v+s)(x−y)≤p(v)≤C M^-j and ≤CM^-k. Inside support finite ball same M^-j bound applies and n(v)→∞. Thus after taking p-power and summing shells, relative tail |l|>K at most 
 C J_p(T)^(-1) M^-βj [M^-K+M^-βK]
including singleton k=0. Integrated in v≥UT bounded by C[M^-K+M^-βK] via (2). On fixed |l|≤K, uniform small error/A_v and integrated ∑ A_v^p M^j ≤C give vanishing difference between ∫ a^p and ∫v_T^p, using p-th power Lipschitz on bounded relative values. Send K→∞. Recent part negligible. Thus exact Laplace exponent from (5) is (mB/p)ℓ^p, as asserted. Note that we control nonlinear effects all the way to arbitrarily ancient ancestors, not just time windows of fixed scaled length.

## 6. Equilibrium tightness, signed multitime law

For increment target interval duration d=δT, δ∈(0,1], arbitrary finite φ≥0. As in strict companion, inside and up to d earlier contributions bounded by C F^-p d ||G_dφ||_p^p, further earlier ancestors by C F^-p d^p∫_d∞p(v)^βdv. If d≥1, combine (2)–(3), the shell bound for G_d, and comparability ∫_d∞p^β≈J_p(d) to give C δ^p J_p(d)/J_p(T). For bounded d≥1 before asymptotic scale adjust constants since J_p positive. Potter slow variation gives ≤C_ε δ^(p−ε). For d<1, total ≤C F^-p d^p by finite ∫p^β and small d contraction, and J_p(T)^−1≤C_ε T^ε≤C_ε δ^−ε, so same bound. Product term ≤C F^-2 d min(d,1)≤C δ^(2H_0), H_0=1−ε/p>1/p for ε small (use F≥cT^H_0). Therefore exact centered log Laplace for coefficient λ>0 ≤C[λ^p δ^(pH_0)+λ² δ^(2H_0)] as in Section3. Tail and fractional moment method gives q-th increment moment ≤C δ^(qH_0), choose q<p with qH_0>1; Kolmogorov gives C-tightness.

For any finite list of nonnegative spatial tests and times positive coefficients, limit Laplace exponent uses ℓ=Σ_i λ_i t_i Σφ_i, so equals joint exponent of (t_iΣφ_i S_p)_i. Tightness, UI at doubled Laplace argument, and uniqueness by exponential tilt (mgfs agree on open neighborhood) justify weak convergence of real centered vectors from positive-cone Laplace limits. Signed φ by positive/negative parts. Joint process tightness and f.d.d. uniqueness prove all claimed continuous-path convergence. No subsequence needed in equilibrium because J_p(T) absorbs all oscillation and old-time spread.

This completes the lower marginal regime under (1), together with strict and upper/large companions giving all persistent ratio regimes covered by the standard sufficient integral. Does not claim extinction or equilibrium classification when the integral diverges, or fresh laws when b_n fails decay. No arbitrary offspring law, varying density or historical first claim.
