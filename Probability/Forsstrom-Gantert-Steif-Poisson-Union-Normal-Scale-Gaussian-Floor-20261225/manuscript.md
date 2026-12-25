# Exchangeable Poisson unions at the normal scale: sharp Gaussian-component floor and the full limit-law boundary

**Internally reviewed mathematical candidate, 25 December 2026.** This companion is independent of the proof of the intermediate-scale and critical Curie–Weiss result. Two separate internal cold mathematical reviewers independently reconstructed the exact predecessor (22354 UTF-8 bytes, SHA256 47967e82e8ac9943924ea5d21115fa9bb2a335ff5c6d0a04c1a2ceed45354c53) and both returned PASS, with a prior-attribution clarification incorporated in this revision. Separate audit receipts document the checks. The mathematical statements and proofs are unchanged. No external referee acceptance, formal verification or established priority claimed.

## 1. Exact result and prior distinction

For each n, a Poisson-union law on the set [n]={1,...,n} is the law obtained by selecting nonempty random subsets of [n] with Poisson intensity ν_n and declaring exactly their union covered. Assume the law is exchangeable under all permutations of [n]. Write U_n for the uncovered fraction. Fix u∈(0,1), and assume U_n→u in probability.

A real infinitely divisible law will be called spectrally positive (SPID) if its Lévy measure is supported on (0,∞); its deterministic drift may have either sign and its Gaussian component may be nonzero. By Gaussian component variance we mean the unique nonnegative coefficient A in the Lévy–Khintchine exponent
```
i b ξ − A ξ²/2 + ∫(e^(iξx)−1−iξx 1_{x≤1}) Π(dx),   Π on (0,∞).
```
This is not necessarily the variance of the entire law (which can be infinite).

**Theorem 1.** The possible distributional limits, as n→∞, of
```
√n [−log U_n + log u]
```
among all such finite exchangeable Poisson-union arrays are exactly the SPID laws whose Gaussian component variance is at least
```
A_min = (1−u)/u.
```
Here and below define the normalized logarithm arbitrarily on U_n=0, a vanishing-probability event. Necessity is also valid along any diverging subsequence. Equivalently, the possible limits of the centered uncovered fraction √n(U_n−u) are distributions of −uY, where Y is SPID with Gaussian component variance at least (1−u)/u. Their Gaussian component variance is thus at least u(1−u), with sign-reversed Lévy jumps.

**Theorem 2.** For any deterministic scale a_n with a_n/√n→∞, the variables a_n(−log U_n+log u) cannot form a tight sequence. More generally if a_n/√n→r∈(0,∞), the possible limits are exactly those in Theorem 1 multiplied by r; if a_n→∞ and a_n/√n→0, they are exactly all SPID laws by the companion intermediate-scale theorem. Thus there is a sharp change at the ordinary central-limit scale, and no faster concentration at any fixed interior uncovered fraction. The same conclusions hold with deterministic centering u_n→u∈(0,1) in place of u, provided U_n→u (the proof replaces c=−log u by c_n=−log u_n in the centering only; all conditional variance limits still use u).

### Precise prior

Forsström, Gantert and Steif [1], *Poisson representable processes*, PTRF 195 (2026) 741–780, DOI 10.1007/s00440-025-01391-8, arXiv:2401.13412v2, describe such processes and prove an exact classification for *infinite* exchangeable sequences in their journal Theorem 4.2 (arXiv v2 Theorem 4.5 and Lemma 4.6). Their arXiv v2 Theorem 5.1 gives a concentration condition for finite exchangeable arrays, and the first step of its proof on p.23 establishes that the intensity of every fixed macroscopic mark-size class tends to zero under its hypothesis. This applies in our interior concentration regime. Thus the no-macroscopic-marks observation in §2 is also prior; we reproduce an alternative direct Lévy-convergence argument, not a first proof of that observation. Their infinite classification directly supplies the achievability part of Theorem 1 via an independent Bernoulli mixture. We credit it, and make no independent priority claim for that sufficiency implication. The new candidate result is the necessity of the exact Gaussian-component floor for *all finite arrays* despite possible lack of any infinite extendibility. The intermediate-scale counterpart, in which any SPID limit is possible, is a separate companion manuscript.

The conditional occupancy theorem used below is also exact classical prior. Vatutin and Mikhailov [2], *Limit theorems for the number of empty cells in an equiprobable scheme for group allocation of particles*, Theory of Probability and its Applications 27 (1983) 734–743, DOI 10.1137/1127084, original Russian edition 1982, Theorem 1 and Corollary 1 give a Gaussian limit and a Berry–Esseen estimate when the variance tends to infinity, for arbitrary deterministic group sizes. Their Lemma 1 and Corollary 5 additionally prove real-rootedness of the number-of-empty-sites probability-generating polynomial, whence that count has a Poisson-binomial law. We use this directly and reproduce the short real-rooted argument in §3 for completeness. No novelty is asserted for the conditional occupancy central limit theorem, its arbitrary varying group sizes, or the infinite exchangeable achievability construction. The distinct combination is the exact finite-array Lévy-spectrum floor after combining the conditional occupancy variance and the irreducible Poisson drift variance.

## 2. Conditioning on mark sizes

Every exchangeable Poisson-union law has an exchangeable intensity: the void probability for B⊆[n] equals exp(−ν_n({S:S∩B≠∅})); averaging ν_n over vertex permutations leaves every such hit mass unchanged by exchangeability. Void probabilities determine the law by finite inclusion-exclusion, so the symmetrized intensity represents the same law.

Conditional on the list of mark sizes s_1,...,s_J (in any size-based ordering), the selected marks are independent uniformly random subsets of their respective sizes. This follows from standard Poisson splitting of the finitely many mark types, and conditional on the count of each size all marks are iid uniform of that size. Put
```
V_n=∏_i (1−s_i/n).
```
For U_n the uncovered fraction, conditioning on sizes gives E(U_n|sizes)=V_n. Two distinct sites are both uncovered with conditional probability
```
p_2=∏_i [(n−s_i)(n−s_i−1)/(n(n−1))] ≤ V_n².
```
Hence E[(U_n−V_n)²]≤1/(4n), by computing the variance of the mean of indicators with nonpositive pairwise conditional covariance. In particular V_n→u. Full-size marks force U_n=0, so their mean count tends to zero (the probability of any equals 1−exp(−mean)), and deleting them changes the law with probability o(1). Hence throughout necessity one may delete full-size marks and define a finite random variable
```
Z_n=−log V_n=∑_{s=1}^{n−1} N_{n,s} b_{n,s},
b_{n,s}=−log(1−s/n),
```
where N_{n,s} are independent Poisson variables with means equal to the corresponding total size intensities λ_{n,s}. The probability of the original and deleted-full-mark models differing tends to zero, so finite-dimensional weak convergence statements are unaffected. In this version V_n>0 and Z_n→c=−log u>0 in probability.

The unscaled Z_n is compound Poisson with positive jumps. Since it converges to a constant, the ordinary convergence theorem for infinitely divisible distributions and their Lévy measures (Sato [3], Theorem 8.7) gives, for every ε>0,
```
∑_{s:b_{n,s}≥ε} λ_{n,s} →0.
```
For example use a bounded continuous cutoff vanishing near zero, identically one on [ε,∞), against the Lévy measures, whose limit measure is zero. The probability of any selected mark with b_{n,s}≥ε thus tends to zero. Equivalently max_i s_i/n→0 in probability (the empty list has maximum zero). The macroscopic-mark exclusion also follows directly from Forsström–Gantert–Steif [1], arXiv v2 Theorem 5.1, first proof step on p.23, which applies because the covered fraction tends to 1−u<1. The argument here is included as an alternative reconstruction. These two typicality conditions, Z_n→c and maximal relative size tending to zero, are sufficient for the conditional occupancy Gaussian limit next.

## 3. Exact conditional occupancy variance and Gaussian residue

First consider deterministic lists of mark sizes for each n with
```
max_i s_i/n→0,    −∑_i log(1−s_i/n)→c=−log u.
```
The empty count S_n=n U_n is exactly the group-allocation model of Vatutin–Mikhailov [2]. No restriction on the number of groups is needed. Its conditional mean is n V_n. Compute the variance directly from pair probabilities:
```
Var(S_n)/n = V_n(1−V_n)+(n−1)(p_2−V_n²).
```
Write x_i=s_i/n and r_i=s_i/[(n−1)(n−s_i)]. Then
```
p_2 / V_n² = ∏_i (1−r_i),      (n−1)∑_i r_i = ∑_i x_i/(1−x_i) →c.
```
The last limit follows since max x_i→0 and ∑_i -log(1−x_i)→c, with x/(1−x) and −log(1−x) asymptotic uniformly as max x_i→0. Also max_i r_i→0 and ∑_i r_i=O(1/n). Therefore
```
(n−1) log(p_2/V_n²)→−c,       (n−1)(p_2/V_n²−1)→−c.
```
Indeed the sum of O(r_i²) terms is ≤O(max_i r_i ∑_i r_i)=o(1/n). It follows that
```
Var(S_n)/n → v(u)=u(1−u)−u²c=u(1−u)+u² log u >0.
```
Positivity follows from 1−u+u log u>0 on 0<u<1. In particular Var(S_n)→∞. Thus Vatutin–Mikhailov's Theorem 1 (and Corollary 1) gives
```
√n(U_n−V_n) ⇒ Normal(0,v(u))
```
for every deterministic list sequence as specified above.

For completeness, their real-rooted-polynomial proof of the conditional Gaussian step is short. For fixed deterministic group sizes and each k, the probability that k specified vertices all remain empty equals ∏_i C(n−k,s_i)/C(n,s_i). Let
```
R(z) = ∑_{k=0}^n C(n,k) z^k ∏_i (n−k)_{s_i},
A = ∏_i (n)_{s_i},
```
where (a)_b is a falling factorial with value zero for a nonnegative integer a<b. Expanding the probability-generating function by its factorial moments yields E z^{S_n}=A^−1 R(z−1). Define on polynomials D_s f(z)=z^s f^{(s)}(z). Then D_s z^m=(m)_s z^m and
```
z^n R(1/z) = D_{s_1}...D_{s_J}(1+z)^n.
```
These differentiation and monomial-multiplication operators preserve real-rootedness (Rolle's theorem), and reversing polynomials preserves real-rootedness. Thus R and E z^{S_n} have only real roots. No operator annihilates the polynomial because all s_i≤n and the degree-n leading monomial remains positive; deg S_n polynomial can be less than n. A pgf has nonnegative coefficients and value 1 at z=1, hence all its real roots are nonpositive. Factoring it shows S_n has the distribution of a sum of independent, possibly degenerate Bernoulli variables. The ordinary triangular-array Lindeberg CLT then applies after centering and dividing by standard deviation if that standard deviation tends to infinity, since bounded centered summands are eventually smaller than any fixed positive multiple of the denominator. The direct Berry–Esseen bound of [2] is even stronger. This is a reconstruction of their exact prior proof, not a new occupancy limit theorem.

Return to random mark sizes. From §2, V_n→u and max size/n→0 in probability. For any subsequence of n choose a further subsequence along which these two quantities converge almost surely. For almost every realization of the lists on this further subsequence, the deterministic-list conclusion applies. Consequently for each real t,
```
E[exp(i t√n(U_n−V_n)) | sizes] → exp(−v(u)t²/2)
```
in probability along the full original sequence by the subsequence principle. The conditional characteristic functions are bounded by one, so this convergence also holds in L¹. This proves the needed asymptotic independence from every size-measurable fluctuation: if W_n is size-measurable and W_n⇒W, then for real s,t, using conditioning,
```
E exp(i s W_n + i t√n(U_n−V_n))
→ E exp(i s W) · exp(−v(u)t²/2).
```
No assertion of unconditioned independence at finite n is needed. By two-dimensional characteristic-function convergence the joint limit is W independent of Normal(0,v(u)).

## 4. Irreducible Gaussian component of the log product of sizes

Suppose along a subsequence the normalized log-uncovered fluctuation L_n=√n(−log U_n−c) converges weakly to some L. (For varying deterministic centering c_n→c use L_n=√n(−log U_n−c_n) instead.) On the event U_n,V_n≥u/2, the mean-value theorem bounds |−log U_n−Z_n|≤2|U_n−V_n|/u. That event has probability tending to one. Since the latter difference is O_P(n^−1/2) by §2, W_n=√n(Z_n−c) is tight. Passing to a further subsequence, W_n⇒W for some real law. Each W_n is a deterministic shift of a compound-Poisson variable with positive jumps
```
x_{n,s}=√n b_{n,s}>0,
M_n(dx)=∑_{s=1}^{n−1} λ_{n,s} δ_{x_{n,s}}(dx).
```
Its Gaussian component is zero at every finite n. By Sato's convergence theorem, W is SPID. We prove its Gaussian component variance is at least c. The centering shift plays no role in its Lévy measure.

Fix ε>0 which is not an atom of the limit Lévy measure M of W. The finite measures M_n restricted to (ε,∞) converge weakly as finite measures to M restricted to that set. This follows directly from convergence of Lévy measures against bounded continuous functions vanishing near zero and the no-atom cutoff; in particular their total masses converge and they are tight as measures supported away from zero. Thus the sums of scaled jumps x_{n,s}>ε form tight compound-Poisson variables. To see this explicitly, their Poisson count means converge to the finite mass M((ε,∞)), and their normalized jump distributions, when the limit mass is positive, converge weakly to the normalized restricted measure. The compound-Poisson characteristic functions therefore converge; if the mass tends to zero, no such jump occurs with probability tending to one. In either case the scaled sum is tight. Dividing that sum by √n shows that the unscaled contribution from jumps x_{n,s}>ε tends to zero in probability.

Since Z_n→c in probability, the nonnegative unscaled contribution from small scaled jumps x_{n,s}≤ε also tends to c in probability. Denote this latter variable by Q_{n,ε}, and its finite mean by m_{n,ε}. Its variance satisfies
```
Var(Q_{n,ε}) = (1/n)∫_{(0,ε]} x² M_n(dx)
             ≤ (ε/√n) m_{n,ε},
m_{n,ε} = (1/√n)∫_{(0,ε]} x M_n(dx).
```
The means must be bounded: otherwise choose a further subsequence with m_{n,ε}→∞. Then relative variance ≤ε/(√n m_{n,ε})→0, so Q_{n,ε}/m_{n,ε}→1 in probability by Chebyshev, contradicting its tightness at c. Bounded means yield variance tending to zero, and Q_{n,ε}→c in probability then implies m_{n,ε}→c.

Every allowed positive scaled jump has size at least x_{n,1}=√n[-log(1−1/n)]. Therefore
```
∫_{(0,ε]} x² M_n(dx)
  ≥ x_{n,1} ∫_{(0,ε]} x M_n(dx)
  = n[-log(1−1/n)] m_{n,ε} → c
```
in the lower-bound sense, since n[-log(1−1/n)]→1. In particular the liminf of the left side is at least c for every such fixed ε. The small-jump covariance criterion of Sato [3], Theorem 8.7, gives the Gaussian component variance A_W of the limit W by
```
A_W = lim_{ε↓0} limsup_n ∫_{0<x≤ε} x² M_n(dx),
```
because the finite-n Gaussian components are zero; equivalently one can take limits along a decreasing sequence of continuity cutoffs. The same characterization holds with corresponding liminf. Taking ε↓0 through cutoffs with no atom gives A_W≥c, as claimed. This argument does not assume that unbounded scaled jumps have uniformly integrable moments; tightness of the compound-Poisson large-jump component, not convergence of its expectation, is the essential point.

## 5. Sharp Gaussian floor for the observed uncovered fraction

Return to the joint convergence established in §3 with W_n=√n(Z_n−c). Both U_n,V_n tend in probability to u. On their common bounded-away-from-zero event,
```
−log U_n + log V_n = −(U_n−V_n)/u + o_P(n^−1/2),
```
by the mean-value theorem and the O_P(n^−1/2) difference. The complement is negligible. Thus along the selected subsequence,
```
L_n = W_n − √n(U_n−V_n)/u + o_P(1)
⇒ W + Normal(0, v(u)/u²),
```
with independent summands. The Gaussian component variance of this convolution is exactly A_W+v(u)/u² by uniqueness of the Lévy triplet. The Lévy measure is that of W and hence positive-jump only. Using A_W≥c and v(u)/u²=(1−u)/u−c gives the asserted sharp bound:
```
A_L ≥ c + (1−u)/u − c = (1−u)/u.
```
This is a bound on the Gaussian component, not merely a second-moment lower bound. It remains meaningful even if the jump law has infinite total variance. Since L is the original subsequential limit, it follows that every weak limit must be SPID with that Gaussian floor. The argument works along any subsequence and with deterministic c_n→c: tightness and Lévy limits depend only on deterministic shifts, while unscaled product still tends to c.

## 6. Attainability, as a consequence of the earlier infinite theorem

Let L be any SPID law with Gaussian component variance at least A_min=(1−u)/u. By its Lévy triplet write L=Y+Normal(0,A_min) with independent summands, where Y is SPID; subtract A_min from the Gaussian component, leaving its drift and positive Lévy jump measure unchanged. Approximate Y by shifted positive-jump compound-Poisson laws
```
Y_j=d_j+∑_{r=1}^{J_j} X_{j,r} ⇒Y,
```
with bounded-off-zero, bounded-above positive-jump intensity, by the classical Lévy truncation and positive infinitesimal centered-jump approximation of the Gaussian used in the intermediate-scale companion. This approximation is direct from Lévy–Khintchine.

Fix j. Let c=−log u>0 and define a nonnegative infinitely divisible random variable
```
T_{n,j}= c+d_j/√n + (1/√n)∑_{r=1}^{J_j}X_{j,r}.
```
Its drift c+d_j/√n is nonnegative for fixed j at large n. The infinite exchangeable theorem of Forsström–Gantert–Steif [1], journal Theorem 4.2(b)/arXiv Theorem 4.5(b), proves that the binary process with conditionally iid uncovered indicators of common success probability P_{n,j}=exp(−T_{n,j}) has a Poisson-union representation of its complement on the countable set. Restrict to [n], discarding empty projected marks, so the finite law is Poisson representable and exchangeable. This is the exact infinite-model prior implication, not a newly claimed construction.

By definition √n(T_{n,j}−c) has law Y_j, and P_{n,j}→u in probability. Conditional on T_{n,j}, n U_n is Binomial(n,P_{n,j}). The binomial characteristic-function CLT, conditionally with P_{n,j}→u in probability, gives √n(U_n−P_{n,j}) ⇒ Normal(0,u(1−u)), asymptotically independent of T's scaled fluctuation. The assertion of independence follows from convergence of the bounded conditional characteristic function to a deterministic limit exactly as in §3; binomial parameters stay near u with probability tending to one and the ordinary bounded-increment characteristic-function expansion applies uniformly there. The log expansion then yields normalized log-uncovered limit Y_j+Normal(0,A_min), independent sum. 

Make j=j(n)→∞ sufficiently slowly, via the same deterministic cutoff/weak metric argument as in the intermediate-scale theorem: choose increasing N_j so the finite construction works for every n≥N_j with fixed j, uncovered fraction is close to u with probability ≥1−1/j, and the bounded-Lipschitz distance to Y_j+Normal(0,A_min) is at most 1/j. For N_j≤n<N_{j+1} use construction j. Since Y_j⇒Y, the limiting law is L. This covers arbitrary SPID L with the Gaussian floor, including infinite jump variance. For varying u_n→u, replace c by c_n=−log u_n in the latent drift; it remains bounded away from zero eventually and the same argument works. Theorem 1 is proved.

## 7. Other scales

For a_n/√n→r∈(0,∞), multiplication by the deterministic factor yields the stated scaled class. For a_n/√n→∞, if the centered a_n-log variables were tight, their products √n/a_n would converge in probability to zero. Consequently the √n-log variables would converge weakly to the deterministic zero law. Theorem 1 excludes this law because (1−u)/u>0 and a degenerate law has Gaussian component zero. This proves no such tight sequence (and the same argument excludes tightness along a divergent subsequence).

The intermediate scale a_n→∞ with a_n/√n→0 has exactly all SPID laws as established in the separate companion. That conclusion's attainability also follows from the infinite exchangeable theorem of [1]. No claim is made here about non-interior uncovered limits u=0 or u=1, nor about exact structure of non-exchangeable finite models.

## 8. References and provisional priority review

[1] M. P. Forsström, N. Gantert and J. E. Steif, Poisson representable processes, Probability Theory and Related Fields 195 (2026), 741–780, DOI 10.1007/s00440-025-01391-8, https://arxiv.org/abs/2401.13412. Journal Theorem 4.2 / arXiv v2 Theorem 4.5 and Lemma 4.6 classify infinite exchangeable sequences via additive infinitely divisible log-uncovered mixing parameters; finite arXiv v2 Theorem 5.1 gives concentration and its first proof step excludes fixed macroscopic mark sizes (p.23), not the Gaussian-component necessity.

[2] V. A. Vatutin and V. G. Mikhailov, Limit theorems for the number of empty cells in an equiprobable scheme for group allocation of particles, Theory of Probability and its Applications 27:4 (1983), 734–743, DOI 10.1137/1127084. Original Russian 1982 edition Teor. Veroyatnost. i Primenen. 27:4, 684–692: https://www.mathnet.ru/php/archive.phtml?jrnid=tvp&option_lang=eng&paperid=2405&wshow=paper. Direct full original text checked: arbitrary deterministic group sizes explicitly in setup p684; Theorem 1 Berry–Esseen for normalized empty count, p685; Lemma 1 real-rooted polynomial and Corollary 5 Poisson-binomial representation pp686–687. This fully covers the conditional occupancy CLT reused in §3.

[3] K.-I. Sato, Lévy Processes and Infinitely Divisible Distributions, Cambridge University Press, 1999, Theorem 8.7 (weak convergence of infinitely divisible laws, Lévy measures off zero, and Gaussian component/small-jump covariance criterion).

The separately reviewed intermediate-scale and critical Curie–Weiss companion gives the slow-scale classification, explicitly crediting He WRS-P001215-v1 for the earlier fixed subcritical Curie–Weiss answer. Direct WRS 12447-paper catalog screening returned six unrelated hits for Poisson union fluctuations (spatial coverage deviations, Wiener sausage, etc.) and zero for Poisson union uncovered fraction Gaussian. Exact FGS primary and He prior were directly inspected. Direct Hexagon 9518-work prior gate for the same source and Poisson union fluctuations had zero; direct Evidence Press 454-release structured index returned zero Poisson-union and spectrally positive infinitely divisible. Additional conventional searches identified the exact occupancy theorem [2] and earlier fixed-size Mikhailov results, all credited. No result found on the precise Gaussian-component floor for arbitrary finite Poisson-union arrays. These searches cannot guarantee priority. No previously known occupancy CLT or infinite-mixture attainability is claimed as new; the new candidate content is the sharp finite-array necessity and consequent exact scale classification.
