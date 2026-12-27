# Sharp average-error local-expert counts: integer phases, Poisson transitions and dense optimization

Candidate mathematical companion, 27 December 2026. Independent audit required. **Not a new named open-problem count.** This strengthens the already-public order theorem, not a claim of the first log-gap resolution.

## 1. Exact scope and priority

Source S. Ahn, A. Özgür, M. Pilanci, Global Multiclass Classification and Dataset Construction via Heterogeneous Local Experts, IEEE JSAIT 1(3), 870–883 (2020), DOI 10.1109/JSAIT.2020.3041804, https://arxiv.org/pdf/2005.10848 v3 5 Jan2021. Section II-B assumes perfect in-scope classification, uniformly random out-of-scope prediction, conditionally independent outputs given uniformly distributed true class, and its footnote 1 distinguishes experts by distinct class sets. §III question4 and Thms4–5 pp13–14 ask the stochastic scaling. The explicit adversarial log-gap conjecture is prior-derived through standard covering designs and is not our new result.

**Mandatory internal prior:** repository at dbc3fdf858f21193494dce3e96d3db28e125c7ba, exact source manuscript https://github.com/blakestone-x/math/blob/dbc3fdf858f21193494dce3e96d3db28e125c7ba/Computer-Science/Ahn-Ozgur-Pilanci-Heterogeneous-Experts-Deterministic-Classifier-Counts-20261226/manuscript.md proves deterministic sharp order for adversarial and stochastic cases, using elementary balanced distinct uniform set families, survivor union bounds and source Fano lower bound. It explicitly does not assert asymptotic constants. We build on that order result, extending it to exact optimal leading coefficients for fixed average error under every sublinear size regime and a finite optimization for dense sizes. The balanced-set technique is itself classical, Baranyai (1975). The sibling's theorem on maximum conditional error is stronger as to worst-class error; we instead optimize fixed *average* error and allow deliberately untreated classes.

Conventional exact title/author plus asymptotics/Poisson/partition searches and domain-specific searches did not locate the exact phase theorem. Direct specialist search URLs aixiv.online/search?q=heterogeneous+local+experts and lefttosolve.com/search?q=heterogeneous+local+experts were not accessible by web tool; no comprehensive registry/priority certification claimed. Exact repository source ID search FOUND the predecessor above after name-based query missed it; compared full proof before freeze. This is explicitly same program. No claim regarding actual trained classifiers, nonuniform noise, correlation or errors on familiar classes.

## 2. Model and theorem

There are K classes, m distinct subsets E_i of [K], each of size R, 2<=R<=K. True class z is uniform over [K]. Conditional on z, the outputs Y_i are independent, with Y_i=z if z∈E_i, and otherwise uniform in E_i. Let M(K,R,ε) be the minimum m for average error at most ε∈(0,1), fixed as K→∞. All asymptotic statements below use this exact equal-size, distinct-subset, source noise model. The decoder is arbitrary; Bayes likelihood maximization is optimal.

Write s=1−ε. The sublinear regime R=o(K) has three phases, together covering all sequences after subsequences:

**A. Diverging degree scale:** if log K/log R→∞,
\[
 M(K,R,\epsilon)\sim s\,\frac K R\,\frac{\log K}{\log R}.
\]

**B. Away from integer critical ratios:** for fixed integer d≥2, if R^(d−1)/K→0 and R^d/K→∞, then
\[
 (R/K) M(K,R,\epsilon)\to ds.
\]
This includes R=K^{α+o(1)} with 1/d<α<1/(d−1), and extends to the adjacent logarithmic regimes.

**C. Integer Poisson crossover:** for fixed integer k≥2 and R^k/K→λ∈(0,∞), set g(x)=λ(1−e^(−x/λ)). Then
\[
 (R/K)M(K,R,\epsilon)\to
 V_{k,\lambda}(s)=\min\{kx+(k+1)y:\ x,y\ge0,\ x+y\le1,\ g(x)+y\ge s\}.
\]
The optimizer is explicit. Put x_0=λ log(1+1/k), let x_s be the root g(x_s)=s if it exists on [0,1] (else use +∞), and x_e be the root x_e−g(x_e)=1−s if it exists on [0,1] (else +∞). Then
\[
 x_*=\min\{x_0,x_s,x_e,1\},\qquad y_*=s−g(x_*).
\]
In particular loss from degree exactly k is a genuine Poisson occupancy profile, not a constant derived merely from Fano. No sharp finite-count statement is intended.

**D. Dense sizes:** if R/K→ρ∈(0,1), for each fixed integer m≥1, the optimal average *success* with m experts converges to
\[
 F_m(\rho)=
 \max \left\{y+\rho\left[1-\prod_{i=1}^m(1-a_i/\rho)\right]:
 \ 0\le y\le1,\ \max(0,\rho-y)\le a_i\le\rho,\
 y+\sum_i a_i\le1,\ \sum_i(\rho-a_i)\ge2y\right\}.
\]
For m=0 put F_0=0. Here y represents fraction of classes in at least two experts, a_i the fraction in exactly expert i. This is an explicit compact finite optimization, reducible to one scalar y: for eligible y let l=max(0,ρ−y), A=min(1−y,mρ−2y). Feasibility is A≥m l. Maximize the singleton sum to A, then set as many a_i as possible at ρ, others at l except at most one intermediate. That minimizes the product and yields F_m from a one-dimensional piecewise polynomial optimization. When l=ρ (y=0), feasibility forces all a_i=ρ and no exception. The optimum is symmetric in row indices.

Consequently if F_{m−1}(ρ)<s<F_m(ρ), eventually M(K,R,ε)=m. More generally any m with F_m(ρ)<s is eventually inadequate, and F_m(ρ)>s is eventually adequate; no exact decision at equality. For ρ=1, one expert suffices eventually at fixed ε (success≥R/K), even when R<K. The fixed-m sequence F_m is nondecreasing: finite problem can add distinct experts since their number available diverges as ρ∈(0,1); our limiting theorem transfers monotonicity. A finite adequate m with strict slack always exists, e.g. the prior grouped pair cover gives O((K/R)^2) experts and zero error, with a uniform finite bound on count. This also provides a bounded upper estimate for M in the dense regime.

We now prove these claims.

## 3. Exact likelihood/reference formula and elementary construction

Let d_z=number of experts containing z. Introduce a single common reference probability Q on all output vectors: coordinates Y_i independent uniform on E_i, with no conditioning on a true class. Let S_z be the set of vectors consistent with all in-scope outputs for class z, i.e. Y_i=z for every i such that z∈E_i. The source conditional law has exact density R^{d_z} 1_{S_z} with respect to Q. Hence for uniform prior and any fixed family of experts the optimal success is
\[
 P_{\rm suc}=\frac1K\,E_Q\left[\max_{z\in[K]} R^{d_z}1_{S_z}\right].       \tag{1}
\]
Choose a maximizer, with arbitrary ties. If all likelihoods zero, output arbitrary; such transcripts have zero probability under true mixture. This is the standard Bayes formula, specialized to the exact model.

Two basic facts:
- Q(S_z)=R^(−d_z). If distinct z,w share any expert, S_z∩S_w=empty; otherwise the events depend on disjoint Q coordinates and are independent. For a tuple of classes with pairwise no shared expert, the full intersection probability is the product.
- Conditional on actual true z, a false candidate w sharing an expert with z is inconsistent, otherwise its probability of consistency is R^(−d_w). This is exactly the prior survivor argument. It implies for any group of classes all degree D, the chance of a consistent false class within that group given z is at most its size times R^(−D).

We give a simple explicit alternative to the predecessor's balanced construction, only on a multiple of R active classes. Suppose N=qR, q≥D≥1. Label N active classes by (g,h), g∈[R], h∈Z/qZ. For rounds j=0,...,D−1 and h∈Z/qZ choose the block
\[
 E_{j,h}=\{(g,h+j\,1_{g=2}):1\le g\le R\}.
\]
This has exactly R elements and each round is a partition. Blocks are distinct across all rounds: group1 coordinate identifies h and group2 identifies j (R≥2 and j<q). Every active label has degree D, and the other labels can be entirely absent. Number of experts qD=(N/R)D. If two disjoint active groups are constructed separately, no subsets coincide across groups; each expert size exactly R. With one group, a decoder restricted to the active group has conditional error at most N R^(−D) for every active true class. Since we optimize average error, unserved labels may be ignored. In all sublinear cases used below, if N is a fixed positive fraction of K then q=N/R→∞, so q≥D eventually for fixed D. In case A, D=O(log K/log R)=K^{o(1)} and K/R=K^{1−o(1)}, so also q≥D.

## 4. Proofs of A and B

In case A, source Thm4 lower bound is
\[
 M\ge (K/R)\{s\log K-\log 2\}/\log R.
\]
For completeness H(Y)≤m log R and H(Y|Z)=m(1−R/K)log R, using conditional independence; Fano yields I(Z;Y)≥s log K−log2. Thus the limiting normalized lower bound constant is s. Fix δ∈(0,ε). Choose an active group of size N=R floor((s+δ)K/R), so N/K→s+δ, and take D=ceil(log(K/δ')/log R), δ'>0 sufficiently small depending on δ that (s+δ)(1−δ')>s. The group decoder gives actual success ≥(N/K)(1−δ') and succeeds on target eventually. Since D/(log K/log R)→1, cost normalized tends s+δ. Send δ down0. Both bounds prove A. This average-error sharp constant is not the predecessor's worst-class guarantee.

In case B the upper bound is same construction with D=d and fixed active fraction s+δ, because K/R^d→0. For lower bound decompose max inside (1) into low degree d_z≤d−1 and high degree d_z≥d. Low maximum bounded R^{d−1}, contributing at most R^{d−1}/K=o(1). By max≤sum, total high contribution bounded #(high classes)/K, since E_Q R^{d_z}1_{S_z}=1 exactly. Thus success≥s requires high fraction≥s−o(1). Sum of degrees is mR, at least d times high count, proving liminf (R/K)M≥ds. 

These phases plus C exhaust sublinear regimes in subsequential sense: any sequence with log_R K bounded has subsequence tending a finite L≥1. If L noninteger, use B with d=ceil L. If L is integer k≥2, pass further so R^k/K tends 0,∞ or a positive finite λ. In zero or infinite cases use B with d=k+1 or k respectively; adjacent powers have the needed opposite inequalities because R→∞. At L=1 and R=o(K), R/K→0 and R²/K→∞, so B with d=2. If log_R K unbounded, pass to divergence and A. No fixed oscillatory coefficients asserted beyond these subsequential criteria.

## 5. Proof of C: Poisson profile uniform in the whole design

Let n_k be number of classes with degree precisely k, and suppose along a subsequence n_k/K→x∈[0,1]. Under Q define
\[
 U_k=\sum_{z:d_z=k}1_{S_z}.
\]
We show U_k⇒Poi(x/λ) for every design sequence, even if other class degrees are enormous.

For fixed integer h≥1, expand factorial moment over ordered h distinct degree-k classes. An ordered tuple in which some pair shares an expert has product support indicator identically zero. The number of such bad ordered tuples is at most C_h n_k k(R−1)K^{h−2} for h≥2: choose conflicting positions, choose first class, and its at most k(R−1) neighbors in its k experts, then arbitrary other classes. For all remaining tuples, the expert-coordinate sets are pairwise disjoint, so the intersection probability is exactly R^(−kh). Hence
\[
 E_Q(U_k)_h=(n_k)_h R^{-kh}+O_h(K^{h-1}R\,R^{-kh}).
\]
With R^k/K→λ this error O(R/K) tends zero; h=1 exact. This works also x=0. All factorial moments tend (x/λ)^h, and the elementary Poisson factorial-moment theorem yields stated convergence (or apply finite alternating Bonferroni inequalities at 0 and send order→∞). In particular
\[
 P_Q(U_k>0)\to1-e^{-x/\lambda}.                              \tag{2}
\]
No local independence beyond independent coordinate outputs of Q has been presumed. In particular clustered supports sharing experts are *mutually exclusive*, not positively dependent.

For a general family, let y_K be fraction of classes degree at least k+1. Their contribution under (1) is at most y_K, by max≤sum. The lower degrees d<k contribute ≤R^{k−1}/K=o(1). Exactly degree-k classes contribute at most (R^k/K)P_Q(U_k>0), which tends g(x) by (2). Pass to any subsequence of optimal designs for which x,y_K→x,y. These quantities are in compact simplex x+y≤1. Success≥s implies g(x)+y≥s; total degree gives mR/K≥kx+(k+1)y_K with x replaced by current n_k/K. Hence liminf at least V. A bounded limsup exists by the degree-k+1 construction covering almost all labels, as K/R^{k+1}→0. 

For upper choose any x,y≥0 with x+y≤1 and g(x)+y>s. Construct disjoint groups of sizes N_k=R floor(xK/R) and N_{k+1}=R floor(yK/R), with degrees k and k+1 respectively. If a fraction zero omit its group. Their degrees exact and other classes degree zero. Each positive group eventually has enough q for its rounds. Under Q, probability that ANY degree-k+1 class is consistent is at most K R^{−k−1}→0. On the complement, whenever U_k>0, the max is R^k. Thus degree-k success contribution is
\[
 \frac{R^k}{K}P_Q(U_k>0,\ \text{no degree-}k+1\text{ survivor})\to g(x).
\]
For any actual true high class, degree k+1, union bound on other high survivors ≤K/R^{k+1}=o(1); if none survives it is selected uniquely by likelihood (all lower degrees smaller). Hence contribution of high classes tends y. The sum of these two contributions is legitimate by partitioning transcripts according to whether high likelihood exists: integrating max over high-survivor transcripts equals total high-class probability of correct MAP decoding under the uniform prior. Degree-zero residual contributes at most 1/K. This proves success tends g(x)+y. Cost (R/K)m→kx+(k+1)y. To obtain strict slack at a minimizing point, take convex mixture of its (x,y) with (0,1) by tiny positive parameter; g is concave and g(0)+1=1>s, so new feasible tuple has success>s, cost tends optimum as parameter down0. Therefore limsup≤V.

For explicit formula, at minimizer y=max(0,s−g(x)). If g(x)>s then reducing x to root g(x)=s weakly improves feasibility and strictly reduces cost, so restrict g(x)≤s. Constraint x+y≤1 becomes x−g(x)≤1−s. Both g(x) and x−g(x) nondecreasing on [0,1], the latter strictly increasing for x>0. Thus feasible x form the interval [0,min(1,x_s,x_e)] with the convention above. On it cost = (k+1)s+kx−(k+1)g(x), derivative k−(k+1)e^(−x/λ) strictly increasing, vanishes at x_0. The minimizer is the claimed clipped x_0. This proves C.

## 6. Dense fixed expert count characterization

Let R/K→ρ∈(0,1), fixed m. For a given family, denote y_K fraction of classes belonging to at least two experts, and a_{i,K} fraction belonging only to E_i. Then each row's high-membership fraction is h_{i,K}=R/K−a_{i,K}, necessarily in [0,y_K]. Summing the high degree incidences gives Σ h_{i,K}≥2y_K, and total classes imply y_K+Σ a_{i,K}≤1. Taking subsequences yields all printed constraints.

Under Q, events for the singleton classes within expert i are disjoint; the union has probability a_{i,K}K/R. Across i these union events depend on distinct independent coordinates, hence their union has exact probability
\[
 1-\prod_i(1-a_{i,K}K/R).
\]
The Q probability that any degree≥2 class is consistent is at most K/R²=o(1). Degree-zero likelihood is 1 and hence contributes ≤1/K in (1). Singleton contribution to optimal success is therefore exactly (R/K) times the displayed union probability up to O((R/K)K/R²), since on high-survivor transcripts the singleton likelihood cannot be maximal. 

Moreover the contribution of high classes differs from y_K by at most K/R²: for actual true high class, each other high class is inconsistent if sharing an expert, or survives with probability R^{-degree}≤R^-2; union bound yields unique highest likelihood except event probability ≤K/R². Thus actual optimal success uniformly differs from
\[
 y_K +(R/K)\left[1-\prod_i(1-a_{i,K}K/R)\right]
\]
by o(1). In particular any sequence of optimal designs has limsup bounded F_m.

It remains to show every fractional tuple in the feasible compact set is approximable by actual m distinct size-R subsets, a point needed because capacities and row distinctness matter. If y=0, high memberships zero, a_i=ρ: just fractional disjoint singleton groups plus remainder. If y>0, put h_i=ρ−a_i. The vector h/y lies in [0,1]^m with Σ h_i/y≥2. This polytope is the convex hull of the binary membership vectors with at least two ones: every vertex integral, since two fractional coordinates allow opposite-direction perturbation preserving the sum, and if exactly one fractional coordinate and sum bound tight, integer total 2 is impossible; otherwise perturb that coordinate alone. Thus choose nonnegative masses p_S for subsets S⊆[m] with |S|≥2, summing y and realizing h_i as marginal mass. Add singleton membership pattern masses a_i and empty membership mass 1−y−Σ a_i. For m=1 the constraints force y=0 since h_1≤y and h_1≥2y, so no use of infeasible polytope.

For fixed m, assign K labels to these 2^m patterns with integer counts approximating Kp_S to O_m(1) by rounding and giving leftover labels any patterns as needed. The resulting subsets E_i have size ρK+O_m(1), not necessarily R. Since difference o(K), modify memberships of O_m(o(K)) labels by adding/removing individually in the appropriate row to make all row sizes exactly R; this is possible because R≤K, and changes pattern proportions by o(1). Lastly ensure distinct subsets: process rows in order, retain if not equal to previous completed row, otherwise replace by a size-R subset differing in one element swap and unequal to all previous rows. Such a neighbor exists since R(K−R)→∞ and only at most m−1 exclusions. This changes at most 2m labels' memberships and preserves limiting fractions. Achievable exact source design therefore converges to desired y,a. The uniform success characterization gives liminf≥F_m. Compactness and continuity show maximum attained.

For the scalar reduction, fixing y restricts all a_i to [l,ρ] with total ≤A. Objective is nondecreasing coordinatewise; since A≤mρ and A≥ml, one may saturate sum=A. For q_i=1−a_i/ρ, minimizing product over fixed sum and box is attained by concentration at endpoints: if two interior coordinates, vary oppositely to their first boundary; product of that pair is concave in displacement, so one endpoint no larger, other factors nonnegative. Iterate until at most one coordinate interior. Thus explicit one-scalar objective as stated; no need to optimize over all 2^m patterns numerically. All approximations use exact equal row sizes, distinctness and correct conditional noise, no assumption of repeated experts.

The comparison of fixed-m limiting success with target s proves the dense integer-count conclusions. For ρ→1 interpreted as ρ=1 limit, one size-R expert always outputs true for familiar classes, so conditional success≥R/K→1; zero experts success=1/K. Therefore eventually M=1. This closes the dense endpoint for fixed ε.

## 7. What is genuinely stronger than the prior order theorem

The source stochastic Theorems4–5 already provide the Fano lower and independent-subset upper, and our public predecessor obtains order-optimal counts under even maximum conditional error through balanced incidence. This companion does not re-claim those results. New candidate mathematical content is:
1. exact average-error coefficient 1−ε on diverging degree scale;
2. integer incidence cost away from crossover, stronger than smooth Fano coefficient;
3. the exact Poisson interpolation and optimal split between degree k and k+1 at every integer crossover;
4. exact dense fixed-expert limiting optimum with finite-dimensional fractional pattern realization and one-scalar optimization.

All conclusions are asymptotic and refer to fixed ε. No finite equality critical decision, varying ε theorem, provenance beyond credited source and repository, trained-model performance, or empirical claim. Independent reviewers should scrutinize (1), uniform factorial moments despite arbitrary design, high-success contribution under the uniform prior, and fractional realization with exact distinct size-R sets. No public release pending audit.
