# Friedman opposite-reinforcement urn: three initial-imbalance scales and exact mean crossover

**Review status:** Internally audited mathematics; original frozen source SHA256 `e44dbb90507758306fb9936398743ddedfd25fd3e8bb3e0005365027ae05ef8b`. No external peer review or settled priority. The macroscopic positive-proportion start also has prior indication: Fang (2026), DOI 10.1007/s10955-026-03646-7, after Theorem 1.4, explicitly notes the order-ck training extension (c in (0,1)); no first claim for that regime. The sublinear crossover and moment refinements remain distinct.
Internally audited mathematical companion, 26 December 2026. No external publication or priority assertion. Parent first-passage source exact 16,783B SHA d0c1914fb8851be3e180351c872e95f43de0fba4cdb46cfb30633a4b6b905a9a contains the exact adjacent-coupling formula used below, independently cold audited. Sources Antal–Ben-Naim–Krapivsky arXiv1005.0867 §7 and Balaji–Mahmoud DMTCS28:2 #24, 2026. Important direct prior: Bertoin arXiv2105.09569 covers balanced return asymptotics and Brownian embeddings. The 2026 paper “How Long does it Take to Train an Elephant Random Walk”, DOI10.1007/s10955-026-03646-7, Theorem 1.4 already proves the growing fully unbalanced trained-start law for all diffusive elephant memory parameters, including p=0, with scale s^(4/3). Thus the corresponding superdiffusive initial-imbalance endpoint and Brownian clock mechanism below are not first discoveries. Distinct scope here is every positive initial composition, including near-balanced, exact local marginal uniform argument, and complementary moment/mean crossover; specialist priority unresolved. 

## Statements
Let s→∞ be integer initial total, d=d_s∈{1,...,s-2}, d≡s mod 2, D_s=d. Let T=τ−s be elapsed time to first zero, with transitions P(D_{m+1}=D_m±1 | D_m)=(1∓D_m/m)/2. Let L be the first hitting time of zero by standard Brownian motion started at 1, so P(L>t)=2Φ(1/√t)−1 for t>0, where Φ denotes standard normal CDF.

A. If d→∞ and d=o(√s), T/d² converges in distribution to L. For fixed d, T instead converges in law to the first hitting time of zero by simple symmetric nearest-neighbor random walk started at d. If d=o(√s), including fixed d, for every q∈(1/2,3/2),
  E T^q ∼ d s^(q−1/2) q √(6/π) ∫_0^∞ u^(q−1)/√((1+u)^3−1) du.
In particular E T∼ d√s √(6/π) B(1/6,1/2)/3, with B the beta function. This is a two-time-scale result: typical behavior when d grows is Brownian at scale d², whereas the finite mean is dominated by rare excursions at scale s. When d is fixed the limiting symmetric walk has infinite mean even though all finite-s Friedman means are finite.

B. If d/√s→x∈(0,∞), T/s converges in law to (1+3x² L)^(1/3)−1. All moments of order 0<q<3/2 converge at this scale.

C. If d/√s→∞, write a_s=(sd)^(2/3). Then T/a_s converges in law to (3L)^(1/3). Again all moments of order 0<q<3/2 converge, with exact limit 3^(q/3)2^(−q/3) Γ(1/2−q/3)/√π. This includes d close to s, provided both original colors are present. Fully one-color start follows by deterministic first opposite addition and same argument, with prior training theorem credited.

## Exact input and uniform variance
For N=s+t total, M=N−1, a=s−1, the audited adjacent coupling identity gives
 P(T>t)=(s−1)/(N−1) Σ_{j=(s−d)/2}^{(s+d)/2−1} p^{a,j}_M(floor(N/2)).
This law p is the unrestricted black count of the smaller-total Friedman urn. Each index corresponds to initial difference e=2j−a, ranging −d+1,−d+3,...,d−1. Its mean black count is M/2 + e(a−1)/(2(M−1)). Its marginal is a shifted sum of independent Bernoulli random variables, as proved in the parent note by real-rooted PGF recursion. Its variance V has the exact expression for M≥a≥3:
 4V = M/3 − a(a−1)(a−2)/(3(M−1)(M−2))
       − e²(a−1)(M−a)/[(M−1)²(M−2)].
Indeed subtract the square of the first moment from the exact second moment. In particular when e²≤d²=o(s) and t≥0 with M≥a, the final term is O(d² t/s²), uniformly. If t=o(s), the first two terms are t(1+O(t/s+1/s)), by factoring M(M−1)(M−2)−a(a−1)(a−2)=(M−a)[M²+Ma+a²−3(M+a)+2]. Thus uniformly over e for d=o(√s), t→∞, t=o(s), V∼t/4. If d=O(√s) and N/s→v>1, uniformly V∼s(v−v^−2)/12. If d/√s→∞, N/a_s→v>0, then s/M→0, main correction O(s³/M²)=o(M), while square-difference correction O(d² s/M²)=o(M) since d≤s and s/M→0. Thus uniformly V∼M/12.

We need a uniform upper bound at long times even when all initial indices range near endpoints: for M≥2a, the first correction is at most a³/[3(M−2)^2] and the final correction ≤a³/[(M−2)(M−1)], using e²≤a² and M−a≤M−1. For M≥4a it follows V≥cM for a≥3 (or use exact ratio to see limit with M/a≥4). When d=O(√s), all times instead satisfy V≥c t for large s: by the factored expression just displayed, first two terms ≥t/3 (since q=M/3−a(a−1)(a−2)/... ≥(M−a)/3), and final correction ≤C d²t/s²=o(t). Constants can be chosen independent of s in each fixed bound d≤K√s.

## Uniform local estimates
For any shifted Poisson-binomial count Y with mean μ, variance V, as V→∞,
 sup_{r∈Z} |√V P(Y=r)−ϕ((r−μ)/√V)|→0 uniformly over its Bernoulli parameters. Here ϕ is standard normal density. Proof: centered CF modulus ≤exp(−2V sin²(t/2)); centered third absolute moments summed ≤V; the log CF at t=u/√V differs from −u²/2 by O(|u|³/√V+u⁴/V) for fixed bounded u, independent of parameters. Split Fourier integral into |u|≤K and its Gaussian-dominated complement; phase e^(−iu(r−μ)/√V) has modulus one, so uniform over r. Also sup_r P(Y=r)≤C/(1+V)^1/2, for all V. These are direct consequences of the parent proof, not an unproved uniform triangular-array limit.

For the uniform variance regimes above, define v_s a common leading standard deviation (t/4)^1/2, [s(v−v^−2)/12]^1/2, or (M/12)^1/2 respectively. If the standardized means stay bounded, one may replace actual √V with v_s in the local estimate uniformly. In each application below at fixed positive clock time, e≤d makes the standardized means bounded, as verified by the relevant scales. The integer target floor(N/2) differs from M/2 by at most 1/2, negligible on these variance scales. The sum becomes a Riemann sum of Gaussian densities with equally spaced standardized mean coordinate
  z_e=e(a−1)/(2(M−1)v_s).
Each consecutive e differs by 2, hence step h=(a−1)/[(M−1)v_s]. The exact prefactor (s−1)/(N−1) times 1/v_s equals h times (a/a−1)·((M−1)/M), tending to h. Endpoints approach ±d(a−1)/(2(M−1)v_s). Total uniform local error is o(1) times h d, bounded in each case. If hd→0, the same estimate instead supplies relative asymptotic to h d/√(2π), because all standardized means tend uniformly zero.

## Three distributions
A: t=floor(u d²), u>0 fixed and d→∞, d=o(√s). Then M/a→1, v_s∼√t/2, h→0 and endpoint d/(√t)→1/√u. The exact survival thus tends ∫_{−1/√u}^{1/√u}ϕ dz=P(L>u). If d is fixed, for any fixed finite duration the transition probabilities along all possible paths tend uniformly to 1/2 (|D|≤d+t); summing finite paths gives first-hit survival convergence to symmetric walk, whose hitting time is finite a.s. No rescaling for fixed d.

B: t=floor(us), v=1+u>1, d∼x√s, v_s∼√[s(v−v^−2)/12]. Endpoint becomes √3 x/√(v³−1). Thus survival tends 2Φ(√3 x/√((1+u)³−1))−1, exactly the transformed Brownian hitting law claimed. 

C: t=floor(u a_s), v=u, M∼u a_s and v_s∼√M/√12. Endpoint tends √3 sd/M^(3/2)→√3/u^(3/2). Survival becomes P((3L)^(1/3)>u).

## Moment convergence in B and C
For all N≥5s (large s), M≥4a, the uniform variance bound V≥cM and exact survival identity imply
 P(T>t)≤C sd/N^(3/2).
For B and t=us with u≥5 this is ≤C_K u^−3/2; for C and t=u a_s, u≥5 eventually N≥5s, gives ≤C u^−3/2. Floor rounding changes constants only. Together with probability ≤1 for bounded u, the tail representation E Z^q=q∫_0∞u^(q−1)P(Z>u)du and dominated convergence prove moment claims for q<3/2. For C use L density (2π t³)^−1/2 exp(−1/(2t)), giving E L^r=2^−r Γ(1/2−r)/√π for r<1/2, r=q/3.

## Rare-event moment asymptotics in A
For t=floor(us) with u>0 and d=o(√s), the standardized endpoint tends zero. The local estimate relative asymptotic gives
 (√s/d) P(T>floor(us))→ √(6/π)/√((1+u)^3−1).
For domination uniformly for u>0, V≥ct at all t and parent survival identity imply P(T>t)≤ C d s/[(s+t)√(1+t)]. With t=floor(us), we have √s/√(1+t)≤u^−1/2 and s/(s+t)≤2/(1+u) for s≥2. Thus the normalized survival at u is bounded by C u^−1/2/(1+u). Integration against q u^(q−1) is finite precisely 1/2<q<3/2. Dominated convergence proves moment asymptotic, even if d fixed. For q=1 integral ∫_1∞ (v³−1)^−1/2 dv = (1/3)B(1/6,1/2) by y=v^−3. This exact constant is the continuum asymptotic of the previously proved O(√s) gap-one mean. No borderline q=1/2 asymptotic claimed.

No independent external acceptance, no first claim for the trained-start limit in C, no claim about multidimensional simultaneous first returns or positive recurrence of a homogeneous chain. The accompanying independent internal mathematical audit passed; comprehensive priority review remains provisional.
