# Faster refresh reduces every supermodular temporal functional without stochastic monotonicity

Internally reviewed mathematical manuscript, December 25, 2026. The exact predecessor (17131 UTF-8 bytes, SHA256 1e0a7cec9b2b094c030d6b4b8b7a4490d6001ed3fbe5c270580da4b302f996fd) received two independent mathematical PASS reviews, by a fresh cold reviewer Geometry2 and the director. This revision changes only review status and priority documentation; theorem and proof remain unchanged. An explicit reversible four-state chain with every off-diagonal rate strictly positive answers affirmatively Leskelä's published Problem 3 (arXiv preprint Problem 2), including its discrete-time damping counterpart. The general mechanism is an independent-mark refinement construction for arbitrary finite product coordinates and state-independent subset refresh clocks, even when those clocks are shared among coordinates. Priority remains provisional after direct supplemental screening and independent mathematical audits. This is not a new disproof of Ross's second conjecture, which is already disproved by Shmalo (2026).

## 1. Exact question and statements

Leskelä, *Ross's second conjecture and supermodular stochastic ordering*, Queueing Systems 100 (2022), 213–215, DOI 10.1007/s11134-022-09824-0, version of record p. 215 (author-host reprint physical p. 4), Problem 3 asks whether there exists a stationary ergodic continuous-time Markov chain on an ordered numerical state space that is not stochastically monotone, but whose sped-up process has decreasing supermodular stochastic order. The arXiv:2204.11856v1 preprint p. 3 calls this Problem 2. The same published paragraph also raises the discrete-time analogue using the dampened matrix (1−c)I+cP. The desired comparison is between entire finite-dimensional distributions, not just pair covariances or bivariate concordance.

For finite vectors A,B of real variables write A≤sm B if Eφ(A)≤Eφ(B) for every real supermodular φ, i.e. φ(x)+φ(y)≤φ(x∧y)+φ(x∨y) with coordinatewise minimum/maximum. Expectations here are finite whenever the vector has finite support and φ is real-valued on that support. For stochastic processes write A≤sm B if this holds for every finite ordered or unordered collection of observation times, including repetitions. Stochastic monotonicity of a Markov chain on a totally ordered finite state space means, for any t≥0 and x≤y, that its time-t law from x is stochastically dominated in the ordinary increasing-function order by the law from y.

**Theorem A (refresh mechanism).** Let E_1,...,E_d be finite totally ordered state spaces, with probability measures μ_i, and let Z=(Z_1,...,Z_d) start with independent coordinate marks of laws μ_i. For every nonempty subset S of [d], run an independent Poisson clock of rate r_S≥0. On its event independently replace all coordinates in S by fresh marks of their respective μ_i laws, independent even within the same refresh event. Assume all marks and clocks mutually independent. Let F:∏E_i→R be coordinatewise nondecreasing and set λ(t)=F(Z(t)). Then for every 0<c_1≤c_2,

    (λ(c_2 t):t∈R) ≤sm (λ(c_1 t):t∈R).

In fact the finite-dimensional comparison holds when any ordered observation gaps are individually increased, holding others fixed; and when individual subset clock rates are increased, even if overall scaling is not uniform. Use the stationary process on the whole time line, or equivalently start product marks at the first observation.

For the discrete analogue let P be the kernel which samples a subset S (possibly empty) from a fixed distribution, then refreshes its coordinates independently as above. For 0<c≤1 consider the dampened kernel P_c=(1−c)I+cP, initialized with the product distribution. Then (F(Z_n^{(c)}):n≥0) is decreasing in supermodular order in c. The same is true under independent coordinatewise increases of integer observation gaps.

If F is injective, the observed process is itself Markov. If each coordinate is refreshed at positive total rate and μ_i has full support, the finite chain is irreducible, hence stationary ergodic. All these refresh kernels are reversible for the product distribution.

**Theorem B (explicit affirmative answer).** Let Z_1,Z_2 be two fair binary coordinates. Refresh Z_1 alone at rate 2, Z_2 alone at rate 4, and both simultaneously at rate 1. Let λ=Z_1+2Z_2, on the ordered states 0,1,2,3. The observed chain is reversible with uniform stationary law and generator

    Q = (1/4) [ -15   5   9   1
                  5 -15   1   9
                  9   1 -15   5
                  1   9   5 -15 ].

It is not stochastically monotone, but it is decreasing in supermodular temporal dependence under increasing modulation speed, for all speeds and every finite-dimensional test. The discrete kernel P=I+Q/7 is likewise not stochastically monotone; every positive damping P_c remains nonmonotone, and its stationary process satisfies the desired speed comparison for all c∈(0,1].

Thus both continuous and discrete versions of Leskelä's existence question have affirmative answers, even with strictly positive transitions between all pairs of states. The construction yields a class of such examples, not merely a bivariate covariance comparison. This also shows that stochastic monotonicity is not necessary for the sufficient queue-workload property (2) in Leskelä, and hence not necessary for the mean workload speed ordering (1) for stable queues to which Bäuerle–Rolski's comparison applies. The example may be multiplied by any small positive constant to ensure stability for any specified finite positive mean service time.

## 2. Deterministic refinement inequality

Fix finite observation indices [m] and a partition of them for each coordinate i. In coordinate i, assign a single mark of law μ_i to each block of that partition; different blocks and different coordinates receive independent marks. Evaluate F at each observation using the d marks of its index. Then refinement of any one coordinate's partition, or several coordinate partitions simultaneously, decreases the supermodular order of the vector of observations.

It is enough to split one block of one coordinate into two nonempty pieces A and B. Condition on all marks in other blocks and coordinates, which are unaffected. Before splitting, let U have the mark law μ_i and be assigned to both pieces. After splitting, let U,V be independent identically distributed with law μ_i, assigned to A and B separately. For a deterministic pair u,v write x(u,v) for the vector of resulting observations, holding the conditioning marks fixed.

Because F is nondecreasing in this coordinate, and A and B are disjoint observation sets, if u≤v then

    x(u,v) ∧ x(v,u) = x(u,u),
    x(u,v) ∨ x(v,u) = x(v,v).

If v≤u the two right-hand sides are interchanged. Values at indices outside A∪B are unchanged. By supermodularity,

    φ(x(u,v)) + φ(x(v,u))
       ≤ φ(x(u,u)) + φ(x(v,v)).

Take expectation over the iid pair U,V. Their exchangeability makes the expectation of the two terms on the left identical, and the two on the right identical. Dividing by two proves the comparison under the conditioning; integrating proves it unconditionally. Every finite refinement is a sequence of such splits. This proof needs no coordinate convexity of φ and no independence of the *random partitions* between different coordinates; all that is required is independent block marks conditional on the partitions.

## 3. Continuous-time refresh clocks

Use ordered distinct times t_1<...<t_m initially; repeated observations can be included as zero gaps, with no cut. For each coordinate i, take its successive time indices to lie in the same block until an event refreshes that coordinate between consecutive observations. A refresh in any subset containing i creates a block boundary for i, whether or not the newly drawn mark equals its predecessor. Conditional on the full subset-clock schedules, the values at each coordinate's observation blocks are independent marks of law μ_i. This includes its first observation: the initial product mark law is preserved by every deterministic subset refresh, and the marks at all subsequent refreshes are independent. Even when two coordinates refresh simultaneously, their two new marks are independent. Thus conditional on the resulting partition tuple, the independent-block construction of §2 is exact. Values at duplicated observation times are assigned to the same block in every coordinate; arbitrary unordered times are obtained by permuting the output, which preserves the defining inequality for supermodularity.

To compare two common speed parameters c_1≤c_2, regard the first set of clocks as having rates c_1 r_S in observation time, and add independent clocks of rates (c_2−c_1)r_S. The union in each subset S is exactly the faster Poisson clock in distribution, independently across subsets. Every observation boundary created by a slow refresh is also a boundary for that coordinate in the faster process. Hence almost surely the fast partitions refine the slow partitions coordinate by coordinate. Given both schedules, compare independent marks for the corresponding partition tuples by §2. Then integrate over schedules. No coupling of mark values between speeds is needed, only the refinement coupling of partitions.

For coordinatewise increases of individual subset rates the same superposition applies. For comparisons of observation gap vectors Δ=(Δ_1,...,Δ_(m−1)) and Δ' with Δ'_j≥Δ_j, use the counts of each subset's clock in each gap; the counts are independent Poisson with mean r_S Δ_j. Couple each faster count as the slower count plus an independent Poisson of mean r_S(Δ'_j−Δ_j). A cut is determined by at least one event of a subset containing its coordinate, so faster partitions refine slower. Again §2 applies. This proves full finite-dimensional comparison rather than only stationary autocorrelation inequalities.

Detailed balance of each refresh kernel follows by conditioning on unchanged coordinates and exchanging the old and new independent μ_i marks at the refreshed coordinates. Mixture and sum of the resulting detailed-balance kernels preserve the product law and reversibility. If each coordinate is refreshed at some positive rate, choose a finite sequence of positive-rate subset events whose union covers [d]. Prescribe all newly drawn marks to agree with any desired target state (possible with positive probability by full support); there is positive probability of this finite event sequence in a sufficiently long interval and no others. Thus any state can reach any other. For finite CTMC, irreducibility implies stationary ergodicity; if needed one can construct the two-sided stationary version by standard consistency or sample product initial marks at the earliest requested time. An injective F relabels the states without losing the Markov property.

## 4. Discrete-time damping

At each integer transition step independently sample a subset S from the base mixture and independently U uniform on [0,1]. For damping c perform the subset refresh exactly if U≤c. This gives P_c since at U>c the state is unchanged. Share the subset choices and uniforms across speeds to make all slow refresh events included in the fast schedules. Conditional on the schedules, the same independent block marks are used in distribution, and refinement gives the supermodular comparison by §2. To compare different integer observation gaps, generate extra independent transition choices in each lengthened gap, retaining all original choices in that gap. This again preserves every old coordinate cut. The proof includes c=0 as a frozen product law comparison, although stationary ergodicity need not hold at c=0. The published question uses positive c.

The kernel P above may equivalently be uniformization at the total positive subset-clock rate R=Σr_S; indeed Q=Σ r_S(K_S−I) and P=Σ(r_S/R)K_S=I+Q/R. This is a bona fide stochastic matrix; no assumption of infinitesimal comparison at discrete times is used.

## 5. Verification of the explicit example

Under Z_1-only refresh at rate 2, a given state flips its first bit with rate 1; under Z_2-only refresh at rate 4 it flips its second with rate 2. Under joint refresh at rate 1, it moves to any specified distinct binary pair at rate 1/4. Thus under λ=Z_1+2Z_2:
* From 0, the respective rates to 1,2,3 are 5/4,9/4,1/4.
* From 1, the rates to 0,2,3 are 5/4,1/4,9/4.
* From 2, the rates to 0,1,3 are 9/4,1/4,5/4.
* From 3, the rates to 0,1,2 are 1/4,9/4,5/4.
Each exit rate is 15/4, giving the asserted symmetric generator. Every off-diagonal entry is positive; product Bernoulli(1/2) law is uniform and reversible.

Take ordered starting states 1<2 and increasing test g(x)=1{x=3}. Both initial g values vanish. As t↓0,

    E_1 g(λ(t)) − E_2 g(λ(t))
        = (Q_13−Q_23)t+O(t²) = t+O(t²)>0.

Here row/column labels are 0,1,2,3. This reverses the required monotonicity inequality, hence Q is not stochastically monotone; since Q is reversible, its time reversal has the same defect. For P_c, the exact difference in the time-one probabilities is c/7>0, so each dampened kernel is nonmonotone. Nevertheless the continuous-time chain and discrete kernels satisfy Theorem A with the stated F (which is injective and coordinatewise increasing in its product coordinates).

The rates are illustrative rather than fine-tuned: take arbitrary single-coordinate binary refresh rates a<b plus any positive joint refresh rate g. The corresponding transition-rate defect from lower state 1 to top versus higher state 2 to top is (b−a)/2, hence strict. The full-support Markov property and all-dimensional refinement comparison persist. The special case g=0 already follows by tensorizing the established two-state supermodular ordering; including g>0 produces every off-diagonal transition and handles dependent refresh schedules through the deterministic refinement argument.

## 6. Scope and prior

The original source explicitly distinguishes the workload monotonicity (1), the stronger sufficient dependence condition (2), and the existence question (published Problem 3). The published PDF author-host reprint is https://acris.aalto.fi/ws/portalfiles/portal/89616571/Ross_s_second_conjecture_and_supermodular_stochastic_ordering.pdf (pp. 214–215 of version of record); arXiv:2204.11856v1 at https://arxiv.org/pdf/2204.11856 is an earlier version without the referee's new arbitrary-function question, so numbering differs. Here we answer only the existence question and its discrete damping formulation, not the full necessary-and-sufficient characterization (published Problem 4), nor arbitrary deterministic transforms of doubly monotone chains (published Problem 2).

In particular Ross's original universal mean workload claim is no longer open. Yitzchak Shmalo, *Finite-state counterexamples to Ross's second queueing conjecture*, arXiv:2609.25084 (September 19, 2026), https://arxiv.org/abs/2609.25084, proves much stronger finite-state workload reversals and light-traffic characterization. The positive subclass here addresses a different question, and does not duplicate that disproof.

Bäuerle and Rolski, *A monotonicity result for the workload in Markov-modulated queues*, J. Appl. Probab. 35 (1998), 741–747, already show all-dimensional speed supermodular monotonicity for chain and reverse both stochastically monotone, and its workload implication; this includes individual binary refresh chains. Closure of supermodular order under independent convolutions is standard (e.g. Müller and Stoyan, *Comparison Methods for Stochastic Models and Risks*, 2002; Shaked and Shanthikumar, *Stochastic Orders*, 2007). Hence the independent-clock case of our explicit example is also a direct application of known results; we claim only the explicit answer to the stated existence question, and give the common-subset-clock construction and direct proof for broader scope rather than claiming a new general ordering principle. The partial-order Markov dependence-in-lag literature (notably Daduna, Szekli, and collaborators) is closely related; their ordered-state process results and the classical supermodular comonotone coupling inequality should not be mistaken for new mechanisms.

Kulik, *Monotonicity in Lag for Nonmonotone Markov Chains*, 2004, https://mysite.science.uottawa.ca/rkulik/papers/PEIS2004.pdf#page=2, Introduction and Theorem 3.1, gives examples and a substantial theorem of bivariate supermodular lag monotonicity without stochastic monotonicity. That is a prior nonmonotone dependence example, but his Theorem 3.1 is expressly for (J_1,J_n), rather than the all-dimensional time-rescaling comparison in the question. This distinction matters because higher-dimensional supermodular inequalities are not determined by pairwise comparisons.

Indexed queries using the exact question, DOI, Leskelä name, nonmonotone supermodular speed ordering and product/refresh constructions found the prior sources above and Shmalo's different question, but did not identify a direct published answer to Problem 3. Independent direct WRS catalogue screen (12,447 papers) returned zero for exact arXiv:2204.11856, Leskela supermodular stochastic order time scaling, and Markov chain time scaling supermodular order nonmonotone. Independent internal exact arXiv identifier search returned zero. These narrower screens were completed; they are not exhaustive supplemental-catalog coverage or a guarantee of priority. Two independent internal mathematical reviews passed, including conditional independent marks despite shared clocks, exact refinement inequality, discrete damping and the explicit nonmonotone generator. Priority and external acceptance remain unestablished. All proofs are elementary and given explicitly; no external peer review, formal verification or queue experiment claimed.
