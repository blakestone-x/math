# An irreducible two-type counterexample to literal extinction moment assertions

Internally independently audited companion to Mehra-Multitype-PopulationDependent-Branching-Remark3-1-Exact-ExponentialExtinction-Conjecture-Positive-Under-Intended-Hurwitz-Reachability-Literal-Counterexamples-BoundedPenalty-Lyapunov-PriorAware-Editorial-20261228.md. Same source Mehra et al. arXiv:2609.12567, https://arxiv.org/pdf/2609.12567 §2 Eq.1, Assumptions A/B/C, §3 Thm3.1, Remark3.1 p.18. Main source repair (strict Hurwitz and accessibility) is unchanged. This strengthens its literal missing-H counterexample to irreducibility on the complete nonzero state space and irreducibility of the mean offspring matrix at every controlling count, retaining bounded offspring, accessible and almost sure extinction, but with infinite mean. In particular the optional irreducibility scope of the source's QSD discussion also does not salvage its literal A/B moment claim. No additional named problem count; no settled novelty or publication. Source B printed mean and prose probability both hold exactly with value one. Exact related source searches and prior in main manuscript; no separate priority claim for classical gambler's ruin.

## 1. Model and all assumptions

Let x=(s,t)∈Z_+² denote type 1 and type 2 population. Set N=s+t, individual death rates identically 1. Define
  p_0=p_1=3/4, p_2=1/2, p_j=(1−j^-2)/2 for j≥3,
  q_j=1−p_j,   e_j=η 2^{-j}, j≥0,
where η>0 is a sufficiently small fixed constant specified below. At a type-1 death in state with controlling size s=j, the offspring vector ℓ has probabilities
  ℓ=(2,0): p_j−3 e_j/2,
  ℓ=(0,0): q_j−e_j/2,
  ℓ=(1,1): e_j,
  ℓ=(0,1): e_j.
All are strictly positive for sufficiently small η, sum to one, and total offspring mean equals 2p_j. A type-2 death deterministically produces one type-1 individual and zero type-2. All rates/first/second offspring moments bounded and convergent in j; support has at most 2 total elements, satisfying C. A/B hold with K=2, B value1, as follows.

The offspring mean matrix and mean increment matrix are
  M(j)=[[2p_j−2e_j, 2e_j],[1,0]],
  G(j)=M(j)−I=[[2p_j−2e_j−1,2e_j],[1,−1]].
M and G are irreducible for every finite j (both off-diagonals positive), and the latter matrix has trace 2p_j−2e_j−2<0 and determinant 1−2p_j. Its eigenvalues are real (discriminant includes positive off-diagonal product). Hence its spectral abscissa has exactly sign(K−j) with K=2. But H=lim G(j)=[[0,0],[1,−1]] has zero eigenvalue and −H is singular. This is precisely the source's missing strict-limit assumption, not a failure of written A.

The nonzero state graph is irreducible. From any state first convert every type-2 individual to type 1, then adjust total population to any desired positive integer using type-1 2-offspring or zero-offspring events while avoiding zero, then use individual type-1→type-2 switches (offspring (0,1)) to achieve any prescribed type composition, including all type 2 if desired. Each chosen step has strictly positive rate whenever its parent exists. From any positive state 0 is accessible by first conversion then successive zero-offspring events. Nonexplosion follows bounded offspring and total rate N.

## 2. Almost sure extinction via a near-critical log penalty

Let
  V(s,t)= log(N+1)+a (3−s)_+/(N+1)² ,
where a>4 is a fixed numerical constant, e.g. a=10. V≥0 and goes to infinity with N (unlike a bounded function). We show LV≤0 outside a finite set of total sizes. All updates change N by at most one; for type 1 the mean increment of N is 2p_s−1, and type 2 conversions leave N unchanged. By concavity of log,
  L log(N+1) ≤ s(2p_s−1)/(N+1).                         (2.1)
Here the derivative bound is valid for both ±1 increments at N≥1. Nonzero states with s=0 have no type-1 events.

For s<3, each type-2 conversion reduces the second term in V by a/(N+1)² exactly, with rate t=N−s. Type-1 events in this strip have rate ≤2; both old and new penalty values have magnitude O(a/N²) uniformly over those events when N large, since s shifts by at most one and N by at most one. Thus their aggregate upper drift is O(a/N²). Since (2.1)≤2/(N+1),
  LV≤2/(N+1)−a(N−s)/(N+1)²+O(a/N²)<0
for sufficiently large N uniformly over s<3. At s=3, the log drift is at most −1/[3(N+1)], using 2p_3−1=−1/9. Type-2 events cannot create penalty; type-1 events can introduce at most a/N² in it and have total rate3, so LV≤−1/[3(N+1)]+3a/N²≤0 for all sufficiently large N. For s>3 neither type of event can introduce penalty, because s decreases by at most one. The log drift is nonpositive by (2.1). Hence there exists R₀ with LV≤0 on N>R₀.

Put C={N≤R₀}, including origin. For a starting state outside C, let τ_C be first entrance and τ_R the first time total size reaches R>N(initial), R>R₀. The stopped process V(X_{·∧τ_C∧τ_R}) is a nonnegative supermartingale by Dynkin or direct generator calculation (bounded states and bounded jump increments). Since the total size changes by at most one, at τ_R its value is at least log(R+1); optional stopping gives
  P_x(τ_R<τ_C)≤V(x)/log(R+1).
The minimum τ_C∧τ_R is finite almost surely: the interior annulus is finite and each of its states has a finite positive-rate path to C, possibly first exiting outward. A fixed time trial and the minimum over those finite states prove geometric decay of remaining in the annulus forever. Therefore P_x(τ_C=∞)≤V(x)/log(R+1) for every R large, and tends to zero. Starting from C there is a uniform positive probability of absorption within one fixed positive time, by finite paths to zero and finiteness of C. On failure, wait for the next entrance to C (a.s. finite by the previous argument) and repeat. Strong Markov gives a geometric bound on the probability of consecutive failed trials, proving τ₀<∞ a.s. from every state. This does not assert any uniform time moment for the near-critical return.

## 3. Infinite mean despite irreducibility: preserving critical excursions in the axis

Compare until leaving the type-1 axis to the baseline one-type birth-death process Z(s) with up/down probabilities p_j,q_j and holding rate j; this is the unperturbed axis process from the main counterexample. Its jump-chain scale increments r_0=1, r_j=∏_{i=1}^j q_i/p_i, and S_j=Σ_{k=0}^{j−1}r_k. Since factors for i≥3 equal (1+i^-2)/(1−i^-2), r_j is bounded above and below by positive constants, so S_j is comparable to j. The baseline is absorbed a.s. (probability to reach N before 0 from fixed j is S_j/S_N→0, and no infinite trajectory can remain in a fixed finite positive set forever). From initial 1,
  P_1(T_N<T_0)=1/S_N.
Expected total visits to each state j before extinction equal 1/(q_j r_{j−1}), uniformly bounded by a finite C₀: indeed probability of reaching j is 1/S_j, and from j the probability of hitting 0 before another visit to j is q_j r_{j−1}/S_j, giving the geometric visit law. All hitting symbols here can refer either to jump chain or continuous process since no state is skipped.

For j<N let B_j be number of visits to j before T_N∧T_0. Write E for event T_N<T_0 of baseline. By conditional future hitting probability S_j/S_N at each visit (strong Markov, sum nonnegative over visits),
  E_1[B_j 1_E]=(S_j/S_N) E_1 B_j.
Since P(E)=1/S_N, E[B_j | E] = S_j E B_j ≤ C₀ S_j≤C₁ j, with C₁ independent of N,j. In particular the expected number of visits to low states in a large successful excursion does not blow up with N.

On the axis (j,0) the actual process's two good transitions (remaining on axis, total up/down) have probabilities p_j−3e_j/2, q_j−e_j/2. Their ratios to baseline p_j,q_j are each at least 1−b_j with b_j=6 e_j (since all p_j,q_j≥1/4), provided η small. The two remaining transitions each produce at least one type-2 individual and are declared bad. Holding rates along a good path coincide. For any baseline successful finite jump path from 1 to N before 0, the probability of the corresponding actual good path is at least its baseline probability times ∏_{j<N}(1−b_j)^{B_j}. Distinct successful jump paths give disjoint events; summing them (or using the standard likelihood product) yields
  P_{(1,0)}(reach (N,0) before zero and before any bad transition)
    ≥ P_1(E) E_1[∏_{j<N}(1−b_j)^{B_j}|E].
For b_j∈[0,1], pathwise product≥1−Σ b_j B_j. Choose fixed η>0 so small that probabilities in §1 positive, b_j<1, and
  Σ_{j≥1} C₁ j b_j=6η C₁ Σ j2^-j≤1/2.
Then conditional expectation of product≥1/2 uniformly in N. Therefore
  P_{(1,0)}(reach (N,0) before zero and any bad transition)
      ≥ 1/(2 S_N)≥c₂/N.                                (3.1)

Now start baseline at N large (N≥6). Stop at σ, first exit from [N/2,2N]. Its generator for identity is j(p_j−q_j)=−1/j and quadratic jump increment rate is j. Thus until exit,
  M_t=Z(t∧σ)−N + ∫₀^{t∧σ} [1/Z(u)]du
is a square-integrable martingale with E M_t²=E∫₀^{t∧σ} Z(u)du≤2N t. For t=a₀N, choose fixed a₀=1/100. Integrated drift magnitude ≤2a₀, and an exit before t entails max displacement at least N/2, hence sup_{u≤t}|M_u|≥N/3 for large N. The submartingale maximal inequality on |M|² gives
  P_N(σ≤a₀N)≤18a₀<1/4.
The number of baseline jumps before σ∧a₀N has expectation at most 2a₀N² by compensator. Couple actual jumps from (N,0) to baseline until the first bad transition by maximal coupling: the two good actual probabilities are obtained by subtracting 3e_j/2 and e_j/2 from the corresponding baseline outcomes, assigning the missing probability 2e_j to bad outcomes. Hence mismatch probability conditional on a common current axis state j is exactly 2e_j, and the holding rates agree until mismatch. On the above stopped interval j≥N/2, so by conditional union/compensator bound
  P(mismatch before σ∧a₀N)≤2η2^{-N/2}·2a₀N²=o(1).
Consequently from (N,0), actual survival for at least a₀N has probability ≥1/2 for all sufficiently large N (no baseline exit and no mismatch suffice). Combining with (3.1) at first reaching (N,0), applying strong Markov, and noting the time spent reaching N is nonnegative, gives
  P_{(1,0)}(τ₀>a₀N)≥c₂/(2N).
Choosing N=ceil(t/a₀) shows P(τ₀>t)≥c₃/(1+t) for all large t. Hence E τ₀=∞ by tail integration, and no positive exponential moment exists.

Thus even with irreducible finite-mean matrices, irreducible killed process, bounded reproduction, positive death rates and almost sure accessible extinction, literal Assumptions A/B/C do not imply even finite mean. No contradiction with the strict repaired Hurwitz theorem, because H here is critical. The example is not claimed to exhaust the critical-limit classification. The source's optional irreducibility-to-QSD corollary needs exponential-moment premise, which this example falsifies; no new claim concerning quasi-stationary convergence. Two independent mathematical and source audits passed; external novelty remains provisional.