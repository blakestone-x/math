# Alternating topological sorting at height two: sharp subcubic hardness via directed pathwidth degree reduction

January 2, 2027. Candidate for independent proof reconstruction.

## 1. Statements and precise historical scope

Amarilli and Paperman [AP] introduced constrained topological sorting (CTS) for a fixed regular language. Their open-problem tracker [APQ] originally asked whether CTS for the fixed language \((ab)^*\) remains NP-hard on height-two input DAGs, specifically when every lower vertex has label \(b\) and every upper vertex label \(a\). The current tracker explicitly marks this unrestricted height-two question solved (November 11, 2026 update; see [KFRV] for the 2023 solution using a 2015 matrix result). We strengthen it to the sharp degree threshold and use the more explicit model: the input consists of a finite bipartition \(A,B\) of the vertex set and arcs **only from \(B\) to \(A\)**, with label \(a\) on \(A\) and \(b\) on \(B\). Isolated vertices are allowed, and can belong to either prescribed part. Height is the maximum number of vertices of a directed path, at most two in this model. The question is whether there is a topological sort with labels \(abab\cdots ab\), starting \(a\) and ending \(b\) (the empty input is trivially accepted). The maximum degree means total undirected degree of the underlying bipartite graph.

**Theorem 1.** Constrained topological sorting for \((ab)^*\) in this pure two-layer model is NP-complete even when the underlying bipartite graph has maximum degree at most **three**. For maximum degree at most **two**, it is decidable in linear time; we give an exact component criterion in §7. Thus the degree threshold is sharp in the specified pure model.

The main new mechanism is a structural degree reduction for directed vertex separation, with an exact amplification removing the additive error. Let a digraph \(D\) be finite, loopless, with at most one arc of each ordered pair, but possibly opposite arcs. For \(S\subseteq V(D)\) put
\[
 \partial_D^+ S=\{v\in S:\exists u\notin S\ (v,u)\in A(D)\}.
\]
Its directed inside-outgoing vertex-separation number is
\[
 \sigma(D)=\min_\pi\max_{0\le i\le |V(D)|}
          |\partial_D^+\{v_1,\ldots,v_i\}|,
\tag{1}
\]
where \(\pi=(v_1,\ldots,v_n)\) ranges over all permutations. We explicitly show below that it equals the usual directed pathwidth (with width equal to maximum bag size minus one).

**Theorem 2.** From every nonempty digraph \(D\) one can construct, in linear time in its vertex and arc count, an **oriented** graph \(D'\) (no opposite arcs) of maximum indegree and outdegree at most two with
\[
                     \sigma(D)\le\sigma(D')\le\sigma(D)+1.
\tag{2}
\]
Both directions are constructive on supplied vertex orders. Moreover, for each fixed integer \(r\ge2\), a linear-size oriented graph \(D_r'\) of maximum indegree and outdegree at most two satisfies
\[
 r(\sigma(D)+1)-1\le \sigma(D_r')
                         \le r(\sigma(D)+1).
\tag{3}
\]
In particular \(r=2\) gives the exact recovery
\[
                     \sigma(D)=
                 \left\lfloor\frac{\sigma(D_2')-1}{2}\right\rfloor .
\tag{4}
\]
As a consequence directed pathwidth is NP-complete on oriented graphs of maximum semidegree two, improving the maximum-semidegree-three hardness explicitly stated in [GRR, §5.1]. Deciding directed pathwidth with threshold \(k\) reduces to threshold \(2k+2\) on those degree-two oriented graphs. This is also a parameter-preserving (up to a fixed affine map) reduction; no claim is made to resolve general directed pathwidth fixed-parameter tractability.

**Exact antecedents, not new claims.** Unit-price bipartite ordering with a minimum initial budget is already NP-complete by the earlier molecular-folding problem, explicitly stated in Rafiey, Kinne, Manuch and Rafiey [RKMR, p.3]; the ordinary degree-unrestricted height-two CTS hardness follows by an elementary isolated-job padding bridge, which we give and credit. The perfect-matching quotient relationship between bipartite independent-set reconfiguration and directed pathwidth is explicitly prior in Bulteau, Marchand and Ponty [BMP, Proposition 4]. It gives the same budget/pathwidth relationship after translating reconfiguration moves into purchases and sales. The direct solution by Niranjan Kumar using the Fertin–Rusu–Vialette matrix theorem, explicitly confirmed by Amarilli in August 2023 and with independent credit to Ion Andrei-Robert on the current tracker [KFRV], is also prior. Thus height-two hardness with no degree restriction, and degree four by that prior matching relationship and subcubic undirected pathwidth hardness, are not presented as new mathematical hardness mechanisms. Our contribution is the degree-two oriented reduction (2)–(4) and consequent sharp degree-three CTS hardness, together with a fully explicit source-to-source equivalence and the linear degree-two component criterion.

## 2. Directed vertex separation and directed pathwidth

For clarity reconcile (1) with the standard directed path-decomposition convention used in [GRR, §5.1]. A directed path decomposition is a sequence of bags \(X_1,\ldots,X_t\) covering the vertices, with each vertex's occurrence indices a nonempty interval, and for every arc \(u\to v\) there are indices \(i\le j\) with \(u\in X_i,v\in X_j\). Its width is \(\max |X_i|-1\).

Given an ordering \(v_1,\ldots,v_n\) of inside-outgoing separation \(k\), write \(S_i=\{v_1,\ldots,v_i\}\), and form the bags
\[
                  Y_i=\partial_D^+ S_{i-1}\cup\{v_i\}
                         \quad(1\le i\le n).
\]
Their sizes are at most \(k+1\). Each vertex first appears at its own position and continues appearing through the position of its latest outgoing neighbor after it, if any; otherwise it appears just once. Thus its occurrence interval is consecutive. For an arc \(u\to v\), if \(u\) occurs earlier in the ordering than \(v\), both appear in \(Y_{\mathrm{pos}(v)}\). If \(u\) occurs later, their own-position bags are ordered with \(u\)'s after \(v\)'s. Consequently **reverse the bag sequence**, obtaining a valid decomposition in the convention above: every arc either has both ends together in a bag or the \(u\)-bag appears no later than the \(v\)-bag. This proves directed pathwidth at most \(\sigma(D)\).

Conversely, from a directed path-decomposition of width \(k\), order vertices by nonincreasing last occurrence index in the decomposition, with arbitrary tie breaking. At any proper prefix \(S\), let \(z\) be the next vertex and \(t\) its last occurrence index, the largest last occurrence index among unprocessed vertices. If \(u\in\partial_D^+ S\) then it has an arc to some unprocessed \(v\). Its own last index is at least \(t\) by the ordering, and the arc condition gives \(\mathrm{first}(u)\le\mathrm{last}(v)\le t\). Hence \(u\) occurs in bag \(X_t\). The next vertex \(z\) is also in that bag and is distinct from every member of \(S\). Therefore \(|\partial_D^+ S|\le |X_t|-1\le k\). Empty and full prefixes have boundary zero. This proves exact equality. This elementary equivalence is classical (see Yang–Cao [YC]); we include the proof to eliminate inside/outer-frontier and reversal convention ambiguity.

For an undirected graph \(G\), replace each edge by its two opposite arcs. Formula (1) then counts precisely the usual inside vertex separation of \(G\). By reversing a vertex order, the optimum equals the outside vertex-separation convention as well. The classical equivalence with undirected pathwidth also follows from the ordinary case of the preceding path-decomposition argument. We use the established NP-completeness of Vertex Separation Number on planar graphs of maximum degree three, due to Monien–Sudborough [MS], explicitly restated in [BD, §2, Theorem 4] via the Kinnersley equality. We do not need any new lower bound for undirected pathwidth.

## 3. The oriented degree-two construction

For each vertex \(v\) of \(D\), make a set of new vertices, called its module \(M_v\). Assign one distinct **arrival port** in \(M_v\) for each incoming arc of \(v\), one distinct **departure port** for each outgoing arc of \(v\), and in addition two dummy arrival ports and one dummy departure port, all different from every arc port. Place all arrival ports first, then all departure ports, in an arbitrary but fixed cyclic sequence, and join consecutive module vertices by arcs in that cyclic direction, including the last-to-first arc. Thus each module is a directed cycle of length
\[
                         \deg_D^-(v)+\deg_D^+(v)+3\ge3 .
\]
The dummy entries ensure both blocks are nonempty, even at sources or sinks, and ensure no internal 2-cycle even at an isolated original vertex. Each original arc \(v\to u\) is represented by one external arc from its departure port in \(M_v\) to its arrival port in \(M_u\). There are no other arcs.

The resulting digraph \(D'\) is oriented: its directed cycles have length at least three and no opposite arcs; external arcs always have the tail in a departure port and the head in an arrival port, and these two kinds of ports are disjoint. Even two opposite original arcs use different ports, so cannot be opposite arcs of \(D'\). Each new vertex has one incoming and one outgoing internal arc, at most one extra incoming external arc if an arrival port, or one extra outgoing external arc if a departure port. Consequently every indegree and outdegree is at most two. The number of vertices is \(2|A(D)|+3|V(D)|\), the number of arcs is \(3|A(D)|+3|V(D)|\), and the construction is linear-time with ordinary adjacency lists.

### 3.1. Lower bound by first-touched modules

Fix any vertex ordering of \(D'\) with separation \(k'\). Define an ordering \(v_1,\ldots,v_n\) of \(V(D)\) by the first position at which a vertex of each module occurs; all first positions are distinct. For a proper nonempty prefix \(S=\{v_1,\ldots,v_i\}\) of this ordering, look at the prefix \(X\) of the \(D'\) ordering ending with the first touched vertex of \(M_{v_i}\). Exactly the modules labeled by \(S\) have been touched. Every module of a vertex outside \(S\) is entirely unprocessed.

For any \(v\in\partial_D^+ S\), there is an original arc \(v\to u\) with \(u\notin S\). Two cases are possible.

* If \(M_v\subseteq X\), the departure port for \(v\to u\) lies in \(X\), while its external arrival port in \(M_u\) lies outside \(X\). Hence that departure port belongs to \(\partial_{D'}^+ X\).
* Otherwise \(M_v\cap X\) is a nonempty proper subset of its directed cycle. Every nonempty proper subset of the vertices of a directed cycle has an internal outgoing arc to its complement (start at one selected vertex and follow the cycle to the first unselected vertex). The tail of such an arc belongs to \(\partial_{D'}^+ X\).

For different \(v\) these chosen boundary vertices lie in disjoint modules. We obtain
\[
                    |\partial_D^+ S|
                         \le |\partial_{D'}^+ X|\le k'.
\]
Empty and full prefixes have zero boundary, so the extracted order has separation at most \(k'\). In particular
\[
                         \sigma(D)\le \sigma(D').
\tag{5}
\]

### 3.2. Upper bound by arrival-first, delayed-departure processing

Fix an original order \(v_1,\ldots,v_n\) of separation \(k\). We construct an order of \(D'\) that has separation at most \(k+1\). In each module always process its vertices in a contiguous initial segment of its fixed cyclic sequence, starting at its first arrival port. Do not begin processing a module until its original vertex is introduced. Introduce the original vertices in the supplied order.

At the introduction of \(v_i\), process **all of its arrival ports** consecutively in their fixed cyclic order. No arrival port has an outgoing external arc, so this cannot create an outgoing external boundary. All previously processed departure ports, by the invariant specified below, already have their external arrival targets processed and so cannot gain a new outgoing external boundary as more vertices are processed.

When the arrivals of \(v_i\) are all processed, use the following rule for departure stages of all introduced modules: process the next departure ports in cyclic order as long as their external arrival targets are already processed. A dummy departure port is always available. Stop in a module when its next departure port has an as-yet-unprocessed external arrival target; such a module can resume after a later introduction. Repeat the available work in the introduced modules. A module may be completed entirely as soon as all its original outgoing neighbors have been introduced; one can explicitly finish all such modules at the end of each introduction, since their arrival targets are then all processed. No unintroduced module is processed. The rule cannot get stuck forever: once all original vertices are introduced, every arrival target is processed, so every departure port is available until the end.

Throughout the procedure:

* Each commenced but unfinished module has a **nonempty proper initial segment** of its internal directed cycle processed. There is exactly one internal arc from this segment to its complement, with the last processed vertex as tail. The initial port's predecessor on the cycle is unprocessed, hence does not add a second outgoing boundary.
* Each processed departure port has its external target already processed, by the rule; all arrival ports have no outgoing external arcs. Thus the entire outgoing boundary of the current prefix is exactly one vertex per unfinished commenced module.
* At the end of the departure work after introducing all vertices in \(S_i=\{v_1,\ldots,v_i\}\), the unfinished commenced modules are exactly those whose original vertex has an outgoing neighbor outside \(S_i\). Indeed all their arrivals have been processed; a module with an outside outgoing neighbor cannot complete its departure port for that neighbor, whereas every module with all outgoing neighbors introduced can finish all its departures. Hence the number of unfinished commenced modules at that stage equals \(|\partial_D^+ S_i|\le k\).

Between stages, during the introduction of \(v_i\), the number of unfinished commenced modules can grow by at most one, since only that one new module begins. While processing available departures, no new module is begun, so their number cannot increase. The three assertions verify the invariant also at all intermediate individual vertex positions, not only at completed stages. Thus the separation of the constructed ordering is at most \(k+1\). This proves
\[
                          \sigma(D')\le \sigma(D)+1
\tag{6}
\]
by taking an optimal original order, and gives a polynomial-time witness transformation for any supplied order. In fact each port can be processed once, with dependency-ready bookkeeping; linear-time graph construction, which is all the reduction needs, was already explicit. Equations (5)–(6) prove (2).

## 4. Exact amplification before the degree reduction

For a fixed positive integer \(r\), define \(D^{[r]}\) by replacing each original vertex by \(r\) vertices forming a complete bidirected clique of size \(r\), and every original arc \(v\to u\) by all \(r^2\) arcs from the clique of \(v\) to that of \(u\). This is not an oriented graph, and is used only as an intermediate digraph before §3. We claim the exact formula
\[
                         \sigma(D^{[r]})
                                 = r\,\sigma(D)+r-1.
\tag{7}
\]
The formula is for every nonempty digraph, including \(\sigma(D)=0\) and a single isolated vertex. For \(r=1\) it is tautological.

For the upper bound, process the cliques contiguously in an optimal ordering of \(D\). At a moment between cliques, each fully processed clique contributes all \(r\) of its vertices to the inside-outgoing boundary precisely if its original vertex has an outgoing neighbor whose clique is not yet processed. Therefore that boundary has size at most \(r\sigma(D)\). During processing the next clique, all earlier completed cliques that contribute a boundary are a subset of those contributing just before beginning this clique; no new external outgoing targets become unprocessed. The partial next clique can contribute at most its number of processed vertices, at most \(r-1\) until it is complete. Hence every prefix has separation at most \(r\sigma(D)+r-1\).

For the lower bound take any ordering of \(D^{[r]}\), and extract the order of original vertices **by completion of their cliques**, i.e. by the last position of a member of each clique. Consider any proper prefix \(S\) of this completion order, with next original vertex \(v\), and look at the prefix \(X\) of the expanded ordering just before the last member of \(v\)'s clique is processed. The fully processed cliques at \(X\) are exactly those in \(S\), and there are exactly \(r-1\) processed vertices of \(v\)'s clique. If \(u\in\partial_D^+ S\), it has an arc to an original vertex whose clique is still incomplete, so **all \(r\)** members of \(u\)'s fully processed clique have arcs to an unprocessed member of that other clique. Each thus belongs to \(\partial_{D^{[r]}}^+X\). Additionally all \(r-1\) processed members of \(v\)'s clique have an arc to its remaining unprocessed member, by the bidirected clique construction, and belong to that boundary. The witnesses are disjoint. Hence
\[
        |\partial_{D^{[r]}}^+ X|
                      \ge r|\partial_D^+ S|+r-1 .
\]
This holds for every proper prefix \(S\), including the empty prefix. The maximum over proper prefixes of any nonempty graph order is its separation (the excluded full prefix has zero). Thus the expanded ordering has separation at least \(r\sigma(D)+r-1\). This proves (7), without appealing to undirected graph blow-up or to an unproved monotonicity under a digraph operation.

Apply the degree reduction of §3 to \(D^{[r]}\). Combining (2) and (7) gives (3); when \(r=2\), the two possible endpoint integers are \(2\sigma(D)+1\) and \(2\sigma(D)+2\), giving (4). For fixed \(r\), the blow-up has \(r|V(D)|\) vertices and \(r^2|A(D)|+r(r-1)|V(D)|\) arcs, so the combined construction is linear-size and linear-time in the original graph count. For any nonnegative integer \(k\),
\[
               \sigma(D)\le k
        \quad\Longleftrightarrow\quad
                \sigma(D_2')\le 2k+2.
\tag{8}
\]
The equivalence checks the integer seam: if \(\sigma(D)\ge k+1\), (3) gives the lower bound \(2k+3\), strictly exceeding the proposed threshold.

Directed vertex separation is in NP, certified by an ordering and its frontier counts. On complete biorientations of undirected graphs the parameter is undirected vertex separation, so it is NP-hard by [MS,BD]. Equation (8), with §3's degree and orientation verification, proves NP-completeness of directed vertex separation and equivalently directed pathwidth for oriented graphs with maximum indegree and outdegree at most **two**. The proof also gives the reduction for all directed instances, not just the bioriented source class. In particular maximum-semidegree-two inputs are not a simplifying exception to the general hardness. This proves Theorem 2 and its complexity consequence.

## 5. Bipartite budgets and strict alternating words

We give the exact elementary bridge between the unit-cost bipartite ordering model and pure two-layer CTS. Let \(H=(B_0,A_0,E)\) be an undirected bipartite graph, with \(B_0\) items of unit cost and \(A_0\) items of unit reward. The directed precedence arcs go from a required \(b\in B_0\) to each reward \(a\in A_0\) that needs it. A legal budget schedule starts with an integer credit \(C\ge0\), purchases each \(b\) once (subtract one), collects each \(a\) once (add one), respects the prerequisite edges and never has negative remaining credit. The order of purchases may be arbitrary. Rewards may be collected whenever all their neighbors in \(B_0\) have been purchased.

Construct the pure two-layer CTS instance by keeping those arcs, labeling \(B_0\) by \(b\) and \(A_0\) by \(a\), adding \(C\) isolated vertices of label \(a\), and adding
\[
                              d=C+|A_0|-|B_0|
\tag{9}
\]
isolated vertices of label \(b\), provided \(d\ge0\). If \(d<0\), the budget instance is impossible by its final credit, and may be mapped to a fixed rejecting CTS instance (for example one \(b\) with a required successor \(a\), so no ordering has word \(ab\)). The construction when \(d\ge0\) has equal numbers of the two labels. It preserves the maximum degree of the active bipartite graph because padding vertices are isolated.

**Budget equivalence.** The original budget instance is feasible if and only if this constructed instance has a topological sort with word \((ab)^*\).

To prove the forward implication, let \(b_1,\ldots,b_s\) be the purchase order of a feasible schedule. Put \(S_i=\{b_1,\ldots,b_i\}\) and let \(N_{\rm ready}(S)\) denote the number of rewards with every prerequisite in \(S\). Just before purchasing \(b_i\), there have been \(i-1\) purchases, and the reward count collected so far is at most \(N_{\rm ready}(S_{i-1})\). To afford this next purchase, feasibility therefore implies
\[
                         C+N_{\rm ready}(S_{i-1})\ge i .
\tag{10}
\]
Conversely these inequalities for a supplied purchase order suffice for a feasible schedule if one collects every ready reward before the next purchase (and remaining rewards after the last). Now construct the desired alternating topological sort: before each \(b_i\) choose a currently unused \(a\)-vertex among the \(C\) isolated artificial rewards and all original rewards ready at that step. By (10), their combined number is at least \(i\) and only \(i-1\) have been used, so such a choice exists. Insert the chosen \(a\), then \(b_i\). This gives \(ab\) pairs obeying all original precedence constraints. After the last original purchase all original rewards are ready, and exactly \(d\) unused \(a\)-vertices remain since there are \(C+|A_0|\) in all; append arbitrary alternating pairs of these with the \(d\) dummy \(b\)-vertices. The resulting full word is \((ab)^*\).

For the reverse implication, erase all artificial vertices from an alternating topological sort. The remaining order respects the original prerequisites. At the stage of the \(i\)-th original purchase in the full word, at least \(i\) label-\(b\) vertices have occurred, counting any dummy purchases; exactly the same number of label-\(a\) vertices have occurred by that position because the word starts with \(a\) and consists of \(ab\) pairs. At most \(C\) of the used \(a\)-vertices are artificial credit vertices. Therefore the erased original schedule has collected at least \(i-C\) original rewards at its \(i\)-th purchase. Its remaining credit \(C+\#\mathrm{reward}-\#\mathrm{purchase}\) is nonnegative at each purchase, and only increases at reward steps. This is a legal budget schedule. This proves the equivalence including the exact direction of the initial letter.

The equivalence uses at most polynomial padding whenever \(C\) is polynomial in graph size. For unit-price budgets, \(C\ge |B_0|\) is always trivially sufficient (buy them all, then sell), so for a complexity reduction one can restrict to \(C\le |B_0|\) or recognize larger thresholds immediately. The classical unit-budget hardness in [RKMR] is therefore already an implication for the unrestricted pure height-two CTS question. We additionally use the exact matched form next, with full degree-threshold control.

## 6. Matched incidence, directed width and subcubic hardness

Assume \(H\) has equal nonempty sides \(B_0,A_0\) and a perfect matching. Index its matching edges by vertices \(v\in V\), so the edge pairs \(b_v,a_v\) are adjacent. Define the associated digraph \(D_H\) on \(V\) by an arc \(v\to u\) for each edge \(b_u a_v\) with \(u\ne v\). The matching itself is omitted from the arc set. This is one orientation convention for the matching-contraction digraph (its converse gives the same optimal width by reversing the path decomposition convention). It is exactly the quotient related to directed pathwidth in [BMP, Proposition 4]. We record the exact budget equality in our inside-frontier normalization.

For a purchased subset \(\{b_v:v\in S\}\), a reward \(a_v\) is ready precisely when \(v\in S\) (forced by its matched prerequisite) and every outgoing neighbor of \(v\) in \(D_H\) belongs to \(S\). Therefore
\[
                    N_{\rm ready}(S)=|S|-|\partial_{D_H}^+S|.
\tag{11}
\]
In particular this equality holds for any chosen perfect matching; the ready-count quantity on the left depends solely on the purchased subset, not on a choice of matching. By (10) the optimal minimum initial credit for a nonempty matched graph is exactly
\[
                  C_{\min}(H)=1+\sigma(D_H).
\tag{12}
\]
Indeed for the next purchase after a proper prefix \(S\) the availability inequality reads
\[
       C+|S|-|\partial^+_{D_H}S|\ge |S|+1
          \quad\Longleftrightarrow\quad
           |\partial^+_{D_H} S|\le C-1.
\]
The maximum over proper prefixes is the same as over all prefixes because the full prefix has boundary zero. This also derives (12) directly by budget counting, without assuming a different normalization of the previous reconfiguration parameter.

Conversely, from any nonempty digraph \(D\) make a balanced bipartite graph \(H(D)\) with parts \(\{b_v\}\), \(\{a_v\}\), matching edges \(b_v a_v\) for every \(v\), and an edge \(b_u a_v\) for every arc \(v\to u\) of \(D\). Then the associated digraph with this matching is exactly \(D\), and the degree formulas are
\[
                     \deg(a_v)=1+\deg_D^+(v),\qquad
                     \deg(b_v)=1+\deg_D^-(v).
\tag{13}
\]
The graph is simple because the original digraph has distinct arcs and no loops; matching edges are added just once.

Now reduce the NP-complete directed-width problem from §4. Given an original instance \(D,k\), let \(D_2'\) be the oriented graph of semidegree at most two constructed in §4. Put \(t=2k+2\). By (8) the original instance is positive iff \(\sigma(D_2')\le t\). Make \(H(D_2')\), with degree at most three by (13), and set \(C=t+1=2k+3\). By (12),
\[
 \sigma(D_2')\le t
   \quad\Longleftrightarrow\quad
        H(D_2')\text{ can be processed with initial credit }C .
\]
Apply §5 with this \(C\). Since its active graph is balanced, add exactly \(C\) isolated vertices of each label. The maximum degree of the full labeled DAG is still at most three. All existing arcs are from label \(b\) to label \(a\), the DAG has height at most two, and a valid alternating topological sort exists exactly when the original directed-width instance was positive. The active graph, after discarding the added isolates, has a perfect matching and equal parts.

The threshold can be capped at the original vertex count because \(\sigma(D)\le |V(D)|-1\) for nonempty loopless digraphs, with trivial positive cases handled directly; negative thresholds are trivially negative. Thus the constructed DAG and all padding are polynomial-size (indeed linear in the input graph size for thresholds in this ordinary range). Membership in NP is immediate: a full permutation is a certificate, test every arc's order and every label position. This proves the sharp subcubic NP-hardness assertion of Theorem 1 without claiming that the prior, degree-unrestricted budget hardness is newly proved.

## 7. Exact linear-time criterion at maximum degree two

We prove the complementary polynomial assertion specifically in the pure model of §1, where all arcs have direction \(b\to a\); no claim is made for arbitrary mixed-label degree-two DAGs under other languages. Let \(P\) be such a labeled DAG of underlying degree at most two. An alternating word requires \(|A|=|B|\). The empty input is accepted. For nonempty balanced input the following conditions are necessary and sufficient:

* There is an isolated vertex of label \(a\), and there is an isolated vertex of label \(b\).
* Write \(C_*=I_a+P_{aa}\), where \(I_a\) is the number of isolated \(a\)-vertices and \(P_{aa}\) is the number of **nontrivial** path components whose two endpoints both have label \(a\). (A nontrivial path has at least one edge.) If there is a cycle component or a nontrivial path with both endpoints labeled \(b\), then \(C_*\ge2\).

Here all connected components are isolated vertices, alternating-label paths, or alternating-label even cycles, since the graph is bipartite and of maximum degree two. The component counts are computable in linear time by scanning the graph.

To prove the criterion, regard each \(a\) as a reward of one and each \(b\) as a cost of one; unlike §5 there is no additional initial credit in this input, since these \(a,b\) are already the actual label vertices. A legal alternating topological sort is a feasible **zero-initial-credit** schedule: credit alternates between one just after each \(a\) and zero just after each \(b\). Conversely any legal zero-initial-credit schedule of all vertices of a balanced pure bipartite graph yields the alternating sort by the exact ready-pair construction in §5 with extra \(C=0,d=0\). Thus we can analyze feasibility of that budget without imposing alternation at intermediate stages.

The first \(a\) of an alternating word must have no predecessor, so it is isolated, because every arc of the pure graph points to \(a\). Similarly the last \(b\) must be isolated, as it cannot have a successor after it. This proves the first condition is necessary.

Consider a nontrivial path component with its \(b\)-vertices listed in spatial order. A bought subset \(S\) of these \(b\)-vertices is a union of \(r(S)\) maximal nonempty consecutive runs, with \(r(\varnothing)=0\). Each internal \(a\)-vertex between consecutive \(b\)'s is ready if those two \(b\)'s have both been purchased; there are exactly \(|S|-r(S)\) such ready internal rewards. In addition, if an endpoint of the path is \(a\), that \(a\)-vertex is ready when its adjacent endpoint \(b\) in the list belongs to \(S\). Denote the number of these ready endpoint rewards by \(e(S)\). Therefore the total possible net credit contributed by this component at that purchased set (even if all currently ready rewards have actually been collected) is
\[
                              e(S)-r(S).
\tag{14}
\]
This formula includes every two- or three-vertex nontrivial path. If both path endpoints are \(a\), a proper bought subset has \(e(S)\le r(S)\): touching both ends of the \(b\)-list while omitting an intermediate \(b\) requires at least two runs, while one touched end requires at least one. The empty subset also has equality zero. At the full bought set, \(e=2,r=1\), so net credit \(+1\). For a path with distinct endpoint labels, \(e\le1\) and nonempty \(S\) has \(r\ge1\), so the net credit never exceeds zero; at completion \(e=r=1\) gives zero. For a path with both endpoints \(b\), \(e=0\), so a nonempty bought set has credit at most \(-1\), and at completion credit is \(-1\).

For an even cycle, list the \(b\)'s cyclically (there are at least two). Every reward is between two consecutive \(b\)'s, counting the two distinct \(a\)-vertices of a 4-cycle when the \(b\)-list has length two. At a proper nonempty bought subset, the number of ready rewards is \(|S|-r(S)\), where \(r\) is now the number of cyclic runs; this gives net credit \(-r(S)\le-1\). Empty and full bought sets give net zero. This verifies the formula also for the two-position cyclic list directly. Thus the net credit of all balanced paths and cycles never exceeds zero, of a negative \(bb\)-path never exceeds zero, and of a positive \(aa\)-path never exceeds its final credit \(+1\). An isolated reward contributes at most one and an isolated purchase never a positive credit. At any stage of any budget schedule the total remaining credit is therefore at most \(C_*=I_a+P_{aa}\).

Every nontrivial \(bb\)-path and every cycle has all reward vertices adjacent to two distinct purchase vertices. Before collecting its first reward one must purchase two \(b\)'s of that component. This is impossible if the global maximal attainable credit is \(C_*=1\): immediately before the second such purchase, the first purchase has contributed a deficit of at least one and there have been no rewards from that component, so other components contribute at most \(C_*\), leaving credit at most zero. The same argument also excludes \(C_*=0\). This proves the second condition necessary even if components are arbitrarily interleaved.

For sufficiency, process components in the following indicated serial order, collecting any ready rewards immediately:

1. All isolated \(a\)-vertices. This gives initial credit at least one by the first condition.
2. All positive \(aa\)-paths. Each such path can be processed with credit one, beginning from an \(a\)-endpoint and purchasing the next \(b\) along the path. Every such purchase makes the preceding \(a\) ready (and the final purchase makes also the other endpoint \(a\) ready). The running deficit relative to the component's starting credit never exceeds one, and the net gain is one.
3. All balanced \(ab\)-paths, from their \(a\)-endpoints, also requiring credit at most one and returning the full credit.
4. All cycles. Each admits an ordering beginning with two successive \(b\)-vertices along the cycle; after the second purchase the intervening \(a\) is ready, and continue along the cycle, receiving a reward after every next purchase and two rewards after the last (for a 4-cycle the second purchase already gives both). Starting credit two suffices and final net gain is zero.
5. All nontrivial negative \(bb\)-paths. Purchase the \(b\)'s in order along the path from an endpoint; the first two permit the first internal \(a\), and thereafter every further purchase yields the next internal \(a\). Credit two suffices and the net change is \(-1\).
6. All isolated \(b\)'s, spending the remaining credit one at a time.

After step 2 the credit is \(C_*\). Balance of the total numbers of labels gives exactly
\[
                         C_*=I_b+P_{bb},
\tag{15}
\]
where \(I_b\) counts isolated \(b\)'s and \(P_{bb}\) counts nontrivial \(bb\)-paths. This follows by summing the component net gains and losses: isolated \(a\) and \(aa\)-paths contribute \(+1\), isolated \(b\) and \(bb\)-paths contribute \(-1\), and all other components contribute zero. In particular if there is a cycle or a nontrivial \(bb\)-path, the assumed \(C_*\ge2\) ensures there is enough credit before step 4. Before processing each negative \(bb\)-path in step 5, the credit is \(I_b\) plus the number of such paths still unprocessed, at least two because \(I_b\ge1\) by the first condition. Thus every negative path can be finished. At step 6 exactly \(I_b\) credit remains, sufficient for all isolated purchases, and the final credit is zero. If no cycle or negative path occurs then steps 4–5 are vacuous and all earlier steps require only one credit. This constructs a feasible zero-credit schedule; convert to a strict alternating order by §5. All operations, including the conversion by maintaining available rewards as each purchased vertex discharges prerequisites, take linear time. This proves the criterion and the degree-two algorithm, completing Theorem 1.

The single-path and single-cycle budget observations are express antecedents in [RKMR, p.5]; the above component argument ensures the criterion covers arbitrary disjoint mixtures, necessary initial and final isolated vertices, and the specified alternating-word orientation.

## 8. Sources

[AP] Antoine Amarilli and Charles Paperman, *Topological Sorting with Regular Constraints*, ICALP 2018, LIPIcs 107, 115:1–115:14, DOI https://doi.org/10.4230/LIPIcs.ICALP.2018.115 ; actual https://arxiv.org/abs/1707.04310 . General \((ab)^*\) hardness prior; no claim to improve the language classification.

[APQ] A. Amarilli, C. Paperman, *Topological Sorting under Regular Constraints*, actual current author-maintained tracker https://paperman.name/prob/dag_page/main.html (compiled November 11, 2026, as stated on that page). The earlier version at https://paperman.name/prob/dag_page/ was compiled July 23, 2026 and retained the original open wording, but the current version explicitly marks the height-two question solved and names its prior contributors. The present theorem proves the stronger bounded degree threshold under isolated vertices, which are unavoidable in any nonempty pure \((ab)^*\) positive instance.

[KFRV] Niranjan Kumar, answer posted August 1, 2023 at https://cstheory.stackexchange.com/questions/51368/which-hypergraphs-can-be-simplified-by-alternatively-removing-a-hyperedge-and-an/53156 , with Amarilli's explicit August 6, 2023 confirmation of the CTS implication. The current tracker also credits Ion Andrei-Robert for an independent solution. Kumar invokes Guillaume Fertin, Irena Rusu, Stéphane Vialette, *Obtaining a Triangular Matrix by Independent Row-Column Permutations*, ISAAC 2015, LNCS 9472, 165–175, DOI https://doi.org/10.1007/978-3-662-48971-0_15 ; author manuscript HAL hal-01189621, actual transcription https://paperzz.com/doc/6909996/obtaining-a-triangular-matrix-by-independent-row , §3.2 Lemma 1 and Theorem 1. Their stepwise-bounded subset labeling/PET NP-hardness proof uses subsets of unbounded cardinality (the separator subset in §3.2 contains the full variable and clause groups). The later author manuscript by Khadija Hadj Salem, Luc Libralesso, Vincent Jost, Florian Fontan and Frédéric Maffray, *Triangle width problem: at the intersection of graph theory, scheduling, and matrix visualization*, Annals of Operations Research 337 (2024), 715–730, DOI https://doi.org/10.1007/s10479-024-05890-0 ; actual author preprint https://librallu.gitlab.io/pdfs/2019_triangle_width.pdf , §§3.2,3.4, gives a further unbounded-degree budget-to-matrix hardness bridge, with an all-ones column. None of these claims the present sharp degree-three oriented-width/alternation reduction.

[RKMR] Akbar Rafiey, Jeff Kinne, Ján Manuch and Arash Rafiey, *Ordering with precedence constraints and budget minimization*, actual author PDF https://cs.indstate.edu/~arash/publication/barrierbudget.pdf and arXiv:1507.04885 (2015). Printed p.3, “Previous Work,” expressly records NP-completeness on circle bipartite graphs for the unit-price RNA problem, with its earlier reference [12]; the budget formulation is given pp.1–2 and unit-price assumptions explicit. Printed p.5 discusses disjoint bicliques, paths, cycles and forests. We credit this exact budget hardness and corresponding elementary scheduling ideas. The unrestricted pure height-two CTS is an explicit corollary of this antecedent via §5; it is not a first hardness theorem in a mathematically equivalent model.

[BMP] Laurent Bulteau, Bertrand Marchand and Yann Ponty, *A New Parametrization for Independent Set Reconfiguration and Applications to RNA Kinetics*, IPEC 2021, LIPIcs 214, 11:1–11:15, https://doi.org/10.4230/LIPIcs.IPEC.2021.11 . Actual §3.2 Proposition 4 derives the prior matching-contraction relationship between bipartite independent-set reconfiguration range and directed pathwidth, and its converse. The range parameter depends on the convention for width (bag size versus bag size minus one); our direct ready-count proof gives the exact unit-budget offset (12) in the convention explicitly used in §2. The underlying contraction is expressly prior.

[MS] Burkhard Monien and I. Hal Sudborough, *Min Cut is NP-complete for edge weighted trees*, Theoretical Computer Science 58 (1988), 209–229, DOI https://doi.org/10.1016/0304-3975(88)90028-X . The vertex-separation hardness on planar graphs of maximum degree three from their result is explicitly restated in [BD] under the standard equality. The undirected source theorem is prior and is not rederived here.

[BD] Hans L. Bodlaender, Édouard Bonnet, Lars Jaffke, Dušan Knop, Paloma T. Lima, Martin Milanič, Sebastian Ordyniak, Sukanya Pandey and Ondřej Suchý, *Treewidth is NP-complete on cubic graphs*, IPEC 2023, actual primary https://drops.dagstuhl.de/storage/00lipics/lipics-vol285-ipec2023/LIPIcs.IPEC.2023.7/LIPIcs.IPEC.2023.7.pdf , §2 Theorem 3 (Kinnersley equality), Theorem 4 (Monien–Sudborough pathwidth hardness for planar maximum degree three). This is a convenient direct source of the exact established NP-hardness class; no treewidth hardness claim follows or is needed here.

[YC] Boting Yang and Yi Cao, *Digraph searching, directed vertex separation and directed pathwidth*, Discrete Applied Mathematics 156 (2008), 1822–1837, DOI https://doi.org/10.1016/j.dam.2007.08.045 . Classical equivalence of directed vertex separation and directed pathwidth credited; §2 gives an elementary self-contained convention reconciliation.

[GRR] Frank Gurski, Carolin Rehs and Jochen Rethmann, *Characterizations and Directed Path-Width of Sequence Digraphs*, Theory of Computing Systems 67 (2023), 310–347, first published November 23, 2022, DOI https://doi.org/10.1007/s00224-022-10104-w . The actual §5.1 lines around Lemma 25 expressly state NP-completeness on digraphs of maximum semidegree three via complete biorientation of subcubic undirected graphs. Our oriented maximum-semidegree-two consequence uses a different degree reduction rather than reusing their bound.

The new theorem scope is the explicit general degree-two oriented vertex-separation reduction with additive-one and exact amplification, and sharp-degree subcubic pure height-two CTS. The cited budget and matching equivalences are credited in their corresponding established domains. No planarity of the constructed graph or regular degree-two condition is asserted, nor a dichotomy for all fixed regular languages, nor a count of alternating topological sorts. Independent current-prior and mathematical reviews pending.


## 9. Sharp sparsity threshold for independent row-column triangularization

The PET problem of [KFRV] asks whether a square \(0,1\) matrix can be made lower triangular by independently permuting rows and columns. The strict PET variant requires every diagonal entry to be zero also. Both problems are NP-complete even when every row and every column contains at most three ones, and both admit linear algorithms (in the sparse representation) when every row and column contains at most two ones.

Associate a vertex \(a_i\) to each row and \(b_j\) to each column, and impose \(b_j<a_i\) exactly when the corresponding entry is one. Strict triangularity is feasibility of \((ab)^*\): under the row and column orders, a one at location \((i,j)\) requires \(j<i\). Ordinary triangularity is feasibility of \((ba)^*\), where \(j\le i\). The matched incidence construction in §6, with \(C\) isolated vertices of each label, realizes ordinary triangularization if and only if \(\sigma(D)\le C\). Process the original \(b\)'s in a witnessing order. After each purchase from original prefix \(S\), the number of ready \(a\)'s including padding is \(C+|S|-|\partial_D S|\ge |S|\). Select an unused ready \(a\) after each \(b\). After exhausting original purchases, process the \(C\) dummy \(b\)'s with the remaining \(C\) ready \(a\)'s. Conversely, in a weak alternating order, immediately after the \(i\)-th original \(b\) and its immediately following \(a\), at least \(i\) rewards have been used. All used original rewards are ready relative to the first \(i\) original purchases, so \(C+i-|\partial_D S|\ge i\). This proves the exact threshold. For strict triangularization, §6 gives \(C\ge1+\sigma(D)\). Theorem 2 supplies NP-hardness of both at degree three; NP membership is witnessed by the permutations.

For degree two, strict PET is Theorem 1. For ordinary PET, augment the bipartite graph by precisely one isolated \(a_*\) and one isolated \(b_*\). Every weak order extends to a strict order by placing \(a_*\) first and \(b_*\) last. In reverse, move \(a_*\) to the first position by swapping it with the first \(a\): that original \(a\) has no predecessors in this order and moving it later is safe because all \(a\)'s are sinks. Move \(b_*\) to the last position by swapping it with the last \(b\): moving the original \(b\) earlier is safe because every \(b\) is a source. The swaps preserve feasibility and the word, even when the graph is empty apart from the two added vertices. Deleting the two marked endpoints leaves a weak order of the original graph. Applying the linear strict algorithm decides weak PET in linear time as well.

General PET hardness was already proved in [KFRV] (2015); the present addition is the exact threshold on both maximum row weight and maximum column weight, including its linear side. The same proof provides the permutations for feasible instances.

## Final independent and prior receipts

Root, geometry, discovery and prior separately returned HARD cold reconstructions of the 39,852-byte mathematical core. Section 9's new ordinary/strict PET threshold was independently reconstructed by prior (HARD, 44,883-byte integrated version). Exact portable diagnostic `DirectedPathwidthSemidegreeTwo-AlternatingCTS-SharpDegree-ExactDiagnostic-20270102.js` (4,535 bytes) passed 4,165 graphs, 98,697 order checks, 47 exact split comparisons, 69 exact blow-up comparisons, 16,660 reversal checks, and 7,627 balanced subcubic/degree-two CTS checks (the degree-two exact exhaustive family is all balanced bipartite graphs with both sides of size at most four). Current prior checks January 2: 14:59 native dual AIRR 5,395/WRS 14,045 records for directed semidegree two; 15:07 native dual AIRR 5,397/WRS full 14,045 (fresh endpoint 403, full current cached index used) both height-two and matched budget/width statements; 15:12 native dual both sparse row/column triangular permutation and budget/precedence/pathwidth statements, no exact cap-three result. Actual primary current author tracker November 11 explicitly records general height-two as solved in 2023; [KFRV] and [RKMR] credited above. GRR semidegree-three result and prior matching-contraction [BMP] credited. Own complete canonical tree normalized gate returned no matching theorem. The scoped result is the sharper degree threshold, not first unrestricted height-two CTS or PET hardness. Frozen after these checks.
