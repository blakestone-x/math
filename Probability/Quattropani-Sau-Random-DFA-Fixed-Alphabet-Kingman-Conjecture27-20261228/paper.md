# The Quattropani–Sau common-word synchronization conjecture: all fixed alphabets, exact quenched Kingman law

Three independent internal mathematical/source audits passed; direct specialist priority coverage remains incomplete. The binary fixed-pair theorem and the single/pair discovery method below are due to Cheng (2026); the proposed new step is the uniform multi-particle late-window anti-clustering, exact rank-exit comparison and synchronization from all states. No claim of external acceptance or formal verification.

## 1. Original question and main statement

M. Quattropani and F. Sau, “On the meeting of random walks on random DFA,” Stochastic Processes and their Applications 166 (2023), 104225, DOI 10.1016/j.spa.2023.104225; arXiv:2204.02827, https://arxiv.org/html/2204.02827 .
The actual random DFA in §2 (2.1) uses independent uniformly random injective rows f_x:[r]→[n] for fixed r≥2, so different letters at one state have distinct targets. Self-loops allowed. The paper's primary two-walk model uses independent words, and (2.9)–(2.10) discuss its coalescing analogue. In contrast, §2.1.2, Conjecture 2.7 (2.12), asks whether the mean synchronization time on ONE common uniformly random word, with the table fixed, divided by n, tends in probability to 2. Direct source: HTML lines 62–90 and 159–190.

Theorem. Fix any integer r≥2. Sample a table A on [n] with independent rows, each either a uniformly random injection [r]→[n] (the literal Quattropani–Sau model) or a vector of r independent uniform destinations (the usual independent-cell model). Conditional on A, let U_1,U_2,... be independent uniform letters in [r] and W_t their successive composition. For S⊆[n], nonempty, let S_t=W_t(S), K_t=|S_t|, and τ(S)=inf{t:K_t=1}. Then, in probability over the table, the conditional distribution of τ([n])/n converges weakly to
              T = ∑_{j=2}^∞ E_j,
where E_j are independent exponentials of rates binom(j,2). All positive conditional moments converge in probability. In particular E_W τ([n])/n→2 and Var_W τ([n])/n²→4π²/3−12, answering the literal fixed-r source conjecture and strengthening it to the full Kingman law.

For every prescribed deterministic starting set S=S_n of fixed size k, the successive rank holding times divided by n converge jointly, conditionally in table probability, to independent exponentials of rates binom(k,2),...,1, and skipped ranks occur with probability tending to zero. All positive mixed moments converge. Initial sets sampled independently of the table also satisfy this result by exchangeability. The exact lower law is not claimed uniformly over table-selected initial sets (identical or coinciding rows can force immediate mergers). We do prove a uniform upper comparison over ALL starting sets of each fixed finite size, including table-selected states.

There is a sequence of good-table events with probability tending to one on which τ(S) is finite word-almost-surely for every nonempty S, and the conditional tails of τ(S)/n have uniform exponential upper bounds. Thus convergence of conditional moments is meaningful despite possibly nonsynchronizable exceptional tables. No unconditional expectation over those exceptional tables is claimed.

Prior. Cheng, “Polynomial-Time Learning of Random Automata from One Label per Word,” arXiv:2611.32959v1, https://arxiv.org/html/2611.32959v1 , Appendix A Thm 2 and Lemmas 3–6, already establishes the fixed binary independent-cell prescribed-pair Exp(1) meeting law, mean n, and n log n survival asymptotic. In particular the Fish–Reyzin coupled-pair conjecture is already refuted. Our single/pair lemmas give the required prior estimates by following Cheng's exact safe-partial-table, fresh discovery and logarithmic-lag argument, extending it to each fixed r and the injective-row source. We explicitly reproduce this part to justify the source model and constants. The substantive additional work is the many-particle version with uniform anti-clustering and the passage from pair information to synchronization of all n states. Cheng's Corollary 7 gives the fixed-table asymptotic exponential synchronization parameter via pair kernels, not the linear-scale synchronization distribution or mean conjecture. The independent-walk Kingman comparison of Quattropani–Sau and Oliveira remains prior; here all particles use the SAME word.

## 2. Parameters, graph safety and partial histories (adapted from Cheng Lemma 3)

Use r for the FIXED alphabet size. Let
 ℓ=floor((log_r n)/5), d=ceil(20 log_r n), A_0=4d, L=A_0+1,
 m=floor((log n)^2), P=ceil((log n)^4).
The symbol A_0 is an integer burn-in, not the random table A. Logs without base are natural. All asymptotics permit constants depending on fixed r. Fix an upper named-vertex budget M=100(m+2)(P+2)(A_0+6L+10), rounded upward. This is a deterministic polynomial in log n, and is more than enough to include all starting vertices, all queried sources and destinations, and any specified terminal pair in P trials of lengths at most A_0+4L with at most m trajectories each. Every bound below uses histories that never exceed M named vertices. Unused replica lengths can be padded; the budget is a deterministic maximum, not a stopping event depending on unqueried cells.

Expose table cells on first query, letters of a trial only when needed. A vertex is named as soon as it is specified as a starting location, queried as a source, or revealed as a target. Within a step reveal distinct unexposed cells in any fixed order and name each target immediately. A return means a newly queried cell has already named target; reading an old cell never counts. Given any exact revealed history, the unexposed cells of different rows are independent. In the independent-cell model each newly queried cell is uniform on [n]; in the injective-row model it is uniform on [n] excluding previously exposed values of THAT row. Thus a new query has conditional chance at most M/(n−r) to be a return, for all sufficiently large n. This upper bound is valid for adaptive probes and independently sampled words conditional on the exposed history; it does not condition on any event involving unexposed entries.

Let G be the event that, for every possible BFS root, the exploration of all outgoing labeled arcs of sources at distance <ℓ has at most one arc not in the outward discovery tree. At most N=C_r r^ℓ=O_r(n^(1/5)) queries per root, and at each unexposed query the chance of hitting a named BFS vertex is ≤(N+1)/(n−r). Two such hits have probability bounded by binom(N,2)((N+1)/(n−r))², by exposing sequentially. Union over n roots gives P(G^c)=O_r(n^(−1/5)). In both models different labeled arcs are counted separately, including parallel arcs when permitted.

On G the number of length-ℓ words from any vertex to any prescribed vertex is at most ℓ+1. Indeed, all trajectories of length ℓ remain in that exploration. Once the number of traversals of the unique extra arc (zero if absent) is fixed, the intervening paths consist of directed outward tree segments, uniquely determined by their endpoint data. There are at most ℓ+1 possible traversal counts. Hence for every H with |H|≤M the probability to be in H at time ℓ from any start is at most M(ℓ+1)r^(−ℓ)≤n^(−1/6), for large n. Iteration at consecutive ℓ-block endpoints up to time d shows that uniformly from any start the probability of staying in H for all of d consecutive steps is ≤n^(−3) (indeed much smaller). This holds irrespective of the choice of H after seeing the table.

For a partial table, call it safe if the probability of a single uniform-letter walk starting from any named vertex and following ONLY CURRENTLY EXPOSED CELLS for the next d steps is ≤n^(−3). This property is determined by the partial table already exposed; it can be checked by killing at an unknown cell. All such partial histories on G are safe because all known arcs have both endpoints among the named vertices. When a trial performs a safety check, an unsafe history is aborted; it never conditions unseen entries on G. This is the same essential truncation device as Cheng.

## 3. Fresh acquisition for many common-word trajectories

A vertex is fresh if none of its outgoing cells has yet been queried, over the ENTIRE exposed history. A current subset is fully fresh if each distinct currently occupied vertex is fresh. Once such a subset is obtained, the actual word is not changed.

Lemma 1 (many-source acquisition). For a safe partial history, start any subset of size k≤m of named vertices. Over the next 2d letters, the probability that the current surviving subset at the END is not fully fresh is at most
 η_n = 2dm M/(n−r) + m n^(−3) + d² r^(−d).
A merger during this attempt is not a failure; the subset consists of its distinct survivors. In particular, two consecutive attempts, each started only if required and with a new safety check, have total probability ≤η_n² of both failing (while not aborted). Here η_n=n^(−1)(log n)^O(1).

Proof. Exclude every return during the 2d steps; their probability by sequential query bounds is ≤2dk M/(n−r). Let H be the set named at the beginning. If a trajectory stays in H throughout its first d steps and there has been no return, every cell it has used was exposed already at the beginning, because a new probe to H would be a return. By initial safety and a union over k original trajectories, this costs ≤k n^(−3).

Now on no return, every original trajectory exits H by time d. Outside H new cells can only lead to brand-new vertices. Consequently the collection of revealed edges outside H, including entry edges from H, is an outward directed forest: each vertex named outside H has a unique discovery parent, and every subsequent traversal of an old cell follows an edge already in this forest. A trajectory cannot return to H or revisit any vertex of its own outside-H path. Multiple trajectories may follow the same initial outside-H branch at positive time offsets or may merge in H, but those mergers cause no problem. At time 2d, if some current vertex is not fresh, that vertex was queried as a source at an earlier time by another original trajectory (it could not have been queried before the attempt, since it lies outside H). The unique rooted outside-H tree path from the entry vertex to this shared vertex was followed by both trajectories, with different entry times. If entry times were equal, their use of the same entry vertex would mean they coincide forever at equal times and the earlier source query is impossible. The later trajectory has traversed at least d edges outside H between its entry time (≤d) and 2d. Hence the common word has two equal length-d substrings beginning immediately after two distinct entry times in {1,...,d}. This remains true even if one of the trajectories later changes to a different branch after visiting the shared vertex; only its prefix to that vertex matters. For any two fixed distinct offsets, even overlapping, the probability is r^(−d): each equality determines a later letter from an earlier letter. A union over at most d² choices gives the third cost. This does NOT condition the word on the no-return event nor on the random exit times. Summing the three costs proves the bound. Iterating the history-conditional inequality after a new safety check proves the two-attempt statement.

Lemma 2 (returns and rank decrease). Starting with a fully fresh subset, if there is at most one newly queried return in a subsequent time interval, the total rank drop during that interval is at most one. Also, just before any step in that interval, at most one of the currently distinct occupied vertices is nonfresh.

Proof. Without returns, every newly queried cell has new target, which is immediately named and is an unqueried source. Starting fully fresh, all trajectories remain fresh and distinct. One return can create at most one nonfresh current vertex, and can reduce rank by at most one: all other queried targets within that step are new and different, and the returned target either equals one of them, equals an earlier named vertex not proposed by anyone else, or equals a previously named target. After this first return, at most one occupied vertex can be nonfresh. As long as there is no further return, the fresh trajectories move to mutually distinct new vertices and remain fresh; the possibly nonfresh one may follow an old cell to an earlier named vertex or a new cell to a newly named one. It cannot merge with a fresh trajectory without another new-query return: an old cell's target was named before that fresh trajectory's current probe, and if both proposals are new, their equality is counted as a return at the second probe. Thus no more rank decrease occurs. Induction gives both conclusions. This proof uses actual distinct occupied vertices, not independently moving labeled particles.

### 3.1 Quenched uniform late anti-clustering

For a starting subset S with |S|≤m, define
 B(S)=P_W(K_{A_0}−K_{A_0+4L}≥2 | A,S).
We claim that, with high table probability,
                 max_{1≤|S|≤m} B(S)≤D_n/n²,                 (AC)
for some deterministic D_n=(log n)^C with a fixed sufficiently large C.

To show this, run a trial of the word of length A_0+4L from an arbitrary concrete prior exposed history. Abort if unsafe at a safety check. Attempt fresh acquisition for 2d steps and, if needed, a second 2d steps, checking safety before each attempt used. Continue the actual word from the acquired fresh subset if successful (no restart of the word or trajectories). If neither attempt succeeds, charge ≤η_n². Any acquisition occurs by A_0. After acquisition, two or more new returns before the end have history-conditional probability at most
 binom(m(A_0+4L),2) (M/(n−r))²,
by the sequential return bound, with a deterministic padding of the maximum number of queries. If fewer returns occur, Lemma 2 says rank cannot drop by two between A_0 and A_0+4L. Thus the probability of the event in a trial with no unsafe abort is ≤b_n^* = n^(−2)(log n)^O(1), uniformly over all admissible prior histories, starting sets, and both table models.

For each fixed table, independent word replicas are independent given the table. On G, none aborts at an unsafe check. Therefore E_A[1_G B(S)^P]≤(b_n^*)^P, by iterating the truncated bound conditional on the EXACT revealed history of preceding replicas, not conditioning unseen entries on G. Choose D_n a log power larger than 2 n² b_n^* for all sufficiently large n. Then
 P_A(G ∩ {B(S)>D_n/n²}) ≤ (n² b_n^*/D_n)^P ≤2^(−P).
Union over at most ∑_{k≤m} n^k≤m n^m starting sets yields o(1), since P~log^4 n≫m log n. Add P(G^c)=o(1). This proves (AC) uniformly over starting subsets, arbitrary table selection, and their actual same-word dependence. A rank drop of two may come from a triple collision, two disjoint pair collisions, or two successive mergers; all are covered by (AC).

## 4. Required fixed-pair logarithmic-lag estimates (Cheng's argument extended to source rows)

Use unordered distinct pairs i={x,y}, substochastic one-step kernel Q killing merged pairs, f_t(i)=P_W(first meeting exactly t | A,i), q_i(t)=P_W(no meeting by t | A,i). We prove that with high table probability, for deterministic
 a_n=(1+1/log n)/n, b_n=(1−1/log n)/n, v_n=o(1)
(the last can be a log power times n^(−1/10)),
 (P1) max_i f_L(i)≤a_n;
 (P2) max_{i,j} Q^L(i,j)≤D'_n/n², D'_n=(log n)^{C'};
 (P3) for all t≥2L, b_n[q_i(t−L)−v_n q_i(t−2L)]≤f_t(i)≤a_n q_i(t−L).
The upper bound in (P3) also holds for all t≥L. These are Cheng's Appendix A estimates for r=2 and independent cells; the following verifies their extensions here. No first pair result is claimed.

### 4.1 Upper bounds

Use the two-attempt fresh acquisition of Lemma 1 (with k=2; using the same convenient upper η_n), ending by A_0=L−1. If the pair meets earlier, the event first meeting at L is impossible. If acquisition fails twice, charge η_n²; if acquisition succeeds, exclude ≥2 pre-final returns with probability ≤binom(2L,2)(M/(n−r))². Otherwise at least one of the two distinct final sources is fresh by Lemma 2. Conditional on the pre-final history and last letter, its queried destination is uniform on [n], independent of the other distinct source's row; this remains true in the injection model because the fresh source's entire row is untouched. Thus the probability of final equality is exactly 1/n, even if the other cell is already known. Charging unsafe aborts as failure, each trial's truncated probability is ≤1/n+e_n with e_n=n^(−2)(log n)^O(1). All return restrictions stop strictly before the final probes; no conditioning on their values is used to assert uniformity.

For a surviving terminal pair j, with no pre-final returns both probes are fresh, giving probability at most 2/n²; with exactly one return, at least one fresh, giving ≤2/n conditional on pre-final history. The chance of at least one pre-final return after acquisition is ≤2LM/(n−r) uniformly. Two returns or acquisition failures are charged as above. Hence the truncated mass of arriving at prescribed j is ≤e'_n=n^(−2)(log n)^O(1).
Run P replicas as in §3.1. On G all are safe, giving
 E_A[1_G f_L(i)^P]≤(1/n+e_n)^P,
 E_A[1_G (Q^L(i,j))^P]≤(e'_n)^P.
The same argument with two replicas gives E[1_G f_L(i)^2]≤(1/n+e_n)². Markov and across n² and n^4 choices respectively prove (P1) and (P2), since (1/n+e_n)/a_n≤1−c/log n for large n and P≫log² n; choose D'_n≫n² e'_n as fixed log power. All choices of M already accommodate these replicas and pre-specified terminal pair. The P1 and P2 events can be intersected with G without conditioning future unknown cells in their proofs.

### 4.2 Few pair states have significantly deficient lag hazard

For fixed pair i, expose a fixed length-L common word along its two trajectories. Demand that every newly exposed destination until immediately before the final equality proposal is new, and then that the second final proposal equals the first. All queried source rows are untouched: all visited vertices except the synchronizing terminal are distinct, and the initial pair is distinct. Hence in either row model the total probability of this clean planted transcript event is
      (n−2)_(2L−1) / n^(2L) = (1−O(L²/n))/n .
Conditional on any concrete such transcript, the planted undirected edges form a tree consisting of two branches to the common terminal, and unexposed cells retain their independent-row conditional law. Every newly queried unplanted target has probability at most (N+2L+3)/(n−r) to hit a previously named vertex, in an auxiliary undirected graph initialized by the entire planted tree and the current BFS root (isolated if not already part of that tree). Adding unplanted queried arcs, a new vertex adds no cycle, while a hit on an existing named vertex adds at most one unit of cycle rank. For each BFS exploration its actual undirected multigraph is a connected subgraph of this auxiliary graph, since all traversed planted arcs were present initially. If the exploration has two excess arcs beyond its discovery tree, its cycle rank is at least two; the initially forest auxiliary graph must therefore have sustained at least two such unplanted hits. Thus the conditional probability G^c under each clean transcript is ≤n binom(N,2)((N+2L+3)/(n−r))²=O(n^(−1/5)). All bounds are uniform in transcript and fixed word. This is Cheng's planted-forest argument, with denominator n−r accounting for row injections.

It follows that E[1_G n f_L(i)]≥1−O(n^(−1/5)+L²/n), uniformly all fixed i. By the two-replica moment estimate from §4.1,
 E[1_G (n f_L(i)−1)²] = O(n^(−1/5)+n e_n).
Indeed expand the square, use the upper on the second moment, lower on first, and P(G)≤1. Consequently the expected number, intersected with G, of pairs i with f_L(i)<b_n is at most n²(log n)² O(n^(−1/5)+n e_n). Markov gives with high probability that the bad set B has |B|≤n^(2−1/10).

### 4.3 Lag smoothing

On the simultaneous good event, for every pair i,
 Q^L 1_B(i) ≤ |B| D'_n/n² ≤ v_n=D'_n n^(−1/10)→0.
For t≥2L, f_t=Q^(t−L) f_L and q_i(t)=Q^t 1(i). Therefore
 f_t(i)≥b_n[q_i(t−L)−Q^(t−L)1_B(i)]
       ≥b_n[q_i(t−L)−v_n q_i(t−2L)],
and f_t(i)≤a_n q_i(t−L) for t≥L. This proves (P3). Notice that the lower bound need not be a relative estimate when the pair has a high immediate collision probability. We retain the survival factors rather than assuming arbitrary pair states are typical.

## 5. From pair lag estimates to exact first-rank-exit estimates

Fix a GOOD TABLE on the intersection of (AC), (P1)–(P3). For a k-subset S, 2≤k≤m, write ξ=first time its rank is <k, q_S(t)=P_W(ξ>t), f_S(t)=P_W(ξ=t), and c_k=binom(k,2), p_k=c_k/n. Let Q_k be the one-step kernel on k-subsets killed when rank drops, so q_S(t)=Q_k^t 1(S). For each original unordered pair i⊆S, let its individual first meeting event be defined on the SAME word (these events are not independent). Then:

 (U) f_S(t) ≤ c_k a_n q_S(t−L) for all t≥L.

Indeed, conditional on the actual distinct k-subset at time t−L and no earlier rank decrease, its first rank loss exactly L steps later requires at least one of its c_k pairs to meet for the first time at lag L. The union bound and (P1) prove the estimate. No assertion that the rank process alone is Markov is used.

 (V) f_S(2L) ≥ p_k[2 q_S(L)−1−ε_n],
where ε_n→0 can be chosen deterministic, uniformly for k≤m.

To prove (V), let H be the number of original pairs whose first meeting occurs exactly at 2L. The expected H is at least c_k b_n(q_S(L)−v_n), by (P3) and q_i(L)≥q_S(L). We need compare H with the first actual rank exit. On the event ξ≤L, condition on the full word history at L. For a pair already merged its contribution is zero; for a pair still distinct its next first meeting exactly L later has probability ≤a_n. Hence E[H;ξ≤L]≤c_k a_n(1−q_S(L)).
On ξ>L, if H>0 but there are two or more units of rank decrease by time 2L after time A_0=L−1, this falls in (AC), so its contribution to expected H is ≤c_k D_n/n². In all other cases on ξ>L, a pair first meeting at 2L must be the unique single merger, at the first rank exit (at time 2L); H=1 in that case. This includes the possibility H=0 regardless of previous mergers. A single actual merger from rank k with no previous mergers identifies exactly two initial states; a triple or simultaneous disjoint mergers give rank decrement at least two. Thus
 f_S(2L)≥ c_k[b_n(q_S(L)−v_n)−a_n(1−q_S(L))−D_n/n²].
Substitute a_n,b_n and v_n; since n(D_n/n²)→0 this is (V). The use of (AC) is essential in controlling shared-word correlations between pair events.

Convolving (V) with Q_k^(t−2L), positivity gives for t≥2L
 f_S(t) ≥ p_k[2 q_S(t−L)−(1+ε_n)q_S(t−2L)].              (W)
This is an exact uniform lower inequality even for arbitrary table-selected starting sets and even if immediate mergers are likely. Its right side is allowed to be negative.

### 5.1 Uniform upper survival law, for arbitrary starts

For t≥3L, (U) implies
 q_S(t−2L)−q_S(t−L)
 = sum_{j=t−2L+1}^{t−L} f_S(j)
 ≤ L c_k a_n q_S(t−3L).
Since q is nonincreasing, 2q(t−L)−q(t−2L) ≥ q(t−1)−[q(t−2L)−q(t−L)]. Thus (W) yields
 q_S(t)≤(1−p_k)q_S(t−1)+p_k δ_n q_S(t−3L),
where δ_n=ε_n+L binom(m,2)a_n→0, uniformly k≤m. Take δ_n positive (enlarge if necessary) and λ_k=1−p_k(1−2δ_n) in (0,1) for all large n. The maximum Lp_k tends to zero, so λ_k^(1−3L)≤2. By induction, using q(t)≤1 for t≤3L, we obtain
                  q_S(t) ≤ λ_k^(t−3L)     t≥3L.            (SURV+)
Indeed normalize the desired comparison at t−1: the induction step coefficient is (1−p_k)+p_k δ_n λ_k^(1−3L)≤λ_k. This bound has exact asymptotic exponential rate p_k uniformly in starting sets. No lower survival bound valid for all starting sets is claimed.

### 5.2 Exact lower survival when the initial short-window collision probability is negligible

For a fixed k, suppose q_S(L)≥1−γ_n with γ_n→0 and L c_k a_n≤γ_n(1−γ_n) (increase γ_n to at least sqrt(L c_k a_n) if needed). Put S_j=q_S(jL) and u=L c_k a_n. By (U), for j≥1,
 S_{j+1}≥S_j−u S_{j−1}.
Starting with S_1/S_0≥1−γ_n, induction gives S_{j+1}/S_j≥1−u/(1−γ_n)≥1−γ_n. Consequently
 S_j ≥ (1−γ_n)(1−u/(1−γ_n))^(j−1), j≥1.
Together with monotonicity within the L-blocks and (SURV+), this proves uniform over such starts S,
                     ξ/n ⇒ Exp(rate c_k),
including all positive moment convergence by (SURV+). The same applies to random conditional starting sets whenever the short-window property holds with high probability; uniform estimates throughout mean the proof is not circular.

## 6. Uniform coming down from infinity for the actual word

Even the upper law (SURV+) gives a direct bound on expected first exit for every k≤m:
 Eξ≤3L+1/(1−λ_k) ≤3L+C n/k².
It alone could be summed over ranks ≤m (skips only speed things up), yielding O(n/K) expected time from rank≤m to rank≤K, as mL=o(n) and in fact mL=o(n/m). To handle all n initial states by disjoint blocks, we need a positive probability of rank exit per common block of O(L) letters proportional to L k²/n rather than just over times n/k². This follows already from (SURV+) at an appropriately later block boundary. For t=4L, (SURV+) gives q_S(4L)≤λ_k^L. Since L p_k→0 uniformly k≤m,
 P(ξ≤4L)≥1−λ_k^L≥c L k²/n.
Thus for every current set S of rank 2≤k≤m,
 E[k−|W_{4L}(S)| | A,S]≥c L k²/n.                         (DRIFT)

For arbitrary k≥m, partition S into floor(k/m) disjoint m-sets plus remainder. For the actual SAME 4L-letter word the image of the union is the union of their images. Its total rank decrease is pointwise at least the sum of the individual decreases. Taking conditional expectations and applying (DRIFT) to each block yields E[k−K_{4L}|S]≥c L k m/n. No independence of block words is invoked.

For the chain observed every 4L letters, until rank≤m the expected decrement of log rank, conditional on history, is at least c L m/n by log k−log j≥(k−j)/k. Stop and telescope the bounded log rank (initial at most log n, final nonnegative). The expected number of blocks to rank≤m is ≤C n log n/(Lm); multiplying by 4L gives O(n log n/m)=o(n). Monotone convergence of the stopped truncated expected block counts justifies finiteness.

For rank≤m, stop successive dyadic stages from ≤2j to ≤j for j=K,2K,4K,..., starting at the highest needed dyadic j; skipped stages take zero time. Before each stage ends, (DRIFT) gives expected rank decrement ≥c L j²/n per block. Stopping and telescoping rank initially at most 2j and finally nonnegative gives expected duration ≤C n/(L j) blocks, hence ≤C n/j letters (using monotone convergence again). Summing the geometric sequence yields O(n/K). Thus if σ_{≤K} is the first ordinary time rank≤K,
             sup_{S≠∅} E_W σ_{≤K}/n ≤ C(log n/m+1/K),      (COME)
on the same good tables, for every fixed K≥2, all sufficiently large n. The block chain stopping time is an upper bound on the ordinary one, and this avoids any concern about overshoot.

For K=2, the remaining pair is bounded by (SURV+), giving Eτ(S)≤C n uniformly all initial S. Markov and the strong Markov property of the subset chain over successive blocks of B n letters, with B a fixed large constant, yield
                  sup_S P_W(τ(S)>j ceil(Bn))≤2^(−j).       (UI)
The constants can be fixed deterministically on the high-probability table events. Thus τ finite word-a.s. there and all normalized positive moments uniformly integrable.

## 7. Actual fixed-size initial sample: joint Kingman holding times

The initial set S of fixed size k is prescribed independently of the table. Under either model, exploring its k trajectories for L letters gives annealed probability O_k(L²/n) of ANY return: until returns, all sources are untouched and all destinations are newly named; sequential query count ≤kL, named count O(kL). Any merger is a return on this clean exploration. Thus the quenched probability of ξ≤L is o(1) in table probability by Markov. For a fixed k we may intersect the preceding good-table events with an event that this initial early-exit probability is bounded by a deterministic γ^0_n→0.

The issue after an actual merger is that the new set may be selected by the table and may not be typical. We use (AC) to control its actual future collision risk, not an unjustified uniform lower pair law.

Choose the deterministic horizon H_n=ceil(n log n). Conditional on any good table, apply (AC) at each deterministic time jL with 0≤j≤ceil(H_n/L), to the current set (which always has rank≤k≤m). With word probability at least 1−(H_n/L+2)D_n/n²=1−o(1), there are no two units of rank decrease in ANY interval
            (jL+A_0, jL+A_0+4L] .
This use of (AC) conditions only on the word history up to jL, then uses an independent future substring. If two rank decrement units (including two at the same time) occur after A_0 and within L letters of one another, with the first not later than H_n, they are covered by one such interval: choose j with jL+A_0<first time≤jL+A_0+L. The second then lies ≤jL+A_0+2L. Therefore, except on the stated o(1) event, no post-burn-in merger skips a rank and no two post-burn-in consecutive mergers are closer than or equal to L letters, up to the horizon. The chance of any merger before or at A_0 is o(1) on the prescribed-start event. The chance τ(S)>H_n is o(1) uniformly from (UI).

It follows that with probability 1−o(1) for the word on those good tables, EVERY rank is visited, and successive holding times after the first merger exceed L (except at absorbing rank 1, where no further clock is needed). In particular, at a random rank entry of size j≥2 following a merger, conditional on its revealed history and current subset T, the probability of its next exit within L is 1−q_T(L). By conditioning at the entry stopping times, its expectation over the word (on paths reaching that rank) is bounded by the o(1) probability of a short successive holding time, plus the o(1) probability of the exceptional early/skipped/late cases. More explicitly let the entry time be the first rank-j visit if ever visited (finite on that event), and set the conditional probability to zero if never visited; expectation equals P(rank j visited and next exit ≤L), which is bounded as above. Markov now shows that for every visited j the current T satisfies q_T(L)≥1−γ_n with probability 1−o(1), for a deterministic γ_n→0 chosen sufficiently slowly; the finite union over j≤k preserves this. This also includes the initial prescribed set.

At each stopping time of actual rank entry, the future word is i.i.d. conditional on history. Accordingly (SURV+) and §5.2 yield the correct exponential conditional law for that holding time divided by n, on the high-probability short-window good-entry event. Since the conditional law converges uniformly there, the conditional Laplace transforms converge in L1 over the word to the deterministic Laplace transforms of independent exponentials of rates c_j. Iterating conditional expectation of the product of bounded Laplace transforms proves the joint convergence (assign zero to a skipped rank, whose probability tends to zero; one can equivalently condition only on the actual sequence until a skip and bound the discarded event by its probability). The uniform full synchronization tail (UI) bounds every holding time, so truncation and Hölder prove convergence of every positive mixed moment. This verifies the prescribed finite-sample Kingman law, with proper actual rank-entry conditioning.

## 8. Full initial population: squeeze by finite samples with arbitrary-start upper law

For any fixed K, a fixed K-subset is pathwise contained in the full set under every word prefix, so τ([n])≥τ(S_K). By §7, its quenched normalized synchronization law tends to T_K=∑_{j=2}^K E_j.

We also have the following uniform *upper* distributional comparison from every starting set of size at most K, without the short-window assumption. By (SURV+), the first rank holding time at rank j is stochastically dominated by 3L+G_j where G_j is geometric on {1,2,...} with survival P(G_j>t)=λ_j^t (integer t≥0). At exit the rank has fallen to some i<j. By induction on j, the remaining synchronization time is conditionally stochastically bounded by an independent sum ∑_{h=2}^{j−1}(3L+G_h): the actual exit rank may skip terms, which can only lower that upper bound. This is a legitimate conditional stochastic convolution bound: for an increasing bounded test of elapsed-plus-remaining time, condition first on the past at the exit and compare remaining with its independent dominating law; then compare the first elapsed time with its dominating geometric law. It gives, for all size≤K starting sets, the uniform stochastic domination
          τ(S) ≤_st ∑_{j=2}^{K}(3L+G_j)
with independent G_j, conditional on the fixed good table. For fixed K the right side divided by n converges to T_K, since L/n→0 and n(1−λ_j)→c_j. This bound does not assert that exceptional initial sets actually have the limiting lower law.

For the full set, stop when it first has rank≤K. By (COME),
 P(σ_{≤K}>δ n)≤C(log n/m+1/K)/δ.
Apply the uniform upper comparison to the actual subset at that time, conditional on its history, and use independent future letters. For every fixed x,δ>0, we obtain the upper bound on tail limsup in table probability
           P(τ([n])/n>x) ≤ P(T_K>x−δ)+C/(Kδ)+o(1).
The lower comparison from fixed S_K is P(τ([n])/n>x)≥P(T_K>x)+o(1). Take K→∞ then δ→0. The independent exponentials have total finite expectation ∑ 2/[j(j−1)]=2, so T_K increases a.s. to finite T, with continuous law because of the independent rate-one E_2. This proves the asserted quenched weak convergence in probability. The event of table goodness includes §7 for each fixed K used, or a slow diagonal if desired; no unsupported simultaneous statement about all K at each n is necessary.

Uniform integrability from (UI) yields convergence of every positive conditional moment in probability. In particular
 E T=2,
 Var T=4∑_{j≥2}1/[j²(j−1)²]
      =4(2ζ(2)−3)=4π²/3−12.
The Laplace transform is E e^(−sT)=∏_{j≥2} c_j/(c_j+s), s≥0. This gives the literal conjecture's mean and stronger law, with exactly the actual same-word random DFA and every fixed r.

## 9. Priority and scope

Source directly verified arXiv:2204.02827 HTML §2 Eq(2.1) rows 62–90 (injective rows and fixed r); §2.1.2 rows 159–190 Eq(2.9) independent coalescence Kingman, Conj2.7 Eq(2.12) actual same-word quenched mean 2n. The result also applies to independent-cell rows, an extension beyond literal source. The Cheng arXiv:2611.32959v1 direct HTML Appendix A rows 275–365 includes Thm2 prescribed binary pair, Lemmas3–6 and Cor7 synchronization *parameter*, not the full source mean; these prior arguments underpin §§2–4, are credited explicitly, and must not be counted as a new pair solve. Cheng Appendix B's four-source moment analysis is used for a different terminal-response learning problem; it does not supply the uniform all-subset multi-rank anti-clustering or full all-state common-word synchronizing law proved here. Current live public main code searches "Quattropani Sau synchronization", "random DFA Kingman" returned no matches; "synchronizing random word" returned unrelated packets at revision 58ca3d53c4347c8c1125fe06d3bef54adf70a688. Direct MathDB entry https://mathdb.com/p/354191/random-dfa-synchronization-time-mean-field-conjecture recorded no solution at inspection. Direct prior literature searches including Quattropani–Sau Conjecture2.7, same-word synchronization Kingman law and Cheng full synchronization found the source plus Cheng pair prior, not a prior full fixed-r resolution. Independent source/priority reviews repeated direct primary searches; specialist full registry coverage remains incomplete, so priority remains provisional.

The proof does not rely on the separate growing-alphabet concentration companion (which has a different two-step argument); that companion remains valid separately. The critical new mechanism for fixed r is uniform anti-clustering of two units of rank loss after logarithmic fresh acquisition, proved by safe partial-table replicas up to polylogarithmic initial rank, then the pair-to-rank exit inequality (V), uniform upper survival and actual finite-sample joint clocks. We do not claim shortest reset-word asymptotics or conditional lower laws uniformly for table-selected subsets. No Lean or external acceptance claim; this is a complete candidate proof with three independent internal mathematical/source reviews passed, not externally accepted.
