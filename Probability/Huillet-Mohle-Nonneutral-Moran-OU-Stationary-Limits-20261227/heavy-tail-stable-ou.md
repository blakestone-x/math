# Nonneutral Moran genealogy with finite-mean heavy-tailed parent number: stable Ornstein–Uhlenbeck functional and stationary limits

Candidate distinct companion to the finite-second stationary conjecture/OU and infinite-mean deficit program, 2026-12-27. No external acceptance or settled prior claim.

## 1. Model, relation to primary, precise theorem

Huillet–Möhle J Appl Prob46 (2009) 866–893 DOI10.1239/jap/1253279856, exact dual count Y from Theorem3.1; source equations (4.1),(4.2), Theorem4.1 finite third-moment Gaussian OU, p881 Remark2 and p889 Conj5.1 finite second addressed in parent exact15491 B. The infinite-mean p=x^γ and all regular variation deficit classification is separately frozen exact11219 B. This companion treats distinct middle class: Eη finite but infinite variance, with regularly varying tail in strict index range (1,2). Not claiming all infinite-variance laws or borderline normal attraction. Source original text does not assert Gaussian beyond finite second; we make no false conjecture interpretation. Source positive class when p(1)=1 and source LLN Proposition5.1 are prior.

Let η be positive integer, m=Eη∈(1,∞), with P(η>u)=u^{−ρ}L(u), 1<ρ<2, L slowly varying at infinity. Put α=1−1/m, β=1/m, λ=m−1. Let a_N>0 satisfy N P(η>a_N)→1, i.e. a standard tail quantile scaling; by regular variation exists, a_N=N^{1/ρ+o(1)}, a_N/N→0. Define p(t)=1−E[(1−t)^η], actual source admissibility, and Y as original ancestral count chain.

**Theorem.** For V_N(t)=(Y_{floor(Nt)}−αN)/a_N, if V_N(0)⇒V₀ then V_N⇒V in D([0,∞),R) with J1 topology, where V solves
dV=−λ V dt+dL_ρ(t)
and L_ρ is a mean-zero spectrally positive stable Lévy process of index ρ with Lévy measure
ν(dy)=α ρ β^ρ y^{-1−ρ}1_{y>0}dy
under full linear compensation (including large jumps). Brownian part zero. This gives exact scaling and no additional centering is needed.

Let Z_N be stationary source Y on positive class {1,…,N}. Then (Z_N−αN)/a_N converges to the unique invariant law of V; starting at stationary laws gives full stationary process convergence. Its characteristic function is
E exp(iθ W)=exp[β^{ρ+1} Γ(−ρ)(−iθ)^ρ],
with principal power (for θ nonzero, (−iθ)^ρ=|θ|^ρ exp(−i sign(θ)ρπ/2)); W is nondegenerate mean-zero spectrally positive ρ-stable. No global convergence of scaled moments claimed.

## 2. Exact update and tail estimates

As in source Lemma2.2 and Theorem3.1, at i the sampled replaced individual is in current ancestral set with probability z=i/N. Otherwise ΔY=0. On replacement remove one ancestor label, then draw η independent uniform labels among N; B is number of distinct drawn labels in the r=N−i+1 available (nonpresent) slots. Thus ΔY=B−1 on that branch, |ΔY|≤η+1 (η independently sampled). The exact drift from source Lemma4.1 is
EΔY=z[r p(1/N)−1].
For positive t, 0≤mt−p(t)≤C E[min((tη)^2,tη)] by the binomial union bound plus first two Bonferroni terms for at least one hit among η independent probability-t trials, and by p≥0. Standard Karamata truncated moment bounds for the fixed regularly varying tail give
mt−p(t)=O(t^ρ L(1/t)).
Precisely E[η²;η≤u]=O(u² P(η>u)), E[η;η>u]=O(u P(η>u)); analogous formulas at any exponent q∈(1,ρ) for large-tail moment E[η^q;η>u], and index2 for low-tail. Tail integration and Karamata's theorem (or Potter bounds plus dyadic partition) prove these estimates. We use also N P(η>a_N u)→u^{-ρ} for fixed u>0, standard regular variation.

Set scaled state ξ=(i−αN)/a_N. Then accelerated drift
b_N(ξ)=N EΔξ = (N/a_N) z[(N−i+1)p(1/N)−1]
=−m z ξ+z e_N(z),
where sup_{0≤z≤1}|e_N(z)| ≤ C[a_N^{-1}+ N^{2−ρ}L(N)/a_N]→0.
The last exponent 2−ρ−1/ρ=−(ρ−1)²/ρ<0; both L and slowly varying part of a_N are subpolynomial. This expansion uniform over all states is essential later. Locally uniformly z→α, b_N→−λ ξ. The correction from heavy-tail nonlinearity is smaller than a_N fluctuation, even if stationary finite-size mean shift is nontrivial; no mean-asymptotic argument is needed.

## 3. Lévy measures by occupancy approximation

For scaled increment U=ΔY/a_N and current scaled ξ in any fixed compact set, let μ_{N,ξ}=N P(U∈dy|ξ) restricted to y≠0. We show locally off zero, uniformly ξ in compact sets, convergence against continuous compactly supported tests to ν above.

On replacement and η=k, let H be the number of sampled labels falling in the available slots, counting repetitions, so H~Bin(k,r/N). Then B≤H and E[H−B|η=k]≤k(k−1)/(2N): every repeated available draw can be charged to a previous equal sampled label, and expected number of all equal pairs is binom(k,2)/N. Also E|H/k−r/N|≤1/√k. For k in [δ a_N,M a_N] with fixed 0<δ<M<∞,
E|B/k−β|≤1/√(δ a_N)+M a_N/(2N)+|r/N−β|→0
uniformly in those k and compact ξ. Thus (B−1)/a_N−βη/a_N→0 in conditional probability uniformly on this range. On a test continuous supported away from zero, η≤δa_N cannot contribute when δ sufficiently small because |ΔY|≤η+1. η>M a_N contribution bounded by N P(η>M a_N)→M^{-ρ}, then M→∞. Within fixed intermediate range, uniform continuity plus occupancy bound applies, and N P(η≥δa_N) stays bounded. Hence conditional replacement probability z→α multiplies the population tail measure limit N P(η/a_N∈du)⇒ρu^{-1−ρ}du vaguely on u>0, with y=βu giving ν(dy)=α ρ β^ρ y^{-1−ρ}dy. Negative increments only −1/a_N, so no negative off-zero limit. This proves the claimed locally uniform convergence.

The compensating small/large-jump bounds (uniform all current states) are as follows. For any fixed ε>0, split at η+1=εa_N:
N E[U² 1_{|U|≤ε}|ξ]
≤ (N/a_N²) E[(η+1)²1_{η+1≤εa_N}]
  +N ε² P(η+1>εa_N).
For fixed ε and N large, the limsup is O(ε^{2−ρ}), tending to zero as ε↓0, by Karamata/tail scaling (uniform constants after the limit). For fixed M>1,
N E[|U|1_{|U|>M}|ξ] ≤ (N/a_N) E[(η+1)1_{η+1>M a_N}],
whose limsup is O(M^{1−ρ})→0. Analogous probability bound for large jumps follows. These are valid even when occupancy collision makes a large η produce small U: the first inequality contains the additional ε² tail term, so it does not falsely identify η and U thresholds.

## 4. Generator convergence and explicit tightness

For f∈C_c∞, define accelerated generator A_N f(ξ)=N E[f(ξ+U)−f(ξ)|ξ]. Insert full first-order term:
A_N f(ξ)=b_N(ξ) f'(ξ)+∫[f(ξ+y)−f(ξ)−y f'(ξ)] μ_{N,ξ}(dy).
Near y=0 bracket ≤C y²; for large |y| ≤C(1+|y|). On compact ξ, the just-established small and large truncated bounds, and locally uniform off-zero convergence (uniform in ξ of the test family by compactness and uniform derivatives), imply locally uniform generator convergence to
A f(ξ)=−λ ξ f'(ξ)+∫_0^∞[f(ξ+y)−f(ξ)−y f'(ξ)]ν(dy).
The integral is finite by 1<ρ<2. In fact convergence is uniform over all scaled states as needed: if f supported in [−R₀,R₀], ξ>R₀+1, then downward jump magnitude at most1/a_N and f=f'=0, so A_N f=0 eventually; for ξ<−R sufficiently far from support, |A_N f|≤||f||∞ N P(η+1>(R−R₀)a_N), whose limsup tends to zero as R→∞ uniformly in ξ. A f has same vanishing positive far tail and negative far tail bounded by ||f||∞ν([R−R₀,∞)). Thus A f is continuous bounded and global uniform convergence follows.

We give direct compact containment rather than assume tightness for varying state space. Fix q∈(1,ρ). Let W(ξ)=(1+ξ²)^{q/2}. Then W' grows O(1+|ξ|^{q−1}), W'' bounded, W' globally Hölder(q−1). For the last claim, W''(x)=O((1+|x|)^{q−2}); integrating over an interval of length h≥1 bounds difference of W' by C h^{q−1} (largest integral occurs near zero, or bound interval crossing origin), and for h≤1 bounded W'' gives ≤C h≤C h^{q−1}. Therefore second-order residual of W satisfies uniformly ξ,y
|W(ξ+y)−W(ξ)−W'(ξ)y| ≤C min(|y|²,|y|^q)
by bounded W'' and integrated Hölder W'. By η domination and Karamata,
N E[min(U²,|U|^q)|ξ]
≤ (N/a_N²) E[(η+1)²1_{η+1≤a_N}]
  +(N/a_N^q)E[(η+1)^q1_{η+1>a_N}]≤C
for large N, uniformly all states (the function min is increasing in nonnegative absolute argument). Drift term
W'(ξ)b_N(ξ)=−qm z ξ²(1+ξ²)^{q/2−1}+z e_N(z)W'(ξ)
≤−c z |ξ|^q+C
since for |ξ|≥1 first term controls z|ξ|^q, and error o(1) z O(|ξ|^{q−1}) is absorbed or bounded; for |ξ|≤1 bounded. Consequently 
A_N W(ξ)≤−c z|ξ|^q+C≤C
uniformly. Stop discrete process at first |ξ|≥R and telescope expectations from initial |ξ|≤R₀ to time floor(NT), obtaining hit probability ≤(W(R₀)+CT)/W(R). With tight initial laws discard |ξ₀|>R₀ and let R→∞, yielding compact containment.

For completeness Aldous tightness of stopped chains: use cutoff |U|>1. At any state P(large jump in one step)≤P(η+1>a_N)≤C/N; in a stopping-time interval of ≤Nδ+2 steps the union bound costs O(δ+1/N). The conditional truncated drift per step E[U1_{|U|≤1}|ξ] multiplied by N is bounded on compact ξ by |b_N| plus N E[|U|1>1], both uniformly bounded. The conditional truncated second moment times N bounded by small-jump estimate at ε=1. Define the truncated increment martingale by subtracting these conditional means from U1_{|U|≤1}, stopped at exit. Over stopping intervals the bounded drift summed O(δ+1/N) and martingale second moment O(δ+1/N) imply vanishing probability of increments exceeding any fixed tolerance. On no large jump this matches original stopped chain increments. This proves Aldous criterion (discrete stopping times or rounded continuous stopping times, with at most two extra steps) for each compact stopping, combined with compact containment. Initial tightness and control of fixed-step jumps at time0 are included. Hence process laws tight in J1.

For any subsequential limit, the usual discrete martingale
f(V_N(t))−f(V_N(0))−(1/N)Σ_{j<floor(Nt)}A_N f(V_N(j/N))
has zero conditional increments. Uniform generator convergence and boundedness for f∈C_c∞ allow passage to limit at continuity times of paths (time integral Riemann sum error at most O(1/N); on Skorokhod coupling all-time integral converges by dominated convergence because càdlàg paths have at most countably many jump times). This identifies the martingale problem for A by the standard bounded test martingale argument. Its well-posedness is that of a linear OU equation driven by the compensated stable Lévy process: explicit solution V_t=e^{-λt}V_0+∫_0^t e^{-λ(t-s)}dL_ρ(s). Uniqueness of the martingale problem can also be read off from exponential tests via localization, giving transition characteristic exponent θe^{-λt} ξ+∫_0^t ψ(θe^{-λs})ds; this determines the Markov law. Standard Lévy OU SDE theory is prior. Thus all subsequences converge to the same asserted OU process. No appeal to third or second moment of η in this proof.

## 5. Invariant laws and exact stationary stable limit

Start source Y from stationary π on {1,…,N}, which exists and is unique by the source construction in this η≥1, Pη≥2>0 case. Use exact stationarity for the bounded (on finite state space) W above:
0=E_π A_N W≤−c E_π[z|ξ|^q]+C,
so E[z|ξ|^q]≤C/c uniformly. By source Proposition5.1 LLN, Z_N/N→α in probability because m finite and p≠Id. Hence
P_π(|ξ|>R)≤P(z<α/2)+(2/α)R^{-q} E[z|ξ|^q].
This gives tightness of stationary scaled law as N→∞; it does not require a variance asymptotic or a false global lower bound on z. We assert no uniform q moment without the weight z, since the near-zero population regime needs separate control.

Any stationary subsequence weak limit ν₀, used as starting law, yields OU path convergence by preceding theorem. All finite-N marginal laws are stationary; evaluate at times where the limiting path is a.s. continuous. The explicit OU process has no fixed-time jumps since stable Lévy driving process is stochastically continuous, so equality of limit marginals holds at all fixed t. Thus ν₀ is invariant. The characteristic exponent of driving process with full compensation is
ψ(θ)=α ρ β^ρ ∫_0^∞(e^{iθ y}−1−iθ y)y^{-1−ρ}dy
=α ρ β^ρ Γ(−ρ)(−iθ)^ρ.
This classical integral follows for real positive Laplace argument by two integrations by parts (Γ(2−ρ)/[ρ(ρ−1)]=Γ(−ρ)), then complex continuation to the imaginary axis by dominated convergence using Re argument≥0, compensated at zero and integrable at infinity. With λ=m−1, homogeneity gives ∫_0^∞ψ(θe^{-λs})ds=ψ(θ)/(ρλ), finite. If ν₀ invariant then φ(θ)=φ(e^{-λt}θ) exp(∫_0^t ψ(θe^{-λs})ds). Let t→∞, proving unique invariant stable law:
φ(θ)=exp[α β^ρ Γ(−ρ)(−iθ)^ρ/λ]
=exp[β^{ρ+1} Γ(−ρ)(−iθ)^ρ],
using α/λ=β. Γ(−ρ)>0 and cos(ρπ/2)<0, so characteristic damping correct. All subsequence limits identical, hence stationary full convergence and stationary OU functional limit. No interchange of convergence-to-equilibrium and N limits, and no local CLT/pointwise density claim.

## 6. Prior and exact scope

Original direct source 2009 p878,881,889 finite-second and finite-third regimes, exact Lemma2.2/generator moments, p885 LLN are credited. The exact source does not impose this tail assumption nor prove stable OU in this class. Current direct title/author queries on heavy finite-mean ancestral Moran stationary stable/OU yielded source, Huillet–Möhle *On the extended Moran model and its relation to coalescents with multiple collisions* Theor Pop Biol87 (2013)5–14 DOI10.1016/j.tpb.2011.09.004 (neutral multiple-merger coalescent model, different statistic), Huillet's distinct nonneutral Wright–Fisher duality, and 2020 asymptotic continuous-time branching processes for large initial state (different process and scaling). Classical Lévy OU processes, stable regular variation and compact martingale convergence are prior tools; the new candidate is exact occupancy jump limit plus stationary tightness in original discrete nonneutral Moran model. Specialty indexed searches no exact competing theorem found; priority provisional. No claim all finite-mean infinite-variance laws (ρ=2 borderline normal domain and irregular tails not included), nor a novel general stable OU theorem or biological measurements.
