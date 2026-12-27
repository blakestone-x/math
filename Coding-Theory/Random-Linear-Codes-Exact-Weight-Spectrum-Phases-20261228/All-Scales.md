# Random linear codes: exact distinct-weight spectrum size at every length scale

Candidate companion to random MWS multiplicity thresholds, not a new named conjecture solution. Fixed field q, k→∞, n→∞ arbitrary. Direct source Shi–Zhu–Solé–Cohen arXiv1802.00148v2 §5 and pp1–2 introduce weight-spectrum size L(n,k,q) as deterministic maximum and refer to very long random-code experiments; existence MWS already proved by Alderson–Neri and arXiv1804.04373. We study typical random code spectrum, not determine deterministic optimum. Dependencies: exact11908B [collision multiplicity proof](Multiplicity-Thresholds.md). Prior Zubkov–Kruglov 2012 codeweight moments and 2017 extremal codeword weight estimates (https://cryptoacademy.gov.ru/upload/iblock/2ac/znfkhidu9qdosmq1qg09stp33c3dhdsi.pdf#page=170) credited: no novelty for pairwise independence, binomial counts, first/second moment techniques or classical extremal codeweight asymptotics. *Approximate MDS Property of Linear Codes* treats superlinear field size, distinct from fixed q. Direct recent searches on random code distinct-weight count/occupancy/cardinality, Poisson weight spectrum, Diderot and WRS indexed terms; no corresponding all-scale LLN or central occupancy histogram found. Priority provisional, same program no new named count.

## 1. Results

Use exact notation of prior random multiplicity candidate: M=(q^k−1)/(q−1), p=(q−1)/q, σ²=p(1−p), iid uniform columns of G, W_a=weight of projective message a. Let N_w=#{a:W_a=w}, w=0,...,n, and D=Σ_w 1{N_w>0}. For rank full G this is exactly # distinct nonzero codeword weights. Put λ_n=M/√n. Let φσ(x)=(2πσ²)^−1/2 exp(−x²/(2σ²)). Write I_p(s)=s log(s/p)+(1−s)log((1−s)/(1−p)) for s∈[0,1] with continuous endpoint values.

The following convergences hold in probability and every positive absolute L^r moment of the displayed normalized variable, for arbitrary prescribed sequences in each regime:
1. λ_n→0: D/M→1.
2. λ_n→λ∈(0,∞):
 D/√n→J(λ)=∫_R (1−e^(−λφσ(x))) dx.
 For every j≥1 the number D_j of bins with N_w=j satisfies
 D_j/√n→∫_R e^(−λφσ(x))(λφσ(x))^j/j! dx.
 On each compact x-interval, this holds also for j=0 with summation restricted to scaled weights in the interval. More strongly for any fixed finite list of distinct integer weights w_i,n with (w_i,n−np)/√n→x_i (the limits may coincide), the joint occupancy (N_w_i,n)_i converges to independent Poisson(λφσ(x_i)), with every fixed mixed moment. Thus even adjacent level occupancies become asymptotically independent.
3. λ_n→∞ and t_n=log λ_n=o(n):
 D/[2√(2σ² n t_n)]→1.
4. λ_n→∞ and t_n/n→a∈(0,∞]:
 D/n→Leb{ s∈[0,1]: I_p(s)<a }, with a=∞ giving 1.
 The endpoint equalities have no effect, and if a≥max(I_p(0),I_p(1)) the limiting fraction is 1. More strongly for any bounded continuous f on [0,1], normalized occupied-weight empirical sum n^-1 Σ_w f(w/n)1{N_w>0} converges in all moments to the integral of f over this KL sublevel interval.

All sequences n≥k transfer to the actual uniform random dimension-k linear code by rank conditioning, with D=number of distinct positive weights. Arbitrary oscillating parameters have these corresponding subsequential limits (compactify λ and t/n). This complements the much later MWS no-collision threshold n∼M⁴: the fraction of distinct weights can already tend to 1 as soon as n≫M², while actual absence of collisions requires n≫M⁴.

## 2. Two fundamental estimates and sparse phase

The single/projective evaluations X_a per column are pairwise independent Bernoulli(p). Thus W_a iid marginals Bin(n,p), pairwise but not generally jointly independent. Let b_n(w)=P(Bin(n,p)=w). Then E N_w=M b_n(w), Var N_w=M b_n(w)(1−b_n(w)), exactly by pairwise independence. For every bin:
 P(N_w>0)≤min(1,M b_n(w)),
 P(N_w=0)≤1/(M b_n(w))                           (1)
by Markov and Chebyshev, respectively. The second inequality is only useful at large mean, no negative association assumed. For each fixed v distinct projective points, uniformly in all integer targets w_i,
 P(W_(a_i)=w_i, i=1..v)≤C_(q,v) n^−v/2,
as proven by finite-dimensional Fourier anti-concentration in previous exact candidate: all column laws finite for fixed q,v, each covariance σ² I_v. For linearly independent representatives, exact full joint independence; dependent v-tuples O(M^{v−1}).

For any integer j≥1, j−1≤binom(j,2), so M−D≤C_2. Its expectation ≤C M²/√n using independent pairwise weights and binomial local mass bound (or prior exact asymptotic). Thus if λ→0, E(1−D/M)→0, and bounded support in [0,1] gives every moment. No inference no collisions from this first-order size.

## 3. Central Poisson histogram

Take finitely many distinct weights w_i,n with scaled locations x_i in compact set, as in theorem. To compute arbitrary fixed mixed factorial moment E∏(N_(w_i))_(r_i), expand over ordered lists of distinct projective points across all bins: repetitions across different bins are impossible. Let v=Σr_i. Independent representatives contribute ((M)_v−O(M^{v−1}))∏ b_n(w_i)^{r_i}, while all dependent tuples together contribute O(M^{v−1}n^-v/2)→0 if λ bounded. By ordinary local binomial Gaussian limit, uniformly for scaled w in compact set, √n b_n(w)−φσ((w−np)/√n)→0. Therefore mixed factorial moment →∏(λφσ(x_i))^{r_i}. Method of moments gives joint independent Poisson limits with all polynomial moments; exponential moment determinacy of each Poisson and product, or Cramér-Wold via joint moment determinacy. Uniformity on compact sets for the difference in expectations of occupancy indicators (including two distinct bins arbitrarily close in scaled x) follows by subsequence compactness: every contrary sequence has convergent scaled coordinate subsequence and above exact joint result. For integer events N=j, weak limit suffices since integer support permits testing a bounded continuous function equal to indicator on integers.

For j≥0 in a finite interval [−A,A], sum 1{N_w=j} over scaled weights x_w=(w−np)/√n in interval. Divide by √n. Its mean converges by uniform local result and Riemann summation to ∫_{−A}^A Pois(λφσ(x)){j} dx. Variance→0: diagonal O(√n)/n→0, and off-diagonal O(n) covariances each o(1) uniformly by preceding two-bin independence. Same applies to the occupied indicator 1{N_w>0}. For global j≥1 or D, tails outside A: all such bins occupied at most number of projective messages with |W−np|>A√n. Expected tail count divided by √n ≤λ_n P(|Bin−np|>A√n)≤C/A². Thus global convergence by A→∞. Each globally normalized count ≤M/√n bounded in this regime, hence every absolute L^r moment. The compact j=0 count trivially bounded by interval size. This proves entire histogram statement without global independence of all weights.

## 4. Moderately dense regime λ→∞, t=log λ=o(n)

Let b=√(2σ² n t), so b/√n→∞, b/n→0. Fix ε∈(0,1). For integers |w−np|≤(1−ε)b, local Stirling uniformly away from endpoints gives
 b_n(w) ≥ c n^-1/2 exp[−n I_p(w/n)].
Taylor I_p(p+z)=z²/(2σ²)+O(|z|³) uniformly near p yields n I_p(w/n)≤(1−ε)² t(1+o(1)). Thus min over this inner interval M b_n(w)≥c exp([1−(1−ε)^2+o(1)]t)→∞. By (1), expected fraction missing among its O(b) levels→0, so at least 2(1−ε)b−o_P(b) occupied; one does not need every such level occupied simultaneously.

For outer |w−np|>(1+ε)b, expected occupied ≤M·P(|Bin−np|>(1+ε)b). Chernoff and Taylor at threshold give ≤2√n exp([1−(1+ε)^2+o(1)]t)=o(b). Thus at most 2(1+ε)b+o_P(b) occupied. Let ε↓0.

For all polynomial moments, use a uniform large-deviation tail for D/(2b), not merely weak convergence. For x≥2 fixed or growing, central interval |w−np|≤xb/2 contains ≤xb+1 bins, so D>2xb requires at least xb−1 occupied tails outside that interval. For sufficiently large n, xb−1≥xb/2. Expected count of such tails ≤M P(|Bin−np|>xb/2)≤2M exp(−c x² b²/n) by global Hoeffding bound (valid even beyond support). Hence
 P(D/(2b)>x) ≤ C M/(xb) exp(−c' x² t)
              ≤ C x^-1 t^-1/2 exp[(1−c' x²)t].
For all sufficiently large x (constant depending q), c'x²≥2 and t≥1 eventually, this is ≤C exp(−c'' x²). Uniform all moments (and asymptotic UI) follow from integration. Thus D/(2b)→1 in every L^r.

## 5. Fixed positive log rate and extreme high-density regime

For t/n→a∈(0,∞), log M/n→a since log n/n→0. Elementary binomial type bounds valid including w=0,n:
 (n+1)^−1 exp[−n I_p(w/n)] ≤ b_n(w) ≤ exp[−n I_p(w/n)].
Derivation: for s=w/n∈(0,1), likelihood ratio of Bin(n,p) to Bin(n,s) at w equals exp(−nI_p(s)); w is a mode of Bin(n,s), hence its mass ≥1/(n+1) (and ≤1). Endpoints exact. For any fixed δ>0, uniformly over w with I_p(w/n)<a−δ, M b_n(w)≥exp(δ n/2)/(n+1), so missing expected fraction→0 by (1). On I_p(w/n)>a+δ the expected occupied fraction→0 by (1). The intermediate strip |I_p−a|≤δ has asymptotic fraction at most its Lebesgue length, which tends to zero as δ↓0: I_p continuous strictly convex on (0,1), each level set finite up to endpoints, thus measure zero. Consequently difference between occupied indicator vector and deterministic indicator of I_p(w/n)<a tends to zero in normalized L1 sum in expectation and probability. Riemann sums give stated empirical result and D/n limit. If a=∞, log M/n→∞ and I_p bounded on [0,1], so all levels covered fraction→1 by same type lower bound uniformly (indeed whp every level occupied unconditioned by union bound). Bounded normalized total (n+1)/n gives all positive moments. For full rank n≥k, log M/n≤log q+o(1), so a=∞ not applicable, but mathematically valid unconditioned generator mapping.

## 6. Rank conditioning and conclusions

For n≥k, full row rank probability exact ∏_{i=0}^{k−1}(1−q^{i−n})≥∏_{j=1}^∞(1−q^−j)>0. Hence all deterministic-limit absolute L^r conclusions transfer by bounding conditional moment of normalized difference by constant times unconditioned, even at n−k bounded. At central and sparse regimes n≫k automatically, rank failure ≤M q^-n superpolynomial, so nondegenerate joint Poisson limits and moments also transfer; generic moment bounds under conditioning can use trivial N≤M. With rank full zero bin empty, other weights correctly count distinct nonzero codeword weights; if instead unconditioned image code considered, projective messages may duplicate, but D equals image-weight set including potentially 0, differ at most one from distinct nonzero weight count.

This establishes all scale regimes for typical random spectrum size, plus the entire central Poisson histogram and fixed multiplicity collision thresholds from parent. It neither minimizes deterministic code length nor claims priority for classical binomial large-deviation extreme bounds. No public edits before independent review.
