# Optimal t-pebbling is FPT in neighborhood diversity for arbitrary binary t

## 1. Statement

Let \(G\) be a nonempty finite connected simple graph and let \(t\ge1\) be an integer, encoded in binary. Its optimal \(t\)-pebbling number \(\pi_t^*(G)\) is the least total mass of a single initial configuration \(C\) such that each root vertex \(r\) can individually receive \(t\) pebbles from \(C\) by a legal pebbling schedule. Different roots may use different schedules, but the common starting configuration is fixed. The classical definitions and distinction between ordinary/optimal \(t\)-pebbling and simultaneous demands are recalled in [H, O].

**Theorem.** One can compute \(\pi_t^*(G)\) and an attaining configuration in fixed-parameter time in the neighborhood diversity \(q\) of \(G\) alone, even for arbitrary binary \(t\). Given a compressed mixed clique/independent twin template, with binary type sizes and binary \(t\), the same FPT bit bound holds for the exact number and a compressed witness describing the stock of each parity group. No parameter dependence on \(t\), the graph order, or the maximum degree occurs outside the ordinary polynomial input-length factor.

The earlier companion [P2] establishes fixed-parameter tractability for this optimal problem with parameters \((q,t)\). Its later companion [P3] supplies a stronger exact linear aggregate reachability criterion for bounded-support demands of arbitrary binary magnitudes, and uses that to compute ordinary universal-initial-stock \(\pi_t(G)\) FPT in \(q\) alone. We now exploit that criterion for the distinct optimal-common-stock problem. The key is that for a fixed stock aggregate within a type, the minimal successful initial pair counts at roots of the two parities differ by at most one. This removes what would otherwise be unbounded bilinear products of the parity population and a variable number of required pairs. We do not assert joint Presburger semilinearity when both the sizes and \(t\) are variable: the integer program uses the input type sizes as coefficients.

## 2. Root transfer monotonicity

We use a simple general property of pebbling. Starting from a configuration \(C\) which \(t\)-reaches a root \(r\), remove \(a\) initial pebbles from any vertices other than \(r\) (where the indicated pebbles are present), and instead add \(a\) pebbles at \(r\). The resulting configuration still \(t\)-reaches \(r\).

To prove it, fix any successful schedule and distinguish its initial pebbles by labels. Each new pebble formed in a move carries the union of the ancestry labels of the two pebbles consumed. At every stage, distinct extant pebbles have disjoint ancestry sets, by induction. Hence at most \(a\) of the final pebbles at \(r\) can have ancestry involving any of the removed initial labels. Replay all moves whose consumed pebbles have ancestry disjoint from those labels, ignoring every other move. Such a move is always executable: each of its two constituent pebbles either was present initially and not deleted or was formed by an earlier replayed move with clean ancestry. The clean pebbles designated by this replay are exactly those the old schedule calls for; additional pebbles left by skipped moves can be ignored. At least \(t-a\) of the old final rooted pebbles therefore still arrive by this partial schedule if \(a\le t\). The \(a\) added root pebbles are reserved and never moved; for \(a>t\) they alone suffice. This proves the assertion without any assumption about the donor location, shortest paths, or acyclicity. We use this as a comparison between two **initial configurations**, not as a free pebbling move during a schedule.

## 3. Fixed aggregate stocks and parity threshold gaps

Let \(V_1,\ldots,V_q\) be the nonempty types of a neighborhood-diversity partition. Each type induces a clique or an independent set; between different types adjacency is complete or empty. Let its size be \(n_i\). Write \(P_i=\sum_{v\in V_i}\lfloor C(v)/2\rfloor\) for the number of initial pairs, and \(O_i=\#\{v\in V_i:C(v)\text{ odd}\}\). The aggregate stock conditions are
\[
 P_i\ge0,\quad 0\le O_i\le n_i,\quad |C|=\sum_i(2P_i+O_i).
\tag{1}
\]
Every integer tuple in (1) can be realized: place one pebble at any \(O_i\) vertices of each type, then distribute the \(P_i\) pairs arbitrarily (for instance all on one vertex of that nonempty type).

Fix an aggregate tuple throughout the next argument. Suppose \(n_i\ge2\). For root \(r\in V_i\) with stock \(2p+e\), \(e\in\{0,1\}\), \(0\le p\le P_i\), the remaining stock in its original type has pair/odd aggregates
\[
 P_i-p,\quad O_i-e .
\tag{2}
\]
The parity is called present when \(e=0\) and \(O_i<n_i\), or \(e=1\) and \(O_i>0\). For a present parity, every \(p\in[0,P_i]\) is possible at the specified root: the residual class is nonempty, and its odd count in (2) lies between \(0\) and \(n_i-1\), so one can distribute the residual aggregate as in (1). The other types' aggregates are unchanged.

By Theorem 2 of [P3], whether \(r\) can receive \(t\) depends only on those residual and other-type aggregates, its initial stock \(2p+e\), and the fixed quotient with the root split into a singleton. In particular any two representatives with the same tuple and the same root stock are equivalent for this rooted reachability property. This includes true-twin classes, because [P3] removes internal moves of a demand-free clique by the exact external pair/odd capacity argument. Denote this rooted success predicate by \(W_i(p,e)\).

**Lemma 1 (monotonicity and exact parity gap).** For a fixed aggregate tuple and \(n_i\ge2\), \(W_i(p,e)\) is nondecreasing in \(p\) over its feasible range for each present parity \(e\). If both parities are present and both have some successful pair count, let \(h_0,h_1\) be their minimum successful pair counts. Then
\[
                     h_1\le h_0\le h_1+1 .
\tag{3}
\]

*Proof.* If \(W_i(p,e)\) is true and \(p<P_i\), choose a representative in which some other vertex of the type has at least one pair; such a representative exists because the residual pair aggregate \(P_i-p\ge1\) can be allocated to any residual vertex regardless of its parity. It is successful by the aggregate equivalence. Transfer two initial pebbles from that vertex to the root in the sense of Section 2, preserving the total pair and odd counts of the type and increasing the root's pair count by one without changing parity. The new stock is successful by root transfer, and the aggregate equivalence proves \(W_i(p+1,e)\).

Assume both parities are present. In any representative with even root stock \(2p\), there is at least one odd vertex outside the root (since \(O_i>0\)). If the even-root representative is successful, transfer one initial pebble from this odd donor to the root. The donor becomes even without changing its pair count, and the root becomes odd without changing its pair count. Thus the aggregate \(P_i,O_i\) is unchanged and \(W_i(p,1)\) follows from \(W_i(p,0)\). Hence \(h_1\le h_0\).

Now take an odd root with successful \(p<P_i\). Since an even vertex exists in the type and the root is odd, choose an even residual vertex and assign at least one of the available \(P_i-p\) residual pairs to it. This is a valid representative with the same root stock and aggregates, so it is successful. Transfer one initial pebble from this positive even vertex to the root. The even donor becomes odd and loses one pair, the odd root becomes even and gains one pair, and both aggregate quantities stay unchanged. Root transfer preserves success, proving \(W_i(p+1,0)\). Consequently if \(h_1<P_i\) we have \(h_0\le h_1+1\). If \(h_1=P_i\), the existence of any successful even pair count gives \(h_0\le P_i=h_1\), and the earlier inequality forces equality. This treats explicitly the boundary where there are no residual pairs to move. \(\square\)

We next turn these facts into an exact simultaneous-root test for the existence of an all-root winning **representative** of a fixed aggregate tuple. The thresholds \(h_e\) need not be computed as distinct numerical subproblems; we will quantify viable lower bounds on initial pair counts at each root in the integer program.

**Lemma 2 (balanced-parity representatives).** For a fixed aggregate tuple, all root vertices can individually receive \(t\) from some single attaining representative \(C\) if and only if the following per-type conditions hold.

* If \(n_i=1\), its unique root is \(t\)-reachable using stock \(2P_i+O_i\) at that vertex, with the other types' prescribed aggregates.
* If \(n_i\ge2\) and all vertices have one parity \(e\), there is a nonnegative integer \(p_i\) with \(n_i p_i\le P_i\) such that \(W_i(p_i,e)\).
* If \(n_i\ge2\) and both parities are present, there are an integer \(p_i\ge0\) and \(\varepsilon_i\in\{0,1\}\) with
\[
 n_i p_i+(n_i-O_i)\varepsilon_i\le P_i,
 \qquad W_i(p_i,1),\quad W_i(p_i+\varepsilon_i,0).
\tag{4}
\]
Each \(W_i\) is tested with the fixed aggregate tuple, not a separate optimized initial configuration.

*Proof.* Suppose first that a single \(C\) makes every root \(t\)-reachable. The singleton cases follow immediately. In a type with one parity, define \(p_i\) to be the minimum initial number of pairs among its vertices. The stated predicate holds by success of a root attaining that minimum and aggregate equivalence, and the aggregate has enough pairs for the minimum at every vertex. In a mixed type both successful thresholds exist because the configuration has at least one root of each parity and all roots succeed. By Lemma 1, its thresholds have \(h_0=h_1+\varepsilon_i\) for \(\varepsilon_i\in\{0,1\}\). Choose \(p_i=h_1\). Each odd root in the configuration has at least \(p_i\) pairs, and each even root at least \(p_i+\varepsilon_i\) by definition of the minima. Summing over exactly \(O_i\) odd and \(n_i-O_i\) even vertices yields (4). Necessity follows.

For sufficiency, construct a **single** stock in each type using its prescribed parity populations. At a singleton put its full aggregate stock. For a single-parity nonsingleton put \(p_i\) pairs at each vertex with the required parity; allocate the remaining pairs \(P_i-n_i p_i\) anywhere in that type. For a mixed type give each of its chosen \(O_i\) odd vertices \(2p_i+1\) pebbles, and each other vertex \(2(p_i+\varepsilon_i)\) pebbles. The pair budget ensures any remaining pairs are nonnegative; allocate them at any vertex of that type. This preserves all aggregate tuples. Such a stock has a root's pair count at least the stated \(p_i\) or \(p_i+\varepsilon_i\) in its own parity. Those pair counts are feasible in \([0,P_i]\) because the whole constructed stock uses exactly \(P_i\) pairs. Monotonicity from Lemma 1 and the aggregate equivalence imply that this root succeeds using the constructed stock. For singleton types success is the first condition. The proof treats each root separately but always with the same constructed initial stock, as required. \(\square\)

## 4. A fixed-dimensional integer program

Split into finitely many branches: for each \(n_i\ge2\), choose all even (\(O_i=0\)), all odd (\(O_i=n_i\)), or mixed with \(1\le O_i\le n_i-1\) and a fixed \(\varepsilon_i\in\{0,1\}\). For singleton \(n_i=1\), simply require \(O_i\in\{0,1\}\) via \(0\le O_i\le1\) and integrality. There are at most \(4^q\) non-singleton case combinations (one all-even, one all-odd, two mixed). The type sizes \(n_i\) are **input constants**, not integer variables. Thus in each branch (4) and all single-parity constraints are linear even though \(p_i,O_i\) are variables:
\[
 n_i p_i+(n_i-O_i)\varepsilon_i
 = n_i p_i+n_i\varepsilon_i-\varepsilon_i O_i .
\tag{5}
\]
Without the exact parity-gap lemma, the analogous expression would contain a product \(O_i(p_{i,1}-p_{i,0})\) of two free variables, which could not be used in a fixed-dimensional integer linear program.

We explain explicitly how to encode the success predicates. Theorem 2 of [P3] says that, for a singleton root of stock \(c\) and demand \(t\), and all other types with no demand, reachability is equivalent to a nonnegative integral variable \(z_{jh}\) for each ordered pair of distinct adjacent types in the refined quotient with
\[
 \begin{array}{ll}
 I_j=\sum_h z_{hj},\ F_j=\sum_h z_{jh},\\
 c+I_r-2F_r\ge t &\text{at the singleton root},\\
 F_j\le P_j+I_j,\quad 2F_j\le 2P_j+O_j+I_j
           &\text{in each demand-free residual type}.
 \end{array}
\tag{6}
\]
This is a direct exact aggregate balance theorem, established by a pair/odd capacity argument and complete transportation, then the classical move-table cycle cancellation. To test a non-singleton root of original type \(i\) with proposed root stock \(2p+e\), split that root as a singleton of stock \(c=2p+e\). The residual type has aggregates \(P_i-p,O_i-e\), and all other types their original \(P_j,O_j\). Its adjacency to the new root is complete if and only if the original type is a clique. Cross-type adjacency follows the original quotient. Substitute these linear expressions in (6). The residual type is nonempty since \(n_i\ge2\), and the parity branch makes its odd count feasible. The aggregate pair budget makes its pair count nonnegative. For a singleton root no residual type is created; take \(c=2P_i+O_i\) and use all original other-type aggregates. This yields the exact first condition of Lemma 2.

For each existing parity and type include one **separate** array of nonnegative integer move variables for that success predicate. In a mixed type use \(p=p_i,e=1\) and \(p=p_i+\varepsilon_i,e=0\); in a single-parity type use \(p_i\) and its parity. The root at a singleton uses its separate array as well. None of these different root tests shares any move variables. They share exactly the initial \(P_j,O_j,p_j\) variables, as they must. There are at most \(2q\) tests, with at most \((q+1)q\) ordered-type variables per test. Thus the dimension of the integer program is \(O(q^3)\), independent of \(n,t\). All coefficients, including binary type sizes and binary root demand \(t\), have polynomial bit length in the input encoding; no histogram indexed by pebble count is used.

Finally impose a mass threshold \(M\):
\[
                         \sum_i(2P_i+O_i)\le M .
\tag{7}
\]
The system consisting of (1), the parity branch constraints, (5), each root's instance of (6), and (7) is a finite linear integer system in \(O(q^3)\) variables with polynomial bit length. By Lemma 2 it is feasible in at least one branch exactly when a common initial configuration of mass at most \(M\) can individually \(t\)-reach every vertex.

Apply the classical fixed-dimension integer programming theorem of Lenstra and its standard uniform FPT form (Kannan; Frank–Tardos) [ILP]. Test every parity branch in \(f(q)\operatorname{poly}(|\text{input}|)\) time. A single stock of \(K=t2^{q+1}\) at any vertex makes every root \(t\)-reachable, since the graph diameter is at most \(q+1\); each rooting can use its own shortest-path execution from the same stack. Therefore binary search over \(0\le M\le K\) computes the optimum in a further \(O(\log(t+1)+q)\) evaluations. Retain an attaining integer solution, and use the explicit stock construction in Lemma 2 to produce the common starting configuration. In compressed input the witness consists of counts of vertices with each balanced-parity stock plus the location and mass of any extra pairs; the quotient type and one distinguished representative index suffice for that location. In explicit input one may list every vertex quantity, still of polynomial binary length. No claims are made that the potentially enormous sequences of individual pebbling moves are themselves polynomial length; they can be recovered as compressed aggregate tables and then vertex-level move multiplicities by [P3]. This proves the theorem.

## 5. Exact finite diagnostic

The accompanying `parity-threshold-check.js` exhausts every connected labelled simple graph on one through four vertices and every stock distribution of mass at most eight. An independent exhaustive legal-move calculation (memoized recursively because every move strictly decreases total mass) computes the exact maximum attainable stock at every individual root from each initial configuration. Stocks are then grouped by their twin-type pair/odd aggregates, and the checker verifies that the maximum rooted output is invariant within each group of a given root pair count and parity. For each aggregate group and each (t=1,2,3,4), it checks the monotonicity and parity-threshold gap in Lemma 1 and compares the minimum threshold population criterion of Lemma 2 against the existence of an actual individually-all-root-winning stock among all representatives of that aggregate tuple. The V8 run returned `PASS { graphs: 44, stocks: 19524, aggregateGroups: 9799, rootComparisons: 77319, thresholdChecks: 45376, commonChecks: 39196 }`. Reproduce via `node parity-threshold-check.js`. This exact finite diagnostic is not used as a step in the general proof.

## 6. Scope and references

[H] D. Herscovici, B. Hester and G. Hurlbert, t-Pebbling and extensions, *Graphs and Combinatorics* **29** (2013), 955–975, actual author PDF https://glennhurlbert.github.io/Papers/tPE.pdf . The optimal \(t\)-pebbling definition appears directly in the primary text.

[O] D. Herscovici, B. Hester and G. Hurlbert, Optimal pebbling in products of graphs, actual author PDF https://glennhurlbert.github.io/Papers/OPPG.pdf . Classical optimal pebbling of target-distribution sets.

[P2] *Exact graph pebbling on dense twin-template graphs: fixed-parameter arithmetic and clique-width algorithms*, earlier companion. Its optimal algorithm was FPT in \((q,t)\), and arbitrary-demand reachability FPT in \(q\) alone. Immutable version https://github.com/blakestone-x/math/blob/1271528b6b5da2c6808a49d206f54da4bb5772eb/Graph-Theory/LewisCusackDion-Appozai-PebblingNeighborhoodDiversity-ExactSemilinearTwinTemplateAndCliqueWidthAlgorithms-20270101/paper.pdf .

[P3] *Exact rooted and bounded-support demand pebbling numbers for arbitrary binary demands on mixed twin templates*, preceding companion. Its Theorem 2 proves the exact aggregate balance equivalence (6). Immutable version https://github.com/blakestone-x/math/blob/7d840b533efa91f8c1972a29e5c508a3963c6eac/Graph-Theory/LewisCusackDion-Appozai-PebblingNumbers-ArbitraryBinaryDemandBoundedSupport-ExactJointSemilinearTwinCapacity-20270101/paper.pdf .

[AY] S. Appozai, *Exact Combinatorial Characterizations of Graph Pebbling*, actual primary TeX https://github.com/Appozai/Graph-Pebbling/blob/main/results/combinatorial-pebbling-characterizations/main.tex . Its false-twin bisimulation and classical cycle/Hall formulations are exact antecedents to the prior companions, already credited there in detail. Our proof imports [P3]'s wider clique/independent aggregate result, not a claim of invention of the pair/odd statistic.

[AT] S. Appozai, *Twin-Class Stabilization and Finite Verification Principles for Product Pebbling*, actual primary TeX https://github.com/Appozai/Graph-Pebbling/blob/main/results/twin-class-stabilization/main.tex . It contains ordinary rooted/global pebbling number stabilization under mixed templates, a distinct universal-initial-stock problem from the present optimal-common-stock model, and prior true-twin ordinary reachability redundancy. No first ordinary pebbling-number algorithm is claimed.

[ILP] H. W. Lenstra, Jr., Integer programming with a fixed number of variables, *Mathematics of Operations Research* **8** (1983), 538–548, primary https://pub.math.leidenuniv.nl/~lenstrahw/PUBLICATIONS/1983i/art.pdf ; R. Kannan, Minkowski's convex body theorem and integer programming, *Mathematics of Operations Research* **12** (1987), 415–440; A. Frank and É. Tardos, An application of simultaneous Diophantine approximation in combinatorial optimization, *Combinatorica* **7** (1987), 49–65. The fixed-dimension polynomial-bit theorem is imported, not derived.

No claim of first optimal t-pebbling definition, unrestricted NP-hardness/P classification, ordinary pebbling-number stabilization, arbitrary-support universal guarantee optimization, or joint semilinearity in variable graph sizes and t is made. The precise new statement is optimal \(\pi_t^*(G)\) FPT in neighborhood diversity alone for binary \(t\), using the parity threshold gap (3) and the exact common-stock construction. Independent cold mathematical audits by root and prior HARD; live WRS/AIRR (14,045/5,298) gate scoped GREEN 00:01 UTC, own full-tree gate 069130720e3e12e1b111084cd34154a1dde1384e clear. These are scope checks, not absolute priority or peer review.

