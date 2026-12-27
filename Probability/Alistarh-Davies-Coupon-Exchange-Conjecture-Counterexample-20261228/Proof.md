# Alistarh–Davies Conjecture 1 is false: online merge-and-split coupon exchange with near-optimal sampling and sub-conjectured interaction time

Status: independently internally audited mathematical result. Counterexample uses the actual uniform random pair model and a local, online discrete protocol. Both number of collectors and number of coupon types grow, the samples per collector are asymptotically optimal up to an arbitrarily small fixed factor, and individual sampling is o(n log n). Success can tend to one while the number of interactions is o(m log(mn)). Also a second simpler monotone protocol never relinquishes the last copy of a coupon and gives a counterexample in a slightly narrower growing-m regime. No first-priority guarantee or publication before audits.

## 1. Exact source and model

D. Alistarh and P. Davies, *Collecting Coupons is Faster with Friends*, invited SIROCCO 2021, conference pp3–12; current arXiv2112.05830v1 (December 10, 2021), https://arxiv.org/abs/2112.05830 and full primary conference author PDF https://research-explorer.ista.ac.at/download/9620/9621. Its formal model §1.1 printed p3 (PDF page3) is explicitly:
- m collectors each independently sample rc coupons from n types uniformly with replacement during collection.
- re sequential exchanges are between independent uniformly random pairs of collectors. An interacting pair may choose how to exchange coupons. There is no restriction on number of coupons transferred at one meeting or on retaining at least one copy; their upper-bound proof itself can involve simultaneous exchanges of many types.
The same statement is numbered Conjecture 11 in arXiv:2112.05830v1; conference number Conjecture 1 is used here. Their §3 already observes pooled feasibility iff at least m total copies of each type, credited as prior. The conjecture in §4 p9 (PDF page9, actual rendered lines603–606) asserts that if rc=O(n+n ln(n)/m), then re=Ω(m log(mn)) is necessary for any positive constant probability of all collectors obtaining a full set. Its motivation (§4 subsequent paragraph) is that missing many distinct coupons might require many meetings. Their Theorem2 establishes the corresponding upper bound and Theorem3 the lower bound when rc≤(1/4)n ln n and success≥1−1/n. Their weaker-success conclusion is explicitly left open. We refute only Conjecture1, not Theorem3 or the high-confidence result.

The source allows exchanges "however they wish", so transferring all surplus copies or even all copies physically in one pair meeting is permitted. Our algorithms use no coupon duplication, no nonlocal item movement, no lookahead to future sampled pairs, no synchronized global phase schedule for the main algorithm, and no extra pair contacts. Only finite local state and potentially large inventories/communication are used, consistent with the stated no-capacity model. If one imposes an unstated bound on coupons transferred per meeting, the main theorem need not apply; both protocols can move arbitrarily many coupons in a single allowed exchange. The simpler second protocol also maintains at least one copy wherever already held.

Priority check: exact source ID/name/title live math repo search (Alistarh Davies coupon collector swapping distributed) found no matching result. Current arXiv lists no update after v1. Exact conjecture/title/author and indexed recent registry queries for WRS, Hexagon, aiXiv, LeftToSolve retrieved conference source and unrelated collectors, no matching answer. This is not an exhaustive prior claim. The source's upper/lower collection-phase scales and interaction coupon-collector mechanism are credited; the new mechanism is permissible online physical aggregation and bundle splitting, separating the two time scales.

Throughout write log for natural logarithm (base choice immaterial to source Ω/O).

## 2. Main theorem

Let m≥2,n≥2. The initial inventories may be arbitrary (not necessarily random). Suppose their total count of each coupon type is at least m, the exact necessary condition for feasible completion even with unlimited exchanges. Then there is an online pairwise physical exchange protocol whose expected number of uniform random pair interactions until EVERY collector has a full set is at most C m² for an absolute numerical C, independently of the initial inventories and n.

Consequently, fix ε>0 and any integer sequence m=m(n)→∞ with m=o(log n). Choose

rc=ceil[(1+ε)n log n / m].

For any sequence k_n→∞ with k_n m/log n→0 (possible since m/log n→0), take

re=ceil[k_n m²].

The success probability of all collectors completing tends to one; nevertheless rc=O(n+n log n/m), rc=o(n log n), and re=o(m log(mn)). This is a direct counterexample to the exact source conjecture, in a nontrivial collaborating regime, even with success approaching one. For a fixed C' sufficiently large, deterministic re=C' m² already suffices for a fixed positive success probability by Markov's inequality.

Moreover when m=o(log n) the leading sampling scale in this regime is sharp: for any fixed ε>0, if rc≤(1−ε)n log n/m, success probability tends to zero even with unlimited exchanges. Thus our counterexample is not exploiting unnecessary overcollection.

## 3. Pooled feasibility at sharp leading sampling constant

Necessity of pooled feasibility is immediate from preservation of physical copies: each of the m full albums needs one copy of every type, so total copies of each must be at least m.

For the construction above total independent uniform samples M=m rc, each type count X has binomial law Bin(M,1/n) with mean μ=M/n=(1+ε)log n+o(1) (ceil contributes <m/n). For μ>m, in the exponential Markov/Chernoff bound choose λ=log(μ/m)>0 to get

P(X<m) ≤ exp(−μ+m+m log(μ/m)).

Indeed Eexp(−λX)=(1−(1−e^−λ)/n)^M≤exp[−μ(1−e^−λ)], and P(X≤m)≤e^(λm) E e^(−λX). The term m(1+log(μ/m)) is o(log n) because m/log n→0 and x log(1/x)→0 at zero. Thus this probability is n^(−1−ε+o(1)). Union over n types gives P(any type count<m)=o(1). Independence between coupon type counts not needed.

Conversely if M≤(1−ε)n log n, the expected number U of entirely absent types is n(1−1/n)^M≥ n^(ε+o(1)), diverging. For distinct types i,j their absence covariance is (1−2/n)^M−(1−1/n)^(2M)≤0. Therefore Var(U)≤EU, Chebyshev P(U=0)≤1/EU→0. Any missing type prevents success under all exchange protocols. This proves the sharp fixed-factor leading sample threshold.

## 4. Online aggregation of all physical coupons

Each collector starts as an active representative of a cluster of one original collector; its bundle consists of all its initial coupons, and its integer counter is the cluster size. Whenever two active representatives meet, choose one of them (by a deterministic local rule on their states or a fixed label order), transfer all physical coupons from the other to the chosen representative, add counters, and mark the losing representative inactive and empty. All other meetings do nothing during gathering. This uses only the two interacting collectors' states, not future meetings.

The active clusters are disjoint and cover the original m collectors. Their counters sum to m; exactly one representative holds each cluster inventory, initially true and preserved at every merge. When exactly one remains its counter equals m, so it locally knows gathering is finished. It holds every physical coupon drawn.

If k active representatives remain, the next random unordered pair is active–active with probability

p_k=binom(k,2)/binom(m,2)=k(k−1)/(m(m−1)).

Until the next such success those states remain unchanged, so the waiting time has geometric mean 1/p_k, including the successful round. By conditional expectation and independence of each next random pair, the expected aggregation time is

Σ_{k=2}^m m(m−1)/(k(k−1)) = (m−1)².

No assumption about inventory distributions enters. If the pooled feasibility event holds, the surviving collector can now assemble m disjoint complete sets of n coupon types using m physical copies of each type. It ignores remaining surplus (retains it separately). All other agents physically empty. Declare the surviving carrier's complete-set bundle size m, depth0, and switch its local tag to distribution. There are no remaining other active gathering representatives. Its future meetings with empty agents trigger the distribution protocol. If pooling infeasible the algorithm can report failure, which cannot be avoided in any case.

## 5. Online asynchronous balanced packet splitting

A complete set is now treated as a packet of n physical coupons. Packets can be handed over in one interaction because the model places no cap on how many coupons are exchanged. Each carrier knows its own packet count k≥1 and depth j≥0. Whenever a carrier with k≥2 packets meets an empty collector, it transfers floor(k/2) packets and retains ceil(k/2) (either allocation acceptable); increment both resulting carriers' depth from j to j+1. Other meetings do nothing. The depth can be copied as ordinary finite-state metadata at that pair meeting. The receiving collector now takes a distribution tag and is no longer empty. A carrier with one packet already has a full set and never transfers that last packet. No copy of a physical packet is created.

This rule is entirely asynchronous: a deeper carrier can split immediately even if shallower carriers have not split. No centrally coordinated stage or schedule is used. We analyze levels only for bounding the time, not as restrictions on actual behavior.

Each packet bundle arises by binary balanced subdivision of the original integer m. Every depth-j bundle, whenever it exists, has size either floor(m/2^j) or ceil(m/2^j). This follows by induction: splitting either of the two neighboring integers at level j into floor and ceiling halves yields only the two neighboring integers at level j+1 (check parity of floor(m/2^j), including exact divisibility). At depths larger than L=floor(log_2 m) every existing bundle has size1, so no such bundle is eligible to split. At depth j≤L any eligible bundle has size at least max(2,floor(m/2^j)).

At any time, if C carriers are nonempty, there are E=m−C empty collectors. The total conserved packet count is m, so

E = Σ_{carriers}(k_i−1).

This identity holds even though extra unused coupons remain separately with the initial leader: only complete-set packets count, and the separate surplus never enters protocol transfers.

For j=0,...,L, consider the stopping time σ_j by which every eligible carrier of depth <j has already split, starting with σ_0 at the beginning of the distribution phase. A carrier is eligible iff its packet count≥2. Define σ_{j+1} as the first subsequent time when there are no eligible depth-j carriers. These stopping times are analysis devices; the protocol has no global stage switch. Because each split increases depth and no new earlier-depth eligible carrier can be created after σ_j, no new depth-j carrier can be created after σ_j.

Condition on the full history at σ_j. If d≥1 eligible depth-j carriers remain, each contributes at least s_j=max(1,floor(m/2^j)−1) to E, and hence E≥d s_j. As long as all d remain, the next pair consists of one such carrier and an empty collector with conditional probability

d E / binom(m,2) ≥ 2 d² s_j/[m(m−1)].

Such a meeting always eliminates one eligible depth-j carrier, replacing it by deeper carriers; deeper splits may already have happened but never invalidate the conserved-packet lower bound. Thus the conditional tail of the waiting time to the next depth-j split is bounded by that of a geometric variable with success probability at least the displayed quantity. This follows by multiplying conditional failure probabilities, not assuming independent histories. Conditional expectation and summing for d down to1 yield

E[σ_{j+1}−σ_j | history at σ_j]
≤ [m(m−1)/(2 s_j)] Σ_{d≥1} d^-2
≤ π² m(m−1)/(12 s_j).

If d=0 the time is zero. In particular every stage exhausts almost surely, and its expected time bound is independent of the prior histories. At j=L, s_j=1, while for j≤L−1 we have floor(m/2^j)≥2^(L−j) and thus s_j≥2^(L−j−1). Therefore

Σ_{j=0}^L 1/s_j ≤ 1+Σ_{r=1}^L 2^(1−r)<3.

Summation proves an expected distribution time ≤π² m(m−1)/4. At σ_{L+1} no eligible carrier of any depth remains, so every nonempty carrier has exactly one packet. Total packet count m across exactly m agents implies each agent has exactly one packet, a full collection.

Combined with gathering, conditional on any feasible initial inventory the expected total exchange count T satisfies

ET≤(m−1)² + π²m(m−1)/4 ≤ (1+π²/4)m².

This is uniform over initial inventory and coupon type count. The gather and split phases are local and online, including the switch recognized by the unique representative with counter m. No collectors must donate an item they do not possess; all transfers physically conservative.

## 6. Deterministic exchange budgets, actual conjecture counterexample and confidence distinction

The initial samples are independent of the future meeting schedule. On the pooled feasibility event, the conditional expected exchange time is bounded uniformly as above. For deterministic re, Markov gives

P(success by re) ≥ P(pooled feasibility) [1 − (1+π²/4)m²/re]

with the bracket truncated below at zero if desired. In particular re=ceil k_n m² for k_n→∞ gives success tending to one, since pooled feasibility holds whp. If k_n m/log n→0, then re/[m log(mn)]→0 as log(mn)≥log n. For m=o(log n) such a choice exists, e.g. k_n=√(log n/m). Taking m=ceil √log n is a concrete integer sequence. The sample count rc=ceil((1+ε)n log n/m)=o(n log n) because m→∞, and rc has the precise O bound of Conjecture1. Thus the candidate is not the trivial fixed-m loophole where each collector samples a full collection without sharing.

Our theorem does not give failure probability ≤1/n at re=o(m log n), and makes no claim to contradict the source's Theorem3. Indeed final rare interactions naturally make the O(m²) expectation bound only yield a confidence-dependent deterministic budget. Source Lemma7 lower Ω(m log m) for constant success may continue to hold; we neither claim O(m²) optimal nor settle the entire intermediate tradeoff for m comparable to or larger than log n. We prove a valid asymptotic counterexample to the claimed universal lower bound.

## 7. Robust alternative: never transfer the last held copy of a coupon

If one interprets exchange as giving only duplicate coupons, despite no such restriction in the formal definition, a simpler protocol still refutes Conjecture1 in the regime m=o(log n/log log n), m→∞.

Designate one collector as hub. In a first pass it meets every other collector at least once. At each such meeting the other transfers all but one copy of each type it possesses to the hub, retaining its own last copy. Hub never gives anything during this pass. On completion of the first pass every other collector holds zero or one per type, while the hub holds all remaining copies of each. With pooled feasibility, for a given type, if a nonhub collectors hold one then hub holds at least m−a copies, including one for itself and at least m−1−a for nonhub missing collectors.

In a second pass the hub meets every nonhub again. Whenever a collector lacks a type, give it one from the hub. Since the hub starts with at least one plus the entire number of missing copies of each type, it never relinquishes its last copy even during distribution. After the second pass every collector complete. The hub knows whether each pass is complete by its own encountered-partner records, so no global synchronization required. This protocol needs no lookahead, gives up no last copies at any time, and uses ordinary duplicate transfers except possibly giving many types in one meeting (which the source explicitly allows).

For a pass, when d partners remain unseen, probability next pair is hub and unseen partner is d/binom(m,2). The expected cover time is binom(m,2) H_(m−1); the two passes use independent tails by the stopping-time property of iid meetings. A direct deterministic budget alternative: allocate each pass L=ceil[binom(m,2)(log(m−1)+u_m)] rounds, with u_m→∞. For each partner P(not seen)≤exp(−L/binom(m,2)), so by union bound pass failure ≤e^−u_m, and both passes succeed with probability ≥1−2e^−u_m, regardless of inventories. Taking u_m=log m and m=ceil sqrt(log n) gives total re=O(m² log m)=o(m log n), while the same sharp collection constant and pooled feasibility apply. More generally if m=o(log n/log log n), then m log m=o(log n), so the same conclusion. Even under the stronger never-last-copy rule the conjectured lower bound is false.

## 8. Scope and relevance

The named Conjecture1 is refuted under the actual source model, with both m,n diverging, nontrivial sampling benefit, physically conservative online implementation, and success tending to one. The main mechanism is to exploit unrestricted batch exchange: aggregation has coalescent O(m²) time independent of n; balanced packet splitting of completed full sets has another O(m²) bound, avoiding n-dependent individual acquisition events. The second proof shows the obstruction persists for monotone duplicate-only behavior in a broad sublogarithmic regime.

No claims about capacity-limited contacts, fixed-size agents' memory, anonymous finite-state protocol with state independent of n,m, fixed-law nonuniform coupon sampling, or exact optimal interaction frontier in all joint regimes. In source's actual model inventories themselves are unbounded, agents can choose arbitrary exchange actions, and these constructions satisfy it. Earlier source theorem at confidence 1−1/n stands. Priority is provisional until independent review.
