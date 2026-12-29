# Popov first logarithmic regime: exact future-minimum law for every adapted bounded-jump process in predictable second-moment time

Source: Serguei Popov, arXiv:2612.36770v1, https://arxiv.org/html/2612.36770v1 (current source checked), §6.2 condition (D), Proposition 6.4, Theorem 5.1 and Corollary 5.2. The source has the exact constant for continuous diffusion in Proposition 6.3(i), and for a specific conditioned planar random walk in Corollary 6.7. Proposition 6.4 only yields a finite upper limsup for general discrete bounded jumps. Our own Dec23 paper Probability/Popov-Skip-Free-Lamperti-Exact-Future-Minimum-Upper-Envelope-1410/paper.tex establishes an intrinsic movement-clock theorem in the skip-free integer case, and explicitly excludes arbitrary bounded jumps. This proof removes that restriction in the first-logarithmic case; no higher-logarithm claim. Priority gates pending, not externally reviewed.

## Theorem
Let X_t≥0 be an adapted discrete-time process with filtration F_t and almost surely bounded increments |D_t|=|X_{t+1}−X_t|≤B. Assume exactly Popov's condition (D) for n=1 and a>1: limsup X_t=∞ almost surely, and at all states x=X_t≥x0, with μ_t=E[D_t|F_t], v_t=E[D_t²|F_t],
  v_t≥ν>0,
  |2x μ_t−(1+a/log x)v_t|≤C0/(log x)².
Define A_t=Σ_{s<t} v_s, and M(t)=min_{k≥t}X_k. Then X_t→∞ a.s., A_t→∞ a.s. and
 limsup_{t→∞} M(t)/sqrt(A_t log_3 A_t)=sqrt(2) a.s.
In particular, if A_t/t→σ² a.s. (even random, necessarily ν≤σ²≤B²), then the physical-time limsup is sqrt(2σ²) a.s.
More explicitly, if at sufficiently large states v_-≤v_t≤v_+ with deterministic 0<v_-≤v_+<∞, then physical-time limsup lies almost surely between sqrt(2v_-) and sqrt(2v_+). This intermediate assertion is what we prove first, with no convergence required.

All iterated logarithms are evaluated at sufficiently large arguments. Transience is source Proposition 6.4. We may condition on the initial state bounded by a deterministic constant and exhaust such events as in source lines 703–704; conditional laws preserve all local assumptions. Constants below may depend on such bound. From (D), μ_t=O(1/x) uniformly, and μ_t≥0 for sufficiently large x. The second moment increment E[X_{t+1}²−x² | F_t]≥ν for large x. Consequently source Lemma 2.2 with f=x² gives almost surely T_y=O(y² log log y) as y→∞, T_y=inf{t≥0:X_t≥y}.

## 1. Sharp upper sandwich
Fix V>v_+. Choose a cutoff K large enough that x≥K−B implies v_t≤v_+ and (D) applies; also K≥bound X_0. Set f(x)=((x−K)_+)², z=(x−K)_+. For |D_t|≤B, the derivative of f is 2z, Lipschitz constant 2, so
  f(x+D_t)−f(x)=2zD_t+R_t, |R_t|≤B².
For x<K−B this difference vanishes; elsewhere E[f(x+D_t)−f(x)|F_t]≤C uniformly because μ_t=O(1/x). The conditional centered difference Y_t is bounded by C(z+1). Its conditional variance is at most 4v_+z²+C(z+1), by expanding E[(2zD_t+R_t)²]; hence for every V1 strictly between v_+ and V, E[Y_t²|F_t]≤4V1 f(x)+C1. For |αY_t|≤b with b sufficiently small, Taylor's theorem for e^u and log(1+s)≤s yield E exp(αY_t)≤exp[(1+O(b))α² E Y_t²/2]. Choose b such that (1+O(b))V1≤V. For α≤1, this yields
 log E exp{α(f(X_{t+1})−f(X_t))}|F_t ≤ C2 α+2V α² f(X_t)
 whenever α C(z+1)≤b.

Fix ε>0, integer T large, and α_s=[2V(εT+s)]^-1, 0≤s≤T. Then α_s−α_{s+1}=2Vα_sα_{s+1}≥2Vα_{s+1}². For a target y∈[K,δT] with δ>0 sufficiently small (depending on V,ε,b), at times before τ_y=T_y the condition α_{s+1} C(z+1)≤b holds. Therefore the process
 exp{ α_{s∧τ_y} f(X_{s∧τ_y})−C2 Σ_{j=0}^{(s∧τ_y)−1} α_{j+1} }
 is a nonnegative supermartingale for 0≤s≤T, with initial value 1. At τ_y≤T its exponent is at least (y−K)²/[2V(1+ε)T]−C2∑α_{j+1}, and the latter sum is bounded independently of T. Hence
 P(max_{s≤T}X_s≥y) ≤ C_ε exp(−(y−K)²/[2V(1+ε)T]), K≤y≤δT.
Using (y−K)²≥(1−ε')y²−C(K,ε') gives, for every c<1/(2v_+), a δ>0 and C such that
 P(X_T≥y)≤C exp(−cy²/T) whenever 0≤y≤δT and T large.
The range y<K is handled by enlarging C; the range X_T≥δT has probability at most Cexp(−cδ²T).

We apply precisely the source Theorem 1.5 band argument, except that the very large X_T event is discarded by the last summable estimate. For completeness: source Proposition 6.4 proof provides condition (E) for L(x)=(a)log_2 x at large x (θ=a−1 and θ+1=a), with overshoot B; explicitly
 P(M(T)>v | F_T) ≤ min(1,L(X_T)−L(v−B)) on X_T>v.
Choose any H>2v_+, then c<1/(2v_+) with Hc>1. Pick q>1,p>1 with p<cH/q². Put t_k=ceil(q^k), x_k=sqrt(t_k), u_k=L(x_k), y_k=sqrt(H t_k log u_k). For large k, T=t_{k+1}≤q² t_k, y_k−B≥x_k, and y_k≤δT. Decompose {M(T)>y_k, X_T<δT} into bands X_T∈[x_{k+h},x_{k+h+1})∩(y_k,δT), h≥0. Nonempty bands have max(x_{k+h},y_k)≤δT. By (E) the conditional escape bound is min(1,u_{k+h+1}−u_k). The just-proved tail gives probability of each band ≤C exp[−c q^-2 max(H log u_k,q^h/2)]≤C u_k^-p exp(−c' q^h), c'>0. Thus after adding Cexp(−cδ²T), the probability of M(t_{k+1})>y_k is bounded by
 C Σ_{h≥0} exp(−c'q^h) u_k^-p min(1,u_{k+h+1}−u_k).
For each h, summing in k and splitting residue classes modulo h+1 bounds the inner sum by (h+1)2^p ∫_1^∞ r^-p dr, because u_k^-p min(1,u_{k+h+1}−u_k) ≤2^p ∫_{u_k}^{u_{k+h+1}} r^-p dr. Hence all probabilities are summable. Borel–Cantelli and monotonicity of M interpolate, giving
 limsup M(t)/sqrt(t log L(sqrt t))≤sqrt(H).
Since log L(sqrt t)=log_3 t+o(log_3 t), H↓2v_+ proves upper sandwich.

## 2. A bounded-adaptive-difference moderate lower tail
This argument is stated separately to avoid incorrectly relying on independence or a fixed exponential tilt when v_− and v_+ differ.

Let Y_1,...,Y_m be martingale differences, with respect to a possibly larger filtration G_j, conditioned on G_0, |Y_j|≤C and w_j=E[Y_j²|G_{j−1}]≥b>0 almost surely. Allow triangular m, target R with R/sqrt(m)→∞ and R/m→0. Uniformly in G_0 and the array, for each κ>0 and all sufficiently large m,R,
 P(Σ Y_j≥R | G_0) ≥ (1/2)exp[−(1+κ)R²/(2bm)].
Proof: choose η>0 small; set λ_j=(1+η)R/(mw_j), predictable, uniformly O(R/m). Let ψ_j(u)=log E[e^{uY_j}|G_{j−1}]. Uniform boundedness gives ψ_j(u)=u²w_j/2+O(|u|³), ψ'_j(u)=u w_j+O(u²) and ψ''_j(u)≤C² uniformly for sufficiently small u. Define Q on the finite horizon by the positive martingale density
 Z=∏ exp(λ_jY_j−ψ_j(λ_j)).
It has conditional mean 1 given G_0; under Q the conditional mean of Y_j is ψ'_j(λ_j)=(1+η)R/m+O((R/m)²). Its conditional variance is bounded by C². Thus ΣY_j=(1+η)R+o(R)+a Q-martingale with conditional variance O(m), so exceeds R with Q-probability tending to 1 uniformly conditional on G_0. Moreover
 log Z = Σ[λ_jψ'_j(λ_j)−ψ_j(λ_j)] + Σλ_j[Y_j−ψ'_j(λ_j)].
The first sum is at most (1+η)² R²/(2bm)+O(R³/m²); the second sum is a Q-martingale of conditional variance O(R²/m). Since R²/m→∞ its fluctuation is o_P(R²/m), uniformly conditional on G_0. Choose (1+η)²<1+κ, then the event ΣY_j≥R and log Z≤(1+κ)R²/(2bm) has Q-conditional probability ≥1/2 for all sufficiently large arrays. Multiplying by Z^-1 gives the claim. This is a finite-horizon conditional change of measure, so no regular conditional distribution assumption beyond conditional expectations is needed.

## 3. Lower sandwich: verify source level-survival/fast-arrival assumptions
Fix δ∈(0,1], levels r_i=exp(δ i), T_i=T_{r_i}, H_i=F_{T_i}. Bounded jumps imply X_{T_i}∈[r_i,r_i+B] for large i, starting below r_i. Let τ_i be first t≥T_i with X_t≤r_{i−1}. Source proof Proposition 6.4 shows that, for θ=a−1 and sufficiently large γ,K, the bounded decreasing functions ψ_+(x)=(log x)^−θ−γ(log x)^−θ−1 and ψ_−(x)=(log x)^−θ+γ(log x)^−θ−1, extended constant below K, are respectively super/submartingale Lyapunov functions while x sufficiently large. Their derivatives have magnitude comparable to x^-1(log x)^−θ−1, and they are positive for large x. Stop at T_j∧τ_i; it is finite since T_j finite. Write p=P(T_j<τ_i|H_i). Overshoots and monotonicity give for ψ_+:
  (1−p)ψ_+(r_{i−1})+pψ_+(r_j+B) ≤ Eψ_+(X_{T_j∧τ_i})|H_i ≤ ψ_+(r_i).
Thus p is at least [ψ_+(r_{i−1})−ψ_+(r_i)]/[ψ_+(r_{i−1})−ψ_+(r_j+B)].
For ψ_− similarly
  ψ_−(r_i+B) ≤ Eψ_−(X_{T_j∧τ_i})|H_i ≤ (1−p)ψ_−(r_{i−1}−B)+pψ_−(r_j).
Hence p is at most [ψ_−(r_{i−1}−B)−ψ_−(r_i+B)]/[ψ_−(r_{i−1}−B)−ψ_−(r_j)].
For i<j≤4i the numerator of either ratio is Θ(i^-θ−1), denominator Θ((1+j−i)i^-θ−1), uniformly since integrate derivative in variable log x. This proves source Eq(10) with positive constants c_*, C_*.
By optional stopping ψ_+ at the first return to ≤r_{2i}, starting at T_{4i}, the conditional probability of ever returning is ≤ψ_+(r_{4i})/ψ_+(r_{2i})→2^-θ<1; this proves source Eq(11). The same inequality starting at any stopping time T with X_T>h gives probability ≤ψ_+(X_T)/ψ_+(h) of ever hitting ≤h. The proof uses bounded stopped supermartingale, finite-time stopping and monotone convergence of the hitting event.
Source Lemma 2.2 already gave T_i=O(r_i² log i) a.s. Put N=8^ell, d_N=ceil(2log N); then
 log log N max_{N≤i≤2N}T_{i−d_N}/r_i² = O(log log N log N N^-4δ)→0,
source Eq(13).

For ω>1/(2v_-), choose b<v_- so close that 1/(2bω)<1; choose κ>0 small so β0=(1+κ)/(2bω)<1. For i∈[N,2N] start at T=T_{i−d_N} and set m=floor(ω r_i²/log log N), h_N=exp(sqrt N). During the next m steps, until first time X falls ≤h_N, its drift is nonnegative and centered martingale differences have conditional variance v_t−μ_t²≥b for N sufficiently large, uniformly in history. After this cutoff replace centered differences by independent symmetric ±sqrt(b) variables on a product extension. With filtration including original history and auxiliary independent variables only as revealed, all m differences are bounded and have conditional variance≥b. This follows from discrete stopped-time conditional expectation identities; T is finite. Apply §2 with R=r_i, uniformly conditional H_{i−d_N}, since R/m→0 and R²/m~(log log N)/ω. The probability of their sum exceeding r_i is at least 1/2 exp[−(1+κ)r_i²/(2bm)]=(log N)^−β0+o(1), uniformly over i. The conditional probability of the cutoff occurring at any future time is ≤ψ_+(r_{i−d_N})/ψ_+(h_N)=O(N^-θ/2), uniformly because log r_{i−d_N}≈δ N and log h_N=sqrt N. If no cutoff up to m, the differences are the actual centered jumps, and nonnegative drift ensures X_{T+m}≥X_T+ΣY_j≥r_i whenever the sum exceeds r_i. Therefore
 P(T_i−T_{i−d_N}≤ω r_i²/log log N | H_{i−d_N}) ≥ (log N)^−β
 for any fixed β∈(β0,1) and all sufficiently large N (subtract cutoff probability). This is source Eq(12) for F_i as in Corollary 5.2. The events belong to H_i, because the two hitting times are ordered and H_i stopping-time measurable. The auxiliary extension only proves a probability estimate for the original F_i; their probability is unchanged by extension.
All hypotheses of source Corollary 5.2 now hold, so limsup M(t)/sqrt(t log_3 t)≥e^-δ/sqrt(ω) a.s. Send δ↓0 and ω↓1/(2v_-) along countable sequences to obtain sqrt(2v_-). This completes the variance sandwich.

## 4. Remove the variance assumption entirely in intrinsic time
Fix an integer L>2B²+1. Define modified clock A'_t=Σ_{s<t} v'_s with v'_s=max(ν,v_s), taking ν≤B². It is predictable (A'_t F_{t−1}-measurable for t≥1), strictly increasing, ν≤v'_s≤B². Since X_t→∞ and original v_s≥ν at sufficiently large states, A'_t−A_t converges to a finite random constant.
Set τ_j=inf{t≥0:A'_t≥Lj}, j≥0. These are finite stopping times, τ_0=0, τ_{j+1}>τ_j and τ_{j+1}−τ_j≤K_L:=ceil((L+B²)/ν)+1 deterministically. Also A'_{τ_j}∈[Lj,Lj+B²]. Define Z_j=X_{τ_j}, G_j=F_{τ_j}. Then |Z_{j+1}−Z_j|≤J_L=BK_L, Z_j→∞ a.s., so (D) non-confinement holds.

We verify local drift and variance assumptions for sampled process, uniformly in histories given G_j on Z_j=x large. Write D*=Z_{j+1}−Z_j, μ*=E[D*|G_j], v*=E[(D*)²|G_j]. Throughout block |X_s−x|≤J_L, so for large x, v'_s=v_s, μ_s=O(1/x), and (D) holds. Because τ_j and τ_{j+1} are stopping times with bounded difference, sums over s from τ_j to τ_{j+1}−1 use the F_s measurable indicator {τ_j≤s<τ_{j+1}}. Conditional telescoping gives
 μ*=E[Σ μ_s|G_j],
 v*=E[Σ(v_s+2(X_s−x)μ_s)|G_j].
The second identity telescopes (X_{s+1}−x)²−(X_s−x)². Uniform bounded block lengths justify conditional sums by partitioning according to τ_j, or using the shifted filtration. In particular
 v*=E[Σ v_s|G_j]+O_L(1/x)= E[A'_{τ_{j+1}}−A'_{τ_j}|G_j]+O_L(1/x),
 whence L−B²−O_L(1/x)≤v*≤L+B²+O_L(1/x). Thus for sufficiently large x, the variance is within [L−B²−1,L+B²+1], a positive interval. Set f_a(u)=(1+a/log u)/(2u); for |u−x|≤J_L, f_a(u)=f_a(x)+O_L(x^-2). From (D),
 μ_s = f_a(X_s)v_s+O(1/(X_s log² X_s)).
Consequently μ* = f_a(x)E[Σ v_s|G_j]+O_L(1/(x log² x))+O_L(x^-2)
 = f_a(x)v*+O_L(1/(x log² x)).
Multiplication by 2x proves exactly (D) for Z with same a and new constants.
Apply sandwich to Z:
 sqrt(2(L−B²−1)) ≤ limsup_j M_Z(j)/sqrt(j log_3 j) ≤ sqrt(2(L+B²+1)), almost surely.
Here M_Z(j)=min_{k≥j}Z_k. For t with τ_j≤t<τ_{j+1}, every original future state lies within J_L of its next sampled state, while every sampled future state except possibly Z_j occurs at time≥t. Hence M_X(t)≥M_Z(j)−J_L and M_X(t)≤M_Z(j+1)≤M_Z(j)+J_L (the last inequality uses |Z_{j+1}−Z_j|≤J_L if minimum attained only at index j). Also A'_t=Lj+O(L+B²), so A_t/(Lj)→1 uniformly as j→∞ along corresponding t, almost surely. Every j is realized at t=τ_j. Since the denominator tends to infinity, the sampled limsup divided by sqrt L equals exactly the intrinsic limsup for X. Therefore
 sqrt(2(1−(B²+1)/L)) ≤ limsup_t M_X(t)/sqrt(A_t log_3 A_t) ≤ sqrt(2(1+(B²+1)/L)).
Take integer L→∞, using countable intersection of probability-one events, giving sqrt2. If A_t/t→σ² (even random), then log_3 A_t/log_3 t→1 and the physical constant follows. This completes theorem.

## Prior scope and caveats
Source's (D), Lyapunov functions, level-exit bounds, band method and Corollary 5.2 are credited essential inputs; new step sharp bounded-jump moderate tails plus predictable-clock block reduction. Earlier internal skip-free packet uses diffusion-skeleton monotone coupling and covers higher n there; new statement is n=1 only, arbitrary bounded real jumps, arbitrary adapted dependence. No claim that all higher-n gap tests transfer. No first-priority claim before external gate. No Lean claim; full argument prose with two fresh independent cold audits requested.
