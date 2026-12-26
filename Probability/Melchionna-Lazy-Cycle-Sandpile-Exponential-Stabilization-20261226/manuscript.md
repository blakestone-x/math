# Constant-laziness stochastic sandpile on a cycle has exponentially long stabilization, not polynomial time

**Post-audit status (December 26, 2026):** Two independent cold mathematical and primary-source checks PASSED: [independent-audit.md](independent-audit.md), [formal-audit.md](formal-audit.md). Frozen pre-status SHA-256 b3c05412974913a00ad8727d574d23ad1636a189a89118927c72f4f0a964f84a. Historical candidate wording describes pre-audit state. Research priority provisional, no human peer review or full Lean formalization claim. See [priority review](priority-screen.md). 

Status: exact candidate for independent mathematical, source and priority review. No external acceptance or first-priority assertion.

Primary source: A. Melchionna, *Stochastic Sandpile on a Cycle*, J. Phys. A: Math. Theor. 55 (2022), 195001, arXiv:2112.10243, https://arxiv.org/pdf/2112.10243, printed p.3 after Corollary 1 explicitly identifies as an outstanding open problem whether their stochastic sandpile on the n-cycle with a **constant** lazy parameter p (independent of n) stabilizes in polynomial time; numerical slopes suggest O(n³). Their model uses n particles on n sites, topples two particles at an unstable site with independent lazy symmetric steps, each staying with probability p and each direction with probability (1-p)/2, and counts every pair-toppling as one time step. Corollary 1 establishes O(n³) in a different p=p(n)->1 regime, under limsup log n (1-p(n))<2. No contradiction with that varying regime is claimed.

Prior work: C. Hoffman, Y. Hu, J. Richey and D. Rizzolo, *Active Phase for the Stochastic Sandpile on Z*, arXiv:2212.08293, proves nonlazy infinite-line critical density below one by half-topplings and multiscale arguments. C. Campailla, N. Forien and L. Taggi, *The critical density of the Stochastic Sandpile Model*, arXiv:2410.18905, https://arxiv.org/pdf/2410.18905, Theorem 1.3 states exponential stabilization lower bound on tori in the **nonlazy** model at Poisson density close enough to one (detailed proof for d>=2). Their Proposition 4.1 and Section 5 introduce the ARWD (instantaneous-deactivation) loop comparison using legal half-topplings and hidden parity; this is a crucial prior conceptual ingredient and fully credited. Proposition 4.2 is stated for d>=2. The proof below uses a simpler fresh hidden-parity mechanism available for every fixed genuinely positive laziness, and a direct one-dimensional harmonic-loop drift specific to a full cycle; it invokes neither their high-dimensional dormant hierarchy nor their nonlazy parity insertion lemma. Related recent uniform-toppling and independent-direction p-toppling models arXiv:2603.16304 and 2605.10361 have different instruction laws (no two particles sent to the same neighbour), and do not directly answer Melchionna's model. Current conventional exact source/name/laziness/stabilization searches found the source, the author's 2023 thesis repeating the question, HHRR and CFT nonlazy work, and these other instruction models, not an exact settled positive-laziness result. Live GitHub math exact 2112.10243 yielded zero before starting at main 5bf6641ad8695957554408d2a146088634c9c587. Priority provisional; no specialist completeness assertion.

## 1. Main theorem

Fix p in (0,1), constant independent of n. On the n-cycle, place exactly n particles in an initial configuration eta_n. Let k_n be the number of vertices initially hosting at least two particles. Let T_n be the number of pair-topplings until stabilization (one particle at each vertex), for the exact Melchionna process with independent two-particle lazy toppling instructions. The abelian property makes T_n independent of legal toppling order at fixed stacks.

**Theorem.** For each p in (0,1) and c0>0, there exist c>0 and n0 finite depending on p,c0 such that for every n>=n0 and every deterministic configuration eta_n with k_n>=c0 n,
\[
\mathbb P(T_n<e^{cn})\le e^{-cn}.
\]
In particular this holds for the explicit deterministic alternating configuration of floor(n/2) doubles and the same number of holes, with one leftover singleton for odd n. It also holds with possibly smaller c for the random initial configuration of n independent uniform vertices. This refutes the proposed polynomial stabilization for fixed p, for both a simple deterministic initial family and the usual uniform multinomial occupancy family.

No assertion for an initially stable or o(n)-defect configuration is needed to disprove the proposed general bound. No uniformity as p->0 or p->1; the constants can deteriorate extremely rapidly, consistent with the finite-size numerical observations and the source's distinct p(n)->1 result. The prior nonlazy exponential phase is not claimed new.

## 2. Half-stack realization and comparison with ordinary topplings

At each vertex x independently take an infinite stack of independent instructions with values 0,+1,-1 with probabilities p,(1-p)/2,(1-p)/2. Here 0 leaves the particle at x, +1 sends clockwise and -1 sends counterclockwise. Ordinary topplings consume two successive instructions at x whenever at least two particles are present, simultaneously choosing those two particles; as changes of occupancies this agrees exactly with applying the two displacements sequentially. In particular even if the second instruction is null and the first moved, the second half-step is still defined on the remaining particle.

For a sequence of individual half-instructions, let m(x) count its consumed instructions at x. Call a single half-step legal when either:
- the site contains at least two particles; or
- it contains at least one particle and m(x) is odd.
After a half-step, increment m(x) even if the instruction is 0. This is the usual half-toppling legality (HHRR, CFT) with null instructions included.

The elementary least-action comparison is important. If a full stabilization by pair-topplings has ordinary odometer v(x), its half-count vector M(x)=2v(x) is even at each site, and applying its instructions leaves all occupancies 1. Every legal half-step sequence has coordinatewise count m(x)<=M(x). Otherwise inspect the first step that would exceed M at some x. Just before it m(x)=M(x) even, with every other count <=M. The amount sent out of x matches the full stabilization (null instructions send nothing), while the amounts sent into x from every other vertex are no larger than those of the full stabilization, by monotonicity in consumed prefixes. Thus its current occupancy is <=1 and a half-step at even count is illegal. Contradiction. Therefore any legal half-step sequence of total length H implies T_n>=H/2. This proof also shows no need for a particular ordinary toppling order.

For completeness ordinary stabilization is almost surely finite for p in (0,1), though an infinite time would already satisfy the lower bound. From any unstable configuration, a prescribed sequence of ordinary topplings can move one excess particle to a hole along a shortest path through occupied sites, choosing exactly one of the two instructions to move toward the hole and the other to be null. Every prescribed instruction pair has positive probability. Repeating over the finitely many holes yields a finite successful path from every configuration; the finite state Markov chain under any fixed conventional choice of unstable site can alternatively use the abelian comparison with this chosen path. In particular, choose this mobile-particle rule when executing ordinary pairs, retrying after other outcomes, or use finite-state uniform positive probability of the desired legal path under a randomized full-support unstable-site rule. Since the abelian stabilization count agrees almost surely across legal orders, the full stabilization time is finite. The lower-bound proof below does not require this finiteness argument.

## 3. Initial legal fill and hidden null parities

Starting at eta_n, move one excess particle at a time from any (deterministically chosen) site of occupancy >=2 along its stack walk until it reaches a hole, then leave it there. More precisely remove the viewpoint of one mobile particle while keeping all other particles fixed, and execute half-instructions at the site of that mobile particle until its first arrival to an otherwise empty site. At each half-step before that arrival, the mobile particle sits on a site with at least one other particle, so its occupancy is >=2 and every such step is legal regardless of parity. Each walk fills one hole, so after finitely many walks (each finite a.s. on the connected finite cycle) all occupancies are one. This is a legal sequence of half-steps, not necessarily paired.

We use auxiliary binary flags on all vertices after this fill: every initially double-or-higher vertex is marked active, and every other vertex asleep. The actual particle occupancies are all exactly one regardless of flags. Every vertex marked active has had at least one **non-null departure** during the fill: its occupancy decreased from at least two to one, despite nonnegative incoming moves.

The hidden lazy instructions provide the following useful source of fresh parity randomness. A group of instructions up to and including the next non-null departure consists of a random number G of nulls followed by an independent direction D, where
\[
\mathbb P(G=k)=(1-p)p^k,\quad k\ge0,\qquad
\mathbb P(G\ {\rm odd})=p/(1+p),\quad
\mathbb P(G\ {\rm even})=1/(1+p).
\]
Set \(\zeta=p/(1+p)>0\). Thus G+1 toggles parity, with probabilities of either parity in [zeta,1-zeta]. On walks during the fill, the decision to continue until reaching a hole depends only on the non-null step skeleton, not the null counts. To form the visible history, reveal the skeletons (starting sites, sequences of non-null step directions/visited sites and ending holes) but leave all these geometric null counts hidden. These counts are mutually independent, in particular across distinct sites, conditionally on all revealed skeletons. Actual half-counts are constructed with those hidden counts, but the visible history records only their prescribed skeletons. At the end of the fill, the per-vertex hidden half-count parities are conditionally independent given this visible history; at every initial active vertex, the probability of odd is in [zeta,1-zeta], because at least one independent G+1 summand occurred there. All unused stack instructions are fresh independent IID instructions conditional on all departures already sampled, and hence also conditional on the coarser visible history and the used parity. This is the standard deferred sampling of independent stacks at their used prefixes.

## 4. Exact macro-step coupling on the full cycle

From the all-one occupancy, use the flags to decide a sequence of auxiliary macro-steps. In each step with at least one active vertex, choose an active vertex x by a deterministic function of the current flags (the choice is specified in Section5). We will keep all actual occupancies one at the end of every macro-step. Write \(\mathcal F\) for the visible history. It includes earlier chosen vertices, parity reveals of vertices at their own previous choices, any selection coins, inspected initial instructions at launches, and skeletons of any intervening walks, but not the geometric null counts of occupied-site departures within those walks. It includes the current flags.

The invariant is that conditional on this visible history the per-site used half-count parities are independent (some may be deterministic), with
\[
\pi_x:=\mathbb P(m(x)\ {\rm odd}\mid\mathcal F)\in[\zeta,1-\zeta]
\quad\text{at every currently active site.} \tag{1}
\]
It holds at the end of the fill. The unused instructions are likewise fresh independent stacks, independently of used parities and visible history. We explain the update in a way that proves this invariant exactly.

Reveal parity at the selected active x. If it is even, do not attempt any half-step. If it is odd, toss an independent coin of success probability \(\zeta/\pi_x\le1\). On failure also do not attempt any half-step. On success execute one half-instruction at this singleton; legality follows from its odd half-count. Inspect its value:
- If it is null, it is consumed, the occupancy stays one, and no further half-step is needed.
- If it is non-null, let the resulting mobile particle continue to walk until its first return to x. Every intervening vertex other than x has one original particle and the mobile particle, so every half-step there is legal regardless of parity. Nulls at these intervening vertices are consumed in full geometric-prefix groups until the next non-null departure. Stop on reaching x, whose empty site is now filled. No departure from x occurs during this loop after the initial instruction.
At the end, in every case mark x asleep. If there was a loop, mark every other visited vertex active (leave existing active flags untouched). Otherwise no other flag changes. This never changes the full all-one occupancies at macro-step endpoints. Every physical half-instruction used is legal as shown above.

The macro-step succeeds in launching a true non-null loop with conditional probability exactly
\[
\alpha=\pi_x\cdot(\zeta/\pi_x)\cdot(1-p)=\zeta(1-p)>0. \tag{2}
\]
Conditional on this outcome and the visible history, its non-null skeleton is exactly a simple symmetric random walk from x until its first positive return to x, with uniform first direction; this uses the freshness and independence of unused instructions. The null instructions at subsequent occupied sites are independent geometric groups conditional on the skeleton.

Here is the detailed preservation of (1). Selecting x is visible-history measurable. Revealing only its own parity conditions only that site's hidden parity, by the assumed conditional independence across sites. The selection coin and first lazy instruction are independent of all other hidden parities and prior used counts; their revealed values provide no information about other sites. If the first instruction is null, the remaining unused suffix remains iid, by fresh one-instruction sampling. If it is non-null, the rest of the loop is sampled as independent geometric G plus direction groups at occupied sites. Its skeleton and visited set depend only on the directions and the original empty site x, and not on the geometric counts or any prior parity. Hence after revealing the skeleton, the new hidden G counts at different sites remain independent of each other and of all old hidden parity variables. At every visited y≠x at least one such departure group is consumed before return, so m(y) increments by a sum including an independent G+1 and its conditional odd probability lies in [zeta,1-zeta], regardless of its previous parity. At every unvisited y≠x the prior conditional parity law is unchanged. All these new hidden parities are still mutually conditionally independent. The selected x becomes asleep, so its possibly newly revealed parity need not meet (1); any future reawakening must occur through another loop that visits and departs from x, restoring the same interval bound. These arguments also preserve the conditional freshness of stacks: the construction generates only consumed instructions, one at a time or as complete independently sampled geometric-plus-direction groups, leaving each unused suffix independent of generated prefixes, visible observations and parities. Thus the invariant follows by induction. The conceptual exposure can be implemented on a product space with separate geometric variables and directions for each complete group and fresh independent null/direction draws for the single launch instruction; memorylessness guarantees the same iid stack law. No future instruction is inspected and then discarded.

The use of hidden null counts is specific to every **fixed positive** p; the bound zeta is zero for the nonlazy case, and that case uses the different parity-insertion mechanism in CFT. This construction is a lower-bound comparison: flags need not correspond to any actual activation/sleep state of the original particle process.

## 5. Harmonic-loop drift from a deterministic cycle choice

Let K_t be the number of active flags before macro-step t, so K_0=k_n. At each chosen active x one flag sleeps, and if a successful loop occurs, let W_t be the number of previously asleep vertices (other than its starting x) visited and newly marked active. Then exactly
\[
K_{t+1}-K_t=W_t-1,\qquad W_t\ge0. \tag{3}
\]
If K_t=0 terminate. For K_t>floor(n/2) choose any active vertex. For 1<=K_t<=floor(n/2), choose an active x so that among its first r clockwise successors at least r/2 are asleep for every r=1,...,n-1. Such x always exists by a circular minimum-prefix argument: mark asleep +1 and active -1, whose total is nonnegative. Rotate the sequence to start with any active, so a partial sum is negative. Choose an index of global minimum among sums after each of the n entries; it must end at an active entry (choose the first index of the minimum, and minimum is strictly below the initial 0). All prefixes of the following rotation are nonnegative, by minimality before wrapping and nonnegative total after wrapping. The site at that minimum is the desired active x. This is a deterministic flag-history rule (break ties by fixed vertex order).

For the loop of Section4, conditional on launch, probability the first step is clockwise and it reaches clockwise distance r before returning to x is exactly 1/(2r), for any integer 1<=r<=n-1. Indeed after a clockwise first move, before hitting either x or vertex r the skeleton is simple symmetric random walk on 0,...,r started at 1; gambler's ruin probability to hit r before0 is 1/r. To reach r it must have visited every clockwise successor up to r. In the selected configuration, at least r/2 of these were asleep. Therefore for every integer j>=1 with 2j<=n-1,
\[
\mathbb P(W_t\ge j\mid\mathcal F_t)\ge\alpha/(4j)
\quad (1\le K_t\le\lfloor n/2\rfloor). \tag{4}
\]
The estimate is conditional on the full visible history, not just on K_t, and uses no independence between successive flags.

Choose a fixed positive integer R so large that
\[
(\alpha/4)\sum_{j=1}^R 1/j>1.
\]
This is possible since the harmonic series diverges, and R depends only on p. Assume n>=2R+1. Define a bounded nonnegative integer random variable Z (an auxiliary comparison law) by tail probabilities \(\mathbb P(Z\ge j)=\alpha/(4j)\) for 1<=j<=R, and zero for j>R. Equation (4) shows conditional stochastic domination of Z by W_t on the given active-count region. Since \(\mathbb E Z>1\), for some theta>0,
\[
e^\theta \mathbb E e^{-\theta Z}<1.
\]
This follows by differentiating at theta=0, as Z bounded. Thus by (3),
\[
\mathbb E[e^{-\theta K_{t+1}}\mid\mathcal F_t]\le e^{-\theta K_t}
\quad \text{when }1\le K_t\le \lfloor n/2\rfloor . \tag{5}
\]
Here e^{-theta Z} is decreasing, so the conditional stochastic domination is in the correct direction. This is a strong finite-size drift despite extremely small fixed p or 1-p; n0 can be correspondingly huge.

## 6. Exponential persistence and transfer to original stabilization

Write h=floor(n/2), and suppose k_n>=c0 n (necessarily k_n<=h since total n). For a stopped excursion starting at any k between1 and h, optional stopping of the bounded supermartingale (5) at the first hitting time of 0 or >h, truncated at arbitrary finite time, gives
\[
\mathbb P(\text{hit }0\text{ before leaving }[1,h]\mid \mathcal F_{\rm start})\le e^{-\theta k}.
\]
Letting the truncation grow is justified by monotone convergence of the hitting event; no need for finite exit time. This uses that the exponential has value 1 at the event of hitting0 and is otherwise nonnegative. Each later entry from >h into [1,h] occurs at exactly h because K loses at most one per macro-step. Consequently, for any deterministic L_steps,
\[
\mathbb P(\text{flags extinguish by }L_{\rm steps})
\le e^{-\theta k_n}+L_{\rm steps}\,e^{-\theta h}. \tag{6}
\]
To formalize the union bound, use conditional excursion estimate at the first start and at every entry stopping time <=L_steps, or sum over deterministic candidate entry times using iterated conditioning. Choose L_steps=floor(exp(b n)) for fixed \(0<b<\min(\theta c_0/4,\theta/8)\). Since h>=n/2-1, (6) is at most \(e^{-c_1 n}\) for some c_1>0, for sufficiently large n. On the complementary event the construction performs at least L_steps macro-steps, all legal half-instruction sequences. The elapsed raw half-instruction count is at least L_steps-n. Indeed telescoping (3) yields
\[
\sum_{t=0}^{L_{\rm steps}-1} W_t=L_{\rm steps}+K_{L_{\rm steps}}-K_0
\ge L_{\rm steps}-n.
\]
Each newly woken vertex in a loop is distinct and visited before returning to x and hence entails at least one actual half-instruction/departure in that loop; no-departure steps wake none. Thus total legal half-instructions in these macro-steps dominate this sum. The initial fill adds a nonnegative count. Least action in Section2 then gives \(T_n\ge (L_{\rm steps}-n)/2\). Choosing c>0 smaller than b,c_1 and n sufficiently large proves the theorem.

For random initial occupancy by n independent uniformly placed particles, let k_n count vertices hosting at least two. Then \(\mathbb E k_n=n\,\mathbb P(\mathrm{Bin}(n,1/n)\ge2)\sim (1-2/e)n>0\). Changing one particle's initial location alters k_n by at most 2, so bounded differences gives probability exponentially small that k_n is less than (1-2/e)n/2 for all large n (or choose any smaller positive constant). Condition on the configuration and apply the uniform deterministic theorem with that c0. This yields the same exponential lower bound up to changes in c.

## 7. Interpretation and limits

Melchionna's fixed-p polynomial question is answered negatively by exponential lower bound for all fixed p in (0,1) on initial families with a linear number of unstable sites. We do not claim an exponential upper bound, a sharp persistence rate, or behaviour from all sparse-defect initial configurations. The constant in the proof can be very small and the threshold n0 at least on order exp(const/(p(1-p))), so the empirical near-cubic scalings at moderate n do not rule it out. In p(n)->1 the harmonic drift proof is not uniform: the fixed cutoff R depending on p can exceed n, and no contradiction with the source's proven fast near-full-laziness regime occurs. The nonlazy p=0 exponential result and half-toppling/ARWD method are prior; our positive-laziness parity refresh and direct cycle harmonic drift are specifically about the source's intermediate instruction law, which also allows both particles to move to the same neighbour. No other toppling-rule generality is implicitly claimed.
