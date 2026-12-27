# Degree-three realization of almost-sure transience in a monotonically decreasing recurrent environment: infinite port-ray reduction

Two independent internal mathematical/source audits passed ([A](degree-three-audit-a.md), [B](degree-three-audit-b.md)); priority provisional. Same source program as Li–Park Question7.4 opposite transience disproof (SHA dd4aac97093bb54b21e27ef1e7365c4fa83123b41fb11e6f8b20487836599141) and all-start a.s. sharpening of Theorem1.10 (SHA ab851e35f9dfc85e311ee1ef1013ab29ea5a630b183aa82c574209cd08d88704). This companion solves the additional bounded-combinatorial-degree question in Remark6.5 by a degree-three spatial reduction, not by the previous infinite-degree room proof.

## 1. Exact source and result

Rupert Li and Jiyun Park, *Recurrence and transience of random walks on monotonically changing environments*, arXiv:2609.28848v2, §6 Remark6.5, https://arxiv.org/html/2609.28848v2#S6.SS2 , lines619–621, explicitly leaves unclear whether the Theorem1.10 decreasing-recurrence counterexample can have uniformly bounded degree or uniformly bounded total conductance. The source uses complete graph on the nonnegative integers with conductances |i−j|^-5/2, followed by arbitrary large pendant rooms and scheduled decreases. It notes that restricting long edges yields local finiteness but does not claim uniformly bounded degree. Final §7 line646 separately asks for a.s. rather than ≥1−delta transience. The theorem below achieves both bounded degree and a.s. transience simultaneously. It does **not** bound total conductance uniformly or claim planarity, simplicity of weights or continuous-time analog.

**Theorem.** There is a fixed connected countable simple graph of maximum degree three and deterministic positive conductances (c_t) for integer t≥0, decreasing to c_infty≥α c_0 for a fixed 0<α<1, such that every edge changes at most once, every frozen network including the limit is recurrent and irreducible, but the actual discrete-time random walk is transient almost surely from any fixed starting vertex. In fact a natural nonnegative integer gadget coordinate tends to infinity almost surely.

The mechanism is a general approximate reduction of an infinite-degree weighted vertex to a recurrent ray with one port per incident edge and sufficiently large finite internal conductance. A killed one-dimensional Green-function estimate implies every departure from that gadget, even from a distant entry port, has almost the original weighted neighbor law uniformly. Unlike a finite-state replacement, the ray can represent countably infinitely many edges while preserving bounded degree and frozen recurrence. The original source Lyapunov estimate is imported verbatim for the coarse chain, with a summable coupling error for actual gadget paths. The deterministic time synchronization is strengthened via finite reachable states, not a finite gadget assumption.

## 2. Graph, conductances and frozen recurrence

Let a_k=k^(-5/2), k≥1, D=2 sum_{k≥1} a_k<∞, and fix 0<α<min(1,α_*), where α_* is the source Lemma6.1 constant. Primary index set is N_0. Replace index i by a separate infinite ray R_i with vertices (i,l), l=0,1,2,..., core (i,0), and each consecutive internal edge assigned positive finite conductance M_i, constant over time. For each j≠i assign a distinct positive port index
 ell(i,j)=2(j−i) if j>i,
 ell(i,j)=2(i−j)−1 if j<i.
Odd indices beyond the last left neighbor are unused ports. For every i<j connect (i,ell(i,j)) to (j,ell(j,i)) by exactly one cross edge, whose initial conductance is a_(j−i); at integer time T_j it changes once from that value to α times it. The deterministic strictly increasing times T_j with T_0=0 and finite M_i will be chosen in §5. All internal ray edges unchanged. There are no pendant rooms.

The full graph has maximum degree three, since any noncore ray vertex has two internal neighbors and at most one cross edge; a core has degree one. Every vertex finite degree and finite total conductance, all edges positive, graph connected. There are no loops or multiple edges. Let I_t denote gadget coordinate i when X_t lies on R_i, ignoring port coordinate.

Before T_n all not-yet-changed edges are initial. In the frozen phase n, cross conductances are exactly those of Li–Park's complete primary graph after all drops with later index ≤n. Denote this primary assignment by b^(n)_(i,j). At every t the corresponding cross edge weights lie between α a_|i−j| and a_|i−j|, hence primary totals at most D. The conductance assignment on each ray has no changes.

Every frozen network is recurrent, including initial and limiting assignments. Proof for any arbitrary choice of finite positive M_i (thus independent of scheduling). Source primary cutoff f_N(i)=(1−i/N)_+, i≥0, has energy
 E_base(f_N) = sum_{i<j} a_(j−i)(f_N(i)−f_N(j))²
 ≤ N^(-1) sum_{k=1}^N k^(-1/2) + N sum_{k>N} k^(-5/2)
 =O(N^(-1/2)).
On the ray-expanded graph first formally extend f_N constantly over each R_i, giving zero internal energy and exactly that cross energy. This formal extension has infinite support, so must approximate by finite-support functions. Fix N. For each i<N (only finitely many), define g_(N,L)(i,l)=f_N(i) h_L(l), where h_L(l)=1 for 0≤l≤L, decreases linearly to 0 over L<l≤2L, and is subsequently zero. For i≥N take identically zero. These functions have finite support and g_(N,L)(0,0)=1. Their total internal energy is at most L^(-1) sum_{i<N} M_i f_N(i)^2→0 as L→∞. Cross energy tends E_base(f_N) by dominated convergence: only cross edges incident to finitely many active rays may contribute, and the sum of their initial cross weights is at most ND; each squared difference bounded by one. Thus for each N choose finite L so total initial network energy ≤E_base(f_N)+1/N. The infimum of the finite-support energy with value one at core 0 is zero by N→∞. Electrical Dirichlet criterion proves static recurrence. All subsequent frozen conductances decrease from initial, so static recurrence retained by Rayleigh monotonicity; all weights positive ensure irreducibility. In particular any static completion of weights on not-yet-chosen rays gives recurrence.

## 3. Uniform ray exit lemma

Consider a frozen single gadget ray with internal conductance M and at most one external edge of weight b_l≥0 at each port l≥1; write s=sum_l b_l>0 and L_0=sum_l l b_l<∞. Stop at the first external transition. Conditional on staying internal at a positive port, next step equally left/right; external exit occurs there with probability p_l=b_l/(2M+b_l) (zero if unused port). At core 0 the next step to port1 is certain. Thus the process until a hit of core or exit is symmetric simple random walk on N_0 killed at 0, with an extra independent Bernoulli kill of probability p_l at each visit to positive port l before the next step. Conditional on killing at port l, the external destination is its unique neighbor.

Write δ=L_0/M and assume δ≤1/4. Then from any ray state, the first external exit is a.s. finite, and its destination law has total variation distance at most 5δ from the probabilities (b_l/s) on the port destinations. This is uniform even for arbitrarily distant starting ports.

Here is the exact proof. For un-killed simple symmetric walk started at a≥1 and stopped on reaching 0, expected positive visits to l are G_0(a,l)=2 min(a,l). This follows from gambler's ruin hit probability min(a/l,1) and mean visits from l equal 2l (escape to 0 before next return has probability 1/(2l)). Starting from any port a, kill-before-core probability is therefore at most
 sum_l p_l G_0(a,l) ≤ (1/M) sum_l min(a,l)b_l ≤δ.              (1)
This holds by coupling to an un-killed walk and a union bound over its visits. The exit-or-core time is finite because un-killed walk hits 0 a.s.

Starting at port1, let G_kill(1,l) denote expected visits to l before 0 or extra killing, including the visit at which killing occurs. Write κ for the first extra killing time before the un-killed walk hits 0, using κ=∞ if no such kill. Coupling with the un-killed walk shows
 0≤G_0(1,l)−G_kill(1,l)
   = E[1_{κ<τ_0}(G_0(Y_κ,l)−1_{Y_κ=l})]
   ≤2 E[1_{κ<τ_0} Y_κ]
   ≤2 sum_k k p_k G_0(1,k)
   ≤2δ.                                                     (2)
The equality uses the strong Markov property of the un-killed path including independent previous Bernoulli trials, projecting away the subsequent trials after κ. The future omitted visits begin strictly after κ; the subtraction is thus correct. Consequently 2(1−δ)≤G_kill(1,l)≤2 for every l.

A core excursion (step to port1, then stop at core return or external kill) exits specifically via port l with probability
 q_l=p_l G_kill(1,l).
Using b_l≤L_0,
 (1−δ)/(1+δ/2) * b_l/M ≤ q_l ≤ b_l/M,
 and hence (1−2δ)b_l/M≤q_l≤b_l/M.                             (3)
The probability of external exit in one excursion is sum_l q_l≥(1−2δ)s/M>0. Excursions repeat independently in the frozen regime at each core return, each of finite duration a.s., so exit eventually occurs a.s. and first external exit distribution from core equals q_l/sum q_l. By (3) its likelihood ratio against b_l/s lies in [1−2δ,1/(1−2δ)] on every positive port, giving total variation ≤4δ (indeed a stronger constant follows immediately). From an arbitrary port, first hit core or external exit; by (1) the latter before core has probability≤δ. Conditioning on a core hit then gives the core exit law by Markov. Therefore its overall exit law has total variation≤5δ and exit a.s. finite. All statements remain valid for countably infinite ports; sums justified by nonnegative terms and finite L_0. No approximating maximum port radius or finite internal state assumption.

In our graph, for every primary i and every frozen phase,
 sum_l l b_l ≤ sum_{j≠i} ell(i,j) a_|i−j|
 ≤ 4 sum_{k≥1} k^(-3/2) =: L<∞,
where left indices are ≤2k and right exactly2k, and each distance appears at most twice. Thus choose M_i≥100L(i+1)^4. For every frozen phase, conditional on any entry state of gadget i and any history up to that entry, its next gadget upon exit has TV at most
 η_i=5L/M_i≤(1/20)(i+1)^(-4)                                (4)
from the source primary distribution b^(n)_(i,j)/sum_j b^(n)_(i,j). The embedded gadget index alone need not be Markov, but this uniform conditional bound is enough.

## 4. Transfer of source frozen backtracking estimate with summable error

Use source Lemma6.4, exactly as in the separate a.s. sharpening: for n≥3 define D_n=floor(n/3), m_n=n−D_n. In the source phase-n frozen complete primary chain (without rooms, which only cause spatially irrelevant delays), starting from n,
 P^(n){tau_[0,m_n]<tau_[n+1,∞)}≤(D_n+1)^(-5/4).              (5)
This follows from their printed bounded supermartingale and resistance-independent primary rule; source proof's room version gives same primary hitting law. Credit Li–Park Lemmas6.1,6.4.

Fix a frozen phase n in the expanded graph and any starting ray vertex (n,l). Compare consecutive gadget exit jumps to the original primary chain started at n, stopping that chain at its first visit outside the integer interval S_n={m_n+1,...,n}. Conditional on any common index i∈S_n and actual history, the next primary distribution differs in TV at most η_i by (4); actual exit eventually occurs a.s. in that frozen environment, independent of entry port. Sequential maximal coupling of these discrete next-index distributions makes the next labels agree except with conditional probability at most η_i. It is not necessary that gadget exit times coincide or that the actual embedded labels be Markov. Continue until absorption or the first mismatch.

The number J_n of source primary jumps to absorption has E J_n≤C(n+1)^(3/2). Indeed from any i∈S_n the single jump probability to index ≥n+1 is at least
 D^(-1) sum_{k≥n+1−i} a_k ≥ c(n+1)^(-3/2),
because these upward-crossing edges are still unswitched in phase n, and total current primary conductance≤D. Uniform step hazard gives geometric stochastic domination. In particular by summing the conditional mismatch probability over surviving common-label stages,
 P(mismatch before source absorption)
 ≤ E J_n * max_{i∈S_n} η_i
 ≤ C(n+1)^(-5/2),                                           (6)
since i≥m_n+1≥2n/3. Formally the event of still being coupled before step j and source unabsorbed is contained in {J_n>j}; summing these probabilities proves the inequality without independence.

If paths stay coupled through absorption, they have the same side of first absorption. Thus the actual expanded frozen process, started at any port of gadget n, satisfies
 P{gadget coordinate hits [0,m_n] before [n+1,∞)}
 ≤(D_n+1)^(-5/4)+C(n+1)^(-5/2).                              (7)
Uniform in starting port, with summable bounds over n. This is the key advantage of the infinite ray lemma: even a very far entry port does not compromise the exit kernel or frozen comparison.

## 5. Deterministic scheduling despite infinite gadgets

Choose a summable positive sequence ε_i, e.g. 2^(-i−10). Enumerate all graph vertices once as s_0,s_1,..., including core (0,0), by the already fixed graph topology. Let T_0=0. Given T_i choose a finite
 M_i ≥ max{100 L(i+1)^4, D(T_i+1)/ε_i}.                      (8)
All earlier internal weights already chosen. At any time t<T_i, from a port of gadget i the probability of a cross departure is at most a_|i−j|/(2M_i+a_|i−j|)≤D/M_i, from an unused port or core zero. This bound does not depend on other weights. Let H_i be any cross departure from gadget i before its epoch; for any starting vertex,
 P(H_i)≤T_i D/M_i≤ε_i                                     (9)
by deterministic union bound. Absence means that after any arrival in gadget i before T_i, the actual walk stays within that gadget until T_i, though it can wander arbitrarily far inside its ray.

We cannot impose a uniform exit time over all vertices in the infinite collection of prefix rays R_0,...,R_i. Instead exploit bounded degree. Let A_i be the finite set of all graph vertices in those prefix rays reachable in at most T_i graph steps from at least one of s_0,...,s_i. It is finite because the graph has degree≤3 and the starting collection is finite. It is known deterministically from topology and T_i, regardless of not-yet-chosen weights. For every state in A_i, the frozen phase-i first exit from prefix gadget indices [0,i] is a.s. finite. To justify this rigorously, temporarily fill unchosen future M_j by any finite positive values, making a connected recurrent static graph by §2. Its walk hits every fixed vertex almost surely, so hits at least one future gadget in finite time. The stopped exit law before first entry to future gadget is independent of the arbitrary future internal weights, since no internal transition in a future ray can occur before that stopping time, and all cross-edge weights are already prescribed in the frozen phase. Thus the exit-time tails from the finite set A_i are determined by already assigned data and tend to zero. Choose T_(i+1)−T_i a finite positive integer large enough that the frozen probability of failure to hit any future gadget by that elapsed time is at most ε_i uniformly for A_i. If A_i empty the condition is vacuous.

This constructs all times and finite internal conductances deterministically and nonadaptively. The actual transitions in [T_i,T_(i+1)) use the fixed phase-i network (including arrivals at deadline), and every dropped cross edge retains factor α exactly. For any fixed starting vertex s_j, whenever i≥j and I_(T_i)≤i, the actual location at T_i lies in A_i because exactly T_i graph steps elapsed. Hence for all i≥j,
 P(F_i)≤ε_i,
 F_i={ I_(T_i)≤i and I_t≤i for all integer t∈[T_i,T_(i+1)] }. (10)
Finite earlier indices do not matter. No finite-prefix state-space assumption hidden here; A_i depends on deterministic graph distance, not realized trajectory. Bounds hold individually for every fixed start using the same schedule.

## 6. Eventual synchronization and actual-path transience

Fix arbitrary starting s_j. By (9),(10), first Borel–Cantelli gives eventual absence of all H_i,F_i almost surely. The same two-case argument as the infinite-degree source sharpening yields
 I_(T_i)≥i eventually a.s.                                 (11)
Indeed for sufficiently large i, if already in future gadget k>i at T_i, H_k absent keeps the coordinate there until at least T_(i+1)≤T_k. Otherwise absence of F_i yields an entrance to some k>i by T_(i+1); if earlier than deadline H_k absent keeps it there, while arrival exactly at deadline is already sufficient. Thus every sufficiently late deadline has index at least its own number, regardless of old errors.

For n≥3 let B_n be the actual event I_(T_n)=n and, within the time interval through T_(n+1), gadget index visits [0,m_n] before hitting [n+1,∞). Given the filtration at T_n, on index n the actual state is some port (n,l); (7) holds uniformly for that state in the frozen network. The finite-phase event is contained in the corresponding frozen eventual-backtracking event since transitions up to deadline agree, so
 P(B_n)≤(D_n+1)^(-5/4)+C(n+1)^(-5/2).
The sum is finite. Thus almost surely eventually no B_n, in addition to H,F and (11). No probability is estimated conditional on their global absence.

For each sufficiently late phase n, if I_(T_n)>n, absence of H at the corresponding future index holds it there throughout the phase. If I_(T_n)=n, F_n absent ensures an upward exit by deadline; B_n absent ensures no prior drop to ≤m_n, and H absent at the future index holds it after that exit until deadline. Consequently
 min_{T_n≤t≤T_(n+1)} I_t ≥m_n≥2n/3 eventually a.s.
Since strictly increasing integers T_n tend to infinity, this proves I_t→∞ almost surely. Any fixed actual graph vertex lies in a fixed gadget and is visited at only finitely many integer times. This is transience in the exact Li–Park sense, indeed stronger coordinate divergence. The proof was for any fixed starting vertex, using a single deterministic environment.

## 7. Scope and priority

Direct v2 Remark6.5 explicitly asks bounded degree or bounded total conductance (separately), and final §7 asks a.s. transience. Both degree bound and a.s. are achieved simultaneously here; uniform total conductance remains open in this construction since M_i grows. This graph not asserted planar. Static recurrence of the source primary kernel and frozen Lyapunov estimate are source credit; new steps are bounded-degree port-ray realization, exit-law uniformity via killed SRW Green, coupling to source primary phases, finite reachable-prefix scheduling, and a.s. actual-path summability. Port rays need not be finite, and proof does not use a false finite-support extension of source energy or assume future port weights known. No continuous-time claim. The opposite Q7.4 reset corridor is separate and does not imply this direction.

Current exact source query arXiv:2609.28848 and its open Remark6.5, conventional prior searches and indexed source registry yielded the source only, no matching degree-three port-ray realization; other worker developing a distinct direct degree-five construction is not duplicated. Priority provisional, repeat specialist gates before publication. Independent audits should especially inspect nonfinite support cutoff, arbitrary-port first-exit distribution and Green loss identity, conditional maximal coupling and stopping-jump tail, deterministic finite reachable set selection, recurrence of temporary frozen completions, pre-epoch holding inside an entire infinite ray, and actual-time filtration for B_n. No public edits.
