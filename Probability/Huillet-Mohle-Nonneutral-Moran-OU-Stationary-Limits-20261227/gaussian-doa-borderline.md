# Infinite-variance Gaussian domain of attraction in the original discrete nonneutral Moran model

Candidate independent-borderline companion to Huillet–Möhle finite-second source conjecture and finite-mean stable OU exact14461 B, same source/program. 2026-12-27. No settled priority or external validation.

## 1. Statement and precise distinction

For source model of Huillet–Möhle, J Appl Prob46 (2009),866–893, DOI10.1239/jap/1253279856, p(x)=1−E[(1−x)^η], η positive integer, assume m=Eη∈(1,∞), Eη²=∞, and
H(t)=E[η²1_{η≤t}]
slowly varying at infinity. This is the standard infinite-variance Gaussian domain of attraction (classical Feller characterization; centering finite mean changes truncated second moment only negligibly). Put α=1−1/m, β=1/m, λ=m−1. Choose a_N→∞ with N H(a_N)/a_N²→1, possible by standard asymptotic inverse of positive regularly varying a²/H(a) of index2. Then a_N=N^{1/2+o(1)}, a_N/√N→∞, a_N/N→0.

**Theorem.** For the actual source ancestral chain Y rescaled as V_N(t)=(Y_floor(Nt)−αN)/a_N and any convergent initial scaled distribution, V_N⇒V in Skorokhod J1, where
dV=−λ V dt+√α β dB.
Starting from source stationary law Z_N on {1,…,N}, (Z_N−αN)/a_N⇒N(0,β³/2), and the entire stationary rescaled process converges to stationary OU. We assert no convergence of second moments at this scale (rare very large increments can affect variance). This fills the infinite-variance Gaussian-domain borderline distinct from finite-second conjecture and 1<ρ<2 stable-law companion. No assertion about arbitrary non-DOA finite-mean laws.

## 2. Tail estimates with only slow variation of H

We record a direct proof of the relevant normal-domain tail bounds, so no assumption of regularly varying tail itself is hidden. For every fixed 0≤r<2,
E[η^r1_{η>x}]=o(x^{r−2}H(x)).
Indeed partition η>x in dyadic shells (2^j x,2^{j+1}x], j≥0. Because r−2<0,
E[η^r1_{shell}]≤(2^j x)^{r−2}[H(2^{j+1}x)−H(2^j x)].
Divide by x^{r−2}H(x). For fixed j, the difference ratio tends to zero by slow variation. For all large x, Potter bound H(2^{j+1}x)/H(x)≤C 2^{ε(j+1)} with ε chosen <2−r; multiplying by 2^{(r−2)j} gives a summable dominant. Dominated convergence proves assertion. It also implies Eη^r<∞ for every r<2, by fixed sufficiently large x tail estimate plus finite truncated moment. In particular we may use r=1,3/2 and any q∈(1,2), r=0 tail probability. Shifting η to η+1 preserves these estimates (compare η>x−1, H(x−1)∼H(x) by monotonicity and slow variation).

With our norming, for every fixed ε>0,
N P(η+1>εa_N)→0,
(N/a_N) E[(η+1)1_{η+1>εa_N}]→0,
(N/a_N^q) E[(η+1)^q1_{η+1>a_N}]→0,
while N H(ε a_N)/a_N²→1 by slow variation. These follow directly from shell estimates and norming. No variance asymptotic for the untruncated occupancy jump is required.

## 3. Exact drift and centering

As in source Lemma2.2 / Thm3.1 and companion, at i, z=i/N, with prob z remove one current ancestral label and replace by η independently uniformly drawn slots; B distinct eligible labels among r=N−i+1 not already ancestral after removal; ΔY=B−1. Otherwise ΔY=0. Thus EΔY=z[r p(1/N)−1], |ΔY|≤η+1, downward at most1. 

Bernoulli hit-count Bonferroni and p≥0 give
0≤mt−p(t)≤C E[min((tη)^2,tη)]≤C t² H(1/t)+C t E[η;η>1/t]=O(t² H(1/t))
as t↓0 by §2. For ξ=(i−αN)/a_N and scaled jump U=ΔY/a_N, b_N(ξ)=N E U=−m z ξ+z e_N(z), with sup_z |e_N(z)|≤C[1+H(N)]/a_N→0. Indeed p(1/N)=m/N+O(H(N)/N²), r≤N+1 and 1−z=β−a_N ξ/N; multiply by N/a_N. Since H(N)=N^{o(1)} and a_N=N^{1/2+o(1)}, error vanishes. Thus b_N→−λ ξ locally uniformly with no extra centering; uniform formula used for stationary Lyapunov bound.

## 4. Truncated jump variance and vanishing large compensation

Fix any ε>0 and scaled ξ in a fixed compact set, so z→α and r/N→β uniformly. Conditional on replacement and η=k, let J be number of draws landing in eligible slots (with repeats). J~Bin(k,r/N); B≤J and E(J−B)≤binom(k,2)/N from counting equal sampled pairs. Hence
E|B−βk|≤√k+k²/(2N)+|r/N−β|k.
Because 0≤B≤k,
E|(B−1)²−β²k²|≤C[k^{3/2}+k³/N+|r/N−β|k²+k+1],
with absolute C (use |B²−β²k²|≤2k|B−βk| then subtract 2B−1). Restrict η≤εa_N/2 and multiply by N/a_N². First and last terms vanish because Eη^{3/2}<∞ and N/a_N²∼1/H(a_N)→0; the cubic collision term is bounded by C (a_N/N) [N H(εa_N/2)/a_N²]→0; the fraction mismatch term bounded by |r/N−β| times same normalized H→0. Thus
(N/a_N²) E[(B−1)²1_{η≤εa_N/2}|replacement,ξ]→β²
uniformly local ξ, by H(εa_N/2)/H(a_N)→1. On this restricted event |U|≤ε for large N. The additional contribution to N E[U²1_{|U|≤ε}] from η>εa_N/2 is at most N ε² P(η>εa_N/2)→0, even if occupancy collision makes η large but U small. Consequently
N E[U²1_{|U|≤ε}|ξ]→αβ²
locally uniformly for every fixed ε>0 (multiply by replacement probability z), and this contribution uniformly all states stays bounded. Meanwhile N E[|U|1_{|U|>ε}]≤(N/a_N) E[(η+1)1_{η+1>εa_N}]→0 uniformly all ξ, and N P(|U|>ε)→0. These are exact normal diffusion conditions without requiring convergence of N E U² for untruncated jump. 

For f∈C_c∞, write A_N f=N E[f(ξ+U)−f(ξ)] and remove b_N f'. For |U|≤ε use quadratic Taylor with remainder ≤ω_{f''}(ε) U²/2. For |U|>ε bracket |f(ξ+U)−f(ξ)−U f'(ξ)|≤2||f||∞+||f'||∞ |U|; integrated accelerated tail vanishes by bounds above at fixed ε. Then let ε↓0 to obtain locally uniform
A_N f→A f=−λ ξ f'(ξ)+(αβ²/2) f''(ξ).
Global uniform convergence for compactly supported f: far positive ξ cannot enter support by downward jump at most1/a_N, far negative ξ requires η+1>a_N dist, so sup beyond any fixed margin N P(η+1>a_N dist)→0. Thus generators uniformly bounded and core convergence exact.

## 5. Lyapunov tightness and invariant convergence

As in companion's directly proved Lyapunov argument, choose q∈(1,2) and W(ξ)=(1+ξ²)^{q/2}. W'' bounded and W' Hölder(q−1) globally, so second-order residual bounded by C min(|U|²,|U|^q). Uniformly all states,
N E[min(U²,|U|^q)] 
≤N/a_N² E[(η+1)²1_{η+1≤a_N}]+N/a_N^q E[(η+1)^q1_{η+1>a_N}]≤C
for large N by §2 and norming (shifted truncated second≤2H(a_N)+2). Drift b_N formula yields W' b_N ≤−c z|ξ|^q+C exactly as in previous stable companion, since leading −qm zξ²(1+ξ²)^{q/2−1} dominates bounded z error. Thus A_N W≤−c z|ξ|^q+C≤C.

Compact containment: stopped expectation of W from |ξ₀|≤R₀ gives P(exit |ξ|<R by time NT)≤(W(R₀)+CT)/W(R). General tight initial laws discard tails first. Stopped Aldous tightness: jumps |U|>1 have per-step probability o(1/N) uniformly, so vanish on each finite time interval; truncated conditional drift times N bounded on compact via b_N and large first moment; truncated conditional quadratic moment times N uniformly bounded. Martingale-drift decomposition over stopping windows gives tightness. In fact for every ε>0 maximum jump up to NT vanishes in probability by uniform N P(|U|>ε)→0, so all limits continuous. Discrete bounded test martingales pass using global core convergence and time integrals as detailed in stable companion; limiting OU martingale problem unique (same source Ethier–Kurtz C_c∞ generator argument applicable). This proves functional law.

For source positive-class stationary law π, 0=E_π A_N W≤−c E[z|ξ|^q]+C, so weighted q moment bounded. Source Proposition5.1 LLN gives P_π(z<α/2)→0. Hence P_π(|ξ|>R)≤P_π(z<α/2)+C' R^-q, giving tightness. Any stationary scaled subsequential law used as initial condition converges to an OU with invariant limiting law (stationarity at finite N and evaluation at continuous paths). Its unique invariant Gaussian variance αβ²/[2λ]=β³/2, as α/λ=β. Thus every subsequence converges and stationary process convergence holds. No ordinary scaled moment bounds outside bulk, nor variance convergence, inferred.

## 6. Prior and scope

Original 2009 Theorem4.1 assumes finite third moment; our parent finite-second extension resolves its exact Remark2 and Conjecture5.1. This new bridge is an infinite-variance Gaussian-domain theorem, outside the original finite-second conjecture rather than another count of the same conjecture. Classical Feller domain-of-attraction/truncated variance criterion (e.g. Feller fifth Berkeley symposium paper https://digicoll.lib.berkeley.edu/record/113061/files/math_s5_v2_p1_article-22.pdf and Feller VolII §XVII.5) and Potter bounds prior; we derived tail consequences explicitly. Current primary title/author searches on infinite-variance Gaussian domain ancestral Moran stationary CLT yielded no exact later theorem, only original source and distinct branching/Cannings/coalescent models. Explicitly credit source exact update/LLN and standard diffusion limit machinery. No historical first claim, no variance asymptotic, no local limit theorem, no arbitrary irregular infinite-variance nonnormal domain claim. 
