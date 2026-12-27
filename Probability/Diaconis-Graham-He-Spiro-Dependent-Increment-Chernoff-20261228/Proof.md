# Adversarial Chernoff bound with quadratic deviation exponent for arbitrary dependent increments

Candidate theorem; independent mathematical and priority audit required. Corrects literal unrestricted-deviation statement in an author problem list, and strengthens the actual published dependent-increment lemma.

## 1. Exact source and prior

Sam Spiro, Problems that I would like Somebody to Solve (May 17, 2021), direct author list https://mathweb.ucsd.edu/~sspiro/Research/Problems2Solve.pdf#page=4, printed p4 §3.3 Theorem3.4 and Question3.5. The theorem reports an adversarial Chernoff bound for independent Bernoulli sums S_t with parameter p, of the form C(k1/k0)exp(−c λ³pk0), k1≥k0≥2/λ. Question3.5 asks whether λ² may replace λ³. The list prints λ>0 unrestricted; this is literally false for either power, as shown below. The intended small-relative-deviation regime is supported by the actual journal precursor.

Persi Diaconis, Ron Graham, Xiaoyu He, Sam Spiro, Card Guessing with Partial Feedback, Combinatorics, Probability and Computing (2021 online), arXiv:2010.05059, direct https://arxiv.org/pdf/2010.05059#page=14, §3.4 Lemma3.9 printed p14, states a **more general** result for arbitrary jointly dependent Z_k, with Z_0=0, Z_k−Z_{k−1}≥−p pathwise, and upper tail for each increment over arbitrary intervals at relative levels 0<λ≤1. Bound has λ³ and prefactor k1/(λk0), constants c,c'. We improve exactly this full set of hypotheses, with no additional martingale, independence, stationarity or exponential-moment assumption. We prove a λ² bound with no k1 factor at all, even on unbounded time horizon. No claim new independent-Bernoulli result: classical exponential supermartingale / Ville inequality already gives the two-sided Bernoulli conclusion in its proper parameter range. General maximal inequality and chaining methods are classical; in particular credit F. Móricz, R.J. Serfling, W.F. Stout, Moment and Probability Bounds with Quasi-Superadditive Structure for the Maximum Partial Sum, Ann. Probability 10 (1982) 1032–1040; see also author-linked general maximal moment inequality https://acta.bibl.u-szeged.hu/14837/. Their general results in terms of full two-sided tails are closely related; our direct argument is specifically for the one-sided, truncated-relative-domain assumptions of source Lem3.9. No assertion this is the first maximal inequality of the type; full older overlap not exhaustively ruled out.

Current repo exact ID 2010.05059 zero, LTS queries returned related mo-331116 balanced-coloring query problem and review, not Lem3.9. Conventional and indexed specialty exact queries no matching improvement. Later Congyi Luo arXiv:2609.25062 addresses separate minimum/maximum expectation conjectures; no new card-guessing expectation theorem asserted here. Slow Tribonacci question from same author list already solved independently arXiv:2301.12146, no duplicate. Priority provisional.

## 2. Full dependent-increment theorem

Fix c,c'>0 and 0≤p≤1. Let Z_0=0,Z_1,Z_2,... be real random variables on a common space, with all successive increments at least −p almost surely. Suppose for all integers 0≤i<j and every 0<θ≤1,
P(Z_j−Z_i> θ p(j−i))≤c' exp[−c θ²p(j−i)].
Then there exist finite C,c_*>0 depending only on c,c', such that for every integer K0≥1 and 0<λ≤1,
P(there exists integer k≥K0 with Z_k>λ p k)≤C exp(−c_* λ² pK0).
In particular the source Lemma3.9 improves to λ² instead of λ³, removes its factor k1/(λk0), and needs no K0≥2/λ restriction. No bound beyond λ≤1 asserted for this dependent-input family. Strict inequality matches source lemma.

## 3. Proof by truncated dyadic chaining

Set X=λ²pK for an integer K≥1. We first prove a uniform block bound for k∈[K,2K]. If X≤8 then the probability ≤1 is already an exponential estimate with constants enlarged by a fixed factor. Hence assume X>8; in particular p>0 and λK≥X>8 because λp≤1.

Let T be the least power of two at least 2K, so 2K≤T<4K. Let h be the largest power of two at most λK/4, so λK/8<h≤λK/4 and h≥1. Since h≤T, write T/h=2^J for some integer J≥0. Use canonical dyadic intervals of integer endpoints in [0,T] of length L_j=T2^(−j), j=0,...,J. There are 2^j intervals at level j, root level j=0 included.

Set a_0=1−2^(−1/4)>0 and a_j=a_0 2^(−j/4); their infinite sum is 1, and 4a_0<1 (numerically about 0.6364, or 2^(−1/4)>3/4). On each level-j interval (s,s+L_j], mark the bad event
Z_{s+L_j}−Z_s > (λpK/2) a_j.
The corresponding relative increment parameter is
θ_j=λK a_j/(2 L_j).
It is strictly positive and ≤λK a_j/(2h)<4a_j≤4a_0<1. Thus every bad event falls inside the actual assumed relative-level domain, including the finest scale. Applying the assumed tail gives exponent
c θ_j² pL_j = c λ² p K² a_0² 2^(j/2)/(4T) ≥ a X 2^(j/2),
a=c a_0²/16>0.

If no interval is bad, every prefix ending at gridpoint b multiple of h, 0≤b≤T, splits into disjoint canonical dyadic intervals with at most one per level j=0,...,J (binary decomposition of b/h, including full prefix T as root). Telescoping increments then gives Z_b≤(λpK/2)Σ_j a_j≤λpK/2. If some integer k∈[K,2K] satisfies Z_k>λpk≥λpK, take b=h ceil(k/h), which is in [k,k+h) and ≤T because T is itself a gridpoint and k≤2K≤T. Pathwise lower increment bound ensures Z_b≥Z_k−p(b−k)>λpK−ph≥3λpK/4. Contradiction. All fine-scale increments below mesh h are covered by the deterministic one-sided bound rather than an unavailable high-relative-deviation estimate.

Hence the block probability is at most
c' Σ_{j=0}^J 2^j exp(−a X 2^(j/2)).
For X≥1, this is bounded by C_1 exp(−a X/2), with C_1=c' Σ_{j≥0} 2^j exp(−a 2^(j/2)/2)<∞, since X2^(j/2)≥X/2+2^(j/2)/2 for X≥1. Absorb the X≤8 case by taking C_1≥exp(4a). Thus block probability ≤C_1 exp(−a X/2) for every X≥0.

Cover all k≥K0 by blocks [2^sK0,2^(s+1)K0], s≥0. Set X0=λ²pK0. If X0≤1, the desired all-time bound follows by increasing the constant. If X0>1, sum the block bounds:
C_1 Σ_{s≥0} exp(−a X0 2^s/2) ≤ C_1 exp(−a X0/4) Σ_{s≥0} exp(−a 2^s/4).
The last series converges. Taking c_*=a/4 and C large enough proves the theorem, including p=0 where the final bound is at least one. The proof does not require independence across intervals, only a union bound.

## 4. Bernoulli specialization and exact scope of author Question3.5

For independent Bernoulli X_i with parameter p∈(0,1), S_k=Σ X_i, the positive martingales exp(t S_k−k log(1−p+p e^t)) for fixed real t have initial expectation 1. For upper relative threshold q=(1+λ)p≤1, take t=log(q(1−p)/(p(1−q)))>0 when q<1. On any crossing S_k≥qk with k≥K0, this martingale is at least exp(K0 D(q||p)), where D is binary relative entropy. Ville's inequality yields bound exp(−K0 D(q||p)); q=1 follows by limit and q>1 is impossible. Lower tail uses q=(1−λ)p≥0 and t<0 similarly (q=0 limit; q<0 impossible). Thus all-time two-sided λ² bound for 0<λ≤1 follows from standard binary Chernoff rate inequalities D((1±λ)p||p)≥c pλ² with absolute c, e.g. standard Poisson-mgf comparison gives c=1/3. This is prior-derived elementary martingale specialization, not a new theorem.

Literal unrestricted λ>0 in the 2021 problem list fails already at a single time: choose λ≥2, p=1/(1+λ), k0=k1=1 (satisfies 1≥2/λ). Then |S_1−p|≥λp on S_1=1 of probability p. No absolute constants C,c>0 can satisfy p≤C exp(−c λ² p) as λ→∞, since RHS decays exponentially in λ while p decays reciprocally. This also defeats the printed λ³ bound. If a strict upper deviation is intended, take p=1/(2+λ) instead; same conclusion. The mathematically intended small relative deviation regime (shown by actual Lem3.9) is affirmative via standard Ville, and the full dependent lemma receives the new direct stronger bound above, subject to prior caveats. No claim new card-guessing overall result.

The exponent 2 is sharp in the usual scaling sense, even for independent Bernoulli p=1/2, by standard moderate-deviation lower bounds (or take λ→0, K of order λ^{-2} and use CLT to see probability remains bounded away from 0; replacing λ² with λ^a, a<2 would force bound tending to zero). This sharpness does not assert an optimal numerical constant.

No formal proof or external review claimed. No public edits.