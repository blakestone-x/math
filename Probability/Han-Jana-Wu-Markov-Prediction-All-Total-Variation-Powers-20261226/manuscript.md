# Optimal stationary Markov prediction under every positive power of total variation, without mixing assumptions

**Post-audit status (December 26, 2026):** Two independent cold mathematical and primary-source checks passed: [geometry-audit.md](geometry-audit.md), [independent-audit.md](independent-audit.md). Frozen pre-status SHA-256 d23acf1f41d9a01838b27410822960db98432db867f35e494b8528aa827895d5. Historical candidate wording below describes the pre-audit state. Research priority remains provisional; no Lean or external peer review claim. See [priority review](priority-screen.md). 

Candidate, 26 December 2026. Primary source Yanjun Han, Soham Jana, Yihong Wu, *Optimal Prediction of Markov Chains With and Without Spectral Gap*, IEEE Trans. Inf. Theory 69 (2023), 3920–3956, https://ieeexplore.ieee.org/abstract/document/10028667, arXiv:2106.13947v2. The arXiv §6 “Other loss functions” (p51–52) explicitly asks spectral gap-independent prediction under other divergences. Essential final-journal prior: Section A “Total Variation”, printed p3950, Eq(136), NSF-hosted primary PDF https://par.nsf.gov/servlets/purl/10539616#page=31 gives log(n)/n ≲ Risk^{TV²}_{k,n} ≲ (k²/n)log(n/k²) for 3≤k≲√n, hence settles fixed k≥3, and explicitly leaves binary and large-state squared-TV rates open. We do not claim the fixed-k squared-TV order new. Here we close both published missing squared-TV regimes and establish optimal prediction under every fixed positive power of TV, including ordinary TV (an f-divergence), by a different and explicit reverse-excursion estimator. HJW's slow-escape trap embedding and standard two-point testing used for lower bounds are prior mechanisms, credited. Hao–Orlitsky–Pichapati arXiv:1810.11754 considers next-symbol KL and broader f-divergences for whole transition-matrix estimation under restrictions, distinct from our next-row loss. Conventional current source/prior search no equivalent full theorem; priority provisional, no settled novelty. Same HJW source program as the large-alphabet KL proof, distinct actual published open loss question; no external review claim.

## 1. Exact minimax rates

Let X_1,...,X_n be a trajectory of any stationary, time-homogeneous Markov chain on [k], k≥2, with stationary law π and transition matrix P, possibly reducible and unknown. For any estimator q(·|X_1^n) of next-state row P(X_n,·), define loss TV(P(X_n,·),q)^γ for fixed γ>0, where TV(p,q)=(1/2)Σ|p_j−q_j|. Let R_γ(k,n) be minimax expected loss.

**Theorem.** Uniformly for k≥2 and n≥2, with constants depending only on γ,
- For 0<γ<2: R_γ(k,n) ≍_γ min{1,(k²/n)^{γ/2}}.
- For γ=2 and k≥3: R_2(k,n) ≍ (k²/n) log(1+n/k²).
- For γ=2 and k=2: R_2(2,n) ≍ 1/n.
- For γ>2: R_γ(k,n) ≍_γ min{1,k²/n}.

Thus ordinary TV has precisely parametric square-root rate k/√n without mixing, squared TV has the source-known fixed k≥3 log inflation but newly exact uniform large-k rate and binary parametric rate. All upper bounds are achieved by the same simple empirical row estimator from observed outgoing transitions, assigning arbitrary uniform row if none (for binary, when none choose stay with probability one, which is part of the theorem's estimator specification). Lower bounds may restrict to irreducible reversible chains. For γ<2, even symmetric strictly positive kernels with absolute spectral gap at least 1/2 suffice. For γ≥2 the trap lower families need not mix rapidly. No arbitrary f-divergence solved, no nonstationary initial law or time-varying kernel claim.

## 2. Reverse excursions turn the terminal-state row into stopped iid observations

Fix state i with π_i>0. In a finite stationary chain, such a state belongs to a closed recurrent communicating class with conditional stationary law π normalized there; transitions stay within that class. Condition on X_n=i. The reverse trajectory (X_n,X_{n−1},...,X_1) is the reverse Markov chain from i with kernel P*(x,y)=π_y P(y,x)/π_x on positive support. Extend its path independently after observed horizon T=n−1 by the same chain. Let τ_1,τ_2,... be successive return excursion lengths to i, and Y_j the last vertex before return to i in excursion j (including Y_j=i for one-step self return). The pairs (τ_j,Y_j) are iid by strong Markov. The mean length is the Kac mean return time on the recurrent class:
 Eτ_j=π(class of i)/π_i≤1/π_i.                              (2)
The distribution of Y_j is exactly P(i,·), even nonreversible. Indeed for any first-return path i=x_0,x_1,...,x_r=i with no intermediate i, reverse-chain path probability telescopes
 ∏_{l=1}^r P*(x_{l−1},x_l)=∏_{l=1}^r P(x_l,x_{l−1}),
because endpoint stationary masses cancel. This is exactly original forward probability of the reversed path, whose first destination is the reverse path's last predecessor Y. All forward first-return excursions return a.s. in this recurrent class. Summing path probabilities therefore gives desired law.

Let S_r=Σ_{j≤r}τ_j and N=max{r:S_r≤T}, number of completed reversed excursions in observed horizon. Their predecessors Y_1,...,Y_N are exactly the observed forward departures from i (one for each earlier occurrence of i), in reverse temporal order. Thus the empirical forward row from all observed outgoing transitions is the empirical distribution P̂_N of these iid Y samples, stopped by possibly strongly dependent durations. This stopping-time dependence is the obstacle and the leave-one-excursion argument below handles it exactly without concentration of visits or spectral gap.

For u=Tπ_i, by (2) and Markov,
 P(N<r | X_n=i)=P(S_r>T)≤min(1,r/u).                         (3)
The event N=0 contributes at most min(1,1/u) to TV-power risk under any default row.

## 3. Independent maximal moment estimate and removing one excursion

For iid categorical Y_j∼p on k letters and empirical p̂_j, for each fixed γ>0,
 E max_{r≤j≤2r} TV(p̂_j,p)^γ ≤ C_γ min(1,(k/r)^{γ/2})       (4)
for integer r≥1. Proof: let M_j=Σ_{l≤j}(e_{Y_l}−p) in Euclidean space. E||M_{2r}||²≤2r by independence and centering. The norm ||M_{2r}|| changes by at most √2 upon changing one Y_l, so McDiarmid's bounded-difference inequality gives subGaussian upper tail at scale √r above its expectation ≤√(2r). Integrating yields L^p norm ≤C_p√r for every fixed p≥2. The norm process is a nonnegative submartingale; Doob L^p gives same bound for max_{j≤2r}||M_j||. Then TV≤√k ||M_j||/(2j) and j≥r. Use p≥max(2,γ) and cap TV≤1 for (4).

Crucially (4) remains true with a single categorical sample among first 2r replaced by an arbitrary fixed value, with adjusted constant uniformly in its index and fixed letter. For every prefix j≥r, remove that sample if present; the empirical distributions before and after removal differ in TV by at most 1/j. For r≥2 the remaining sample count ≥r−1≥r/2, and the unremoved iid sequence maximal bound over j'∈[r−1,2r] has same proof. For r=1 cap1. Hence conditional on one entire excursion pair (τ_l,Y_l), all other Y's remain iid and the maximal expected TV^γ bound (4) still holds uniformly.

In a dyadic bin r≤N<2r, with r=2^a, N≥1, the exact TV loss is bounded by the maximal loss over r≤j<2r. Moreover 1{N<2r}≤S_{2r}/T. Thus using the preceding conditional bound for each l≤2r and Eτ_l≤1/π_i,
 E[TV(P̂_N,p)^γ 1{r≤N<2r}]
 ≤ T^-1 Σ_{l≤2r} E[ τ_l max_{r≤j≤2r} TV(P̂_j,p)^γ]
 ≤ C_γ (r/u) min(1,(k/r)^{γ/2}).                           (5)
The expectation and probabilities here are under the fixed reverse starting state i. Combining with unconditional (4) gives the key bin bound with r/u replaced by min(1,r/u). There is no independence assumption on τ_l and Y_l: deletion is exactly what permits weighting by excursion length. This sharper bound avoids a Hölder exponent loss at the quadratic and superquadratic powers.

## 4. Summation and universal upper bounds

For u≤k cap conditional loss by1. For u>k, sum the dyadic bounds (5) with N=0 contribution. On r≤k, sum r/u≤2k/u. On k≤r≤u, the bound C (k/r)^{γ/2}r/u is geometric in r, giving respectively:
 γ<2: C_γ (k/u)^{γ/2},
 γ=2: C(k/u)(1+log(u/k)),
 γ>2: C_γ k/u.
On r≥u, the sum of (k/r)^{γ/2} is O_γ((k/u)^{γ/2}), dominated by k/u if γ≥2. N=0 term≤1/u absorbed. In all, the conditional risk at X_n=i is bounded by a constant times
 min(1,(k/u)^{γ/2}) for γ<2;
 (k/u) log(1+u/k) for γ=2;
 min(1,k/u) for γ>2.
For γ=2 the expression is comparable to1 when u≤k, so its bound also covers that case.

Average over π_i. For 0<γ<2, concavity gives Σπ_i^{1−γ/2}≤k^{γ/2}, so overall risk≤C_γ min(1,(k²/T)^{γ/2}). For γ=2, Jensen gives
 Σ_i π_i [k/(Tπ_i) log(1+Tπ_i/k)]
 ≤(k²/T) log(1+T/k²).
For γ>2, Σπ_i min(1,k/(Tπ_i))≤min(1,k²/T). Since T=n−1≥n/2, these are exactly claimed upper rates, except sharper binary quadratic case which follows separately. All arguments uniform in transition probabilities and stationary law, no use KL reduction, no spectral gap requirement.

## 5. Binary quadratic case: exact 1/n upper

Every stationary two-state chain is reversible on positive support. For current state i let p=P(i,j), q=P(j,i), j the other state. If π_i>0 and p=0, empirical departure estimator is identically correct by choose-stay default. If q=0,p>0, π_i=0, excluded. Thus consider p,q>0; stationary mass π_i=q/(p+q). In the reverse chain each excursion pair is represented by iid Y∼Bern(p), independent G∼Geom(q) on {1,2,...}, and duration τ=1+Y G. Here Y=1 is destination j in the forward row. Our empirical estimator is p̂_N, equal zero for N=0. Loss TV²=(p̂_N−p)².

Let T=n−1, u=T q/(p+q). For iid Bernoulli samples, Doob L² applied to centered sum gives expected maximum empirical squared error over r≤j≤2r bounded by Cp/r, for r≥1, since variance≤p. For dyadic r>c u (small fixed c determined below), ignore bin event and sum Cp/r≤Cp/(1∨u) up to constants. Weighted by π_i, this contributes O(1/T) (if u<1, π_i p=up/T≤1/T; if u≥1, π_i/u=1/T).

For dyadic r≤c u, exploit exponential concentration in total excursion time, while preserving the small-p variance. Tilt first 2r pairs by exp(s S_{2r}) with s=q/4. The moment M_G=E e^{sG}=q e^s/[1−(1−q)e^s]≤2 (use e^{q/4}≤1+q/3, denominator≥2q/3). Then
 log E e^{sτ}=s+log(1−p+p M_G)≤C_0(p+q).
Under tilt the pairs remain iid, Y is Bernoulli
 p̃=p M_G/(1−p+p M_G)≤2p,
 and |p̃−p|≤p. Doob L² under this tilted law gives expectation of maximal squared error relative to p over r≤j≤2r at most C(p/r+p²) by bias/variance split. As N<2r implies S_{2r}>T, tilted Markov yields
 E[(p̂_N−p)² 1{r≤N<2r}]
 ≤ exp(−qT/4+2r C_0(p+q)) C(p/r+p²)
 ≤ C e^{-qT/8}(p/r+p²),
choosing c≤1/(16 C_0), since u=Tq/(p+q). Sum dyadic small r gives O(e^{-qT/8}[p+p²log(2+u)]). After weighting π_i, use π_i p≤q and p log(2+u)≤p log(2+qT/p)≤log(2+qT)+1/e (because p≤1). Thus weighted contribution bounded by
 C q e^{-qT/8}[1+log(2+qT)] ≤ C'/T,
as x e^{-x/8}(1+log(2+x)) bounded. Finally N=0 requires first excursion duration>T, probability p P(G>T−1)≤p e^{-q(T−1)} for T≥1, whose p² default-loss weighted contribution ≤π_i p³ e^{-q(T−1)}≤C/T. Sum over the two current states. This proves R_2(2,n)≤C/n, with no KL loglog factor, answering the actual published binary squared-TV open question. For γ>2 use TV^γ≤TV²; for γ<2 use general upper.

## 6. Single dense continuous prior sharp at every prefix

We need a lower bound robust enough to average over random active sample sizes, not a separate prior tuned to each size. On h≥2 states, let a=floor(h/2). Pair states (1,2),(3,4),...,(2a−1,2a), leaving one unpaired if h odd. For every unordered pair of pair-indices r,c∈[a] (including diagonal), draw independent θ_{rc}=θ_{cr} uniform on [−1/2,1/2]. Define the transition matrix with constant baseline 1/h and each 2×2 block of rows pair r and columns pair c:
 Pθ^{rc} = h^-1 [[1+θ_rc,1−θ_rc],[1−θ_rc,1+θ_rc]].
Any row/column involving unpaired vertex remains baseline. The matrix is symmetric, positive, doubly stochastic; initial uniform is stationary and absolute spectral gap≥1/2 by Schur bound ||Pθ−U||≤1/2 on mean-zero subspace (row/column absolute deviations ≤1/2).

We prove that under this same prior, for every prefix s≥1 every predictor has Bayes TV-power risk at least
 c_γ min(1,h/√s)^γ.                                        (6)

Fix paired current row i and define arbitrary predictor rows Q_i(X_1^{s−1},i) by appending possible terminal symbol i to prefix (if s=1 prefix empty). For each column pair c, define estimate of θ_rc as signed (h/2)(Q_{i,2c−1}−Q_{i,2c}), with sign depending on upper/lower row within pair. Then
 TV(Pθ(i,·),Q_i) ≥ h^-1 Σ_{c=1}^a |θhat_rc−θ_rc|,
using each two-coordinate L¹ error≥difference error and sum over disjoint column pairs.

Fix the other parameters and compare θ_rc=z and z+δ, where δ=c_0 min(1,h/√s) with universal small c_0<1/4. This shift changes at most 8 entries of Pθ (two symmetric blocks, one if r=c). Each affected entry changes by δ/h and all entries≥1/(2h). Each affected row KL≤Σ (p−q)²/q≤4δ²/h, at most4 rows. Therefore KL divergence between stationary prefix laws of length s−1 at these two parameter values ≤16 s δ²/h², by chain rule and uniform initial distribution. For s=1 or2 it is zero/empty as appropriate. Choose c_0 small so by Pinsker total variation between experiments≤1/4. For any θ estimate based on prefix, the two events |θhat−z|≥δ/2 and |θhat−(z+δ)|≥δ/2 under respective laws have sum probabilities≥3/4 (derive test from nearest parameter). Integrate z over [−1/2,1/2−δ] and use uniform density1 on full interval: sum of integrated probabilities at z and z+δ≤2 times full-prior error probability. Therefore under fixed original continuous prior, each column-pair coordinate has error≥δ/2 with probability≥(3/8)(1−δ)≥constant, uniformly in other fixed parameters and s. Average over other parameters, then number of such errors in any paired row has expectation≥c a and at most a. By boundedness, it is ≥c a/2 with probability≥c' (no independence needed). Since a/h≥1/3 for h≥2, row TV≥c''δ with probability≥c'. Thus expected γ-power row loss≥c_γ δ^γ for each paired row.

Finally, actual terminal state i conditional on preceding prefix and θ has probability≥1/(2h) by matrix entry bound (for s=1 uniform 1/h). Consequently expected TV-power next-state loss is at least (1/(2h))Σ_i expected row-i losses above, where row predictions formed by fixed append-i. Paired rows comprise ≥2/3 fraction. This proves (6) for the fixed continuous prior for every s. The same argument with a discrete two-point sign prior works for an individual s, but uniform continuous prior here is necessary for next section's random active horizon. In particular directly take h=k and s=n to prove all γ<2 lower and binary γ=2 lower, including uniform constant-gap symmetric subclass.

## 7. Trap embedding gives quadratic log and higher-power saturation

For k≥3 let h=k−1 active states and one trap 0. Draw T on active states from exact prior §6. Construct source's slow-escape embedding (source §3.2): transitions
 P00=1−1/n, P0j=1/(nh) active j,
 Pi0=1/n, Pij=(1−1/n) T_ij active i,j.
This chain is irreducible reversible with stationary weights π0=1/2, π_i=1/(2h). It is the same structural device as source's lower proof, here driven by a continuous-TV prior uniform at all sample sizes.

For each 1≤j≤n−1, define event X_1=...=X_j=0 and X_{j+1},...,X_n all active. These events disjoint; each has probability (1/(2n))(1−1/n)^{n−2}≥c/n independent of T and j. Conditional on this event the active path has length s=n−j, starts uniform (exit trap uniform) and follows T (probability of not returning to trap independent of active history). True next row from active i is P_i=(1/n)δ0+(1−1/n)T_i. For any full predictor Q, let Q' normalized restriction to active states, assigning arbitrary row if active mass zero. Then
 TV(P_i,Q)≥(1−1/n)TV(T_i,Q').
Proof: triangle inequality on active coordinate vector loses at most |Q0−1/n| in L¹, exactly compensated by trap coordinate difference in full L¹; if Q active mass zero, full TV=1−1/n and inequality obvious. Raising to γ costs constant factor.

On each event j, predictor may know j and the active path, but j independent of T and gives no extra information. Bayes lower (6) under same prior applies at its particular active s. Therefore
 R_γ(k,n) ≥ (c_γ/n) Σ_{s=1}^{n−1} min(1,h/√s)^γ.            (7)
For γ=2 this sum divided by n is ≍(h²/n) log(1+n/h²), by comparison to harmonic integral above threshold h² (if n≤h², constant). For γ>2 it is ≍_γ min(1,h²/n), since first min(n−1,floor(h²)) terms already unit and tail summable on the scale h². Since h=k−1≥2 comparable to k, these match upper rates. At γ=2,k fixed this recovers prior source Eq136 lower order in a different uniform-in-k prior; the new part is exact k-dependence including large-state regime and the direct estimator.

For k=2, γ>2, take two stationary chains with rates P(1,2)=1/n and P(2,1)=p taking either 1/4 or3/4. The event X_1=...=X_{n−1}=1,X_n=2 has probability π1(1−1/n)^{n−2}/n≥c/n in both. On this identical path, any next-state predictor has TV≥1/4 in at least one model because true exit probabilities differ by 1/2. Worst-case expected γ-power loss≥c_γ/n. This matches binary upper from §5 for γ≥2, and direct dense prior already gives binary quadratic lower.

Hence all stated rates follow. ∎

## 8. Boundaries and significance

This proves both missing binary and large-state cases of squared TV explicitly identified in the journal source Eq136, plus ordinary TV and every fixed positive power with a simple empirical predictor from terminal state. The reverse-excursion reduction is valid in all finite stationary chains, and leave-one-excursion argument is why large powers differ from naive Hölder/log loss. Nonstationary start would change conditional reverse law and is not covered. The distinction between forward prediction at observed terminal state and whole-transition-matrix estimation is essential. Powers other than ordinary TV are loss functions, generally not themselves f-divergences; no claim to settle all f-divergences or chi-square prediction. The source fixed-k squared-TV prior, slow-escape embedding, standard McDiarmid/Doob/two-point testing credited. No external priority, publication, or review claim.
