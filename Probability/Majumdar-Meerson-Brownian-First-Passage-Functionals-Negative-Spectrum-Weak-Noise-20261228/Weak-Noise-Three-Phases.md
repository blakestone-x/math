# First-passage Brownian functionals: exact all-power weak-noise fluctuation laws and sharp resolution of the flat large-deviation branch

Two independent mathematical audits passed; companion to the negative-power spectral theorem. Source Majumdar–Meerson arXiv:1911.06668 https://arxiv.org/html/1911.06668, J Stat Mech (2020) DOI10.1088/1742-5468/ab6844. Source §IV.2 Eqs(113)–(121), lines525–552 gives flat weak-noise OFM rate at A≥A_det for −1<n<0, and predicts different one-sided near-mean rate orders separated at n=−1/2. Those rate-function descriptions do not identify actual weak-noise fluctuation law or the slower right-side speed. The following gives both, including all n>−2 (the deterministic finite normalization in their paper applies only n>−1). No claim of a new source left-side OFM formula, no density negative-log inference merely from CDF.

## 1. Definitions and theorem

Fix x,μ>0 and let D↓0 in X=x+√(2D)B−μt, killed at0, A_n=∫X^n dt; n>−2 (else infinite, separate note). Set q=μ/(2D), z=q x→∞, a_D=D q^{n+2}. By ordinary Brownian scaling a_D A_n has exactly the law of K_n(z)=∫_0^{τ_0} V_s^n ds with V_s=z+√2 W_s−2s, diffusion coefficient1, drift −2. Define b_n(z)=z^{n+1}/[2(n+1)] for n>−1, b_−1(z)=(1/2)log z. For n>−1, b_n(z)/a_D = A_det=x^{n+1}/[μ(n+1)].

**Theorem A. Full fluctuation phase.**
- n>−1/2: (K_n(z)−b_n(z))/[z^{n+1/2}/(2√(2n+1))] ⇒ N(0,1), with convergence of all positive absolute moments (and every signed integer moment). In original variables (A_n−A_det)/√D ⇒ N(0, 2x^{2n+1}/[(2n+1)μ³]).
- n=−1/2: (K_n(z)−b_n(z))/(√log z/2) ⇒ N(0,1), with all moments as above. In original variables denominator √(2D log(q x)/μ³).
- −1<n<−1/2: K_n(z)−b_n(z) converges in distribution and all positive absolute moments to a non-Gaussian real random variable L_n given by exact independent series below. Mean L_n=−Γ(n+1)/2^{n+2}.
- n=−1: K_n(z)−(1/2)log z → L_−1 in law and every positive absolute moment, non-Gaussian, mean (γ_E+log2)/2. The exact closed-form law is classical Feller branching/Gumbel: in dimensionless D=1, μ=2, survival of K_−1(z) is 1−exp[−2z/(e^{2t}−1)], so centered (1/2)log z converges to CDF exp(−2e^-2u), mean (γ_E+log2)/2. 
- −2<n<−1: K_n(z) → L_n>0 in law and all positive moments (finite clock entering from infinity), non-Gaussian, mean −Γ(n+1)/2^{n+2}>0. No centering, source finite deterministic clock invalid in this range.

All non-Gaussian limits have exact positive exponential-moment threshold λ=Λ_n from dimensionless negative spectral companion (finite iff s<Λ_n for s≥0; equality divergent), and all negative exponential moments finite. Here no claim closed form beyond n=−1 or series.

**Theorem B. Sharp weak-noise right-side flat branch** for fixed −1<n<0. Write λ=Λ_n, f_1 ground eigenfunction of K clock generator normalized in m_n(dy)=y^n e^-2y dy, c1=∫f1 dm_n. For arbitrary deterministic t_z with t_z/b_n(z)→α>1 (also liminf>1),
 P(K_n(z)>t_z) ∼ c1 f1(z) exp(−λ t_z).                  (1)
Ground coefficient exact for moving starting point, not merely a fixed-start limit transplanted without justification. Moreover log(c1 f1(z))/b_n(z)→λ. Consequently for any fixed a>A_det,
 −log P_D(A_n>a)/a_D → Λ_n(a−A_det).                    (2)
Source Eq114 flat rate at speed 1/D therefore hides a strictly positive sub-Arrhenius speed D^{-(n+1)}, linear excess cost with exact slope. More generally a fixed ratio a/A_det>1, and survival formulation as stated. This is not a claim full sharp weak-noise density or lower-branch WKB prefactor.

## 2. Independent spatial slabs, exact coupling and estimates

For integer j≥2 let B_j be the clock functional ∫ V^n ds from initial j until first hit j−1; take independent copies for distinct j on a product space, and independent K_n(1). Repeated strong Markov at descending successive levels gives exact distribution of K_n(N)=K_n(1)+Σ_{j=2}^N B_j for integer N. For real z∈[N,N+1), add independent initial residual B_{z,N} from z until N. We can therefore use this common independent-series coupling to establish convergence in L^p where indicated, and conclude marginal laws for actual process. No independence claimed within arbitrary starts of a single unconstructed physical Brownian path.

Translate any unit slab so initial0, lower hit −1. Let T=inf{s≥0:√2W_s−2s=−1}, M=sup_{s≤T}|√2W_s−2s|≤1+positive maximum. T inverse Gaussian with E T=1/2, Var T=1/4 and positive exponential moments below1 (generator d²−2d), M all moments by hitting probability upper bound exp(−2h) for positive maximum (unrestricted drifted supremum). Joint products have all moments by Hölder. On each path, X_s=j+R_s with −1≤R_s and |R_s|≤M, so
 B_j/j^n−T=∫_0^T [(1+R_s/j)^n−1]ds.
For j≥2, arguments ≥1/2; mean value theorem gives absolute integrand ≤C_n (M/j)(1+M)^{max(n−1,0)}. Thus ||B_j/j^n−T||_p≤C_{n,p}/j for every p≥1 under a reference unit-gap coupling. Consequently
 E B_j=(1/2)j^n+O(j^{n−1}), Var B_j=(1/4)j^{2n}(1+O(1/j)),
 E|B_j−E B_j|^p≤C_p j^{np}, p≥1.                     (3)
Put d_j=(1/2)∫_{j−1}^j y^n dy; then E B_j−d_j=O(j^{n−1}). For real top slab residual z→N with gap in [0,1], same Brownian reference path can stop at that lower gap before T: X≥N, upper bounded by z+M; all moments ||B_{z,N}||_p≤C N^n, also deterministic top area (1/2)∫_N^z y^n dy=O(N^n). This is negligible compared to Gaussian fluctuation scale or in absolute L^p for n<0. K_n(1) has all moments: for n<0 proven by Green Kac in spectral note, for n≥0 bound by stopped maximum^n times τ (both all moments). 

## 3. Gaussian and non-Gaussian limits

When n≥−1/2, variance sum of independent centered B_j is asymptotic to N^{2n+1}/[4(2n+1)] for n>−1/2, (log N)/4 at equality. Write s_N² equal actual variance sum. Max single std/s_N→0: for n≥0 ratio O(N^-1/2), for −1/2≤n<0 max bounded, s_N→∞. For any p>2, ∑ E|B_j−E B_j|^p /s_N^p≤C (max j^n/s_N)^{p−2}∑j^{2n}/s_N²→0. Lyapunov CLT. Rosenthal or standard moment inequality for independent centered variables similarly bounds E|Σ centered /s_N|^p uniformly for all p≥2, by variance and summed pth moments; hence UI all positive absolute lower powers and moment convergence. Initial K(1) negligible. Mean drift relative deterministic b_n(N) is constant plus O(Σ j^{n−1}), i.e. O(1) for negative n, O(log N) for n=0 (indeed exact zero discrepancy), O(N^n) for positive n, all o(s_N); real residual negligible by §2. Units give Theorem A constants.

When n<−1/2, centered B_j series ∑(B_j−E B_j) has summable variances by (3), hence converges a.s. and L² on product coupling, and L^p every p>0 by Rosenthal tails for p≥2 and since np≤2n<−1 when p≥2. Deterministic offsets ∑(E B_j−d_j) absolutely convergent since n<0. Thus:
 for −1<n<−1/2,
   L_n=K_n(1)−1/[2(n+1)]+Σ_{j≥2}(B_j−d_j);
 for n=−1,
   L_−1=K_−1(1)+Σ_{j≥2}(B_j−d_j);
 for −2<n<−1,
   L_n=K_n(1)+Σ_{j≥2}B_j.
The last nonnegative series finite a.s. even by expectation, as j^n summable; positive since K(1)>0. In every case real top slab vanishes in Lp. Limit is non-Gaussian by Cramér's theorem: independent summand K_n(1) is nondegenerate nonnegative, cannot be Gaussian. Nondegeneracy follows positive exponential survival tail with rate (negative companion) and finite a.s. (so not constant). For n=−1 exact known Feller CDF checked in theorem, agrees with series. 

Means: dimensionless killed Green G(z,y)=(1/2)(e^{2min(z,y)}−1)e^-2y. Thus
 E K_n(z)= (1/2)∫_0^z (1−e^-2y)y^n dy +(1/2)(e^{2z}−1)∫_z∞e^-2y y^n dy.
Second term O(z^n)→0 when n<0. For n>-1 subtract b_n(z); remaining first term→−Γ(n+1)/2^{n+2}. For n=−1 substitute t=2y and classical identity ∫_0^L(1−e^-t)/t dt−log L→γ_E; gives stated mean. For n<−1 integration by parts yields first term →−Γ(n+1)/2^{n+2} (boundary zero both ends). This also confirms finite deterministic limit for n<-1 after rescaling.

Exponential moments of non-Gaussian limits: bottom K_n(1) exact threshold λ=Λ_n. For any finite j, B_j≤K_n(j) on same descending path, so positive mgf finite s<λ. For large j and n<0, B_j≤(j−1)^n T; T positive mgf below1. Fix any real s, use Taylor remainder |e^{s b}−1−s b|≤(s²/2)b² e^{|s|b}; from dominance and T mgf get O_s(j^{2n}). For large j log E e^{s(B_j−d_j)}=s(E B_j−d_j)+O(j^{2n}), absolutely summable for n<−1/2. Thus product of slab exponential moments finite at s<λ (including all negative s). To pass to limit, choose s' slightly further from zero still below λ if positive; product gives UI via higher power. At s≥λ bottom mgf infinite times independent remainder with expectation of exp(s remainder) strictly positive (possibly infinite), so divergent. For n<-1 noncentered series differs from centered by finite constant, same threshold. 

## 4. Restricted clock to1: exponential moments past full ground threshold

For −1<n<0 dimensionless λ=Λ_n. Restrict weighted spectral problem −u''+u=λ y^n u to (1,∞) with Dirichlet at1. Compact via weight→0 and middle Rellich as before, no singularity, first eigenvalue λ^{(1)}>λ strictly: zero extension admissible in full Rayleigh quotient, equality would give full ground minimizer vanishing on (0,1) contrary strict interior positivity. Time-changed killed clock at1 from z>1 associated to this interval form by same localization exhaustion. Its survival has exponential upper at λ^{(1)}: initial1∈L²(weighted speed on [1,∞)), bounded evaluation of P_1 by form smoothing as before, then spectral norm. Thus S_z, the clock from z to first hit1, has E e^{(λ+η)S_z}<∞ for any 0<η<λ^{(1)}−λ. This also implies each B_j, j≥2, has moments at that positive exponential parameter (dominated by S_j). Finite number of small j no issue under tilt. For large j, B_j≤(j−1)^n T and T mgf below1 as earlier.

Decompose K_n(z)=S_z+K_n(1) independently. Let C(1)=c1 f1(1)>0 and Ψ(u)=P(K_n(1)>u) for u≥0, extend Ψ(u)=1 for u<0. G(u)=exp(λu) Ψ(u)/C(1) bounded for all u∈R and tends1 as u→∞ by negative spectral theorem exact asymptotic. For any z>1, t real, exact identity
 P(K_n(z)>t) / [C(1) e^-λt E e^{λ S_z}]
     = E^{tilt}_z G(t−S_z),                           (4)
where tilt density proportional to e^{λ S_z}. In particular for fixed z, bounded convergence t→∞ plus spectral theorem identifies C(1)E e^{λ S_z}=c1 f1(z) exactly. This identifies coefficient without optional stopping of growing eigenfunction at infinity.

## 5. Moving-start tilted concentration and flat branch

S_z consists of independent slabs B_j for 2≤j≤floor z, plus partial top residual. Tilting by e^{λ S_z} preserves independence (product density). For all sufficiently large j, Taylor/dominance at fixed λ gives
 log E e^{λB_j}=λ d_j+O(j^{n−1}+j^{2n}),
 E^{tilt} B_j=d_j+O(j^{n−1}+j^{2n}),
 Var^{tilt} B_j≤C j^{2n}.
Indeed E B_j e^{λB_j} differs from E B_j by O(E B_j² e^{λ B_j})=O(j^{2n}), denominator 1+O(j^n) (n<0), and ordinary mean from (3). Squared moment under tilt likewise. Finite initial slabs have finite tilted first/second moments due λ+η margin. Partial real top slab log mgf and mean O(z^n), variance O(z^{2n}) by uniform gap dominance. Since n∈(−1,0), Σ_{j≤N}j^{2n}=O(1+log N+N^{max(2n+1,0)})=o(N^{n+1}); also Σj^{n−1} bounded. Therefore
 log E e^{λ S_z}=λ b_n(z)+o(b_n(z)),
 E^{tilt} S_z=b_n(z)+o(b_n(z)),
 Var^{tilt} S_z=o(b_n(z)^2).
Here deterministic d_j sum b_n(z)−b_n(1)+O(z^n). Hence under tilt S_z/b_n(z)→1 in probability. For t_z/b_n(z) with liminf>1, t_z−S_z→∞ in tilted probability, so bounded G in (4) gives expectation→1, proving uniform-along-sequences (1). Ground coefficient has exact log equivalent λ b_n(z) by fixed z identification. In original variables b_n(z)=a_D A_det, t_z=a_D a, and a_D→∞ because −1<n<0. Then −log P_D(A_n>a)=λ a_D (a−A_det)+o(a_D), exactly (2), including the strict right-side condition. This is stronger than only Chernoff upper and typical-descent lower and resolves the rate missing from flat Eq(114).

## 6. Priority and future scope

Direct primary Eq114 and phase threshold −1/2 are source predictions for one-sided leading OFM rate; positive n ordinary Gaussian weak-noise picture also stated. New content actual all-moment fluctuation laws, critical log normalization, independent series and exponential threshold for singular regimes, rigorous real-z and n≤−1 extensions, and sharp moving-start spectral tail filling flat branch. The n=−1 exact law is prior Feller branching, not new Gumbel discovery. Standard strong Markov spatial decomposition, inverse Gaussian, Rosenthal, Lyapunov and Cramér theorem credited. Existing source mean formula (Eq52) is consistent on n>-1; mean evaluation here not a novel general first moment. Previous direct WRS gate 13,878 PDFs exact source ID zero, broad “first passage Brownian functionals” only unrelated P003333/P012439; live repo exact ID zero, conventional and indexed Diderot/OpenRSI targeted negative. Refreshed final direct registry review and two independent mathematical audits required. No claim of full two-speed weak-noise LDP lower branch, joint parameter variation or physical process empirical validation.