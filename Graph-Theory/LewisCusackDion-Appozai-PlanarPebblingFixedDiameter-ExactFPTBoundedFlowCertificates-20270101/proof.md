# Pebbling reachability on planar graphs of every fixed diameter: bounded-flow certificates and exact optimization

**Timothy Lewis–Charles Cusack–Lisa Dion (2014), Further Study.** The proof below answers the fixed-diameter planar-complexity question affirmatively: there is a polynomial-time algorithm for every fixed diameter, and in fact a fixed-parameter algorithm in diameter. It does not settle Pebbling-Number on all planar graphs or all outerplanar graphs without a diameter bound.

## Abstract

Given graph pebbling on a connected graph of diameter \(d\), a configuration can simultaneously meet a nonzero integral demand of total size \(t\) if and only if there is a feasible integral move-count certificate whose total incoming multiplicity and total outgoing multiplicity at every vertex are **each** at most \(2t2^d\). The bound is independent of the graph order, maximum degree, and initial number of pebbles. To obtain it, cancel directed cycles, execute the resulting acyclic move multigraph in source order, and replace the remaining schedule at the first vertex that accumulates \(t2^d\) pebbles by direct shortest-path delivery. Encoding this bounded certificate in monadic second-order logic proves fixed-parameter tractability in \((d,\operatorname{tw}(G),t)\), with binary-encoded pebble counts. In particular the fixed-diameter planar Reachable problem posed by Lewis, Cusack and Dion in 2014 is polynomial-time decidable for every fixed diameter. The same argument extends to simultaneous demands and bounded genus, and exact monadic optimization computes rooted and global \(t\)-pebbling numbers, as well as the optimal pebbling number, in the corresponding parameter regimes.

## 1. Historical question and scope

Lewis, Cusack and Dion [LCD], printed p. 73, §5, asked which complexity scenario holds for Reachable on planar graphs of diameter \(k>2\): hardness at every such \(k\), polynomial time at every fixed \(k\), or a threshold. They proved NP-completeness for unrestricted planar graphs, even with maximum degree four and bounded initial stocks (Theorem 4), and established polynomial complexity for diameter two and linear-time Reachable on outerplanar graphs. Their terminology is important: Reachable asks about one target vertex, whereas Solvable asks whether every target can individually be reached from the same initial configuration (using different move sequences). We prove the second scenario for arbitrary fixed \(k\). The unrestricted planar hardness is perfectly compatible with this result, as the function of diameter need not be polynomial. We do not claim a better practical algorithm for the diameter-two or outerplanar cases already treated in [LCD].

The no-cycle move-multigraph approach is classical [BCCMW, MC]. A recent extensive pebbling project by Appozai [AY, AD] includes exact directed integer-deficit reachability (the directed balance theorem and its parts (a)–(b) explicitly contain Lemma 1) and multi-target minimal-demand formulations; we credit these as distinct antecedents and do not claim either balance feasibility or simultaneous-demand pebbling as new. Our ingredient is a bound on **total incident move multiplicity** depending only on demand and diameter, allowing an ordinary finite MSO sentence even at vertices of unbounded degree. Standard bounded-treewidth logic and the classical diameter-treewidth theorem are then used directly.

## 2. Bounded move certificates

Let \(G=(V,E)\) be a nonempty finite connected simple undirected graph, \(d=\operatorname{diam}G\). Both stocks \(C:V\to\mathbb Z_{\ge0}\) and target demands \(D:V\to\mathbb Z_{\ge0}\) consist of integers. Write \(C\leadsto D\) if a finite legal sequence of pebbling moves ends in a configuration at least \(D\) pointwise. A move \(u\to v\) on an edge consumes two pebbles at \(u\) and creates one pebble at \(v\). For every undirected edge, introduce its two ordered directions. Given nonnegative integer multiplicities \(p(u,v)\), put
\[
 I_p(v)=\sum_{u:uv\in E}p(u,v),\qquad
 O_p(v)=\sum_{u:uv\in E}p(v,u).
\]
The total demand is \(t=\sum_vD(v)\). The case \(t=0\) is always feasible, so suppose \(t\ge1\); write
\[
 K=t2^d,\quad B=2K. \tag{1}
\]

**Lemma 1 (standard integral balance criterion).** The relation \(C\leadsto D\) holds exactly when there are nonnegative integral multiplicities satisfying
\[
 C(v)+I_p(v)-2O_p(v)\ge D(v)\quad(v\in V). \tag{2}
\]
Moreover the multiplicities may be chosen with acyclic positive directed support.

*Proof.* Count each move in a legal schedule to see necessity. For sufficiency, if a directed simple cycle lies in the positive support, subtract one from the multiplicity of every arc of the cycle. Each vertex on it loses one incoming and one outgoing move, increasing its left side in (2) by one. This also applies to a two-vertex cycle formed by both directions of a single edge. The sum of multiplicities decreases, so the process terminates in acyclic support with all balances still at least the demands. In a topological ordering, every incoming move at a vertex has already occurred before that vertex sends any outgoing moves. Inequality (2) says that its current stock is at least twice the total outgoing multiplicity plus its demand. It can therefore execute every outgoing move in one contiguous block and retain its demand. No later source has an arc into an earlier vertex. This constructs a legal schedule. \(\square\)

**Lemma 2 (direct delivery from a high vertex).** If \(C(v)\ge K\) at even one vertex \(v\), then \(C\leadsto D\). There is a direct delivery schedule with \(I_p(x),O_p(x)\le K\) at every vertex \(x\).

*Proof.* Regard each of the \(t\) demanded pebbles as a separate unit, including repeated units at a common target. For a unit at \(x\), reserve a distinct batch of \(2^{\operatorname{dist}(v,x)}\) pebbles at \(v\). Use that batch to carry one pebble down a simple shortest path, successively halving the batch at every step. At most \(K\) initial pebbles are reserved, since each batch has size at most \(2^d\). If \(x=v\), retain its reserved singleton and perform no move for that unit. This construction can be viewed as labelling the pebbles by their batch: no previously delivered pebble or other stock needs to be consumed in a later batch, because the next batch itself contains all necessary pebbles. Along each simple path the number of incoming and outgoing moves at a given vertex is separately at most \(2^{\operatorname{dist}(v,x)}\). Summing over the batches bounds each total by \(K\), as claimed. \(\square\)

A first consequence is the exact truncation
\[
 C^\flat(v)=\min(C(v),K),\qquad
 C\leadsto D\ \Longleftrightarrow\ C^\flat\leadsto D. \tag{3}
\]
Indeed, if no count exceeds \(K\), nothing changes; if one exceeds \(K\), both configurations satisfy Lemma 2. In particular a losing configuration has \(C(v)\le K-1\) everywhere.

**Theorem 1 (bounded total incident move certificate).** For every \(C,D\) as above with \(t\ge1\), the following are equivalent:

1. \(C\leadsto D\).
2. There are nonnegative integral arc multiplicities satisfying (2) and
\[
 \max\{I_p(v),O_p(v)\}\le B
 \quad\text{for every }v. \tag{4}
\]
3. The same as 2 with acyclic positive directed support.

There is also an execution of a certificate from 3 with at most \(Bn\) moves, where \(n=|V|\).

*Proof.* Lemma 1 implies \(2\Rightarrow3\Rightarrow1\), since the cycle-removal operation can only reduce incoming and outgoing multiplicities. For \(1\Rightarrow2\), if \(C(v)\ge K\) somewhere, Lemma 2 suffices. Otherwise start with \(C(v)<K\) for every vertex. By Lemma 1, obtain an acyclic feasible certificate and execute it in a topological source order, with all outgoing moves of each source in one contiguous block.

Monitor the current pebble count after **each individual move**. If none ever reaches \(K\), the schedule itself satisfies even the separate bounds \(I_p(v)\le K-1,\ O_p(v)\le (K-1)/2\). To see this, all arrivals at a vertex precede the start of its outgoing block. Thus the stock immediately before departure (or the final stock for a vertex without departures) is \(C(v)+I_p(v)\le K-1\). The outgoing block consumes twice its multiplicity. Both bounds follow.

Otherwise stop immediately after the first move that makes any stock at least \(K\). The recipient has exactly \(K\), since a move adds exactly one pebble at its destination; prior to this particular move all stocks were below \(K\). Consider the prefix multiplicities \(p_0\). For vertices whose outgoing block has already begun, all incoming moves have already arrived before the block, so their cumulative incoming counts are at most \(K\), using the preblock stock. Every other vertex has not sent a move yet, and its stock at the stopping time equals its initial stock plus cumulative arrivals. Since no stock is above \(K\) at that stopping time, their cumulative incoming counts too are at most \(K\). Every vertex's outgoing moves in the prefix lie in its own single block, with no incoming moves during the block, so their total is at most \(K/2\). Hence
\[
 I_{p_0}(x)\le K,\qquad O_{p_0}(x)\le K/2\quad(x\in V).
\]
Starting from the stopped configuration, use Lemma 2 at the saturated vertex to supply the entire demand \(D\), regardless of existing pebbles elsewhere. Let \(p_1\) be the direct delivery multiplicities. The concatenation is legal, reaches \(D\), and has
\[
 I_{p_0+p_1}(x)\le 2K,\qquad O_{p_0+p_1}(x)\le 3K/2\le 2K.
\]
Its multiplicities satisfy (2) and (4). Finally, the acyclic witness in 3 executes by Lemma 1 with number of moves \(\sum_vO_p(v)\le Bn\). \(\square\)

The cap is exponential in diameter but applies to arbitrary initial configurations and arbitrary degree. Merely bounding each arc would not alone justify the finite-state algorithm below: the sum of arbitrarily many bounded arc labels meeting a high-degree vertex could still be unbounded. Theorem 1 bounds the incident sums themselves.

## 3. Reachability as a finite-state graph problem

**Theorem 2.** With binary-encoded counts \(C,D\), simultaneous-demand reachability on connected graphs is fixed-parameter tractable in
\[
 (d,w,t),\qquad w=\operatorname{tw}(G),\quad t=|D|.
\]
The running time is at most a computable function of these parameters times a polynomial in the input bit length. In particular the original Reachable and Solvable problems are FPT in \((d,w)\).

*Proof.* Apply truncation (3). Construct a finite relational structure \(A_G\): its domain consists of the original vertices and, for each edge, two new elements, one for each directed arc. Unary predicates distinguish vertices and arcs. Binary relations \(\mathrm{Tail}(a,v),\mathrm{Head}(a,v)\) specify the unique endpoints of every arc. Add unary vertex labels encoding the truncated count \(c\in\{0,\ldots,K\}\) and the demand \(j\in\{0,\ldots,t\}\). A tree decomposition of \(G\) extends to one of the Gaifman graph of \(A_G\) of width at most \(\max(w,2)\): for every arc attach a leaf bag consisting of its two endpoints and its new element to an existing bag containing both endpoints. The new elements have no other neighbors in the Gaifman graph. This also works for \(G=K_1\) without new bags.

For fixed \(d,t\) we now give an MSO sentence whose length depends only on \(d,t\). Existentially quantify sets \(P_0,\ldots,P_B\) partitioning the arc elements and contained in the set of arcs. Label \(P_i\) means multiplicity \(i\). For \(a\in\{0,\ldots,B\}\), define a first-order formula \(\mathrm{In}_a(v)\) expressing that the total weighted incoming multiplicity is exactly \(a\): disjoin over all nonnegative integer vectors \((n_1,\ldots,n_B)\) with \(\sum_{i=1}^B i n_i=a\), and require exactly \(n_i\) distinct incident head arcs in \(P_i\) for each \(i\). Exactly \(q\) such arcs is a first-order statement using \(q\) distinct witnesses and universally requiring every qualifying arc to equal one of the witnesses; for \(q=0\), forbid qualifying arcs. Zero-multiplicity arcs contribute nothing and their number is unrestricted. The analogous \(\mathrm{Out}_b(v)\) uses tails. These are finite formulas even at an unbounded-degree vertex.

Write \(\mathrm{Stock}_c,\mathrm{Demand}_j\) for the input labels. Require every vertex to satisfy the finite disjunction
\[
 \bigvee_{\substack{0\le c\le K,\ 0\le j\le t\\0\le a,b\le B\\
 c+a-2b\ge j}}
 \left(\mathrm{Stock}_c(v)\land\mathrm{Demand}_j(v)
 \land\mathrm{In}_a(v)\land\mathrm{Out}_b(v)\right). \tag{5}
\]
Theorem 1 proves exact equivalence of this sentence and reachability. In particular acyclicity needs no additional encoding, because feasible directed cycles can be removed.

Apply the standard MSO model-checking theorem for bounded-treewidth structures [C]. The alphabet, sentence and Gaifman width depend only on the parameters. One may obtain a tree decomposition in fixed-parameter time using the usual treewidth algorithm [B], or use a supplied decomposition. Computing the diameter, truncating binary stocks, reading the input and constructing the arc structure require ordinary polynomial time in its encoding length. Thus the full uniform algorithm is FPT as stated. For Reachable use \(D=e_r\), the unit demand at the input root. For Solvable, run Reachable separately for each \(r\in V\), always with the initial configuration \(C\), giving at most an additional factor \(n\). \(\square\)

**Corollary 3 (answer to the fixed-diameter planar question).** Reachable and Solvable on planar graphs of diameter at most \(d\) are FPT in \(d\), hence polynomial-time solvable for every fixed diameter. For graphs of Euler genus at most \(g\), the same statements hold FPT in \((d,g)\); simultaneous-demand reachability is FPT in \((d,g,t)\).

*Proof.* The classical diameter-treewidth theorem gives treewidth \(O(d)\) for planar graphs and a computable bound in \((d,g)\) for bounded-genus graphs [E]. Apply Theorem 2. Neither maximum vertex degree nor the distribution of the demands is restricted. \(\square\)

## 3.1. An explicit dynamic program for decision and a legal schedule

For a supplied decomposition of width \(w\), the decision problem does not need the potentially very expensive MSO automaton. The finite sums in Theorem 1 give the following direct dynamic program.

Take an empty-rooted nice tree decomposition of \(G\), with introduce-vertex, forget-vertex, join, and introduce-edge nodes. Every original edge is introduced exactly once at a bag containing both endpoints, before either endpoint is forgotten on that occurrence's path to the root. Such a decomposition is obtained by standard bag niceification and inserting a one-child copy of a suitable bag for every edge; it has polynomially many nodes. Let the two counts at each bag vertex \(v\) be \(i(v),o(v)\in[0,B]\), the total incoming/outgoing multiplicities over edges introduced in that subtree. Maintain a Boolean table whose entries mean that the already introduced edge directions can be assigned nonnegative multiplicities, with every forgotten vertex satisfying (2), the recorded partial counts on the bag, and the bounds (4) on every vertex's partial counts. Since all counts are nonnegative, no partial sum above \(B\) could later be part of a valid solution. The table transitions are:

* At an empty leaf, the empty state is true.
* At introduction of a vertex, give it partial counts zero. A vertex newly introduced above a child that does not contain it has no occurrence below that child by the connected-bag axiom, and hence no introduced incident edge there.
* At an introduce-edge node for \(uv\), enumerate \(p(u,v),p(v,u)\in[0,B]\); add these to the appropriate outgoing/incoming counts at \(u,v\), discarding sums above \(B\).
* At forgetting \(v\), the incident totals from its child are final. Test \(C^\flat(v)+i(v)-2o(v)\ge D(v)\); if true, project that pair out. Any edge incident to a forgotten vertex must already have been introduced, since no original bag containing the vertex can lie outside the subtree once the parent forgets it.
* At a join, combine two true child entries by adding the two respective count pairs componentwise, again retaining only pairs at most \(B\). Edge-introducing nodes in the two child subtrees are disjoint, and any vertex common to both subtrees lies in the join bag, so independent child assignments with these sums combine exactly. No forgotten vertex's balance is changed.

The connected-bag axiom and unique edge introduction prove the meaning of this table by induction. At the empty root every vertex is forgotten and the lone entry tests the existence of the bounded certificate. There are at most \((B+1)^{2(w+1)}\) states per bag. Enumerating child pairs at joins and the two new arc labels at edge-introductions gives a running time at most
\[
 \bigl(B+1\bigr)^{4(w+1)+2}\operatorname{poly}(|\mathrm{input}|)
\tag{5a}
\]
on a supplied width-\(w\) decomposition. The exponent is intentionally a uniform upper bound, not an optimized implementation. The bit lengths of the integers used are polynomial in the input length and the parameters. For instance computing \(B=2t2^d\) by a shift takes only \(O(d+\log(t+1))\) bits. Backtracking recovers the directed multiplicities; cycle removal and topological execution from Lemma 1 produce an actual legal schedule of at most \(Bn\) moves. The MSO formulation remains useful for the more strongly quantified optimization problems of Section 4, where simply projecting the reachability table would not suffice to optimize over losing configurations.

## 4. Exact pebbling numbers and optimal configurations

Define the demand-specific pebbling number \(\pi(G,D)\) for \(D\ne0\) as the least \(m\) such that every configuration of \(m\) pebbles can supply \(D\). For a given root \(r\), the rooted \(t\)-pebbling number is \(\pi_t(G,r)=\pi(G,t e_r)\), and \(\pi_t(G)=\max_r \pi_t(G,r)\). The ordinary pebbling number is the case \(t=1\). This universal initial-configuration quantifier is distinct from the existential Reachable decision problem; merely solving the latter does not in general compute the pebbling number.

**Theorem 4.** The integer \(\pi(G,D)\) can be computed exactly, together with a maximum-size losing configuration, FPT in \((d,w,t)\). Consequently rooted and global \(t\)-pebbling numbers are computable with the same parameter dependence. For each fixed diameter, Pebbling-Number on planar graphs is polynomial-time solvable, and analogously on bounded-genus graphs with a given genus bound.

*Proof.* From Lemma 2 every losing configuration is in the finite box \(0\le C(v)\le K-1\), and the all-zero configuration is losing since \(D\ne0\). Monotonicity of reachability under adding pebbles follows by executing the old schedule while ignoring the extra supply. Equivalently, deleting any initial pebbles from a losing configuration leaves a losing configuration. Thus
\[
 \pi(G,D)=1+\max\left\{\sum_{v\in V}C(v): 0\le C(v)\le K-1,\ C\not\leadsto D\right\}. \tag{6}
\]
This also establishes finiteness and the universal quantification at exactly \(m\).

Replace the fixed input stock labels in the MSO formula (5) by free unary set variables \(S_0,\ldots,S_{K-1}\), constrained to partition the original vertices. Denote the reachability formula by \(\mathrm{Can}(S,D)\). The formula imposing a losing configuration is the partition condition together with \(\neg\mathrm{Can}(S,D)\). Its free variables are precisely the stock labels; all the arc multiplicity sets remain bound inside the negated predicate. The objective in (6) is the linear set-cardinality expression \(\sum_{c=0}^{K-1} c|S_c|\). Standard bounded-treewidth MSO optimization applies to this objective. For clarity, the construction may be implemented with the finite tree automata underlying MSO model checking: keep the stock assignment as part of the finite input alphabet on decomposition bags, so that the formula is evaluated on each fixed labelling. Project the existential arc labels and use deterministic complementation to evaluate the negated reachability property. Dynamic programming then maximizes over consistent stock labels, retaining for each automaton state (and boundary stock labels) the maximal accumulated objective. In a nice rooted decomposition with empty root, a vertex's weight is added exactly when that vertex is forgotten at its topmost occurrence. At a join the two subtrees' already-forgotten original vertices are disjoint, since any vertex occurring in both subtrees occurs in the join bag; hence their objective contributions add with no double count. A maximum witness is obtained by recording optimizing transitions. The number of states is a computable function of the parameters, and integer objective values are at most \(n(K-1)\). This provides the stated FPT optimization, including bit complexity.

For a global \(t\)-pebbling number, repeat the demand-specific computation for \(t e_r\) over all roots \(r\) and maximize. The planar and bounded-genus claims follow as for Corollary 3. \(\square\)

**Theorem 5.** The ordinary optimal pebbling number
\[
 \widehat{\pi}(G)=\min\{|C|: \text{each vertex is individually reachable from }C\}
\]
and an attaining configuration are FPT in \((d,w)\). More generally the analogous optimization requiring every root to be individually \(t\)-reachable is FPT in \((d,w,t)\).

*Proof.* Fix \(t\ge1\). A stack of \(K=t2^d\) at any vertex makes every root individually \(t\)-reachable by Lemma 2, so a minimizing configuration has total stock at most \(K\), and its individual labels may be restricted to \(0,\ldots,K\). In the arc structure use free stock label sets forming a partition of the original vertices. In formula (5) make the demand label predicate depend on a first-order vertex variable \(r\): its label is \(t\) precisely when equal to \(r\), and otherwise zero. All other parts of the reachability predicate are unchanged. The condition is
\[
 \forall r\,(\mathrm{Vertex}(r)\Rightarrow
 \mathrm{Can}(S,t e_r)).
\]
Here the move witness sets are existentially quantified **inside** the universal root quantifier, so different roots can use entirely different schedules, as required. Optimize \(\sum c|S_c|\) by minimum rather than maximum in the same finite-automaton construction as Theorem 4. This gives the exact number and a minimizing configuration. \(\square\)

These optimization statements apply to bounded diameter together with bounded treewidth; they do not imply polynomial-time computation on arbitrary planar or arbitrary outerplanar graphs of unbounded diameter. Graphs of diameter two without the treewidth bound can have NP-complete Reachable [CLST], so diameter alone is not the asserted parameter. The algorithm uses MSO and need not have a small dependence on its parameters. No claim of practical improvement over specialized tree or cycle algorithms is intended.

## 5. Exact finite diagnostic

The accompanying standalone JavaScript `bounded-certificate-check.js` exhaustively compares two finite procedures on every connected labelled simple graph on one through four vertices, every stock with coordinates in {0,1,2,3}, and every nonzero demand of total one or two. The independent legal-move search memoizes by current stock (total mass strictly decreases at each move) and records which demands can be met. The certificate search enumerates every topological vertex order and, in that order, all feasible outgoing multiplicities towards later neighbors subject to the incoming and outgoing caps of Theorem 1, reserving the assigned demand at the processed vertex. This exhausts the acyclic bounded certificates and does not assume a particular legal schedule. The actual execution in V8 returned `PASS { graphs: 44, configs: 10004, queries: 138584, positive: 119618 }`. Run `node bounded-certificate-check.js` to reproduce. This diagnostic is not used as a step in the general proof.

## References and attribution

[LCD] T. Lewis, C. A. Cusack and L. Dion, The complexity of pebbling reachability and solvability in planar and outerplanar graphs, *Discrete Applied Mathematics* **172** (2014), 62–74, DOI 10.1016/j.dam.2014.03.008. Primary full author-hosted paper: https://cusack.hope.edu/Papers/Complexity%20of%20Pebbling.pdf . In §5, printed p. 73, the three fixed-diameter complexity scenarios are explicitly posed. The paper's remaining unrestricted Pebbling-Number questions are separate.

[MC] K. Milans and B. Clark, The complexity of graph pebbling, *SIAM Journal on Discrete Mathematics* **20** (2006), 769–798. Classical transition-digraph framework.

[BCCMW] D. P. Bunde, E. W. Chambers, D. Cranston, K. Milans and D. B. West, Pebbling and optimal pebbling in graphs, *Journal of Graph Theory* **57** (2008), 215–238. Author version: https://faculty.knox.edu/dbunde/pubs/pebbling.pdf . Classical no-cycle approach and pebbling algorithms; the direct cycle argument was included above to avoid relying on conventions.

[CLST] C. A. Cusack, T. Lewis, D. Simpson and S. Taggart, The complexity of pebbling in diameter two graphs, *SIAM Journal on Discrete Mathematics* **26** (2012), 919–928, DOI 10.1137/11084412X.

[E] D. Eppstein, Diameter and treewidth in minor-closed graph families, *Algorithmica* **27** (2000), 275–291, https://arxiv.org/abs/math/9907126 . The planar and bounded-genus diameter-treewidth bounds are explicit antecedents; we use them, not reprove them.

[C] B. Courcelle, The monadic second-order logic of graphs I: Recognizable sets of finite graphs, *Information and Computation* **85** (1990), 12–75. The standard effective bounded-treewidth MSO finite automaton theorem and its set-cardinality optimization extension are used. The concrete optimization argument above records how to apply the latter rather than assuming that quantifying all configurations costs no time.

[B] H. L. Bodlaender, A linear-time algorithm for finding tree-decompositions of small treewidth, *SIAM Journal on Computing* **25** (1996), 1305–1317.

[AY] S. Appozai, *Exact Combinatorial Characterizations of Graph Pebbling*, Paper Y, https://hexagonmath.org/2612.13114v1 . Actual primary source TeX: https://github.com/Appozai/Graph-Pebbling/blob/main/results/combinatorial-pebbling-characterizations/main.tex . Section `Exact global, parity, and capacitated cut criteria`, theorem `Directed integer-deficit reachability and cancellation`, parts (a)–(b), contains exactly the balance and acyclic execution results recalled in Lemma 1, and explicitly credits [BCCMW]. The following Hall theorem bounds total firing counts by mass minus demand, a different bound from the per-vertex diameter-demand cap here. We make no priority claim for integral move-balance equivalence.

[AD] S. Appozai, *Exact Multi-Target Pebbling, Minimal Demands, and Prescribed Stage Sequences*, Paper D2, https://hexagonmath.org/2612.13097v1 . Actual primary source TeX: https://github.com/Appozai/Graph-Pebbling/blob/main/results/exact-multi-target-stages/main.tex . Concluding remarks explicitly identify complexity of testing minimal-demand packability, given the graph or a library, as a direction remaining for study. Our FPT theorem gives an algorithm in the indicated bounded-parameter regime, not a general complexity classification of the library-input formulation. Portfolio: https://github.com/Appozai/Graph-Pebbling , actual README listing 48 manuscripts with their scopes inspected January 1, 2027. No title or scope refers to treewidth-based algorithms. This work concerns bounded-flow certificates, bounded-treewidth algorithms, and the fixed-diameter planar question; it is not a claim to have invented multi-target pebbling.

## Scope and verification

The elementary combinatorial proof is Theorem 1. The later algorithmic conclusions use classical MSO and diameter-treewidth theorems. The full Lewis–Cusack–Dion source and Eppstein's abstract have been checked directly. Current targeted queries returned the original fixed-diameter question, earlier diameter-two work, and other graph-class pebbling results; the live WRS/AIRR registry broad pebbling/diameter/treewidth aliases returned no matching result. The actual portfolio title/scope table and the directly relevant Paper Y/D2 source TeX were inspected (including the balance theorem and concluding complexity question); neither has a matching treewidth or diameter-constrained algorithm. This is not a claim to have exhaustively checked every manuscript in that extensive collection. Any novelty claim is limited to the exact bounded-total-flow certificate and its specific algorithmic consequences, and remains subject to further prior-art checks.

