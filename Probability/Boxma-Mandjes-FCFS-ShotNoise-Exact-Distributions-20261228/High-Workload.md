# High-workload conditional FCFS shot-noise queue length: exact gamma-stick clock, sharp Poisson log–log law, and regularly varying geometric law

Candidate same program, independent audit needed. No novelty claim for gamma process, Poisson–Dirichlet, subexponential tail theorem or the previously solved unconditional formula.

## Source and scope

Boxma–Mandjes, *Shot-noise queueing models*, Queueing Systems 99 (2021)121–159, DOI10.1007/s11134-021-09708-9, https://pure.tue.nl/ws/portalfiles/portal/190228239/Boxma_Mandjes2021_Article_Shot_noiseQueueingModels.pdf . At the end of Open Problem 2.12 (printed p.132), they specifically request the conditional queue-length distribution at large workload, distinguishing light- and heavy-tailed service requirements. This companion gives an exact conditional representation for exponential requirements at every workload and a Poisson approximation in total variation with additive log–log mean correction and all fixed-power coupling errors tending to zero; for all regularly varying requirement tails (finite mean) it gives the geometric limit in total variation and its independence from scaled workload. This is not a classification of every light/subexponential distribution. The companion parent is the independently audited exact unconditional Poisson-arrival FCFS distributions at Proof.md (12952B SHA7e65487c14dac84b8e931582c1a5187611a7fabc5b217c29031c20dd89ceb4a7). Current indexed repo exact Boxma Mandjes conditional workload shot noise returned no result; latest observed main d6c8135731760e18084c9e6e8c2ad4032939be50, with prior parent still being staged. Direct topical searches for shot-noise conditional queue length, gamma-process Poisson–Dirichlet connection, and actual source returned original paper and no matching solution, provisional rather than exhaustive.

Classical ingredients credited: Kingman's PD construction from gamma PPP and independent total; McCloskey/Perman–Pitman–Yor size-biased GEM; e.g. Pitman, *Poisson–Dirichlet and GEM invariant distributions*, p.506, https://people.eecs.berkeley.edu/~jordan/sail/readings/archive/poisson-dirichlet-and-gem-pitman.pdf ; Embrechts–Goldie–Veraverbeke, *Subexponentiality and infinite divisibility* (1979), DOI10.1007/BF00535504, https://link.springer.com/content/pdf/10.1007/BF00535504.pdf . The contribution is the exact conditional FIFO clock and its queue-specific asymptotics, not these prior probabilistic tools.

## 1. Model and exact exponential conditional law

Work arrival process stationary two-sided homogeneous PPP of rate λ, iid B>0 with E B<∞, service consumed at speed r W, r>0, FCFS (all work devoted to current head). At observation time 0, workload is W=Σ B_i exp(-r A_i) with arrival ages A_i>0; oldest surviving job may be partially served, all younger jobs unserved. Set S_k=Σ_{j≤k}B_j in increasing age. The actual number in system is N=min{k≥1:S_k≥W}, as established in parent by stationarity, FIFO dynamics and threshold crossing. This is not interpreting each exponentially decaying shot as the actual job's residual. Scale requirements by μ when B is exponential of rate μ, and write w=μW henceforth in the exponential case; N unchanged by scale. Set α=λ/r.

Exponential requirements after scaling have unit-exponential B. Transform the underlying PPP from dimensionless ages a=r A and sizes b=B to effective shot x=b e^-a and excess e=b−x. The map is a=log(1+e/x), b=x+e. Jacobian absolute determinant =1/x (differentiate a_x=−e/[x(x+e)], a_e=1/(x+e), b_x=b_e=1). Thus marked intensity α e^-(x+e) dx de/x, x,e>0. The shot sizes x form the classical gamma PPP αe^-x dx/x. Independent of the shots, the excesses are iid Exp(1). Given total w>0, the ranked normalized shot sizes have PD(0,α) independent of w, by classical gamma PPP decomposition. This gives a version of the regular conditional law defined for every w>0, not merely almost every conditioning value.

Set P_j=x_j/w, indexed next in increasing age order. Age a=log(1+e/(wP)). Conditional ranked sizes, this order is the exponential race of independent e/P, with rates P. For countably many positive rates summing to 1, the first minimum is finite Exp(1), independent of which index wins; remaining clocks conditionally independent with same exponential residuals. Inductively, if residual mass R_{j−1} after j−1 picks, the jth spacing in race time is Z_j/R_{j−1} with Z_j iid Exp(1), independent of entire picked order and sizes. This follows by factoring each finite-step conditional distribution into order probability and normalized Exp(1) density. Every fixed original clock eventually picked because its race time finite and the number of clocks earlier than deterministic t has finite mean Σ(1−e^-tP_i)≤t; take integer t covering all clock times. Hence the age ordering is the full size-biased order, whose normalized sizes have the classical GEM(α) law. Write
  X_k=Σ_{j=1}^k L_j,  R_k=e^-X_k,  R_0=1,
where L_j iid Exp(rate α) (remaining stick fractions are iid Beta(α,1)); P_j=R_{j−1}−R_j. The sequence L is independent of Z. Race times T_j=Σ_{i≤j} Z_i/R_{i−1}, ages r A_j=log(1+T_j/w), and original scaled sizes B_j=wP_j+P_j T_j. Therefore
  H_k := Σ_{j≤k}P_j T_j
       = Σ_{i≤k} Z_i(1−R_k/R_{i−1}),
and S_k=w(1−R_k)+H_k. The exact conditional law is
  N(w)=min{k≥1: w R_k≤H_k}.                              (1)
This is valid for all w>0 in the conditional version. S_k increasing, H_k increasing. Since R_k→0 and H_1>0, N finite. The associated entire increasing-age marked process is itself given by the displayed formulas; w and (L,Z) independent.

## 2. High-w sharp Poisson coupling and moments

Let Π(t) be rate-α Poisson counting process with jump times X_k. For w→∞ set
  m=α log w,  t_w=log w−log(α log w)=log(w/m).
For all sufficiently large w, t_w>0. On the coupling just constructed,
  E|N(w)−[1+Π(t_w)]|^p →0 for every fixed p>0.            (2)
In particular d_TV(L(N|μW=w), L(1+Pois(α log w−α log log w−α log α)))→0, and
  E[N|μW=w] = 1+α log w−α log log w−α log α+o(1).
The centered and √(α log w)-normalized N converges to standard normal, with all fixed absolute moments, and Var(N|μW=w)∼α log w.

Proof. Let S'_k=Σ_{i≤k}Z_i and D_k=S'_k−H_k=Σ Z_i exp[-(X_k−X_{i−1})]. For each k, set l=ceil(sqrt k) (k large with l<k). Then
  D_k ≤ e^{-(X_k−X_{k-l})} S'_k + (S'_k−S'_{k-l}).
Indeed for i≤k−l, X_{i−1}≤X_{k−l}; remaining terms bounded by corresponding Z sums. Gamma Chernoff bounds yield, outside probability ≤C exp(-c sqrt k), X_k−X_{k-l}≥l/(2α), S'_k≤2k, S'_k−S'_{k-l}≤2l. Hence D_k≤3l for all sufficiently large k on this event. Similarly |S'_k−k|≤k^{3/4} except ≤C exp(-c sqrt k). Thus H_k=k+O(k^{3/4}) outside this error, with fixed constants depending only on α.

Use integer k_−=floor(m−m^{3/4}) and k_+=ceil(m+m^{3/4}); for large w both positive. With failure probability C exp(-c sqrt m), H_{k±}=m+O(m^{3/4}), so by monotonicity, uniformly k_−≤k≤k_+, |log(H_k/m)|≤C m^{-1/4}=δ_m. Independently of any dependence between events, gamma Chernoff bounds for X_{k±} of mean k±/α show, except probability C exp(-c sqrt m), that X_{k_−}< t_w−δ_m and X_{k_+}> t_w+δ_m: the mean gaps order m^{3/4}, far larger than log m and δ_m; variance order m. Union bound yields good event G.

On G, the crossing (1) happens inside this interval, and the first crossing is bracketed by the first Poisson arrival indices strictly beyond t_w−δ_m and t_w+δ_m. For deterministic t_w±δ_m, equality probability zero. Hence
  |N(w)−1−Π(t_w)| ≤ Π(t_w+δ_m)−Π(t_w−δ_m) on G,
a Poisson increment of mean 2αδ_m→0. This bound holds without independence from G. Its all fixed positive moments tend zero by elementary Poisson series.

On G^c use a global pathwise bound: H_k≥Z_1(1−R_k). It follows that N(w)≤1+Π(log(1+w/Z_1)) a.s. (exact equality at threshold has probability zero conditional Z_1, since X times continuous independent Z). Conditional Z_1, this upper variable is a shifted Poisson with indicated time independent of Π. Since log(1+w/Z_1)≤log(1+w)+log(1+1/Z_1), and Exp1 has finite all moments of the latter logarithm, E N(w)^q=O((log w)^q) for fixed q>0 as w→∞. The same bound holds for 1+Π(t_w). Cauchy–Schwarz bounds E[|N−1−Π(t_w)|^p;G^c] by O((log w)^p) sqrt(P(G^c)), tending zero. This proves (2), including mean and variance/CLT all fixed absolute moments by ordinary Poisson limit and moment convergence. The exact coupling establishes sharper centering than LLN and CLT alone.

## 3. Conditioning on workload exceeding threshold in exponential case

Write threshold x in original units, w_x=μ x. Gamma(α,1) workload μW independent of the conditional constructing sequences. Conditional μW>w_x, the excess μ(W−x) converges in distribution and all fixed positive moments to Exp1 by the gamma density:
  P(μW>w_x+z)/P(μW>w_x)→e^-z,
and for w_x≥1 sufficiently large the incomplete gamma integral ratio bounded Ce^-z(1+z)^{|α−1|}, all z≥0. Consequently t_{μW}−t_{w_x}→0 in all fixed positive moments conditionally, since t'(w)=(1−1/log w)/w≤1/w for large w. For any sequence w_x→∞, error (2) uniform over all w≥w_x by definition of its limit; integrating conditional workload thus again yields (2) with random t_{μW}. Using same Π independent of W, replace t_{μW} by t_{w_x} with all fixed coupling errors tending zero: for random length Δ≥0 independent of Π, increment has Poisson law conditional Δ, and EΔ^p→0 for every p. Hence
  L(N|W>x) is TV-close to 1+Pois(α log(μx)−α log log(μx)−α log α),
  E[N|W>x]=1+α log(μx)−α log log(μx)−α log α+o(1),
same normalized CLT and moments. Moreover the coupled approximating Poisson count is independent of conditional workload excess, so joint normalized Gaussian and Exp1 excess limit independent.

## 4. Regularly varying service requirements: high-load geometric law

Now unscaled B>0 with tail bar F_B(x) regularly varying of exponent −ν, ν>0, and E B<∞ (allows ν=1 with integrable slowly varying multiplier; automatically for ν>1). Keep α=λ/r. Then
  L(N|W>x) → Geo_1(ν/(ν+α)) in total variation,           (3)
where Geo_1(p) denotes on {1,2,...} with mass p(1−p)^{k−1}. Jointly under W>x,
  (N,W/x) ⇒ (G,V)
where G as above and V standard Pareto exponent ν on [1,∞), independent. No claim of convergence of high-order unbounded moments for this broad class.

Proof. Effective shots x_i=B_i exp(-a_i), a_i=r A_i, form PPP on ages and sizes with tail intensity
  Λ((x,∞))=α∫_0∞ bar F_B(xe^a) da
          =α∫_x∞ bar F_B(z) dz/z
          ∼ (α/ν)bar F_B(x)
by Karamata. The workload sum is a positive infinitely divisible law with this Lévy measure and no drift, since ∫(1∧u)Λ(du)<∞ by E W<∞. Lévy measure's normalized tail above 1 is regularly varying and hence subexponential; the Embrechts–Goldie–Veraverbeke 1979 theorem gives P(W>x)∼Λ((x,∞)). This credits the standard one-large-jump tail (source Eqs.25–26 in its narrower noninteger finite-mean regime). Since {max x_i>x}⊂{W>x} and P(max x_i>x)=1−e^-Λ∼Λ, conditional on W>x there is at least one such shot with probability→1, and there is exactly one except probability O(Λ^2)/P(W>x)→0. Conditioning on exactly one such shot is therefore asymptotically equivalent in TV to conditioning on W>x for the whole configuration.

The one large shot has normalized mark law (a,b) distributed according to intensity conditional b e^-a>x, and is independent of the truncated-background PPP with all x_i≤x. Couple that background to a full stationary marked PPP independent of the inserted large shot, by adding its complementary above-x PPP; probability discrepancy at most 1−e^-Λ→0. This derives the actual conditional background independence, not merely a distributional approximation to W. Under the large-shot law, for u≥1 and a≥0,
  P(x_*/x>u, a_*>a)
      = [α∫_a∞bar F_B(xu e^v)dv]/Λ((x,∞))
      →u^-ν e^-ν a
via Karamata with lower limit xu e^a. Thus (x_*/x,a_*) jointly tends independent (Pareto ν, Exp ν). In particular a_* tight and bounded away from 0 in probability in the sense lim_{ε↓0}limsup P(a_*≤ε)=0. The large original size b_*=x_*e^{a_*}, with excess b_*−x_*=(e^{a_*}−1)x_*→∞ in probability: for any fixed M, P(excess≤M)≤P(a_*≤log(1+M/x))→0.

In the coupled background, full background workload W_bg is finite a.s. and independent of the large shot. Let M_* be the number of younger arrivals (a_i<a_*), and S_y be their full original sizes. Both tight as a_* tight and finite number of marks in bounded age interval, with finite values a.s. No moment assumption beyond finite mark values is needed here. Thus with probability→1,
  W=x_*+W_bg > S_y,
  W≤ S_y+b_*,
since x_*>x dominates S_y and excess b_*−x_* dominates W_bg. By exact FIFO threshold, on these two events N=M_*+1. Conditional a_*, M_* Poisson(α a_*) in full background independent of x_*. As a_*⇒Exp ν, point probabilities of M_* converge by bounded continuous mixing, hence integer distribution converges in TV; explicit integral ν/(ν+α)(α/(ν+α))^k. Joint independence from x_*/x follows from asymptotic independent age and Pareto marks and the same conditional Poisson kernel. Finally W/x−x_*/x=W_bg/x→0, so the theorem follows after restoring original conditioning via TV. This proof remains valid for atoms in B and any slowly varying factors in the regularly varying tail.

## 5. Boundaries

The exponential result is exact for every workload via selected conditional version and has sharp conditional Poisson parameter including the log–log correction. The regularly varying finite-mean result gives a fundamentally different tight geometric law, rather than logarithmic growth. General light tails or all subexponential service laws are not claimed, and no first-use claim for PD or subexponential prior. The asymptotic conditional queue-length question of source is answered in these two principal families; arbitrary intermediate/service-tail classes remain open. 
