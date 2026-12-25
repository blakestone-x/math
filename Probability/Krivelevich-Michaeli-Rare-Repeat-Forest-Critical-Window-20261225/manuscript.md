# Rare-repeat marked Poisson process and all fixed forest trace probabilities in the first-repeat window on G(n,p)

**Mathematical research note, 25 December 2026. AI-assisted proof with independent internal mathematical reviews as documented below. No human expert acceptance, formal verification, or established research priority claimed.**

## Verification record

The mathematical statements and proofs below are unchanged from the exact 35,678-byte manuscript SHA-256 `72ed08948d80bf7ca40971d53af7fc5cbd81827714dac80c57469c22351d9ab3` (lazy-transfer version). Its preceding 32,836-byte nonlazy proof manuscript, SHA-256 `dcba61ad7e57b157b1a0eedc2ab62cd9fef43f4b9b0148aa4aa76c83ec14f636`, passed an independent cold mathematical review on 25 December 2026 (9,162-byte receipt SHA-256 `751c261000e7fe3729de7a1ff8e580a83ce21a2b518482b4e5cbfc6ef3ead3ad`). That reviewer confirmed the exact repeat laws, forest profile and traversal bound and requested explicit transfer to the source's weakly lazy walk, supplying a proof of that transfer. The lazy-transfer version incorporates this clarification in Section 7; the original mathematical proof is retained. A second independent internal mathematical review by the research director passed that exact updated version, including Section 7 (1,729-byte receipt SHA-256 `a98097cef2bc19f30bb52e239e23689e98a1cf9f49102ab7a716b4eed25cc011`). The second review checked posterior chord bounds, sequential coupling, rare-repeat geometry, the full fixed-forest window, threshold consequences and the literal lazy-clock sandwich. These are independent AI-assisted mathematical reviews, not human peer review or Lean verification. The source-specific marked process concerns only nonlazy jump times; the literal source trace law transfers as shown. This version changes only status and prior/verification metadata.

## 1. Primary question, prior and theorem

Krivelevich and Michaeli, *Small Subgraphs in the Trace of a Random Walk*, Electronic Journal of Combinatorics 24 (2017), P1.28, arXiv:1605.04585v2 (https://arxiv.org/pdf/1605.04585), prove that for a fixed tree T on at least two vertices, with \(2r=\operatorname{odd}(T)\) odd-degree vertices, the threshold time for its appearance in the trace of simple random walk on the complete graph is \(n^{1-1/r}\) (Theorem 1.5). Their Section 4, PDF pp.19–20, explicitly asks whether for \(G(n,p)\), \(p\ge n^{-1+\epsilon}\) for some \(\epsilon>0\), the thresholds for fixed forests remain the same as for \(p=1\). They mention that their complete-graph proof uses independence of successive locations. The answer is negative even for a claw \(K_{1,3}\). We prove a sharper result: a marked Poisson approximation for the complete rare-repeat process and, as a consequence, an exact probability formula for **every fixed forest** in the first-repeat time window. We also give a local traversal bound demonstrating threshold failure for every fixed non-path tree when the degree grows slowly enough. Later thresholds for forests outside this window are not claimed.

A mandatory prior on first intersections is I. Tishby, O. Biham and E. Katzav, *The distribution of first hitting times of random walks on Erdős–Rényi networks*, J. Phys. A 50 (2017), 115001, DOI 10.1088/1751-8121/aa5af3, arXiv:1606.01560v2 (https://arxiv.org/pdf/1606.01560). Their Eq.(25), PDF p.10, gives an exponential-times-Rayleigh approximation to the first-intersection time, distinguishing immediate backtracking and non-backtracking retracing. Their work precedes this manuscript; no first-discovery claim for the first-hit crossover is made. The limit here rigorously recovers that first-event shape under the stated growing-degree hypothesis, but the new statement is the full marked repeat sequence in total variation and the geometric description of the trace around all rare repeats, yielding the forest law. The distinct related non-backtracking first-hit papers arXiv:1609.08375, 2608.26321 and nonbacktracking loop birthday results are not the ordinary marked-repeat process considered here.

Priority screening, 25 December 2026: internal repository exact arXiv ID, authors plus trace and claw trace phrase returned zero. Direct WRS title/summary queries 1605.04585, Krivelevich Michaeli, random walk trace forest all returned zero; a supplemental independent direct WRS screen of the exact source, title, and rare-repeat forest query also returned zero. Actual Hexagon searches exact 1605.04585 and random walk trace forest both returned zero. Evidence Press live release index found no 1605.04585 or Krivelevich Michaeli, and broad trace-related results were unrelated. Conventional searches found original KM source, the above explicit first-hit approximation and adjacent nonbacktracking birthday laws, not the entire marked process/all-forest statement. These are provisional screens, not novelty guarantees.

### Model and notation

Let \(G\sim G(n,p)\), \(D=np\), and assume \(D\ge n^\epsilon\) for a fixed \(\epsilon>0\), as in the source. In fact the proof only needs \(D/\log n\to\infty\). For the marked process we use the nonlazy jump chain: a simple random walk \(X_0,\ldots,X_t\) starts uniformly from [n], independently of G, and chooses an ordinary neighbor uniformly at each step. The source uses the lazy closed-neighborhood walk instead; Section 7 proves the precise transfer of all trace probabilities and threshold statements to that convention. The marked process itself refers only to nonlazy jump times. On isolated vertices define it to stay there (such graphs have vanishing probability under our hypotheses). Let \(\Gamma_t\) be the simple, undirected trace obtained by keeping traversed edges, ignoring multiplicity. Probabilities below are **annealed** (both graph and walk random), the threshold mode in source Theorem 1.3. At threshold extremes the resulting 0/1 statements also imply the corresponding typical-graph conditional probabilities converge to 0/1 by Markov's inequality. No quenched critical profile is asserted.

For \(2\le j\le t\) mark the step at time j as
* B if \(X_j=X_{j-2}\) (immediate backtrack);
* C if \(X_j\in\{X_0,\ldots,X_{j-1}\}\) but is not a B step (other repeat);
* 0 if \(X_j\) is a previously unvisited vertex.

For the first step use mark 0 if a new vertex and C otherwise; on the overwhelmingly likely no-isolation graph it is always 0. Define \(N_B,N_C\) as the two mark counts, \(N=N_B+N_C\). Unless there is an isolated vertex, consecutive positions are different, so these marks describe exactly the repeat arrivals. Let
\[
 \Lambda_B=t/D,\qquad \Lambda_C=t^2/(2n),\qquad
 t/D+t^2/(2n)=O(1).
 \tag{1}
\]
This is the first-repeat time window, \(t=O(\min(D,\sqrt n))\), including both single-mechanism regimes and the crossover.

**Theorem 1 (whole rare-repeat process).** In the window (1), the law of the entire vector of step marks is \(o(1)\) in total variation from independent categorical marks with first mark 0 and, for steps \(i+1\) with \(1\le i<t\), probabilities
\[
 P(B)=1/D,\qquad P(C)=(i-1)/n,\qquad P(0)=1-1/D-(i-1)/n .
 \tag{2}
\]
For sufficiently large n all are valid probabilities. Consequently
\[
 d_{\rm TV}\left(\mathcal L(N_B,N_C),
        \operatorname{Pois}(\Lambda_B)\otimes\operatorname{Pois}(\Lambda_C)
        \right)\longrightarrow0 .
 \tag{3}
\]
The Poisson parameters need not converge; if they converge, the displayed laws are the usual independent Poisson limits. In particular first-intersection survival is \(\exp(-t/D-t^2/(2n))+o(1)\), with the aforementioned earlier first-event prior expressly credited.

**Theorem 2 (all fixed forests in this window).** Assume in addition \(t\to\infty\). Let F be any fixed finite forest. A component with maximum degree≤2 is a path (isolated vertices may be treated as length-zero paths). A branching vertex means degree≥3. The following three cases give every possibility.

* If any component has at least two branching vertices, or has degree at least five, then \(\mathbb P(F\subseteq\Gamma_t)=o(1)\).
* Otherwise every non-path component has precisely one branching vertex, of degree three or four. Such a component is a subdivision of a claw or four-arm star, with the arm lengths positive integers. Call it flexible when the branch degree is three and at least one arm has length one. Call it stringent when degree is four, or degree is three with all arms of length at least two. Let a,b be the numbers of flexible and stringent components, respectively. Then
\[
 \mathbb P(F\subseteq\Gamma_t)
 =\mathbb P(P_B+P_C\ge a+b,\ P_C\ge b)+o(1),
 \tag{4}
\]
where \(P_B,P_C\) are independent Poisson variables of means \(\Lambda_B,\Lambda_C\).
* In particular forests entirely of paths have probability \(1-o(1)\) for \(t\to\infty\) in (1).

The meanings of \(F\subseteq\Gamma_t\) are ordinary non-induced graph embeddings; extra trace edges incident on the chosen vertices are permitted. The formula classifies the entire window, not later appearance times for the forests in the first case.

**Corollary 3 (thresholds and explicit disproof).** For every fixed forest with at least one flexible component and all remaining components paths or flexible, the exact threshold time is \(\min(D,\sqrt n)\), in the source sense: probability tends to zero below this scale and to one above this scale. In particular for \(p=n^{-1+\epsilon}\), \(0<\epsilon<1/2\), the claw threshold is \(n^\epsilon\), not its complete-graph threshold \(\sqrt n\). This disproves the general threshold-invariance question. At the critical time, \(P(K_{1,3}\subseteq\Gamma_t)=1-e^{-\Lambda_B-\Lambda_C}+o(1)\). For any forest satisfying the second clause with at least one stringent component, if \(D=\Omega(\sqrt n)\) its threshold is \(\sqrt n\). At \(D\ll\sqrt n\) its probability is \(o(1)\) throughout the first-repeat window, and our theorem does not assert its later threshold.

**Proposition 4 (failure for every non-path tree at some polynomial degree).** Let T be any fixed tree with \(\ell\) edges and diameter in edges L. Put \(b=\ell-L\). If b>0 (precisely non-path trees), then on G(n,p),
\[
 t\gg D^b\quad\Rightarrow\quad
 \mathbb P(T\subseteq\Gamma_t)\to1.
 \tag{5}
\]
The upper bound includes arbitrary larger t by monotonicity. For each such T its number r of pairs of odd vertices is ≥2, and taking \(p=n^{-1+\epsilon}\) with \(0<\epsilon<(1-1/r)/b\) shows its threshold occurs strictly earlier in order than on the complete graph. This is an upper-bound statement in this generality, not a full threshold formula beyond Corollary 3.

## 2. Conditional graph law under a walk history

The model is annealed and edges of G are independent Bernoulli(p). Let \(\mathcal H_i=(X_0,\ldots,X_i)\) be the full observed walk history. For a possible history with no stationary steps, let F_i be its set of distinct traversed unordered edges, U_i its visited vertex set, and \(c_w\) the number of departures from vertex w in times 0 through i−1. The graph posterior given the labelled history has density, relative to ordinary G(n,p), proportional to
\[
 1_{\{F_i\subseteq G\}}\prod_w d_G(w)^{-c_w}.
 \tag{6}
\]
Indeed the probability of that walk in a fixed graph is exactly \(1/n\) times the displayed product. Departures have at least one incident traversed edge, so all denominators with positive exponents are nonzero. The normalizing constant is positive on possible histories. Initial choice uniform independent of G is essential for this exact formula and is the initial law in the source. The exceptional graph with an isolated stationary step is handled below as a bad event, not by (6).

For an untraversed edge e={v,w} not in F_i, consider the conditional distribution of its indicator given all other graph edge indicators under (6). Let \(a_v,a_w\) be the endpoint degrees with e deleted. If either endpoint has a positive departure count then its degree without e is at least one, since e was untraversed. If the exponent is zero the ratio factor is interpreted as one even when degree is zero. Only these two factors of (6) change. Bayes' formula gives
\[
 \mathbb P(e\in G\mid\mathcal H_i,\text{all other edges})
 =\frac{p\phi}{1-p+p\phi},\qquad
 \phi=\Big(\frac{a_v}{a_v+1}\Big)^{c_v}
        \Big(\frac{a_w}{a_w+1}\Big)^{c_w}.
 \tag{7}
\]
This also covers p=1 (then G is deterministic and all relevant probabilities equal one). Formula (7) is exact and does **not** assert that untraversed edges remain independent after conditioning on the walk.

Let \(\mathcal A_n\) be the degree-good event
\[
 |d_G(w)-D|\le \eta_n D \quad\text{for every } w,
 \qquad \eta_n=(\log n/D)^{1/4}+2/n .
\]
Under \(D/\log n\to\infty\), \(\eta_n\to0\), and a Chernoff union bound gives
\[
 b_n:=\mathbb P(\mathcal A_n^c)
       \le 2n\exp(-c\eta_n^2D)=n^{-\omega(1)} .
 \tag{8}
\]
The 2/n allowance covers the actual mean (n−1)p=D(1−1/n). For example, \(\eta_n^2D\ge\sqrt{D\log n}\gg\log n\), so every fixed polynomial multiple of b_n tends to zero. In particular on \(\mathcal A_n\) all degrees are positive and \(\ge D/2\) eventually. Write \(b_i(\mathcal H_i)=\mathbb P(\mathcal A_n^c\mid\mathcal H_i)\). The unconditional identity
\[
 \mathbb E b_i(\mathcal H_i)=b_n
 \tag{9}
\]
will permit all bad posterior histories to be handled in expectation rather than needing pointwise uniform degree concentration conditionally on a rare history.

Let \(N_i=i+1-|U_i|\) count repeat arrivals through time i. Fix a positive integer K, temporarily a constant, and suppose \(N_i\le K\). Each vertex has at most K+1 occurrences in the history, hence \(c_v,c_w\le K+1\). If both a_v,a_w≥D/3 for large n, Bernoulli's inequality gives \(\phi\ge1-C_K/D\). If either is below D/3, then both choices of e result in that vertex's degree below D/2 for sufficiently large n, hence in \(\mathcal A_n^c\). Since always \(0<\phi\le1\) on possible histories and
\[
 p\phi\le \frac{p\phi}{1-p+p\phi}\le p,
\]
averaging (7) yields the uniform two-sided conditional inclusion estimate
\[
 p(1-C_K/D)(1-b_i(\mathcal H_i))
       \le \mathbb P(e\in G\mid \mathcal H_i)\le p
 \tag{10}
\]
for every untraversed edge e and relevant history. The denominator is valid even at p=1. The lower-bound exceptional event was a function of the other edges with probability at most b_i, by its implication of \(\mathcal A_n^c\) for either value of e. This is the step where treating untraversed edges as iid would be invalid; the explicit tilt controls their conditional marginals.

## 3. Conditional mark hazards and coupling

For \(i\ge1\) let \(v=X_i\). Let \(r_i\) be the number of previously traversed distinct edges incident on v. All their other endpoints are in U_i. We have \(r_i\le2(K+1)\) on histories with ≤K repeats, because each occurrence of v contributes at most two incident edges. If v is a first-time arrival (not previously visited), then \(r_i=1\), solely the edge from \(X_{i-1}\).

Let \(M_i\) count present untraversed edges from v to \(U_i\setminus\{v\}\) not already counted in r_i. Their candidate number is \(|U_i|-1-r_i=i-N_i-r_i\). Thus (10) yields
\[
 \mathbb E(M_i\mid\mathcal H_i)
    \le p(i-N_i-r_i),\qquad
 \mathbb E(M_i\mid\mathcal H_i)
    \ge p(i-N_i-r_i)(1-C_K/D)(1-b_i).
 \tag{11}
\]
The total repeat probability at next step is \(E[(r_i+M_i)/d_G(v)\mid\mathcal H_i]\) exactly. On good graphs \(1/d_G(v)=D^{-1}(1+O(\eta_n))\). On bad graphs the actual probability is at most one, and the surrogate divided numerator is at most \(i/D\le t/D=O(1)\) by (1). Therefore replacing the random inverse degree by \(1/D\) in any such conditional probability incurs a relative \(O(\eta_n)\) times the surrogate expectation plus an additive \(O(b_i)\), uniformly in i and bounded-repeat histories. This observation also applies to any subcollection of these possible repeat edges.

If the current vertex v is newly visited, its backtrack probability is exactly \(\mathbb E(1/d_G(v)\mid\mathcal H_i)\), and every other repeat must use one of the untraversed chords. Denote the actual conditional next-step probabilities for B and C by \(p_{i,B},p_{i,C}\). Their weighted errors from the deterministic rates \(h_{i,B}=1/D,\ h_{i,C}=(i-1)/n\) satisfy, for a fixed K and a fresh current vertex,
\[
 |p_{i,B}-h_{i,B}|+|p_{i,C}-h_{i,C}|
 \le C_K(\eta_n+D^{-1})(D^{-1}+i/n)+K/n+C_K b_i.
 \tag{12}
\]
Indeed (11) at r_i=1 treats \(i-1-N_i\) chords with expectation approximately p times that number; replacing degree by D converts p/D to exactly 1/n, and replacing \(N_i\) by zero costs at most K/n. The b_i multiple from the lower edge expectation is at most \(i/n\,b_i\), absorbed. For the predecessor edge, the inverse-degree estimate yields the stated error separately. The discrepancy in the third mark probability is at most the sum of the first two, so (12) controls total variation of the categorical distributions.

If the current vertex is repeated, use the cruder bound from (11) and inverse degree,
\[
 |p_{i,B}-h_{i,B}|+|p_{i,C}-h_{i,C}|
       \le C_K(D^{-1}+i/n)+C_K b_i .
 \tag{13}
\]
This allows any previously traversed incident edges, not only the immediate predecessor. Before the running repeat count exceeds K there are at most K such repeated current times. Hence for t obeying (1) the cumulative expected discrepancy before this stopping time tends to zero, for fixed K. More explicitly the fresh-current main errors sum to at most
\[
 C_K(\eta_n+D^{-1})(t/D+t^2/n)+ tK/n + C_K t b_n=o(1),
\]
by (1), (8), (9), while the repeated-current terms add at most \(C_K K(D^{-1}+t/n)+C_K t b_n=o(1)\). All these constants may depend on the fixed bound in (1) and on K, not on the particular history. Histories containing a stay at an isolated vertex are exceptional with probability at most b_n, and the coupling can simply stop upon such a step. The first step is new outside this exceptional event.

To pass from conditional hazards to a whole-process TV bound, construct a sequential maximal coupling to independent categorical marks \(Z_{i+1}\) of rates (2). At each step couple the conditional actual mark given its walk history and the fixed-law fresh reference mark maximally; then sample the actual next vertex from its conditional distribution given the actual mark. This reproduces the annealed walk law, since that next-vertex conditional law integrates the exact graph posterior. The reference mark has its fixed law even conditionally on the preceding coupling history, ensuring that the reference marks are independent. The total probability of a discrepancy before actual repeat count exceeds K or an isolated stay is at most the cumulative expected bounds just established plus b_n, hence o(1) for fixed K. If the actual count exceeds K without a preceding discrepancy, the reference count exceeds K as well. The latter is a sum of independent Bernoulli repeat indicators of total mean
\[
 \sum_{i=1}^{t-1}(h_{i,B}+h_{i,C})
  =(t-1)/D+(t-1)(t-2)/(2n)=O(1).
\]
Its probability of exceeding K is O(1/K). Consequently the probability of any discrepancy over the entire t steps is at most o(1)+O(1/K) for fixed K. Take the limit n→∞ then K→∞. This proves the total variation approximation of the entire mark vector in Theorem 1. It also proves tightness of the actual repeat count.

For the independent categorical vector, represent each pair of mark indicators at step i by a vector in \(\{(0,0),(1,0),(0,1)\}\). Independent Poisson variables of respective means \(h_{i,B},h_{i,C}\) have distribution at TV distance \(O((h_{i,B}+h_{i,C})^2)\) from that categorical distribution (expand the mass at zero, the two singleton masses, and the probability of two or more). Sum these errors over independent steps: since \(\max(h_{i,B}+h_{i,C})\to0\) and their sum is O(1), the total is o(1). Sum each coordinate to obtain independent Poissons of means \((t-1)/D\), \((t-1)(t-2)/(2n)\), whose differences from \(\Lambda_B,\Lambda_C\) tend to zero. This proves (3), including bounded t. The first-hit survival follows from the zero-total-count event, with explicit prior credit already given.

## 4. Regular local geometry of rare repeats

We now prove a high-probability geometrical statement sufficient to classify every fixed forest. Fix an integer \(L\ge1\), eventually much larger than the total size of F, and a fixed repeat cap K. Assume t→∞ under (1). Write \(M=10L+10\) as a separation length; all windows below have fixed size independent of n. We work on histories of repeat count ≤K and isolate the exceptional events as in Section 3; the probability of more than K repeats is O(1/K)+o(1).

From the whole-process independent approximation, except for probability o(1), there is no repeat in the first or last M times and no two repeat arrivals within M time steps. In fact the independent reference probability of any repeat in either end window is at most \(2M\max_i(h_{i,B}+h_{i,C})=o(1)\); probability of a pair within M is at most \(M\max_i(h_{i,B}+h_{i,C})\sum_i(h_{i,B}+h_{i,C})=o(1)\). Total variation transfers the assertion. In particular every repeat is made from a newly visited current vertex, and every immediate backtrack target was first visited just two steps earlier, since there was no repeat in those earlier nearby steps.

For each C mark at time \(\tau=i+1\), consider its target label \(X_\tau\). We show it can be required, at additional cost \(o(1)+O(1/K)\), to have a unique previous occurrence at some index s separated by at least M from 0, from \(\tau\), from all *earlier* repeat arrival indices and from all previously recorded C target occurrence indices. Construct a forbidden set predictably from \(\mathcal H_i\) as all vertex labels in the first M and latest M positions, together with all labels occurring within M positions of each earlier repeat arrival index and each earlier C target index. When a previous C mark has more than one possible target occurrence, use any deterministic first occurrence rule. On capped histories this forbidden set has cardinality O_K(M) since it is a union of finitely many bounded time windows. It includes every label which has already been repeated at least once: such label appears at an earlier repeat arrival. It also excludes the first-occurrence windows of earlier backtracks (their first target at arrival time minus two). If a C mark occurs from a fresh current vertex, every eligible C edge is untraversed; the only traversed edge at that vertex is to the predecessor, a B move. Conditional inclusion upper bound (10) and degree-good estimate show the probability of a C step to the forbidden set at any such history is at most
\[
 C\,|\text{forbidden set}|/n + C b_i ,
\]
because each such chord is present with conditional probability at most p and on good graphs its selection probability divides by degree at least D/2. The total over t steps is \(O_K(Mt/n)+O(t b_n)=o(1)\). This proves the claimed target restriction with the cap and earlier no-consecutive-repeat restriction. It is a predictable estimate, not a claim of independent uniform retrace destinations or of conditioning on future regularity.

Letting K tend to infinity after taking n large, there is thus an event of probability \(1-o(1)\) on which:
1. all repeat arrival times are pairwise at least M apart and that far from the time endpoints;
2. every C target has exactly one earlier occurrence s, at least M away from the initial time, its own arrival time and all earlier repeat-arrival and target-occurrence indices;
3. the analogous separations from later marked times follow because later arrivals occur after \(\tau\) and later C target choices avoid all earlier designated windows.
In particular the union of the time windows of radius L around these marked indices is disjoint between different repeat events (allowing the overlapping \(\tau-2,\tau\) windows of the same B event). For a C event its two windows around s and \(\tau\) are disjoint. The only repeated labels in these local windows are the two occurrences of the associated center itself. To verify this last assertion, any other repeated label would have some repeat-arrival index in a window, or a future/earlier C target first occurrence in it, or be the target of a B event with arrival index two later. The separations just proved rule out every such occurrence. All other labels in these windows therefore occur exactly once in the entire trajectory. Within each window their incident trace edges are exactly the chronological path edges (apart from its center and the following immediate-backtrack leaf). Extra edges in the untraversed ambient graph are irrelevant.

Inspect each event on these regular histories.

* A B mark at time \(\tau\) has center \(v=X_{\tau-2}=X_\tau\), and leaf \(w=X_{\tau-1}\), which occurs only once and whose entering/leaving edges both connect it to v. The earlier chronological portion ending at \(X_{\tau-2}\) supplies a path arm of length at least L, and the portion after time \(\tau\) supplies a different path arm of length at least L. These two arms and one pendant edge vw are mutually disjoint apart from v. The center has exactly degree three in the entire trace: it occurs only twice with one repeated edge, and the other neighbors are distinct.
* A C mark at time \(\tau\) with earlier occurrence s has center \(v=X_s=X_\tau\). Four arms of length at least L are given by the portions chronologically before/after s and before/after \(\tau\). Their labels are mutually distinct away from the common center, by the separated windows and unique-occurrence property. The center has exactly degree four in the entire trace, since its four chronological incident neighbors are distinct and no other visit to it occurs.

Every branch vertex (trace degree≥3) must be visited at least twice: one occurrence in a simple walk contributes at most two distinct chronological neighbors. On the regular event every repeated vertex is exactly the center just described, and each center belongs to only one repeat event. Thus this list comprises *all* branch vertices of the entire trace. Their radius-L balls in the trace are pairwise disjoint: for every path of length at most L starting at one such center, its first edge chooses one of the described arms and, along any internal arm vertex up to distance L, the trace degree is two (or one at the B pendant leaf); thus there is no other route within L steps. Each branch ball consists of the stated disjoint windows (with the B leaf). Different windows have distinct labels except their own center, hence different balls are disjoint. In particular distinct branch vertices are at trace distance greater than 2L (otherwise radius-L balls would intersect), even if there are long chord-created cycles connecting them elsewhere.

For path components, the initial M-time trajectory is a simple path with distinct vertices, untouched by later repeats except possibly untraced ambient edges; later C targets were prohibited there and B arrivals are far away. It is disjoint from all the branch neighborhoods chosen within L of centers once L is chosen sufficiently large and the M separation used. More concretely the path components can be allocated disjoint consecutive portions of the first L steps, since all branch occurrences and earlier C targets are at least M indices away from the start. No traversal outside the prescribed walk or graph is needed.

This describes the complete local branching structure in the rare-repeat window, at every fixed observation radius L, with probability \(1-o(1)\).

## 5. Forest classification and critical limits

Choose L greater than the total number of vertices of the fixed forest F, and work on the event just established. If a tree component has maximum degree at least five, it cannot embed because every trace vertex has degree at most four. If a component has two branch vertices, their distance within that fixed tree is <L, and their images would be distinct trace branch vertices at trace distance <L (distance in the trace is no larger than the embedded tree path length). This contradicts the separated trace branch balls. Thus the first clause of Theorem 2 holds.

In every remaining component with exactly one branch vertex, removing the branch leaves paths, so it is a subdivision of a claw or the degree-four star. Any flexible component (degree three, one arm length one) can embed in a radius-L B neighborhood by using its pendant edge as the short arm and its two long paths for the other arms. It can also embed in a C neighborhood by using any three long arms. A stringent degree-four component necessarily maps its center to a C center, because only those have degree four. A stringent degree-three component with all three arms of length ≥2 also cannot use a B center: a B center has exactly three neighbors one of which is a trace leaf, and using all three would leave an arm of length≥2 unable to continue through that leaf. It can certainly embed in a C neighborhood. These arguments cover every non-path component with one branch.

Distinct forest components must use distinct trace branch centers. The local disjointness established above makes the converse simple: if there are at least a+b branch centers total and at least b C centers, assign b distinct C centers to stringent components and any remaining a distinct centers to flexible components. Use the explicit long arms to embed each component inside its own radius-L neighborhood. Embed the path components in disjoint pieces of the initial path as above. This produces an actual vertex-disjoint copy of F. Consequently on the regular event the inclusion event is **equivalent** to \(N_B+N_C\ge a+b,\ N_C\ge b\). Pure path forests always embed there for large t. The joint Poisson TV convergence (3) proves (4), with o(1) errors valid even if the means oscillate.

This characterization allows a chord branch's fourth arm to be ignored when embedding a degree-three component, as required by non-induced subgraph containment. No hidden independence assumption between geometric components is needed: the explicit local windows are disjoint.

### Removing bounded-window restrictions for the threshold statements

If a forest contains at least one branching vertex, any successful embedding requires a repeated vertex, whether or not t grows. If \(t\ll\min(D,\sqrt n)\), both means in (1) tend to zero, so (3) implies no repeat with probability \(1-o(1)\); the inclusion probability is zero asymptotically. For an entirely flexible collection (a≥1,b=0), let \(T_n=\min(D,\sqrt n)\to\infty\). When \(t/T_n\to\infty\), fix arbitrarily large constant A and set \(t'_n=\lfloor A T_n\rfloor\le t\) for sufficiently large n. This belongs to (1), with total mean bounded above by \(A+A^2/2+o(1)\) and below by \(\min(A,A^2/2)+o(1)\), because one of \(T_n/D,T_n^2/n\) equals one. Formula (4) at \(t'_n\) and trace monotonicity show \(\liminf \mathbb P(F\subseteq\Gamma_t)\) at least the Poisson upper tail above a at that lower mean. Let A→∞ to obtain probability one. Thus the threshold \(\min(D,\sqrt n)\) is exact for these forests. For a single claw a=1, the formula reduces to the stated exponential law.

If b≥1 among single-branch components and \(D=\Omega(\sqrt n)\), the same lower exclusion holds for \(t\ll\sqrt n\). At \(t'_n=\lfloor A\sqrt n\rfloor\), both means bounded for fixed A, and the C mean tends to \(A^2/2\). Having ≥a+b C marks alone suffices to satisfy both requirements of (4), and this probability tends to one as A→∞. The exact threshold is then \(\sqrt n\). If D≪√n and t=O(D), C mean tends to zero, so stringent-component forests are absent in this window; this does not predict their full later threshold.

Choosing \(p=n^{-1+\epsilon}\) with \(0<\epsilon<1/2\) yields D=n^\epsilon≪√n and the claw \(r=2\) complete-graph threshold √n from the source. Our result gives the strictly earlier threshold D, resolving the source's yes/no question negatively.

## 6. A further local traversal bound for any tree

For completeness we prove (5) without restricting t to the first-repeat window. Let T be any fixed tree with \(\ell\) edges and choose a diameter path of length L, connecting two leaves (or the two endpoints for a path). A depth-first traversal that begins at one endpoint, traverses each attached off-diameter subtree and returns to its attachment point before moving on along the diameter, ends at the opposite endpoint. It traverses each diameter edge exactly once and every other edge exactly twice. The traversal consists of \(\ell\) steps that visit a new abstract tree vertex for the first time, and exactly \(b=\ell-L\) prescribed returns across a previously traversed edge. Its length is \(\ell+b\), a fixed integer.

Fix any graph satisfying the degree-good event of Section 2. Begin this traversal at the current walk vertex at the start of a block of \(\ell+b\) steps. When the abstract traversal discovers a new tree vertex, require only that the next walk vertex not coincide with the at most \(\ell+1\) already used embedding labels of this block. Uniform neighbor choice succeeds with conditional probability at least \(1-(\ell+1)/d_{\min}(G)\). It creates a valid new distinct label joined by the required edge. On a prescribed return, the target label is the already selected neighbor, so conditional probability is at least \(1/d_{\max}(G)\). Multiply these conditional bounds (regardless of earlier walk before the block) to obtain block success probability at least
\[
 (1-(\ell+1)/d_{\min})^\ell\,d_{\max}^{-b}
       \ge c_T D^{-b}
\]
for large n. A successful block traces a copy of T. The probability that no block among \(\lfloor t/(\ell+b)\rfloor\) succeeds is at most
\((1-c_T D^{-b})^{\lfloor t/(\ell+b)\rfloor}\), by repeated conditioning; independence of blocks is not required. This tends to zero if \(t\gg D^b\). The good graph event has probability \(1-o(1)\), establishing (5). For a path b=0, the same argument gives presence for \(t\gg1\) (indeed a single fixed-length block succeeds whp).

A tree is non-path iff it has ≥3 leaves; in such a tree at least one vertex has degree≥3 and \(r=\operatorname{odd}(T)/2\ge2\). To check the latter, if there are only two odd vertices all leaves are odd, so there would be at most two leaves and a tree with exactly two leaves is a path. Also b>0 because a diameter path fails to contain every edge in a non-path tree. Thus for any such tree choose fixed \(0<\epsilon<\min(1,(1-1/r)/b)\) and \(p=n^{-1+\epsilon}\). Then \(D^b=n^{\epsilon b}=o(n^{1-1/r})\). An intermediate t with \(D^b\ll t\ll n^{1-1/r}\) succeeds whp on G(n,p) by (5) but fails whp on the complete graph by the source Theorem 1.5. This shows threshold-invariance fails not only for the claw, but for each individual fixed non-path tree at an appropriate polynomial-degree regime. No assertion of an exact general threshold follows from (5).

## 7. Transfer to the literal source walk

The walk in the source chooses uniformly from the closed neighborhood, including its present vertex. This differs from the nonlazy convention in Sections 1–6, but not in its trace after deleting holds. The exact marked law above is a law at nonlazy jump times, not at literal lazy clock times (a hold itself would be a repeat if counted that way).

Condition on a degree-good graph \(\mathcal A_n\), and construct the source walk using its ordinary-neighbor jump chain and independent geometric waiting variables conditionally on that chain: at vertex \(v\) the number of clock steps up to and including departure is geometric on \(\{1,2,\ldots\}\) with success parameter \(d_G(v)/(d_G(v)+1)\). The next neighbor is independent of this wait and is uniform among the ordinary neighbors, as follows from multiplying the probabilities of any number of self holds followed by a specified neighbor. Thus the literal trace at clock time t is exactly the jump-chain trace at a random time \(J_t\le t\), the number of departures completed by t. Equivalently, by the conditional probability of a self hold at each clock step,
\[
 {\mathbb E}[t-J_t\mid G]\le t/(d_{\min}(G)+1)\le 2t/D.
\]
On \(\mathcal A_n\), Markov's inequality therefore gives \(\mathbb P(J_t<t(1-D^{-1/2})\mid G)\le2D^{-1/2}\) for any positive t. No independence between \(J_t\) and the jump trace is needed.

Writing \(s=\lfloor t(1-D^{-1/2})\rfloor\), for any fixed forest F the literal trace probability is sandwiched between the corresponding ordinary jump-chain inclusion probabilities at s and t, with an additive error at most \(2D^{-1/2}+b_n=o(1)\). When \(t\to\infty\) in window (1), s also tends to infinity and
\[
 |t/D-s/D|+|t^2/(2n)-s^2/(2n)|=o(1).
\]
The product Poisson laws at the two times are consequently \(o(1)\) apart in total variation (couple by adding independent increments in the means). The inclusion formula (4), including the zero cases and the claw crossover, holds unchanged for the literal source clock. The threshold statements of Corollary 3 and Proposition 4 likewise transfer by the same monotone sandwich, since \(s/t\to1\) at all diverging times. For a bounded t below a diverging threshold the ordinary-chain upper sandwich already suffices. These statements concern the simple underlying trace, in which self holds introduce no new ordinary edge.

This explicitly resolves the difference of source-walk conventions; no approximation to a marked process including literal clock holds is asserted.

**End of note.**
