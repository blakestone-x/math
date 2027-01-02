# Asymptotically sharp arc-reversal bound for the 1994 Bang–Jensen conjecture on strong tournaments

January 2, 2027.

## 1. Exact source and result

A tournament is an orientation of a complete simple graph. A digraph is k-strong in the **vertex** sense if it has at least k+1 vertices and remains strongly connected after deletion of any fewer than k vertices. Write r_k(T) for the minimum number of arcs of a tournament T that must be reversed to obtain a k-strong tournament. Write d_k(T) for the minimum number that must be reversed merely to make every in-degree and out-degree at least k (minimum semidegree k).

Jørgen Bang-Jensen conjectured in 1994:
\[
                 r_k(T)\le {k+1\choose2}\qquad(|T|\ge2k+1).       \tag{1}
\]
This is Conjecture 14.4.5 in Bang-Jensen–Gutin, *Digraphs*, 2nd ed., Springer 2009, p.569, and Conjecture 4.1 in Bang-Jensen, Johansen, Yeo, *Making a tournament k-strong*, J. Graph Theory 103 (2023), 5–11, DOI 10.1002/jgt.22900, actual author institutional PDF https://backend.orbit.dtu.dk/ws/portalfiles/portal/316130758/Journal_of_Graph_Theory_2022_Bang_Jensen_Making_a_tournament_k_k_strong.pdf [BJJY]. The latter proves the sharp bound for every semicomplete digraph on n≥3k−1 (their Theorem 3.1 together with Theorem 4.2 from Bang-Jensen–Jordán). It proves the augmentation-by-arc-addition version on n≥k+1. Bang-Jensen and Yeo, *Making a tournament k-arc-strong by reversing or deorienting arcs*, Discrete Appl. Math. 136 (2004), 161–171, DOI 10.1016/S0166-218X(03)00438-4 [BJY], earlier proved the exact bound for strong **edge** connectivity, not the vertex problem (1). We use their known semidegree theorem
\[
                   d_k(T)\le {k+1\choose2}\qquad(n\ge2k+1),      \tag{2}
\]
stated explicitly as Theorem 14.5.1 on p.572 of the above book. That section also gives a polynomial minimum-cost-flow algorithm for d_k(T). All these exact antecedents are credited.

We prove an asymptotically sharp uniform answer to (1), including its remaining dense-order range.

**Theorem 1.** There is an absolute constant A such that, for every k≥1 and tournament T on n≥2k+1 vertices,
\[
               r_k(T)\le {k+1\choose2}+A k\log(k+1).              \tag{3}
\]
Consequently
\[
 \lim_{k\to\infty}\frac{1}{k^2}
       \sup_{n\ge2k+1}\max_{|T|=n} r_k(T)=\frac12.               \tag{4}
\]
The estimates are uniform in n. We do not claim the exact additive-zero conjecture (1) in the remaining range 2k+1≤n≤3k−2.

The new step is the following more precise structural repair theorem, independent of (2).

**Theorem 2 (distributed score repair and sparse connectivity adjustment).** There is an absolute constant B such that whenever
\[
                     2k+1\le n\le 3k,
\]
a tournament S on n vertices of minimum semidegree at least k can be made k-strong by reversing at most B n log(n+1) arcs. More generally,
\[
                     r_k(T)\le d_k(T)+B n\log(n+1)               \tag{5}
\]
in this range. A randomized polynomial-time procedure of the Las Vegas type (verified correct before returning, bounded expected number of trials) constructs a reversal list within this guarantee.

The mechanism uses two distinct scales of vertex cuts. Randomly changing \(O(n\log n)\) arcs gives uniform common-neighborhood losses for all small vertex sets, as well as uniform reverse-arc density across all large one-way-cut candidates. A bounded-load score correction after the random perturbation restores minimum semidegree k without destroying either property. This score correction is a deterministic routing lemma with control on the number of changed incident arcs at every vertex, stronger than a mere total-edit estimate.

## 2. Elementary deterministic degree correction with bounded load

We first record the standard separator calculation explicitly. Let a tournament Q on N vertices have minimum semidegree at least d. If deleting a set S makes it non-strong, take a nonempty proper initial union X of its strongly connected components in the remaining tournament and let Y be the rest. All arcs between X and Y go from X to Y. (The condensation of a tournament is a transitive tournament.) For x∈X, all its original in-neighbors lie in X∪S, so averaging in-degrees over X gives
\[
             d\le (|X|-1)/2+|S|.
\]
Similarly averaging out-degrees over Y gives \(d\le(|Y|-1)/2+|S|\). Since \(|X|+|Y|=N-|S|\), adding these inequalities yields
\[
                  |S|\ge (4d-N+2)/3.                           \tag{6}
\]
In particular when this right-hand side is positive the tournament is strong, and all vertex separators that leave at least two vertices have at least that size.

**Lemma 3.** Suppose k≥n/3, and given a tournament Q on n vertices and integers \(s_v\in[k,n-1-k]\) with
\(\sum_v s_v={n\choose2}\), assume
\[
                      |d_Q^+(v)-s_v|\le E \quad\text{for all }v,
                                                                    \tag{7}
\]
where E≥1 is an integer and E≤n/1000. Then for all sufficiently large n there is a deterministic polynomial-time sequence of at most \(10nE\) arc-reversal operations producing a tournament Q' with out-degrees exactly s_v. At most \(2001 E\) arc-reversal operations touch any vertex. Repeated reversals of an arc are allowed during the sequence, after which cancel even repetitions to obtain a reversal subset of no greater size.

Proof. As long as the score vector is not the target, choose an excess vertex a with current out-degree greater than s_a and deficit vertex b with current out-degree less than s_b. Both exist because score sums agree. If a directed simple path from a to b is reversed, its first vertex loses one out-neighbor and last gains one, while every intermediate vertex loses one outgoing arc and gains one outgoing arc. Thus the endpoint discrepancies decrease by one each and all other discrepancies are unchanged. Consequently every vertex is used as an endpoint at most E times, and there are at most nE/2 paths to reverse. All intermediate tournaments retain minimum semidegree at least k−E.

For an intermediate vertex maintain its load, the number of already used paths in which it appeared as an intermediate vertex. Before each path search forbid as intermediate vertices all whose load is already at least \(1000 E\), but allow the intended endpoints a,b regardless of their intermediate loads. We prove inductively that a suitable directed simple path of length at most 20 exists after deleting the forbidden set. If all earlier paths had length at most 20, their total intermediate load is at most \(19nE/2\). Hence fewer than \(n/100\) vertices are forbidden (\(19/(2\cdot1000)<1/100\)). After deleting them, the tournament has order \(N\le n\) and minimum semidegree at least
\[
           k-E-n/100\ge n/3-n/1000-n/100> 0.32 n .
\]
By (6) every vertex separator of the remaining tournament has size greater than \(n/12\), and it is strong.

To check the claimed diameter bound, put vertices into layers according to directed shortest-path distance from a in this remaining tournament. If b is in layer ell≥2, each of the nonempty layers 1,...,ell−1 is a vertex separator between a and b: along any directed path from a to b, the distance from a increases by at most one at each step, so every layer is met. These layers are pairwise disjoint and omit a,b. By the separator bound, \((\ell-1)n/12<N\le n\), so ell≤12 (the weaker ell≤13 is sufficient). The case ell=1 is immediate. Thus a shortest directed path has length at most 20, finishing the induction, including its initial zero-load step. It can be found by breadth-first search in the remaining tournament.

No vertex is used as an intermediate with prior load ≥1000 E; because a path is simple, its final intermediate load is at most 1000 E. Each such use touches two arcs, and endpoint uses touch one each. Hence the incident reversal bound is \(2\cdot1000E+E=2001E\). The total operation count is at most \(20nE/2=10nE\). The process ends with exact scores by the decrease of the sum of positive discrepancies, and is polynomial. This proves the lemma.

The load control is crucial below: a tiny total number of changes alone would not protect a cut with a small side.

## 3. Random perturbation and target scores

Let S have n vertices and minimum semidegree at least k, with 2k+1≤n≤3k. Define
\[
                U=n-1-k\ge (n-1)/2 .
\]
All its out-degrees and in-degrees are in [k,U]. Fix a positive absolute constant K=128. Later fix a sufficiently large absolute constant C depending on K and the absolute routing/concentration constants. For sufficiently large n put
\[
                       p=C\log n/n<1/4.
\]
Here all logarithms are natural. Form a random tournament Q by independently reversing each arc of S with probability p. The expected out-degree of v is
\[
             \bar d_v=p(n-1)+(1-2p)d_S^+(v)\in[k,U],
\]
because that interval is symmetric about (n−1)/2 and p<1/2. Also \(\sum_v\bar d_v={n\choose2}\). Round these means to integers \(s_v\in[k,U]\) with the same score sum and with \(|s_v-\bar d_v|<1\) (floor all and round up enough of those with nonzero fractional part; the sum of fractional parts is integral). These target integers are fixed from S and p, not from the realization.

For any vertex the randomized out-degree is a sum of independent Bernoulli variables, with variance at most pn. Standard Bernstein's inequality and the union bound show that with probability \(1-o(1)\) every vertex has
\[
 |d_Q^+(v)-s_v|
 \le E:=\left\lceil4\sqrt{pn\log n}+4\log n+2\right\rceil .       \tag{8}
\]
Indeed apply the two-sided Bernstein bound \(2\exp[-a^2/(2pn+2a/3)]\) to the centered degree, with \(a=4\sqrt{pn\log n}+4\log n\); for each vertex this is at most \(2n^{-3}\), and rounding costs at most one. For this fixed C, E=O(\log n)=o(n), with
\[
                  \limsup_{n\to\infty}\frac{E}{pn}
                      \le \frac{4}{\sqrt C}+\frac4C.              \tag{9}
\]
Thus the ratio can be made arbitrarily small by choosing C sufficiently large. This is why a fixed large logarithmic perturbation, not a merely bounded expected number of changes per vertex, suffices for distributed correction.

With high probability the number of randomly flipped arcs is at most \(p n^2\) by the ordinary Chernoff bound for their binomial total (already a factor exceeding twice the expectation for large n). On the event (8), Lemma 3 applies and produces Q' of exact target scores. Write
\[
                           L=2001E.                             \tag{10}
\]
For every vertex, at most L incident arcs have been changed by this repair, counted with repetitions. It remains to prove that on a further probability-\(1-o(1)\) event the repair does not destroy k-strong connectivity.

## 4. Small-set common-neighborhood estimates

For a nonempty set X of t vertices, let \(C^+_T(X)\) denote its number of common out-neighbors outside X: a vertex v counted by C^+ satisfies \(xv\in A(T)\) for every x∈X. Define \(C^-_T(X)\) analogously. In S, the number of common out-neighbors, as well as in-neighbors, is at most U, since each individual semidegree is at most U.

Fix a set X of size \(2\le t\le K/p\); write \(c_X=C^+_S(X)\le U\). For a vertex v outside X, all the t original arcs between v and X must point toward v in Q to be counted. If it had all these orientations in S, the probability is \((1-p)^t\); otherwise it is at most \(p(1-p)^{t-1}\), since at least one originally opposite arc must flip and p≤1−p. Therefore, since the coefficient of c_X is positive,
\[
 \begin{split}
 \mathbb E C^+_Q(X)
 &\le c_X(1-p)^t+(n-t-c_X)p(1-p)^{t-1}\\
 &\le U(1-p)^t+(n-U)p(1-p)^{t-1}\\
 &\le U(1-p)^{t-1}+p .
 \end{split}                                                     \tag{11}
\]
The final inequality uses \(n-U\le U+1\). More explicitly substituting this bound in the preceding expression gives \((U+p)(1-p)^{t-1}\le U(1-p)^{t-1}+p\).

Let \(c_K=(1-e^{-K})/K>0\). For \(0\le x\le K\), the concavity of \(1-e^{-x}\) gives \(1-e^{-x}\ge c_Kx\). Thus for this t,
\[
 1-(1-p)^{t-1}\ge 1-e^{-p(t-1)}
           \ge c_K p(t-1)\ge (c_K/2)pt .
\]
Since \(U\ge n/3\) eventually, (11) implies
\[
                \mathbb E C^+_Q(X)\le U-a npt,                   \tag{12}
\]
for all sufficiently large n, where one can take \(a=c_K/12\). Indeed the loss from the preceding display is at least \(c_K npt/6-p\), which is at least \(c_K npt/12\) uniformly for t≥2 and large n.

For this fixed X the common-neighbor indicators for the different v outside X are independent: each uses a disjoint set of t independently flipped edges. Relative to its deterministic original indicator, the indicator of a vertex can change only when at least one of these t edges flips, which has probability at most tp. For a Bernoulli indicator I and deterministic I_0∈{0,1}, \(\operatorname{Var}(I)\le\mathbb E(I-I_0)^2\), hence its variance is at most tp. The sum of variances is at most npt. Apply Bernstein to (12) with upward deviation \(a npt/2\). Since 0<a<1, we obtain
\[
 \mathbb P\{C^+_Q(X)>U-(a/2)npt\}
      \le \exp(-\beta npt),\qquad \beta=a^2/16>0 .               \tag{13}
\]
The same calculation applies to \(C^-_Q(X)\) by reversing all arc conventions. There are at most n^t choices of X of size t. With \(pn=C\log n\), choose C with \(\beta C>3\). The union failure probability for all sets of sizes 2≤t≤K/p and for both signs is bounded by
\[
                2\sum_{t\ge2} n^t e^{-\beta C t\log n}=o(1).
\]
Consequently, with probability \(1-o(1)\), every such X simultaneously satisfies both common-neighborhood bounds in (13).

The score repair modifies at most L incident arcs per vertex. A change in common-neighbor status for a vertex outside X requires a modified arc between that vertex and X. Thus each of \(C^+_T(X),C^-_T(X)\) changes by at most Lt in the entire repair, even when counted with repeated changes. Choose the constant C larger if needed so that, by (9), for all sufficiently large n,
\[
                           L\le (a/4)pn.                        \tag{14}
\]
This is compatible with every previous choice. Equations (13)–(14) imply after repair
\[
            C^+_{Q'}(X),\ C^-_{Q'}(X)
            \le U-(a/4)npt\le U-t
                      \quad(2\le t\le K/p),                     \tag{15}
\]
because \(pn=C\log n\to\infty\). The uniform bound protects common neighborhoods of even moderately growing sets; no union bound over their possible common-neighbor subsets was needed.

## 5. Large candidate cuts

Consider any disjoint nonempty sets X,Y with \(|X|+|Y|\ge n-k+1\), and let \(t=\min(|X|,|Y|)>K/p\). The larger side has size at least \((n-k+1)/2\ge n/4\). Independently for each pair x∈X,y∈Y, the probability that the perturbed tournament Q has arc y→x is at least p, whether or not this arc initially pointed that way. Let Z count the arcs Y→X between these sets in Q. Its mean is at least \(p|X||Y|\ge ptn/4>K n/4\). The standard lower-tail Chernoff bound for independent Bernoulli variables gives
\[
 \mathbb P\{Z<p|X||Y|/2\}\le
        \exp[-p|X||Y|/8] <\exp[-K n/32].
\]
There are at most \(3^n\) ordered disjoint pairs X,Y (each vertex belongs to X, to Y, or neither). Since K=128, \(K/32=4>\log3\), so with probability \(1-o(1)\) all these ordered pairs satisfy simultaneously
\[
                   Z\ge p|X||Y|/2\ge ptn/8.                    \tag{16}
\]
The repair changes at most Lt arcs between X and Y by charging each modified arc to its endpoint on the smaller side. Enlarge C if necessary so that, in addition to (14), \(L\le pn/16\), again by (9). The final tournament Q' then still has at least \(ptn/16>0\) arcs Y→X for every such ordered pair with large smaller side. This gives a uniform cut-stability guarantee for the complementary range not treated in §4.

## 6. Verification of k-strong connectivity and the edit count

All the required random events have probability \(1-o(1)\) simultaneously, uniformly over the input tournament S satisfying the hypotheses. Choose a realization in their intersection, and apply the deterministic correction. By construction Q' has minimum semidegree at least k.

Suppose deletion of fewer than k vertices made Q' non-strong. Its remaining order is at least \(n-k+1\), and at least two vertices remain, since n≥2k+1. The condensation order supplies disjoint nonempty X,Y covering the remaining vertices with all arcs X→Y. If either side is a singleton, the minimum indegree of its vertex (for X), or minimum outdegree (for Y), would be at most the size of the deleted set, less than k. This is impossible.

Let \(t=\min(|X|,|Y|)\ge2\). If t≤K/p and X has size t, every vertex of Y is a common out-neighbor of X, whereas
\[
          |Y|\ge n-k+1-t=U+2-t>U-t,
\]
contradicting (15). If Y has size t, X is a common in-neighborhood of Y, giving exactly the same contradiction. If t>K/p, (16) and the repair bound ensure some arc Y→X remains, again impossible. These alternatives exhaust every separator of size less than k. Thus Q' is k-strong.

The number of arc reversals in forming Q and correcting it is at most
\[
       pn^2+10nE=O(n\log n)
\]
with an absolute implied constant, since K,C were fixed once and for all. The net reversal subset has no more edges than this operation count. This proves Theorem 2 for all sufficiently large n, uniformly in k and S. For the finitely many smaller orders satisfying 2k+1≤n≤3k, a k-strong tournament on the same vertex set always exists: on the cyclic order of n vertices, orient each of the arcs from a vertex to its next k successors forward, and choose the remaining unordered pairs arbitrarily (there is no conflicting requirement because n≥2k+1). After deletion of fewer than k vertices, every remaining vertex points to the next surviving vertex on that cyclic order, so these arcs form a directed Hamiltonian cycle through the remaining vertices. Reversing at most \({n\choose2}\) arcs achieves such a tournament for the finitely many small n. Increase B to cover them. This establishes the uniform existential assertion.

For the algorithm, one may take \(p=C'\lceil\log_2 n\rceil/n\) with a fixed sufficiently large integer C' instead of the exact natural-log expression. This rational choice satisfies identical estimates up to fixed constants, and can be sampled exactly by independent random bits in expected polynomial time. For large n the probability of all favorable events is at least 1/2. It is not necessary to check each of the exponentially many probabilistic conditions. Instead sample a perturbation, check the degree-deviation and total-edit bounds, run the bounded-load polynomial correction when these hold, and directly test that Q' is k-strong by the usual polynomial-time directed vertex-min-cut (node-splitting and max-flow) algorithms on every ordered vertex pair. More precisely, an ordered pair joined by no direct forward arc can be separated by removing vertices other than its endpoints, and the minimum such separator is a vertex-splitting minimum cut; pairs with a direct forward arc cannot be separated while their endpoints survive. A tournament is k-strong iff all these separator sizes are at least k, with the size condition n≥k+1. If any check fails, retry. The success event already proved implies that the direct tests pass, so the expected number of trials is bounded by 2 for sufficiently large n, and no incorrect output is returned. Small orders handled as above introduce only an absolute constant bound. This yields a Las Vegas construction of the asserted edit set, without claiming a derandomization.

For arbitrary T of the specified order first find a tournament S at distance d_k(T) with minimum semidegree k using the polynomial minimum-cost-flow algorithm from [BJY] (as summarized in Bang-Jensen–Gutin §14.5.1). Apply Theorem 2 to S and use the symmetric difference of the two reversal lists. This proves (5).

## 7. The 1994 conjecture: sharp leading coefficient

For k=1 the Hamiltonian path of any tournament can be closed into a directed Hamiltonian cycle by reversing at most one arc, as in [BJJY, §4]. For k≥2 and n≥3k−1 apply the exact [BJJY] bound directly. In the remaining range 2k+1≤n≤3k−2, combine (2) and (5):
\[
 r_k(T)\le {k+1\choose2}+Bn\log(n+1)
          \le {k+1\choose2}+Ak\log(k+1)
\]
for an absolute A. This proves (3) uniformly in n, including all small k. The transitive tournament on n≥2k+1 vertices supplies the sharp lower bound \({k+1\choose2}\): in its ordering v_1,...,v_n with all arcs forward, the first k vertices have indegrees 0,...,k−1. Their total indegree must increase by at least \(\sum_{i=1}^k(k-i+1)={k+1\choose2}\) before minimum indegree k is attained. Every reversal can increase the sum of indegrees over those first k vertices by at most one (internal reversals do not change that sum). Thus this many reversals are necessary even for min semidegree, and hence for k-strong connectivity. This transitive lower bound is classical and credited to the original conjecture literature.

Dividing the uniform upper and lower bounds by k² and sending k to infinity proves (4). The new additive order is \(O(k\log k)=o(k^2)\); we make no claim that this additive term is optimal or can be dropped completely. In particular the exact 1994 conjecture remains unresolved by our method, and no equality of vertex augmentation and reversal costs is proved in the short-order range.

## 8. Source boundary and verification status

The actual BJJY journal article p.10 Conjecture 4.1 and Theorem 4.2, combined with its Theorem 3.1, was directly checked; it explicitly states the n≥3k−1 established range and distinguishes the remaining conjecture. The original Bang-Jensen–Gutin book p.569 Conjecture 14.4.5 and p.572 Theorem 14.5.1 are directly checked. The edge-connectivity theorem of BJY is not misidentified as vertex connectivity. The distinct 2023 minimum-reversal NP-hardness on arbitrary digraphs of Bang-Jensen–Hörsch–Kriesell concerns non-tournament input and is not contradicted by the algorithmic statement here. Our direct proof uses only standard Bernstein and Chernoff bounds and ordinary directed shortest-path computations, besides those exact credited antecedents. No first score-regularization or random tournament connectivity claim is made; the distributed bounded-load degree repair and uniform sparse perturbation of arbitrary existing minimum-semidegree tournaments are the stated new mechanism.

Own complete main 5075c98e was screened by the Director for strong-tournament/arc-reversal and Bang-Jensen aliases; no matching result. At 10:27 UTC the independent prior agent screened all WRS 14,045 and AIRR 5,372 records for strong tournament reversal and augmentation aliases, along with exact current literature queries: no matching sharper vertex-strong asymptotic result. Independent proof checks pending.

## Final verification receipt
Director and both independent mathematical peers reconstructed the complete proof (HARD), including exact degree target rounding, bounded-load path routing and separator diameter, common-neighborhood expectation/variance and all-small-set union bound, all-large-cut Chernoff bound and protection through the score repair, small-order cyclic fallback, known exact source bounds and the transitive lower bound. Current prior gate GREEN as recorded above. Standalone JavaScript diagnostic `TournamentSparseRepair-ExactScoresLoadAndCommonNeighborDiagnostic-20270102.js` (2,880 bytes): exact PASS on 150 finite degree-routing cases (every score update, load and final score checked), and 13,916 integer-rational common-neighborhood expectation inequalities. This diagnostic tests finite mechanisms only; the uniform random perturbation theorem follows from the analytical proof, not empirical asymptotic extrapolation. The exact additive-zero conjecture remains open; no external peer review claim.
