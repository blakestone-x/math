# Unconditional asymptotic solution of the multi-returning secretary problem

Research manuscript, 26 December 2026. Independently internally audited; definitive priority and external peer review remain pending.

## 1. Source, problem and exact scope

L. Bayón, P. Fortuny, J. M. Grau, A. M. Oller-Marcén, M. M. Ruiz, *The multi-returning secretary problem*, arXiv:2009.07911v2 (2020), https://arxiv.org/html/2009.07911v2, and Discrete Applied Mathematics (2022). Their Introduction lists B. Garrod's 2011 thesis §2.7, Problems 2–5: threshold existence, threshold characterization, success existence and success characterization (the Bayón paper orders the two intermediate labels differently). Their §§4–5 derive an ODE method conditional on uniform convergence of finite-state arrays; §6 explicitly labels Problems 2 and 3 partially solved because these convergence assumptions remain unproved. The source's finite threshold optimality (Theorem 1, already Garrod) is credited and used. Garrod's original thesis Theorem 2.2 and Lemmas 2.18–2.19, https://www.repository.cam.ac.uk/bitstream/1810/243496/1/GarrodThesis.pdf, already contain the finite product, the conditional coefficients equivalent to (1)–(2), and positive limiting continuation bound. We independently derive those known finite ingredients, not claim novelty for them. The contribution is proving the uniform asymptotics and obtaining the unconditional limiting threshold and success.

Here n distinct candidates have fixed distinct ranks 1 (best) through n, each repeated m identical times in a uniformly random ordering of the multiset. The observer sees only relative ranks and recognizes repeated candidates. Candidate is “nice” when it is currently best seen and this arrival is its m-th/last appearance. As the source proves, for fixed m an optimal strategy is to reject nice candidates before a distinct-candidate-number threshold and accept the first nice candidate thereafter. We use the equivalent threshold K_n counting the *first admissible* number of distinct candidates, i.e. accept at a nice arrival if at least K_n distinct have been seen. If threshold is instead the number of distinct candidates strictly rejected before acceptance, adjust by at most one; all limits unchanged for m≥2. The main focus m≥2 (m=1 is the classical secretary limit 1/e, fully prior). The m=2 case already known by Garrod, Vardi, and Grau Ribas; only general m≥3 existence and exact characterization are new candidate contributions.

Theorem. Fix integer m≥2. Define
 A_0=0, A_1=1,
 A_s=∏_{l=2}^s [1−1/(l binom(ml−1,m−1))]  for s≥2.             (1)
For r≥1, i∈{1,...,m}, define
 V_{1,i}=1 if i<m, and V_{1,m}=0;
 V_{r,m}=A_{r−1}, r≥2;
 V_{r,i}=A_{r−1}[1−1/binom(m(r−1)+m−i,m−i)], r≥2, i<m.         (2)
For x∈(0,1), write t(x)=1−(1−x)^{1/m}, define
 y_i(x)=Σ_{r≥1} x(1−x)^{r−1} V_{r,i},
 z_i(x)=binom(m,i) t(x)^i (1−t(x))^{m−i}/x.                    (3)
These extend continuously to [0,1], with y_i(0)=A_∞:=lim_s A_s>0, y_i(1)=V_{1,i}, z_i(0)=1{i=1}, and z_i(1)=1{i=m}.

Then both conditional finite-state arrays Φ_i and Θ_i in their intended probabilistic meaning from §§4–5 converge uniformly to y_i and z_i, respectively. There is a unique α_m∈(0,1) solving
  Σ_{s≥1} A_s (1−α_m)^s=1.                                    (4)
And without any convergence assumptions,
  lim_{n→∞} K_n/n=α_m,
  lim_{n→∞} P_n^m=Σ_{i=1}^m y_i(α_m) z_i(α_m).                (5)
The series are absolutely convergent and can be computed to arbitrary precision with certified geometric tails; the threshold equation is strictly monotone. Thus this gives unconditional answers to all four asymptotic existence and characterization questions in Garrod §2.7, Problems 2–5. We do not claim a new finite optimal threshold theorem or a new solution for m=1,2.

## 2. Exact finite conditional state mechanism

The uniformly random multiset of arrivals can be implemented by first labeling all m copies of every candidate distinctly and permuting the mn labels uniformly; forget copy labels in observations. Equivalently, attach independent continuous uniform [0,1] appearance times to each copy and order all copies by time. 

It is convenient to generate n unlabeled candidate histories first, then assign independent uniformly permuted ranks to the n labels. Given any timing history and the observed relative order of the k distinct candidate labels already seen, their global ranks are still a uniformly random k-subset of {1,...,n}: each assignment of a specific subset in the designated observed order has exactly the same number (n−k)! of rank completions. In particular this holds conditional on the number i of copies of the currently best-seen candidate, since that condition depends on timing and observed relative rank order, not on the numerical ranks within a chosen set. The current best's global rank R is the minimum of that random k-subset, with
  P(R>r)=binom(n−r,k)/binom(n,k)=(n−k)_r/(n)_r,               (6)
where probability zero if n−r<k, and (a)_r is falling factorial. P(R=1)=k/n. Here k≥1.

If the current best has already appeared i times and we accept the first **future** nice arrival (i=m means its final arrival is already rejected), only current best and the R−1 globally better candidates can matter. Every better candidate is unseen by definition, and each has all m copies remaining. All worse candidates can be ignored, since none ever becomes best-so-far. The current best has m−i copies left. Conditional on full past and assignment of ranks, the future permutation is uniform over all remaining labeled copies. Removing irrelevant copies leaves a uniformly random permutation of exactly the relevant copies. This depends only on R=r,i, not on other arrivals, timing, or n,k. Let V_{r,i} denote its probability of accepting global rank1 by the accept-first-future-nice rule.

Consequently, the exact conditional success array Φ_{m,n}^i(k) of the source, interpreted as the success probability from a state with k distinct seen and i appearances of best under acceptance of first future nice, is
  Φ_i^n(k)=Σ_{r=1}^{n−k+1} P(R=r)V_{r,i}.                    (7)
This is independent of the full past or even whether the state was reached at the k-th first arrival or later before discovery of a new candidate. The array can be defined for any such feasible state; k=0 is assigned its natural limit extension below because there is no best yet.

The boundary is immediate: r=1 means current best is global best, so future success probability 1 if unfinished (i<m) and 0 if completed and rejected (i=m). In particular at k=n, Φ_i^n(n)=1{i<m}. Note the source arXiv v2 HTML Proposition 9 prints these boundary values reversed, whereas Proposition 12 uses the probabilistically correct limiting boundary and the proof of Proposition 12 explicitly uses Φ_1(n)=1. We work directly from the intended conditional events, not from possibly misprinted recurrences. The present proof requires no ODE assumptions or reliance on the printed recurrence for Φ.

## 3. Derivation of exact constants A_s and V_{r,i}

For fixed s≥1 define A_s to be probability of choosing the absolute best by the rule “accept first nice arrival” from the beginning of a game with s candidates, each repeated m times. A_0=0 by definition. Clearly A_1=1. If incumbent global rank r≥2 has finished (i=m), it can never be chosen in future; the future nice sequence is precisely the ordinary s=r−1 better-candidate game with accept-first rule. Thus V_{r,m}=A_{r−1}.

If incumbent has i<m, call h=m−i its remaining copies and l=m(r−1) the total copies of superior candidates. Before first superior appearance incumbent is the current best, and would be selected exactly at its last remaining copy if that occurs first. If even one better candidate appears before its completion, incumbent is forever suppressed. Hence the outcome coincides with accept-first among better candidates unless all h incumbent copies precede the first superior copy, in which case we immediately lose. 

In a uniform permutation of h incumbent copies and l better copies, the event all h incumbent copies occupy the initial h positions has probability 1/binom(l+h,h). This event depends only on which slots are incumbent, not on the relative order of all l better copies. Those are independent by uniform labeled permutation (factorization into uniformly chosen positions and independent uniformly ordered better copies). Therefore this event is independent of whether the better-only game succeeds. We obtain exactly
  V_{r,i}=A_{r−1}(1−1/binom(m(r−1)+m−i,m−i)).
This establishes (2) without approximation.

Now when starting a game with s candidates and m≥2, the first candidate is necessarily unfinished after its first arrival, so cannot be nice yet. Its global rank is uniform on {1,...,s}. Thus
  s A_s=Σ_{r=1}^s V_{r,1}
       =1+Σ_{r=2}^s A_{r−1}[1−1/binom(mr−1,m−1)].
Subtract same equation at s−1 (valid for s≥2) to obtain
  s A_s=(s−1) A_{s−1}+A_{s−1}(1−1/binom(ms−1,m−1)),
equivalently
  A_s=A_{s−1}[1−1/(s binom(ms−1,m−1))].
This proves (1).

Every factor lies in (0,1), so A_s positive nonincreasing. For fixed m≥2, binom(ms−1,m−1) grows as Θ(s^(m−1)), so Σ_{s≥2} 1/(s binom(ms−1,m−1))<∞. For all sufficiently large s these summands ≤1/2; log(1−u)≥−2u there. Summing logs proves A_∞>0. By (2) all V_{r,i}→A_∞ as r→∞, uniformly over finite i, since each additional binomial probability tends to zero.

Check m=2: A_s=(2s+1)/(3s) by telescoping product, A_∞=2/3. Equation (4) reduces to 2/α_2−log α_2=5, equivalent to known two-returning secretary threshold (α_2≈0.4709265). No first-priority m=2 claim.

## 4. Uniform convergence of the conditional success array

For any integers 1≤k_n≤n with k_n/n→x∈[0,1], consider R_n from (6).
If 0<x<1, for fixed r≥0 each factor (n−k_n−a)/(n−a) for 0≤a<r tends to 1−x, so P(R_n>r)→(1−x)^r. This determines convergence in law to the positive geometric distribution P(R=r)=x(1−x)^{r−1}. Tightness follows by choosing large fixed r with the limiting tail small. Since V_{r,i} bounded between zero and one, truncation plus convergence on finite ranks yields from (7) Φ_i^n(k_n)→y_i(x). 

If x=0, union bound P(R_n≤r)≤r k_n/n→0 for every fixed r (each of first r ranks is included with probability k_n/n). As V_{r,i}→A_∞, splitting the expected value at a large fixed rank proves Φ_i^n(k_n)→A_∞. If x=1, P(R_n=1)=k_n/n→1, so Φ_i^n(k_n)→V_{1,i}. The same reasoning for the exact geometric distribution at varying x proves continuity of y_i(x) on all [0,1]; interior continuity also follows uniform convergence of geometric series on compact subsets of (0,1].

Therefore Φ_i^n(k)−y_i(k/n)→0 uniformly in k=1,...,n: otherwise there are ε>0 and k_n along a subsequence with discrepancy≥ε, and by compactness a further subsequence k_n/n→x; the preceding sequential convergence and continuity contradict the discrepancy. Assign Φ_i^n(0)=A_n if desired, natural continuation from no observed candidate for all artificial i. Since A_n→A_∞=y_i(0), the uniform convergence also holds at k=0. Uniform continuity of y_i on compact [0,1] then upgrades to uniform convergence of step extension Φ_i^n(⌊nx⌋) over all x∈[0,1].

## 5. Uniform convergence of occurrence-count array Θ

Use independent uniform copy times. For each of the n candidates the first appearance T_v is minimum of m iid uniform times, with continuous CDF F(t)=1−(1−t)^m and inverse t(x). Let T_(k) be kth smallest first appearance, all distinct almost surely. The source array Θ_i^n(k) is exactly the probability that the currently best-seen candidate has appeared i times at this instant (k revealed labels). Conditional on unlabeled timing data, the best-seen label is uniformly distributed among those k because ranks are assigned independently. Thus it is the kth newly seen label with probability 1/k, in which case count is exactly one; otherwise uniformly one of the k−1 earlier labels.

Conditional on T_(k)=t and on the identities of the previous k−1 labels and kth label, these earlier candidates' independent m-tuples of copy times each have their original law conditioned only on minimum<t. This follows from independence and ordinary order-statistic disintegration: conditioning first-arrival order relative to the fixed threshold only truncates the independent first times below or above t; the kth label density accounts for its own min=t, and the normalizing product factors for the earlier labels separate. More directly, for any selected earlier labeled tuple, the conditional density of its m unordered copy times is the product iid density restricted to min<t, divided by F(t); the other candidates' restrictions integrate independently. Hence the number of its occurrences by time t has distribution Bin(m,t) conditioned to be ≥1. Consequently
  Θ_i^n(k)= (1/k)1{i=1} + (k−1)/k E[g_i(T_(k))],
  g_i(t)=binom(m,i)t^i(1−t)^(m−i)/[1−(1−t)^m].              (8)
This identity also holds k=1 because only newly seen label matters. Set g_i(0)=1{i=1} and g_i(1)=1{i=m}, the continuous endpoint extensions (denominator~mt near zero).

F(T_(k)) is kth order statistic of n iid Uniform[0,1], whose mean is k/(n+1) and variance k(n+1−k)/[(n+1)^2(n+2)]≤1/(4(n+2)). Thus k_n/n→x implies F(T_(k_n))→x in probability and hence T_(k_n)→t(x) in probability by continuous inverse. Bounded continuous g_i implies expected convergence. If x>0, k_n→∞, so (8) tends to g_i(t(x))=z_i(x), including x=1. If x=0, the expectation tends to 1{i=1}, and the first mixture term has the same limit regardless of k_n. Thus every k_n/n→x yields Θ_i^n(k_n)→z_i(x). By same compactness argument as §4 and continuous z_i, convergence uniform for k=1,...,n and step extension on [0,1] if define Θ_i^n(0)=1{i=1}. Source Θ limit formulas agree with the simple conditioned binomial expression (3), with t(x)=1−(1−x)^(1/m).

## 6. Unique threshold root and unconditional optimal limits

By established finite optimal threshold theorem, let K_n be first admissible distinct-candidate count. At a nice state (best just completed) with k distinct, acceptance has conditional success k/n by (6). If k≥K_n, rejection followed by optimal behavior uses accept-first future nice and therefore continuation value Φ_m^n(k). In particular at K_n, optimal stopping gives
  Φ_m^n(K_n)≤K_n/n.
For k=K_n−1≥1, rejection optimal; after rejecting that nice candidate, any future nice candidate must be a newly improved record (old best completed and never returns), so its number of distinct candidates is at least k+1=K_n. Hence future threshold policy again coincides with accept-first and continuation Φ_m^n(K_n−1). Therefore
  Φ_m^n(K_n−1)≥(K_n−1)/n
(with strict inequality if using earliest optimal threshold and strict lower stopping region). This independently confirms the crossing inequalities in source Proposition 11; no reliance on any erroneous Φ recurrence.

Since y_m(0)=A_∞>0 and y_m(1)=0, uniform convergence of Φ implies K_n cannot stay at 1 or n for large n: at 1 first upper inequality would contradict Φ_m^n(1)→A_∞, and at n second inequality would contradict Φ_m^n(n−1)→0. Thus the two inequalities apply along every sufficiently large n. Take subsequential limit α of K_n/n; by uniform convergence and continuity both inequalities imply α=y_m(α). Endpoint values exclude α=0,1.

By (2) and geometric formula,
  y_m(x)/x=Σ_{r≥2}(1−x)^(r−1) A_{r−1}=Σ_{s≥1} A_s(1−x)^s  for 0<x≤1.
This is continuous and strictly decreasing on (0,1): every A_s>0 and the s=1 term strictly decreases. It tends to 0 as x↑1 and diverges as x↓0 since A_s≥A_∞>0 and Σ_{s≥1}(1−x)^s=(1−x)/x. Thus there is exactly one interior solution (4). All subsequential limits coincide with α_m; compactness proves K_n/n→α_m.

Finally under threshold K_n for m≥2, observe the history at the K_n-th different candidate's first appearance. This arrival is not yet nice (m≥2), and the rejected prefix contains no earlier nice with ≥K_n different candidates. From this point threshold policy equals accept-first future nice. Therefore
  P_n^m=Σ_{i=1}^m Θ_i^n(K_n) Φ_i^n(K_n).
The uniformly convergent arrays and convergent threshold give (5). If using source alternative convention after K_n rather than at K_n distinct, difference of one in index tends to zero by same continuity; for m=1 known classical result used separately.

Equation (4) yields certified computability: for x>0 truncating at s=N leaves tail ≤(1−x)^(N+1)/x because 0≤A_s≤1. The lower bound A_s≥A_∞>0 brackets root; a practical arbitrary-precision bracket can use finite partial sums and the geometric remainder at two rational x with strict inequalities, whose existence follows from strict monotonicity. The same tail bound up to the factor x holds for y_i. All A_s rational via (1) and all coefficients V rational via (2). This gives arbitrary precision with an explicit finite algorithm, independent of conditional ODE methods.

## 7. Prior and verification boundaries

- Original arXiv:2009.07911v2 HTML §§1,4–6 checked directly 26 December 2026. Garrod's Problems 2–5 stated verbatim in meaning at source Introduction; §6 expressly leaves 2/3 conditional on uniform convergence. We credit Garrod and Bayón et al. for the finite optimal threshold theorem, finite dynamic program, Garrod's Theorem 2.2 and Lemmas 2.18–2.19 exact finite product/coefficients and positive limit bound, conditional asymptotic characterization, and existing m≤2 results. 
- Conventional searches for multi-returning secretary asymptotic uniform convergence, Garrod threshold existence m>2 and exact source identifier returned original Bayón et al., earlier returning secretary and separate multiple-item models, no exact unconditional general m result found. Specialist prior art has not been exhaustively checked; no definitive first-priority or external peer review claim.
- This proof supplies the exact intended probabilistic state values and not a declaration that every displayed equation in the source arXiv v2 is correct. The observed endpoint reversal in Proposition 9 is in the arXiv text itself; whether corrected in journal typesetting remains unverified. No journal erratum claim.
- No joint m,n→∞ uniform asymptotic, no optimal threshold for other objectives, no numerical limit claim beyond m2 check. The source finite threshold and m1/m2 solutions remain prior.
