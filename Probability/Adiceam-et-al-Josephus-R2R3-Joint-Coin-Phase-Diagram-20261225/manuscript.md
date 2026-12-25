# Independent-direction random Josephus: attracting, critical and rotating regimes for the full joint coin law

Blake Stone — AI-assisted candidate manuscript, 25 December 2026. Internal review only.

## 1. Source and scope

Adiceam, Robertson, Shirandami and Tsokanos, *Randomisation in the Josephus problem*, Combinatorics and Number Theory 13 (2024), 277–298, DOI 10.2140/cnt.2024.13.277, arXiv:2403.18110v4, §4, asks for the limit laws in the alternative absolute-direction rule R2 and general two-parameter rule R3. The paper obtains the R2 limit 3p−1 in the middle range 1/3<p<2/3; the outer ranges and general rule are left open. Its appendix suggests R2 nonconvergence away from that range. The later thesis of Shirandami, Appendix B.4, repeats these questions. R1 (retaining the previous orientation with probability p) is a different process and is treated in a separate candidate; nothing from its proof is needed below.

We allow an arbitrary fixed joint law of two directional choices, sampled independently at successive eliminations. In one step a current position deletes its right or left neighbor and then moves the current position to the next remaining participant on its right or left, respectively according to the second choice. Write A,B,C,D for the probabilities of (right,right), (left,right), (right,left), (left,left), with A+B+C+D=1. Thus R2 is (A,D)=(p,1−p), B=C=0, whereas the independent two-coin reading of R3 is A=pq, B=(1−p)q, C=p(1−q), D=(1−p)(1−q). The joint-law formulation also resolves the possible ambiguity of dependence of the two choices in the source, which calls R2 a special case of R3. We prove an attracting and critical limit, and identify the entire subsequential limit family in the rotating regime. The classification of exactly which outer parameters have nonuniform random phase remains open; we prove nonconvergence on open neighborhoods of both deterministic corners. No unconditional nonconvergence at every outer parameter is claimed.

Put a=2A+B−D, v=4A+B+D−a², and let J_n be the survivor label in {0,...,n−1}, X_n=J_n/n. The right-elimination marginal is p=A+C, right-passage marginal q=A+B, so a=p+2q−1 regardless of their dependence.

**Theorem.** For every joint law A,B,C,D:

(i) If 0<a<1, then X_n→a in probability, and sqrt(n)(X_n−a) converges to N(0,v), with all positive absolute moments and all signed integer moments converging. In the growing-size coupling below, X_n→a almost surely. This recovers the known R2 middle-range concentration and proves the precise single-size fluctuations for the whole interior of the general phase diagram.

(ii) If a=0 or 1, then X_n→a in probability (in [0,1], not only on the circle). This includes both previously unresolved R2 critical endpoints. For nonconstant critical coins there is an explicit regeneration mechanism: in the a=0 case there are increasing finite stopping times S_j such that J_{S_j}=3S_j/4+O(1), and 2^(−j)log S_j→W for a finite positive atomless random W. Conditional given a cycle start, S_{j+1}/S_j² converges to 3τ/(4v), where τ is the hitting time of zero by a standard Brownian motion starting at one. (The reflected description applies to a=1.) The critical convergence is not claimed almost sure; indeed these cycle starts give excursions arbitrarily late.

(iii) Suppose a>1. Set T=log(a/(a−1)), h(x)=log(a/(a−x)) for 0≤x≤1; regard h as a circle homeomorphism from R/Z to R/TZ. There is a random phase Θ such that in the growing-size coupling

  d_{R/TZ}(h(X_n)−log n, Θ)→0 almost surely and in L¹,

  E d_{R/TZ}(h(X_n)−log n, Θ)=O(n^−1/2).

In particular the law of Θ is the Wasserstein limit of explicit finite laws from the recursion below, with the indicated error. All weak subsequential limits of the survivor law on R/Z are exactly h^{-1}_# Law(Θ+t), t in R/TZ. There is a single weak limit if and only if Θ is uniform on R/TZ; in that event its density in x is 1/[T(a−x)]. Otherwise there is no weak limit. The phase is nonuniform for all joint coin laws sufficiently close to A=1 (including A=1). The case a<0 is obtained by reflection (A,B,C,D)↦(D,C,B,A), a↦1−a, and has the corresponding exact phase family and nonconvergence near D=1. Thus the deterministic rotation profile is identified for every outer parameter, without assuming or concluding that the random phase is nonuniform for every one of them.

We use standard Hoeffding/Azuma bounds for bounded increments, the bounded-increment random walk invariance principle, elementary martingale optional stopping, and the Borel–Cantelli lemmas. Proofs of the nonstandard boundary and critical-cycle estimates are supplied.

## 2. Exact reverse coupling

For n≥3, given a smaller survivor j∈{0,...,n−2}, direct order-preserving embedding after the first deletion gives the following four maps, in the order A,B,C,D:

- A: j+2 modulo n.
- B: j+1 for j<n−2, and 0 for j=n−2.
- C: n−1 for j=0, 0 for j=1, and j for j≥2.
- D: n−2 for j=0, and j−1 for j≥1.

For example, after deleting the right neighbor and passing left, the surviving circle is listed n−1,0,2,3,...,n−2. These maps are exactly its four possible order-preserving embeddings. Starting at n=2 with current label zero and a unique eventual survivor at zero, use independent joint choices for each growing n. Induction by reversal of the first elimination shows this Markov coupling has the required marginals. The source's displayed R2 recursion contains a same-size f_N term in its first branch and a shifted endpoint; our recurrence is derived directly from the physical rule, not from that possibly typographical formula.

Let ξ be 2,1,0,−1 with probabilities A,B,C,D, respectively. Its mean and variance are a,v. Away from a fixed seam strip at labels within a few places of 0 or n, the map simply adds ξ to J. In a signed local coordinate k, representing j by itself near zero and by j−(n−1) near the other end at size n−1 (then subtract n on the high side at size n), the exact local transition is:

| previous k | A | B | C | D |
|---|---|---|---|---|
| k≥2 | k+2 | k+1 | k | k−1 |
| k=1 | 3 | 2 | 0 | 0 |
| k=0 | 2 | 1 | −1 | −2 |
| k=−1 | 0 | 0 | −2 | −3 |
| k≤−2 | k+1 | k | k−1 | k−2 |

This description can also define a time-homogeneous chain on the entire integer line. Whenever the growing circular chain stays within a signed interval of radius less than (n−1)/2, it agrees exactly with this chain for those steps (up to the first exit). Its increments are bounded by two. On the positive half-line away from {0,1}, its drift is a; on the negative half-line away from −1, its drift is a−1.

Reflection j↦−j modulo n interchanges A↔D and B↔C at all sizes, and changes a to 1−a. On the circle this is exact; for interval representatives, 1−X and the reflected X agree except at label zero.

## 3. Attracting regime: a repelling seam

Suppose 0<a<1. We prove there are constants c,C>0 such that

  P(min(J_n,n−J_n)≤3)≤C exp(−cn).                    (3.1)

In fact any fixed-width strip has this bound. First consider the signed chain K from the table on Z. Fix an integer strip [-K0,K0] containing the exceptional states. Outside it the chain has bounded iid increments with mean strictly outward, a or a−1. Choose small θ>0 so that E exp(−θ ξ)<1 and E exp(θ(ξ−1))<1. Consequently, from starting |k|>K0, the subprobability of a first return to the strip at step t is at most exp(−c t−θ(|k|−K0)) after decreasing c if needed; indeed a return requires an inward cumulative displacement of at least |k|−K0 and the applicable iid exponential bound until the return. Summing gives an arbitrarily small chance of ever returning from sufficiently large |k|.

There is a uniform positive chance of reaching such a large absolute value from any state of the strip in a fixed number L of steps. On the positive side choose A or B of positive probability (necessary since a>0), repeat it and move outward. On the negative side choose C or D of positive probability (necessary since a−1<0), repeat it and move outward. At zero either outward choice works. In the few exceptional states these same transitions still move strictly outward, except C at positive k=1, avoided by choosing A or B, and B at negative k=−1, avoided by choosing C or D. This gives a uniform probability η>0 of reaching a large |k| and never returning to the strip. To make the number of steps L common, repeat the chosen outward move for L steps.

At a strip entry, define a trial by running L steps, followed, if outside the strip, by the first return to the strip. If no return occurs, the trial succeeds (infinite excursion). If the state after L is in the strip the trial fails immediately. The subprobability distribution of any failed trial duration has an exponential tail uniformly over strip states, by the preceding return bound, with total probability at most 1−η. Thus some ε>0 satisfies sup E[e^{ε duration}; failure]≤1−η/2. Repeated failed trials at stopping-time restart points have cumulative exponential moment at most the sum of the geometric series: the probability sum of their durations exceeds u, including the final fixed L, is ≤Ce^−cu. On the final excursion, for any time t after its start, atypically small outward displacement has probability exp(−c t) by the iid bounded-increment estimate (the estimate is unconditioned, and is only used on the event of no return, a restriction of the event). Summing over at most t possible excursion starts, and separating starts later than t/2, gives constants c1,c2,C with

  sup over k∈Z P_k(|K_t|≤c1 t) ≤ C exp(−c2 t).       (3.2)

For a start outside the strip, the same proof uses the exponentially bounded subprobability of the initial return and, on no return, the outward drift estimate directly. All bounds are uniform in the initial distance outside the strip because additional distance only strengthens the first-return and small-position deviation bounds.

Now consider the actual chain from m=floor(n/2). If its distance to the seam remains ≤m/4 for all those times, it agrees with the signed chain up to the terminal time, and (3.2) bounds the chance that its terminal distance is at most 3. Otherwise, on reaching that terminal strip, choose the last crossing from distance >m/4 into distance ≤m/4. At the entry the distance is ≥m/4−3, since every local signed increment has magnitude ≤2, and seam-distance increments are bounded even at the midpoint. Until reaching the strip the sign cannot change; the walk has iid outward-drift increments on that side. A first arrival at the strip requires inward displacement at least m/4−O(1), and the exponential return bound is ≤Ce^−cm for any possible entry time. Union over at most n crossing times establishes (3.1). This argument conditions on the state at a specified time and takes a union; it does not use the last crossing as a stopping time.

The proof of this seam estimate was independently developed in closely related form by a second internal research worker; that contribution is acknowledged here. The rest of the proof is separate from the R1 Lyapunov argument.

Summing (3.1), almost surely only finitely many seam transitions occur in the growing model. Thereafter J_n is a sum of the independent ξ choices plus a random fixed correction, so J_n/n→a by the strong law. For precise convergence, choose m=floor(n^1/4). Except on a set of probability ≤Ce^−cm, exact telescoping from m gives

  J_n−an = (J_m−am)+Σ_{k=m+1}^n(ξ_k−a).

The first term is bounded by Cm=o(sqrt n). On the exceptional event the normalized variables and the iid-sum comparator are bounded in absolute value by C sqrt n, so it contributes o(1) to every fixed power moment. The ordinary iid CLT proves the asserted weak limit, and bounded increments give uniform normalized moments of all orders (integrate Hoeffding's tail bound). Uniform integrability proves signed and absolute moment convergence. The variance v is positive for 0<a<1 since a noninteger mean cannot be a constant integer-valued ξ.

## 4. Critical seam: elementary walk estimates

It suffices first to treat a=0. If v=0 then ξ=0 identically, so C=1. The exact recurrence gives J_3=2 and J_n=2 for all n≥3. Assume henceforth v>0, which forces D>0 (otherwise a=2A+B=0 forces C=1).

We record three elementary estimates for a nonconstant centered bounded-increment walk U_t=x+Σξ_i, with lower absorbing strip of fixed width and start x above it. Constants can absorb its fixed width and overshoots. For t≥1,

  P_x(τ_lower>t) ≤ C min(1,(x+1)/sqrt t);
  P_x(τ_lower≤t) ≤ C exp(−c x²/t) when x is above a fixed positive constant.      (4.1)

The first follows by stopping at the lower boundary or an upper level L≈sqrt t. The stopped martingale gives probability of upper exit ≤C(x+1)/L, and the stopped square martingale gives expected time to either exit ≤C L(x+1): at exit the lower overshoot is bounded, and the upper exit probability times the squared upper overshoot is O(L(x+1)). To justify optional stopping, first note exit from a fixed finite interval has geometric tails by repeating one nonzero same-sign increment (both signs occur), then pass from bounded-time stopping; if x≥L the claimed estimate is trivial. Markov's inequality gives (4.1). The second is the maximal Azuma/Hoeffding bound. Also the probability of reaching upper level L before the lower strip is ≤C(x+1)/L by the same stopped martingale.

The invariance principle and continuity of the Brownian hitting-time functional almost surely give

  τ_lower/x² ⇒ τ/v as x→∞,                         (4.2)

where τ is the hitting time of zero for standard Brownian motion started at one. Brownian paths cross immediately after first hit, and their hitting times are finite, so finite-horizon convergence followed by horizon truncation using (4.1) justifies this standard continuous-mapping application. Its distribution is continuous (indeed reflection gives P(τ≤s)=2Φ(−1/sqrt s)).

In the negative signed half-line, the increments ξ−1 have mean −1. The exponential first-return estimate used previously applies to excursions toward that side, and after starting sufficiently far negative there is a uniform positive chance of not returning to a fixed seam strip. We will use this fact only until hitting a macroscopic level, so no conditioning on a future successful excursion is needed in the estimates.

## 5. Critical seam-to-middle lemma

Fix a seam strip defined by min(J_n,n−J_n)≤K0 for a sufficiently large fixed integer K0, say K0≥4. All stopping times below are restricted to sufficiently large sizes, which changes nothing asymptotically. At a seam visit at size U, define M to be the first later downward crossing of J_n/n through 3/4: that is, previous ratio >3/4 and current ratio ≤3/4, without a seam wrap at that step. At such a crossing J_M=3M/4+O(1), with a deterministic constant due to bounded raw increments. A seam wrap from upper to zero would violate this conclusion, so explicitly excluded. We prove, uniformly over seam starting labels,

  M<∞ almost surely,
  P(M>C U+s | starting state) ≤ C(1+s)^−1/3,       (5.1)
  P(|M/U−4/3|>ε | starting state) ≤ C_ε U^−c0       (5.2)

for each ε>0 and some c0>0 (the bound holds for all U large). The exponent c0 need not be optimized.

Proof. From any seam start run L fixed steps of the independent transitions, choosing L large enough that if all steps are D, the signed coordinate becomes ≤−K1 for some fixed K1>K0, where the return probability to the seam for the negative-drift signed walk is <1/2. This is possible since D>0 and repeatedly D decreases the signed coordinate regardless of sign (and even crosses zero); for any sufficiently large U this remains a local run. The event has probability D^L. If M occurs within this initial segment, stop. Otherwise, after L, if in seam restart; if outside, wait until the next seam entry or M, whichever occurs first.

If the resulting state is on the upper side near the seam, the signed walk has mean −1 until it returns to seam or crosses 3/4. Conditional on the forced D path, it reaches the latter without return with probability ≥1/2: the infinite negative signed walk would otherwise either return or eventually have k proportional to minus the step count, forcing the moving boundary k≤−n/4 to be reached. Quantitatively the probability this upper excursion survives with neither event past t≥C U+s is ≤Ce^−c(U+s) by a single-time centered increment deviation, since k_t has expectation k_0−t while survival requires k_t>−(U+t)/4. The subprobability it returns to seam after t steps before M is ≤Ce^−ct, using the negative-drift Chernoff return bound.

If instead the state after L is on the lower side near seam, the raw coordinate has centered increments ξ until the next seam or M. The event of no seam and no M for t steps implies that the centered walk from bounded distance has not hit its lower strip; its probability is ≤C/sqrt t by (4.1). (An excursion that traverses the middle from below is still the same raw walk so long as no seam intervenes.) The subprobability that it visits the level J_n/n>3/4 before returning to either seam is at most C/U by gambler's ruin, since its starting raw label is bounded and this event requires reaching raw height at least 3U/4. A trial that ends at M without any upper-side initial excursion is therefore rare with this bound.

If a trial ends by returning to seam or remaining there after L it is failed. Its subprobability of duration exceeding t is ≤C/sqrt t uniformly, and probability of failure ≤1−η for η=D^L/2>0 by the forced path. Thus the number of failures before M is stochastically bounded by a geometric law. This also proves M finite, because each failed excursion reaches a stopping end almost surely by the walk estimates, and any successful excursion reaches M. By a union bound for the first r failures, probability their total duration exceeds s is ≤C r^(3/2)/sqrt s+(1−η)^r. Taking r proportional to log(s+2) shows the cumulative failed duration F satisfies P(F>s)≤C(1+s)^−1/3. This calculation uses only conditional subprobability tail bounds at trial starts.

The terminal trial is either one of the lower-side traversals of total probability ≤C/U (sum the conditional bound over the geometric expected number of trials), or an upper excursion. The tail estimate (5.1) for the lower-side traversal cannot simply use that O(1/U) probability for arbitrarily large s: instead use its bound on duration exceeding t, ≤C/sqrt t from (4.1), before extending to all trials by the geometric union bound. For the upper excursion, if its start time U'≤U+F+L, the preceding exponential estimate bounds the probability of duration >C U'+s, again summing this subprobability over the geometric expected number of trials. Splitting F at a constant multiple of s proves (5.1), after increasing C.

For (5.2), choose a fixed small ε'>0. Except on a set of probability ≤C_{ε'} U^−1/3, the failed duration is ≤ε'U; except on a set of probability C/U the terminal trial is upper. The terminal upper excursion begins at size U'=U+F+O(1), raw label U'+O(1), and thereafter raw increments ξ have mean zero until crossing or returning (they agree with the signed increment ξ−1 after subtracting the growth of n). A maximal Azuma bound over at most 3U steps controls the absolute raw displacement by ε'U with probability ≥1−Ce^−c_{ε'}U. There are potentially multiple trial starts; the same bound at each specified stopping start and a union with the geometric expected number of starts verifies it on the terminal one. Consequently while on the terminal upper excursion, the raw label is U+O(ε'U)+O(1), and the first crossing of the fraction 3/4 occurs at size (4/3)U+O(ε'U)+O(1). To see it occurs before the horizon, at size 3U the quotient would otherwise be near 1/3. The successful trial by definition does not return to seam. Choosing ε' small in terms of ε proves (5.2) with c0=1/3.

## 6. Critical cycle clock

Starting at any sufficiently large size, there is a future seam visit almost surely. If outside the seam, the centered raw walk until hitting a seam would otherwise avoid the lower strip forever, contrary to (4.1). Starting at that seam, let S_1=M from the preceding lemma. Having S_j, let H_j be the next seam visit, then S_{j+1} the next downward middle crossing M after H_j. These are strictly increasing finite stopping times by the strong Markov property and (4.1),(5.1). At S_j=m, the raw coordinate is 3m/4+O(1).

Until H_j, the raw walk adds iid ξ. Lower seam hitting alone would take time distributed as τ_lower from this starting label. Upper seam hit before lower has probability ≤Ce^−cm: to reach upper seam at step t one needs Σ_{i≤t}ξ_i ≥ m/4+t−O(1), and summing the Chernoff estimate exp(−c(m+t)) gives the bound. Thus (4.2), uniformly in the allowed bounded offset, yields

  H_j/m² ⇒ 9τ/(16v) conditionally on the start m and its label.

Equation (5.2) at H_j and H_j≥m show that S_{j+1}/H_j→4/3 in conditional probability. Hence, with ε_j=log(S_{j+1}/S_j²),

  Law(ε_j | start) ⇒ Law(E),  E=log(3τ/(4v)),       (6.1)

uniformly as m tends to infinity through possible start states.

We verify a uniform first absolute log moment bound. For the lower tail, S_{j+1}≥H_j and H_j≥m. For y≥0, P(S_{j+1}<m²e^−y | start) ≤ C exp(−c e^y)+Ce^−cm by (4.1) and the upper-hit estimate, and the event is empty if y>log m. Integration bounds the negative part uniformly. For the upper tail, first P(H_j>t | start)≤C m/sqrt t for t≥2m (use (4.1), since event of no seam is a lower-avoidance event). At t=m²e^y and t large relative to m, split at H_j≤t/(2C), where C is from (5.1), and apply (5.1) with s=t/2; this gives P(S_{j+1}>m²e^y | start)≤C e^−y/2 + C (m² e^y)^−1/3, adjusting constants for bounded t. Integration gives

  sup over start states E(|ε_j| | start) ≤ C.       (6.2)

The recurrence log S_{j+1}=2 log S_j+ε_j gives absolute integrable convergence

  W=lim 2^−j log S_j,
  R_j=2^j W−log S_j=Σ_{r≥0}2^−r−1 ε_{j+r}.

Since E(|R_j| | F_{S_j})≤C, W is finite a.s. and nonnegative. Moreover P(W=0 | F_{S_j})≤min(1,C/log S_j), because W=0 forces |R_j|=log S_j. Taking expectations and S_j→∞ proves positivity.

For completeness the random variable W has no atoms. Uniform convergence (6.1) and S_{j+1}≥S_j imply inductively that the conditional joint distribution of any fixed tuple (ε_j,...,ε_{j+r}) tends, as S_j→∞, to the product of r+1 copies of E. For bounded continuous product tests this follows by conditioning successively and uniform convergence over all future starts of size ≥S_j; such tests determine joint weak convergence by tightness. The bound (6.2) on the discounted tail, uniform in the initial state, then gives

  Law(R_j | F_{S_j}) ⇒ Law(R_*),  R_*=Σ_{r≥0}2^−r−1 E_r,

uniformly as S_j→∞, where E_r are iid copies of the continuous random variable E. The series converges absolutely a.s. by its finite absolute first moment (also from the explicit Brownian hitting law). Its law is continuous since its first term has a density and is independent of the rest. Weak convergence uniformly to a continuous law implies the largest possible atom of the conditional distributions tends to zero: if some atom masses stay bounded below, tightness bounds their locations, and a convergent location subsequence contradicts the portmanteau bound on shrinking closed intervals. Therefore for every fixed w,

  P(W=w | F_{S_j})=P(R_j=2^j w−log S_j | F_{S_j})→0,

and bounded convergence gives P(W=w)=0.

Since W>0, S_j grows at least exp(c 2^j) eventually on each path, with random c>0. Applying (5.2) conditionally at H_j, and summability of H_j^−c0 (H_j≥S_j), conditional Borel–Cantelli gives S_{j+1}/H_j→4/3 almost surely. This statement concerns actual stopping times H_j, not last-exit times.

We need one deterministic-time consequence of the atomless clock. For any constants 0<d<D<∞,

  P(there is j with S_j∈[d n,D n]) → 0.            (6.3)

To prove this, along any deterministic subsequence of n choose a further subsequence such that the fractional part of log_2 log n converges on the circle. On almost every sample path, if the stated event occurs infinitely often along this subsequence then its corresponding j tends to infinity and log_2 log S_j−j→log_2 W. The interval restriction implies log_2 log S_j−log_2 log n→0. Thus log_2 W modulo one equals the deterministic phase chosen for the subsequence. This has probability zero since W is positive and atomless (the preimage of a phase is countable). So the indicators tend to zero almost surely along that subsequence, and dominated convergence proves (6.3) along the original full sequence by the subsequence principle.

Between H_j and S_{j+1}, if n is large then n≤S_{j+1}≤2H_j≤2n by the almost sure ratio. By (6.3) the probability of being in any such portion at deterministic n tends to zero (finite initial cycles cause no issue). Otherwise S_j≤n<H_j for the preceding cycle, or n precedes S_1, an event of vanishing probability. For any δ>0 the preceding S_j is less than δn except with probability tending to zero by (6.3). From S_j until n the raw walk is centered and has no seam, so J_n≤S_j+Σ ξ. For fixed ε>0 choose δ<ε/2. Uniformly over every possible start m≤δn and its label, the probability of raw displacement exceeding εn/2 up to time n is ≤Ce^−c_ε n by bounded-increment Azuma (the event of no seam is a restriction of the corresponding iid-sum event). Sum this over the at most n possible deterministic start times, conditioning on S_j=m as a stopping event; equivalently use the event that some cycle starts at m, measurable at m. Thus P(J_n/n>ε)→0. This proves critical a=0 convergence and also P(J_n=0)→0 in the nonconstant case, since the main portion S_j≤n<H_j excludes the seam. In the constant case J_n=2 eventually. By reflection the a=1 result for interval representatives follows; the exceptional label zero has vanishing probability in both critical cases. The Brownian ratio and atomless clock also establish the asserted regeneration statement.

## 7. Outer phase theorem

Assume a>1. Use a real lift Y_n of X_n on the circle, by choosing each successive increment to be the representative of the circular difference with smallest absolute value; fix a finite starting size sufficiently large to remove any tie. Because the four reverse maps move at most two labels modulo n and the normalization changes by O(1/n), |Y_n−Y_{n−1}|≤C/n deterministically. There is also a uniform positive conditional drift:

  E(Y_n−Y_{n−1} | past) ≥ c/n.                     (7.1)

In the bulk this expectation equals (a−X_{n−1})/n≥(a−1)/n. At the few seam states, per the signed table the mean signed increment is a−1 for k≤−2, a−1+B for k=−1, a−C−D for k=0, a−C for k=1, a for k≥2, all strictly positive bounded below by a−1. Conversion to normalized signed increments gives [(mean signed increment)−k/(n−1)]/n; at finitely many exceptional seam labels the correction is O(n^−2), so (7.1) follows for all sufficiently large n. This calculation uses the continuous lift when the representative jumps across zero.

Let I_n indicate that the previous label is within a fixed strip of radius K (take K≥4) of the seam. Then for every sufficiently large m,

  E Σ_{n=m+1}^{2m} I_n≤ C.                         (7.2)

Here is a bounded-drift occupation proof. On the dyadic time block [m,2m], the scaled real lift mY_n has increments bounded by C and conditional expected increments ≥c/2. A seam visit lies within a fixed constant distance of an integer multiple of m. Its deterministic total variation over that block is ≤Cm, so at most O(1) such strips are possible relative to its initial lift (condition on that initial value). For each of those strips, at the first visit (a stopping time) the scaled lift lies inside its fixed-width interval. Returning to that interval after t more steps requires the cumulative centered martingale difference to be ≤−ct/2+O(1); Azuma bounds its conditional probability by Ce^−c't for t large. Summation yields a uniformly bounded expected number of visits to the same strip. Sum over the bounded list of possible strips to prove (7.2). In particular, by dyadic summation, EΣ_{n>m} I_n/n≤C/m and the series is almost surely finite.

Extend h(x)=log(a/(a−x)) on [0,1] to a continuous lift on R with h(x+1)=h(x)+T. It is globally Lipschitz, smooth with bounded second derivative on each open unit interval, and its derivative may jump at an integer. Put Z_n=h(Y_n). Away from the seam, Taylor's theorem, the exact bulk drift, and |ΔY_n|≤C/n give

  E(Z_n−Z_{n−1} | past)=1/n+O(1/n²).

At the seam the bound |ΔZ_n|≤C/n gives an error O(1/n). Thus the conditional drift error satisfies |e_n|≤C/n²+C I_n/n. The centered martingale differences have magnitudes ≤C/n, hence their series converges a.s. and in L², with L² tail norm O(m^−1/2). The series of drift errors converges absolutely a.s. and has expected tail norm O(1/m) by (7.2). Since Σ_{j≤n}1/j−log n converges with error O(1/n), the real lifted quantity Z_n−log n has an almost sure finite limit with L¹ error O(n^−1/2). Reduction modulo T is nonexpansive and yields the claimed Θ.

The law of Θ is given without any unknown limiting operation in the physical simulation: compute the explicit finite recursion probabilities and push them through h(j/n)−log n modulo T, obtaining an approximation of Wasserstein first order with error C n^−1/2. The constants depend on the coin law. Every phase t modulo T is the limit of log n modulo T on a subsequence, for instance n=floor(exp(kT+t)). Conversely any sequence has a further subsequence of phases converging. The circle homeomorphism and the estimate above prove exactly the stated set of subsequential weak limits. If all of them agree then the phase law is invariant under all rotations, hence uniform (e.g. all nonzero Fourier coefficients vanish). This also proves sufficiency and the density formula by differentiating h.

Finally the phase is not uniform on a neighborhood of A=1. In that neighborhood a is bounded away from 1, so the constants in the lift drift, Azuma estimate and derivative bounds are uniform. All estimates through the O(n^−1/2) phase error are therefore uniform, also after normalizing the phase by T to the unit circle. At A=1 the finite-size law is deterministic, and the limit phase is a point mass. At fixed large n the law of the normalized phase depends continuously on the joint probabilities, by the finite recursion and continuity of a,T,h; thus the uniform tail bound implies weak continuity of the limiting phase near A=1. Point masses are different from uniform measure, and the latter is a fixed closed singleton in the weak law space. All sufficiently close parameters therefore have nonuniform phase. Reflection treats a<0 in the same way and gives nonconvergence near D=1.

## 8. Verification, scope and prior

Primary source v4 §4 lines 695–710 distinguishes the absolute-direction R2 and generalized two-choice R3 and asks their limit laws. R2 middle concentration was already proved; critical endpoints, full joint-law attracting and fluctuation statements, atomless double-log cycle clock, and full outer subsequential phase theorem are the candidate new statements. The outer single-limit iff-uniform criterion is exact but whether uniformity ever occurs in the remaining outer parameter region is NOT settled by this text. We do not claim full universal nonconvergence, a closed-form law for the random phase, or a complete yes/no resolution at each biased outer point. R1 is a separate candidate.

Direct WRS screening 25 Dec 2026 checked exact source ID 2403.18110 and generic Josephus in titles/summaries and full text (12,447 papers; 94,357 pages), all zero. Supplemental conventional searches for Adiceam R3 two parameters, alternative rule convergence, random Josephus phase, Shirandami general rule returned only the original work, its author's subsequent thesis and unrelated references. Internal GitHub exact source ID zero; word Josephus only found deterministic step-size/low-survivor work, unrelated. Prior status remains provisional. Independent mathematical audits required; no formal verification or human-expert acceptance claimed.

References: Adiceam et al., DOI 10.2140/cnt.2024.13.277, https://arxiv.org/html/2403.18110v4 ; Victor Shirandami, *Topics on the Interface Between Diophantine Approximation and Probability Theory*, Manchester thesis, Appendix B.4, https://pure.manchester.ac.uk/ws/portalfiles/portal/1574777635/FULL_TEXT.PDF .
