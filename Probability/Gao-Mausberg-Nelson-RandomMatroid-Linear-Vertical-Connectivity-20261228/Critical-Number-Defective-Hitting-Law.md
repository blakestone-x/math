# Critical-number hitting times with killing by a zero column: exact Gumbel–gamma transition

Internally audited companion, distinct from [the linear vertical-connectivity theorem](README.md). External priority remains provisional.

## 1. Source and prior

Gao–Mausberg–Nelson, *Evolution of random representable matroids: minors, circuits, connectivity and the critical number*, arXiv2404.17024v1 §1.4 Thm20 and Remark21, https://arxiv.org/html/2404.17024v1; final JCTB181 (Nov2026) 62–94 DOI10.1016/j.jctb.2026.07.004, https://www.sciencedirect.com/science/article/pii/S0095895626000444. The **published** Remark21 explicitly states that their all-k asymptotic cannot extend beyond k≤n−log_q n−log_q log n−ω(1) as a whp finite hitting law, since zero columns occur before the finite critical-number hit with nonvanishing probability. The published §1.4 defines critical number infinity in the presence of a zero column and hitting time infinity when skipped. This is not an error in the final source. The older preprint's last coupon-collection sentence is different. The new target is the exact defective distribution and conditional finite-hit law, even when finite hits are exponentially rare. The loop-free process is considered separately, not substituted silently.

Prior: W. Kordecki, *Maximal full subspaces in random projective spaces—thresholds and Poisson approximation*, Random Struct. Alg. 6 (1995) 297–307, https://doi.org/10.1002/rsa.3240060216; direct publisher abstract https://onlinelibrary.wiley.com/doi/abs/10.1002/rsa.3240060216. It discusses Poisson approximation for small-rank full projective flats, so the corresponding fixed-rank vacancy Poisson/Gumbel result is treated as prior or prior-derived; full theorem not accessible from the current publisher index. Kelly–Oxley 1982 projective model, Chen–Greenhill 2021 general finite-field substructure thresholds, and classical Stein–Chen/Janson bounds are relevant prior. Self-contained below gives uniform growing r=O(log n) and exponential moment control sufficient for the rare zero-race normalization. No new general Poisson method. Direct exact term searches for critical number zero/Gumbel did not identify this defective law; further priority review essential.

## 2. Statements

Fix prime power q. Let iid uniform F_q^n vectors be drawn at integer steps. Critical number χ(M) is least number of linear forms which jointly do not all vanish on any column, infinity if any zero column. If no zero, χ≤k iff there is an r=n−k dimensional linear subspace avoiding all columns, i.e. a completely vacant projective (r−1)-flat. Let τ be the first time χ=k+1, infinity if it never occurs. A nonzero column increases χ by at most one: append a linear form nonzero on that column to any previous distinguishing list. A zero makes χ=∞ forever. Thus finite hit occurs exactly when the vacant-flat extinction precedes the first zero.

Write
N=[n]_q=(q^n−1)/(q−1), s=[r]_q=(q^r−1)/(q−1), G=Gaussian binomial(n,r)_q,
a=1/(q^r−1), b=(q^n/(q^r−1)) log G.
Here r=n−k≥1.

**Theorem.** For any prescribed sequence 1≤r≤C log n with fixed C<∞,
P(τ<∞)=(1+o(1))G^{-a}Γ(1+a).
Conditional on τ<∞, the normalized marked hit X=(q^r−1)τ/q^n−log G is asymptotically the tilted Gumbel law with density exp(−a x) exp(−x−e^{−x})/Γ(1+a). Precisely, the CDF difference from that moving reference tends uniformly to zero; equivalently exp(−X) converges weakly along every subsequence where a→a_* to Gamma(1+a_*, rate 1). This includes r fixed, when success is exponentially rare in n, and r→∞, where tilt tends to zero.

For the loop-free iid process, projects are drawn uniformly on PG(n−1,q) with replacement. Let J be the first step that there is no completely vacant r-flat. Then
(s/N)J−log G ⇒ standard Gumbel.
In particular J~(N/s)log G in probability. This is the finite comparison clock, not the killed clock.

For all r in the displayed logarithmic range let c_n=a log G. If c_n→c∈[0,∞), then actual τ/q^n in the compactified halfline [0,∞] converges to c with mass e^{−c} and ∞ with mass 1−e^{−c}. If c_n→∞ then P(τ=∞)→1, but the displayed exact small-success asymptotic and conditional hitting law still apply. For bounded c_n, necessarily r→∞, so Γ(1+a)→1. The case c=0 is success whp but the nontrivial clock scale remains b.

For r>2 log_q n, source Thm20 already gives finite τ asymptotic −k(n−k)log q/log(1−q^{−k}) with high probability (all k≥1), and this is also the loop-free asymptotic by coupling before the first zero. It follows that the combined source and theorem here classify finite versus infinite and the finite leading clock for every prescribed k=1,…,n−1; no claim of new Gumbel in the earlier sparse-selection regime.

## 3. Independent projective coupon clocks

Poissonize drawing at total rate 1. Each projective point receives independent Poisson arrivals at rate (q−1)/q^n, and the zero vector independent arrivals at rate 1/q^n, by standard Poisson splitting. Let T be the first continuous time all r-flats have at least one hit, ignoring zero arrivals. Let Z∼Exp(rate q^{−n}) independent, the first zero time. Success is T<Z, with no ties almost surely, and its probability is E e^{−T/q^n}. At time t, each projective point is vacant independently with probability p=e^{−(q−1)t/q^n}. The event T≤t is precisely that the number W of all-vacant r-flats is zero. Its mean is λ=G p^s.

Let x=(q^r−1)t/q^n−log G, so λ=e^{−x}. For fixed x and n large t>0. Define X_T=(q^r−1)T/q^n−log G.

## 4. Uniform vacancy Poisson approximation on logarithmic ranks

The Gaussian subspace count obeys q^{r(n−r)}≤G≤C_q q^{r(n−r)}, from exact product and finite C_q=∏_{i≥1}(1−q^{-i})^{-1}. For an independently uniformly chosen r-flat V and fixed r-flat U, the probability that dim(U∩V)≥j, for 1≤j≤r, is at most
C_q^2 q^{−j(n−2r+j)}.
Indeed enumerate j-subspaces W⊂U in at most C_q q^{j(r−j)} ways, and use P(W⊂V)=[n−j choose r−j]_q/[n choose r]_q≤C_q q^{-j(n−r)}. No need to count exact overlaps. A pair of vacancy events is independent if its subspaces have intersection dimension zero; more strongly each indicator is independent of the full collection of indicators for flats disjoint from it in projective points, because the underlying point vacancies are jointly independent. Thus the usual dependency-graph Stein–Chen bound uses b1 over possibly dependent pairs including themselves, and b2 over distinct overlapping pairs, with b1≤λ² C_q² q^{−(n−2r+1)}. For intersection dimension j, joint probability is p^{2s−s_j}, s_j=[j]_q. Consequently
b2 ≤ C_q² λ² Σ_{j=1}^{r−1} q^{-j(n−2r+j)} p^{-s_j}.
For r=1 the sum is empty. When r≥2 and 1≤j<r, by convexity of q^x−1 the ratio (q^x−1)/x increases, so
(r/j) s_j/s ≤ r/(r−1)×(q^{r−1}−1)/(q^r−1) ≤3/4.
For r=2 the RHS≤2/3; for r≥3 use r/(r−1)≤3/2, remaining ratio<1/q≤1/2. Therefore p^{-s_j}=exp((s_j/s)(log G+x))≤C_x q^{(3/4)jn} for fixed x. Since r=O(log n), the sum is ≤C_x q^{-cn} with some c>0 uniformly. Thus b1+b2→0 at each fixed x, and W⇒Poisson(e^{-x}) by the standard dependency-graph Poisson approximation (e.g. Arratia–Goldstein–Gordon theorem). In particular P(X_T≤x)→exp(−e^{-x}), the standard Gumbel CDF.

This proof is uniform for fixed C and all r≤C log n. For each such sequence log G→∞. It also proves J concentration/Gumbel in §6 independently of external small-rank prior.

## 5. Uniform left-tail estimate and exact rare race

Weak Gumbel convergence alone cannot justify relative probability asymptotics for exponentially rare success. We use a uniform integrability estimate.

For any u∈[0,log G], put x=−u. Then λ=e^u and the same b2/λ² bound as §4 holds uniformly because p^{-s_j}=exp((s_j/s)(log G−u)) is at most its value at u=0. Hence Δ, the sum of joint probabilities over distinct dependent pairs used in Janson's inequality (ordered/unordered factors irrelevant), is at most C λ² q^{-cn}, uniformly u. Janson's standard no-occurrence bound for increasing events of independent Bernoulli variables gives
P(W=0)≤exp(−λ²/(2(λ+Δ)))≤exp(−c' min(e^u,q^{cn})),
possibly decreasing constants. Here vacancy is the Bernoulli success variable; each flat event requires all its points successful. For r=1 the events are independent and the same bound holds directly. If u>log G then t<0 so P(X_T≤−u)=0. This uses merely the model's independent vacancies and exact pair overlaps; no hidden Poisson lower-tail relative error.

Since log G=O(n log n), these estimates show that e^{-A X_T} is uniformly integrable for every fixed finite A>0. Indeed for the left part integrate A e^{Au}P(X_T<−u) du from a large fixed cutoff to log G; below cn log q use e^{−c'e^u}, above use e^{−c'q^{cn}} times e^{A O(n log n)}, negligible. Right part of e^{-A X_T}≤1. In particular for moving a=1/(q^r−1)∈(0,1] and any bounded continuous f,
E[f(X_T)e^{-a X_T}] − ∫ f(x)e^{-a x} e^{-x−e^{-x}} dx →0.
Proof by subsequences: extract a→a_*∈[0,1], use uniform integrability (choose A>1) and weak convergence. This yields moving parameter statement. The integral at f=1 is Γ(1+a) (substitute z=e^{-x}). It is bounded away from zero for a∈[0,1].

Now E e^{−T/q^n}=G^{-a} E e^{-a X_T}, hence
P(T<Z)=(1+o(1)) G^{-a} Γ(1+a).
Conditional on T<Z, the law is proportional to e^{-a X_T}; thus X_T has the asserted moving tilted Gumbel asymptotic, and all fixed bounded continuous tests converge along every subsequence of a. The moving tilted densities tend weakly (in fact in L1 by dominated convergence) when a converges; their CDFs are continuous, so the sup CDF error tends to zero by standard weak-to-uniform CDF convergence and subsequence contradiction. The finite mass and tilt are therefore valid even when success tends exponentially to zero. No relative error is taken after ignoring zero columns.

## 6. Returning to literal discrete times, including rare conditional success

Nonzero total arrival rate is p_n=1−q^{-n}. Their projected marks form the loop-free iid sequence; interarrival times iid Exp(p_n) independent of marks and hence independent of J, the mark stopping index. Conditional on J, T is Gamma(shape J, rate p_n). Since exactly the first J marks are required, given J the success weight is E e^{-T/q^n}=p_n^J. More precisely, conditional on both J and success (T<Z), T is Gamma(J, rate p_n+q^{-n}=1), by multiplying its density by e^{-T/q^n}. On success there have been no zero draws, so actual discrete τ=J.

We justify replacing T by J under this rare conditioning without comparing unconditioned exceptional probabilities to the tiny success probability. The conditional tilted Gumbel law implies T=O_P(b) conditional on success, where b=(q^n/(q^r−1))log G→∞ uniformly (r=O(log n)). For any large K, J≥Kb implies P(T<J/2 |J,success)≤e^{-cJ} for absolute c>0 by the Gamma(J,1) Chernoff bound. Hence J=O_P(b) conditional on success: bound P(J>Kb) by P(T>Kb/2)+e^{-cKb}. On J≤Kb, conditional variance of T−J equals J≤Kb and mean zero. Thus by Chebyshev and then K→∞, 
(q^r−1)|T−J|/q^n→0 in conditional probability,
because ((q^r−1)/q^n)^2 b = ((q^r−1)/q^n) log G→0. Slutsky gives the exact asserted tilted Gumbel distribution for actual τ, not merely continuous time.

For the loop-free process without killing, T conditional J is Gamma(J,p_n), so the same argument gives J=O_P(b) and (q^r−1)|T−J/p_n|/q^n→0 in probability. Then (s/N)J−log G has standard Gumbel limit, since s/N=(q^r−1)/(q^n−1)=(q^r−1)/(q^n p_n). This proves the loop-free law.

If c_n=a log G→c finite, then r→∞ (if r bounded then log G grows linearly and c_n→∞); conditional a X→0, so τ/q^n=c_n+a X→c given success. Together with success mass this proves the compactified defect statement. If c_n→∞, success mass tends zero. All assertions follow.

## 7. Across all r and prior boundary

For r>2 log_q n, the exact final source condition r≥log_q n+log_q log n+ω(1) holds. The source theorem concentration is on time −k r log q/log(1−q^{-k}). This time divided by q^n tends to zero: use −log(1−q^{-k})≥q^{-k}, so ratio ≤kr log q/q^r≤n² log q/q^r, and more sharply kr≤nr and r q^{-r} decreases past constant r, giving ≤O(log n/n) for r>2log_q n. Therefore a coupling to the loop-free process by removing zero marks changes the source hitting time with probability o(1). For every n either r≤2log_q n (this theorem) or larger (source prior); stitching along subsequences yields the complete leading-time and killing classification for all k. The source Theorem20 already covers overlapping growing-r regime when a log G→0; we explicitly credit it. The nontrivial added formula is the exact probability of finite hit and the gamma-tilted conditional distribution, including the rare fixed-r endpoint.

The proof uses Kordecki 1995-style vacancy counts and standard Poisson/Janson inequalities as prior, plus exact independent zero competition and uniform exponential UI. A fixed-rank Gumbel is not presented as newly discovered. Independent cold mathematical audit and separate coordinating reconstruction passed; the published Remark 21 zero-column observation was also independently verified. Kordecki’s full paper remains inaccessible, and the fixed-rank vacancy result is treated as prior or prior-derived. External review and priority remain provisional. No extra named open-question count for this same-source companion. 
