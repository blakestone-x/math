# Antlion occupation fluctuations: all mildly stationary sequences, finite-variance innovations and moving bias

Internally audited companion; external acceptance and priority remain provisional. This is a genuine missing simultaneous-limit bridge in the internal prior manuscript, not a new claim for its fixed-parameter results or classical OU convergence.

## 1. Source and exact prior
Narimatsu–Yamagami, *A study of the antlion random walk*, J.Stat.Mech. (2025) 093407, DOI10.1088/1742-5468/ae0560, latest arXiv:2503.12775v3 https://arxiv.org/html/2503.12775, §3.4 Eq3.23 defines T_+(n)=Σ_{t=1}^n 1{X_t≥0}, X_0=0, X_t=αX_{t−1}+ξ_t, iid signs. Proposition3.6 exact binomial for α≤1/2 and some later-parameter early horizons; §4 asks analysis of the parameter dependence of residence. This is asymptotic, not full finite-time distribution.

Internal exact previous manuscript, https://github.com/blakestone-x/math/blob/8ae885231b7927d4d1bfbc14daa6e3b66032de85/Probability/Narimatsu-Yamagami-Antlion-Residence-Limits-20261224/paper.tex, already proves fixed-memory CLT, sharp successive-limit stationary variance εσ²→log2/2, and nε→λ finite OU occupation crossover. Its Limitations explicitly says nε→∞ with ε→0 not claimed. Previous covariance estimate has an O(√ε) term through a cutoff log(1/ε)/ε, and geometric tail thereafter; neither alone gives a uniform scaled-time exponential dependence bound. Here we close the simultaneous triangular limit, including arbitrarily slowly divergent nε, and extend to general finite-variance innovations and bounded scaled drift. No separate named source solve count. Source's Gaussian marginal discrepancy already in He WRS-P008612-v1, DOI10.5281/zenodo.25144473; no claim there.

Adjacent prior: Park, *Weak Unit Roots*, 2003 https://www.ruf.rice.edu/~econ/papers/2003papers/17park.pdf, linear/nonlinear regression and LLN or martingale-weighted sample moments, some density/regularity assumptions and nε rate restrictions. Phillips–Magdalinos *Limit theory for moderate deviations from a unit root*, J.Econometrics 136 (2007), regression/sample moment theory. Classical local-to-unity OU, Gaussian arcsine sign covariance, standard CLT and independent-block methods credited. Rademacher AR(1) persistence asymptotics for α≤2/3 concern staying nonnegative, not additive sign occupation. Current web searches exact title/author, near-unit/root sign/occupation CLT, WRS/Diderot/aiXiv/certXiv indexed names found source and adjacent papers, not the stated all-speed bridge. Current repo direct source ID/name found exactly the above internal manuscript. Priority remains provisional; independent source gate completed.

## 2. Theorem
For each n, let ε_n=1−α_n∈(0,1), ε_n→0 and H_n=nε_n→∞. Take iid innovations ξ_{n,t} in each row with mean μ_n, variance τ_n²→τ²∈(0,∞), μ_n/√ε_n→β∈R, and uniformly integrable centered squares. (In particular, any fixed centered finite-variance innovation law plus drift μ_n, and the source Rademacher laws with P(ξ=+1)=(1+μ_n)/2; no density required.) Define stationary two-sided normalized process
 Z_t=√(1−α²)/τ_n Σ_{j≥0} α^j ξ_{n,t−j},
 μ_Z=(μ_n/τ_n)√((1+α)/(1−α)),
 I_t=1{Z_t≥0}, π_n=EI_t.
All row labels suppressed in proof. Original X_t=αX_{t−1}+ξ_{n,t}, X_0=0.
Let b=√2 β/τ and let (G_0,G_s) be standard centered unit normal pair of correlation e^−s. Define
 v(b)=2∫_0∞ [P(G_0≥−b,G_s≥−b)−Φ(b)²] ds.
Then
 π_n→Φ(b), 0<v(b)<∞,
 √(ε_n/n)(T_+(n)−nπ_n) ⇒ N(0,v(b)),
 (ε_n/n)Var(T_+(n))→v(b),
 E T_+(n)=nπ_n+O(1/ε_n).
In particular T_+(n)/n→Φ(b) in probability. For every symmetric innovation row of mean zero, π_n=1/2 exactly (eventual nondegenerate row, stationary no atoms). Fair Rademacher then
 √(ε_n/n)(T_+(n)−n/2) ⇒ N(0,log2/2)
with simultaneous convergence of variances and no lower bound on nε_n beyond divergence. The theorem also centers by E T_+ without changing limit. For nonsymmetric centered innovations we do not replace exact π_n by Φ(b) without a rate.

## 3. Uniform small-ball lemma for the stationary normalized process
Write centered standardized ξ̃=(ξ−μ)/τ_n, Eξ̃=0, Eξ̃²=1, UI squares across rows. Put w=√(1−α²), ℓ=ceil(1/ε), a=α^ℓ. For sufficiently large n, a is bounded above by e^−1 and below by e^−3 (since ε≤1/2 and ℓ≤1/ε+1). The normalized centered stationary sum is in law
 U=Σ_{j≥0} a^j B_j,
 B_j iid= w Σ_{r=0}^{ℓ−1} α^r ξ̃_r.
The block variance is 1−α^{2ℓ}→1−e^−2. The max weight w→0 and uniform square integrability imply the Lindeberg condition: Σ E(w α^r ξ̃)^2 1{|w α^r ξ̃|>η}≤Σ(w α^r)^2 E ξ̃²1{|ξ̃|>η/w}→0. Hence B_j⇒nondegenerate normal. Fix 0<d<D and η>0 so both intervals [d,D], [−D,−d] have block probability≥η for all large n.

Represent block distribution as a mixture of a good event (probability 2η) and residual other law: on good event choose fair sign, and choose magnitude from the corresponding conditional law on either interval; formally subtract η times each normalized restricted law, leaving a positive measure. Equivalently pre-sample independent endpoints B_j^+∈[d,D], B_j^-∈[−D,−d], a fair sign and a good flag of probability2η; independently sample residual block value. This generates each block exactly, with all primitives independent across j.

Choose fixed integer q such that e^−q D/(1−e^−q)≤d/2. Retain only blocks j=0,q,2q,…, put ρ=a^q∈[e^−3q,e^−q]. Fix M retained blocks j=0,…,M−1 in this reindexing. Condition on every unretained block, every retained block beyond M, all flags, endpoints, and residual values for the first M retained blocks. Only the fair signs at good flags remain independent. Two differing configurations whose earliest differing index is h have weighted-sum distance at least
 2d ρ^h−2D Σ_{j>h}ρ^j ≥d ρ^h ≥d ρ^{M−1}.
Consequently an interval of width 2u<d ρ^{M−1} contains at most one good-sign pattern, conditionally of probability at most 2^−K, where K counts good flags among these M positions. After averaging, bound (1−η)^M. Select M proportional to log(1/u) using the uniform lower bound ρ≥e^−3q (e.g. M=max(1,floor(log(d/(4u))/(3q))) for small u; then dρ^{M−1}≥4u); enlarge absolute row-uniform constants for larger u. We obtain
 sup_x P(|U−x|≤u) ≤ C min(1,u^γ)                       (3.1)
with fixed C,γ>0 for all large rows and all u>0 (constants may depend on uniform row family). The same estimate holds for Z=U+μ_Z by translation. Infinite series converge almost surely and L² by independent centered summands with square summable weights; conditioning on all blocks outside a finite selection is legitimate. No bounded innovation support or stationary density is used. In particular no stationary atoms.

## 4. Uniform comparison and actual finite-time variance
Let Z_t^(m)= w/τ_n Σ_{j=0}^{m−1} α^j ξ_{t−j}. Exact difference Z_t−Z_t^(m)=α^m Z_{t−m}; this has second moment ≤C α^{2m} since μ_Z bounded and centered variance1. If indicators disagree, either |Z_t|≤α^{m/2} or |Z_t−Z_t^(m)|>α^{m/2}. Apply (3.1) and Chebyshev, yielding
 P(I_t≠I_t^(m)) ≤ C exp(−c ε m)                       (4.1)
for I_t^(m)=1{Z_t^(m)≥0}; finite truncation may have ties, covered by the mismatch event. For m=0 the bound is trivial. For k≥1, I_k^(k) uses only innovations at times 1,…,k, so independent of I_0. Therefore
 |c_n(k)|=|Cov(I_0,I_k)|≤C exp(−c ε k).               (4.2)
This is a uniform scaled-time bound, stronger than old single-digit lacunarity (which has an ε-dependent prefactor). It holds irrespective of singular Bernoulli convolutions.

For fixed s>0 and k=floor(s/ε), the exact decomposition
 Z_k−μ_Z=α^k(Z_0−μ_Z)+W_k, W_k=w Σ_{j=0}^{k−1}α^j ξ̃_{k−j},
 has independent components and W variance 1−α^{2k}→1−e^−2s. Lindeberg as in §3 yields Gaussian limits for W and also for infinite centered stationary sum U (truncate tail at J such that α^{2J}→0, or use infinite triangular CLT). Hence joint Gaussian convergence, and μ_Z→b. Since threshold boundary has zero Gaussian probability, π_n→Φ(b) and c_n(k)→c_b(s)=P(G_0≥−b,G_s≥−b)−Φ(b)^2.
By (4.2), step-function Riemann integration and dominated convergence on [0,∞) gives ε Σ_{k≥1} c_n(k)→∫ c_b(s)ds; the small initial interval is harmless. Also ε Σ k |c_n(k)|/n≤C/(nε)→0, and ε Σ_{k≥n}|c_n(k)|≤C exp(−c ε n). The stationary sum S_n=Σ_{t=1}^n(I_t−π_n) therefore satisfies
 ε Var(S_n)/n=ε c_n(0)+2ε Σ_{k=1}^{n−1}(1−k/n)c_n(k)→v(b).
Its limit constant is positive: for every finite s>0 positive correlation makes conditional probability P(G_s≥−b |G_0=x) a strictly increasing function of x, and its covariance with threshold indicator of G_0 strictly positive by independent-copy covariance identity. It is integrable by inherited (4.2) or Gaussian conditional bound. For b=0, c_0(s)=arcsin(e^−s)/(2π) by Gaussian angular formula. Then v(0)=π^−1∫_0^1 arcsin(u)/u du=(log2)/2 by u=sin v, integration by parts and sine log integral. This repeats the constant in the prior, now in a simultaneous variance theorem.

## 5. Independent blocks with arbitrarily slow H=nε→∞
Let m=ceil(A ε^−1 log H) for sufficiently large fixed A and large H, so m=o(n). Define S_n^(m)=Σ(I_t^(m)−E I_t^(m)), with common rowwise truncated mean. By pointwise disagreement count bound D²≤nD,
 E|S_n−S_n^(m)|²≤n² C e^−cεm
 (centering reduces second moment). Dividing by n/ε gives C H e^−cεm=o(1); no condition involving log(1/ε) is necessary.

Choose block length B=floor(ε^−1 H^{1/4}) (positive for large H), gap length m. Keep consecutive blocks of B times, skip m times, drop final incomplete block; retained truncated sums independent since supports of their innovation sets are disjoint. Number N_gap of skipped times≤n m/B+B+m=o(n). To bound omitted centered sum, for stationary original I the covariance estimate implies Var(Σ_{t∈D}(I_t−π_n))≤C|D|/ε for any deterministic finite D (sum each lag at most once on either side). This is o(n/ε) for skipped set; replacing by truncated variables changes L² squared by at most n² C e^−cεm=o(n/ε), same as entire row. Consequently retained independent block sum differs from S_n by o_P(√(n/ε)) and in L². Each centered block bounded by B, and B/√(n/ε)≤H^−1/4→0. Sum of their variances scaled ε/n tends to v(b) by stationary variance limit and L² approximation (reverse triangle inequality for centered norms). Thus Lindeberg triangular independent CLT applies without any extra rate, proving stationary Gaussian limit.

## 6. Zero-start transfer and ties
Couple source row X with stationary Z on same future innovations: normalized X_t=(w/τ_n)X_t^raw=Z_t−α^t Z_0. The difference from stationary has second moment≤C α^{2t}, giving by exact same (3.1)+Chebyshev argument
 P(1{X_t^raw≥0}≠I_t)≤C e^−cεt.
Let D_n be total mismatch count. E D_n≤C/ε. For two mismatch indicators joint probability≤minimum individual probabilities≤C exp(−cε max(s,t)), so E D_n²≤C/ε² (sum by max index). Thus squared transfer error divided by n/ε is O(1/H)→0. Mean and variance statements and CLT pass. This explicitly includes counted zero states for all discrete/atomic parameter values, no assumption of absent finite-time ties. The stationary process is atomless by §3.

## Scope
This closes the missing fair triangular long-memory Gaussian regime beyond the finite-nε OU occupation and stationary successive limits of the prior internal manuscript. It also handles rowwise finite-variance centered innovation arrays with uniformly integrable squares and bounded scaled drift, giving exact rowwise stationary centering and continuous threshold covariance integral. It does not give the full finite-time occupation law, biased fixed nonzero drift as α→1, a large-deviation principle, or optimal Berry–Esseen rate, and no physical implementation claims. Independent energy-lane and director mathematical reviews passed; external priority provisional.
