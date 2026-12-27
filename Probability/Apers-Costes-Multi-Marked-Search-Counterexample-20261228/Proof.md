# Multiple marked states invalidate the simultaneous hitting-time and stationary-mass search guarantee

Internally independently audited theorem; external priority provisional.

## 1. Exact source and scope

Simon Apers and Marin Costes, *Optimizing Both Checking and Update Costs in Random Walk Search*, arXiv:2609.18833v2 revised 1 December 2026, https://arxiv.org/abs/2609.18833 and https://arxiv.org/pdf/2609.18833, SOFSEM 2027. §3 describes black-box setup (sample stationarity), update (one transition of the specified Markov chain from its current state), and check (test whether its current state is marked); initial discussion §1 includes unknown marked sets. For one marked state m, their Theorem1 proves a random-block averaged walk has expected O(1/π(m)) checks and O(HT(m)) updates with block length of order π(m)HT(m), with setup once. Their §7 (PDF pp.10–11) explicitly leaves open the multiple-marked analog or a counterexample at the same generality. §8 separately asks removal/reduction of the need to know π(m)HT(m). We answer the former negatively for the actual classical sequential black-box model, even allowing a bounded expected number of additional independent stationary setups, arbitrary adaptive randomized checks/updates, full knowledge of the transition matrix, block structure, marked mass, and stationary hitting-time parameters; we do not address quantum algorithms or remove the need for knowing parameters in the single-marked theorem.

The earlier unique-marked framework of Dohotaru–Høyer, Controlled Quantum Amplification (ICALP 2017), DOI10.4230/LIPIcs.ICALP.2017.18, and general search frameworks using extended hitting times instead of ordinary hitting time are prior. Apers–Gilyén–Jeffery STOC 2021, DOI10.1145/3406325.3451051, also discusses the quantum multiple-marked problem; our result is not a quantum lower bound or lower bound for those extended parameters. Direct earlier and current paper/title keyword searches, including exact author homepage https://simonapers.github.io/, show the source current and no precise subsequent counterexample; exact source repo query zero. The open question is also indexed at https://www.emergentmind.com/open-problems/multi-marked-averaged-walk-analogue. Specialist site-limited index searches provisional; no exhaustive priority certificate.

## 2. The hard family

Let n≥2 denote block size, L≥2 number of blocks, δ∈(0,1). Use state space X=[L]×[n], uniform invariant measure π, and transition
  P((a,i),(b,j))=(1−δ) 1{a=b}/n + δ/(Ln).
Here row/column convention immaterial since matrix symmetric. Each update either redraws a uniform index in current block with probability 1−δ or independently redraws a uniform global state with probability δ. All entries strictly positive, so chain finite, reversible, irreducible, aperiodic; stationary law uniform. In fact it is of a very elementary two-scale form. The algorithm can know everything about this chain, including the block structure and exact parameters n,L,δ.

Choose hidden full block A uniformly from [L]; independently choose I_1,…,I_L iid uniform from [n]. Define a family of admissible marked sets
  M = ({A}×[n]) ∪ { (b,I_b): b≠A }.
Thus every block either is entirely marked (one hidden block) or has exactly one marked state. All possible M have the same cardinality n+L−1 and same marked stationary mass
  p=π(M)=(n+L−1)/(Ln).                                  (2.1)
For every current unmarked state x, its block is not A and its index is not the corresponding I_b. Therefore the next-update hit probability is exactly
  h = (1−δ)/n + δ p,                                     (2.2)
independent of x and all marked identities. Conditional on an unmarked start, T_M defined as first visit to M has geometric(h) distribution on {1,2,…} by the constant conditional hazard. Starting from stationarity the time-zero hit has probability p; otherwise it has this geometric law. In particular for every deterministic M in the family
  HT(M) = (1−p)/h.                                       (2.3)
Thus revealing both exact p and exact HT(M), or even the full hitting-time distribution from stationarity, does not distinguish the hidden M. If L→∞, L=o(n), δ=n^-3, then p∼1/L, h∼1/n, and HT(M)∼n.

## 3. Explicit universal search lower bound

An algorithm may use arbitrary internal randomness and adapt its next operation to every previous observed state and check result. Setup generates an independent π state at cost one setup; update uses P from the current state; check reveals only membership of the current state in M. For additional robustness, permit keeping all previously generated walk states and selecting any already generated state as the next current state or for membership checking; updates from any stored state are genuine P transitions. This is strictly more generous than the source sequential walk. We also allow the algorithm to output an arbitrary state label at its end, even a state that it never visited or checked. We do not allow checks of arbitrary new state labels without first obtaining them by setup/update: that would be a different black-box access model and would trivially allow independent uniform guesses without paying update/setup.

For any nonnegative deterministic integer caps s,u,c on respectively number of setups, updates and membership checks (over all branches), the following holds:
  P(success averaged over hidden M and algorithm randomness)
       ≤ (s+δu+1)/L + (c+1)/n.                            (3.1)
The inequality remains meaningful when its RHS exceeds 1, then simply loose. Proof: expose internal algorithm randomness and all sampling randomness on a null run in which every membership answer is forced to be negative. This run can depend on the known chain and all revealed states but is independent of A and I_b. Truncate if an operation would exceed any deterministic cap, assigning a fixed arbitrary output label at truncation. On the actual run with hidden M, either some checked state is marked, in which case the first positive check must occur on the same prefix of the null run; or every answer is negative, in which case the output is the null run's output. This coupling is exact by induction on operations.

The number of distinct blocks generated by setups/updates during null run is at most the number of setups plus the number of global redraw transitions: a within-block redraw never introduces a new block, even if using an already stored state rather than just the latest one. Since each update tosses an independent Bernoulli(δ) for the latter mechanism, the expected number of global redraws is at most δu (conditional on each update being performed, or by preassigning u iid tosses). Given the null run, if any checked state is in the fully marked block A, that block must lie in the set of generated blocks. Probability over uniform A is at most number of generated blocks / L. The final output label might be in an ungenerated block; add ≤1/L for that event. Separately, for any fixed checked or final-output state (b,i), the probability that i=I_b is 1/n, regardless of A, and all null run labels are independent of the hidden I_b. Union bound over at most c+1 such labels gives ≤(c+1)/n. These two events cover every possible success according to the exact coupling, including arbitrary unqueried guesses. Taking expectations proves (3.1).

The same obstruction holds for expected (not capped) operation budgets. Suppose averaged over hidden M, number of setups, updates, checks have expectations ≤s_0,u_0,c_0, respectively. For any K>0 truncate before exceeding integer caps
  s=ceil(K(s_0+1)), u=ceil(K(u_0+1)), c=ceil(K(c_0+1)).
Markov/union bound on the real run shows probability of any truncation ≤3/K. Until truncation, actual original and capped runs agree, hence
  P(success) ≤ 3/K + [ceil(K(s_0+1)) + δ ceil(K(u_0+1)) + 1]/L
                     + [ceil(K(c_0+1))+1]/n.              (3.2)
This does not estimate expected costs on a possibly counterfactual null path from expected actual costs; deterministic truncation explicitly avoids that subtle mistake. If a protocol has a success guarantee for every M, its averaged success is at least the same guarantee. Likewise uniform expected budgets imply these averaged expected budgets.

Now take n→∞, L=floor(sqrt n) (discard finitely many so L≥2), δ=n^-3. Suppose an algorithm for every M attains expected O(1) setups, O(HT(M))=O(n) updates, O(1/π(M))=O(L) checks, with constants independent of instances, as required by the natural multi-marked counterpart of source. Taking K=n^{1/8} in (3.2) makes every term vanish:
  3/K→0,
  O(K)/L→0,
  δ O(K n)/L→0,
  O(K L)/n→0.
Thus average success tends to zero, so for each n there exists a deterministic marked set M in the family whose success is at most this bound. In particular no uniform positive success probability is possible. The statement applies to randomized, adaptive algorithms, even ones knowing exact p and HT and allowed a bounded expected number of extra setups; it is stronger than merely disproof of the source's specific fixed averaged matrix.

Quantitative implication. For any fixed target success q>0, take constant K=6/q in (3.2). If averaged success≥q, then
  (s_0 + δu_0 + 1)/L + (c_0+1)/n ≥ c_q >0
for all sufficiently large n,L, by absorbing rounding constants and δ≤1 into a q-dependent constant. Consequently at least one of the three operation counts is Ω_q(L) setups, Ω_q(L/δ) updates, or Ω_q(n) checks (as n,L→∞). This also follows for worst-case expected budgets. All three scale alternatives are achievable up to constants, if optimizing that coordinate at the expense of other operations:
- Repeated independent stationary setups and one check each find a marked state after expected 1/p=Θ(L) setups/checks, zero updates.
- A single setup and check after every step give expected 1+HT=Θ(n) checks and HT=Θ(n) updates.
- A single setup and repeated check after long blocks of order δ^-1 gives expected Θ(L) checks and Θ(L/δ) updates: after k≥ceil(1/δ) updates, a global redraw has occurred with probability ≥1−e^-1, so endpoint is stationary on this event. Consequently per-check marked probability at least (1−e^-1)p regardless of past. Geometric domination gives the claimed costs (upper bounds sufficient).
Thus the obstruction identifies the three natural resource scales, not a weakness of one particular algorithm.

## 4. Exact failure of the averaged-chain analog

For completeness the source's specific proposed averaged matrix P_τ=(1/τ)Σ_{k=1}^τ P^k itself can be evaluated exactly. A k-step walk begun at x, k≥1, has mixture law: with probability (1−δ)^k it is uniform in x's original block (all updates were within-block redraws), otherwise uniform globally (after first global redraw, stationarity maintained). Hence for any unmarked state x, its P_τ transition probability to M is exactly
  h_τ = (1−r_τ)/n + r_τ p,
  r_τ = 1−(1/τ)Σ_{k=1}^τ (1−δ)^k.
The stationary averaged hitting time is consequently
  HT_{P_τ}(M) = (1−p)/h_τ.                               (4.1)
For r_τ≤δ(τ+1)/2 by the Bernoulli/union bound, at τ=ceil(p HT(M))=Θ(n/L) with the above δ, we have r_τ=o(1/n), so h_τ∼1/n and HT_{P_τ}(M)∼n, not O(1/p)=O(L). This directly refutes the literal multiple-marked version of Theorem1 for the block length prescribed by the source (even though π(M)HT(M)→∞). More strongly all τ=O(n) yield the same n-order checked hitting time for this scaling. At a timescale τ≫1/δ the averaged global component becomes substantial and checks can be of order L, but then updates reach the much greater scale L/δ. Formula (4.1) makes the two regimes exact. For random blocks, the number of executed block steps until success depends on preceding blocks, but Wald's predictability identity still gives expected total updates = (τ+1)/2 times expected number of executed blocks, since the event to start block j is measurable before its independent uniform length is drawn. Initial time-zero check if performed adds at most one check. No independence of block length and its endpoint success wrongly assumed.

## 5. Scope and significance

This is a counterexample to a universal classical multi-marked ordinary-hitting-time/stationary-mass tradeoff, not just the author's proof obstacle. Reversibility, aperiodicity, full positivity, uniform stationary density and knowledge of exact ordinary hitting-time distribution do not repair it. Hidden broad marked mass lies in a single rarely accessed community, while sparse singleton marks sustain rapid ordinary first hitting in every other community, so ordinary hitting time and global stationary marked mass describe different search opportunities. The explicit lower bound remains valid for multiple stored paths and arbitrary randomized adaptation, as long as the only way to obtain new states for checking is the stated setup/update model. If one allows testing any arbitrary label at no setup/update cost, the source search task is changed and this obstruction is not asserted. A constant success guarantee is assumed, not arbitrary instance-dependent vanishing success. No statement about quantum queries, extended hitting times, local Markov access more powerful than the source, or the single-marked unknown-clock question. The primary source asks an analog or counterexample; the exact negative answer and resource lower bound supply it. Two independent mathematical and source audits passed.