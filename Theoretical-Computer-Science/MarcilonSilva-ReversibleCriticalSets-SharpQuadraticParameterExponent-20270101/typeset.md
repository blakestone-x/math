# The sharp quadratic parameter exponent for reversible critical sets

Blake Stone — January 1, 2027

## 1. Source and result

Let \(G=(V,E)\) be a finite simple undirected graph and let \(f:V\to\mathbb N\) be a positive threshold function with \(f(v)\le d_G(v)+1\). Each vertex synchronously changes its binary state when at least \(f(v)\) neighbors have the opposite state. An \(f\)-critical set is the initial set of ones that reaches the all-one state in at most one step. Marcilon and Silva, *Parameterized complexity of the f-Critical Set problem*, Discrete Applied Mathematics 388 (2026), 222–236, arXiv:2511.11546v4, Theorem 18, establish fixed-parameter tractability in the size \(k\) of the sought critical set. Their concluding §5 explicitly notes a parameter dependence \(k^{\Theta(k^3)}\) and asks about improved preprocessing. The no-polynomial-kernel question itself has since been answered by He, WRS-P005017-v1 (December 10, 2026); we do not claim it here.

**Theorem.** The decision problem for a reversible \(f\)-critical set of cardinality at most \(k\) has a deterministic \(2^{O(k^2)}|I|^{O(1)}\)-time algorithm, where \(|I|\) is input bit length. Unless the Exponential Time Hypothesis (ETH) fails, no deterministic \(2^{o(k^2)}|I|^{O(1)}\)-time algorithm exists, even on connected bipartite graphs of diameter at most four.

The conditional lower bound is an exponent statement in the solution-size parameter. It is not an unconditional time lower bound, a polynomial kernel result, or a result about arbitrary-time conversion sets.

## 2. Deficit budget and connected components

Write \(d(v)=|N(v)|\). A set \(S\) is critical precisely when
\[
 \begin{cases}
 |N(v)\cap S|\ge d(v)-f(v)+1,&v\in S,\\
 |N(v)\cap S|\ge f(v),&v\notin S.
 \end{cases} \tag{1}
\]
Indeed the first condition prevents a one from changing to zero and the second makes each zero change to one; thereafter all ones remain unchanged because every threshold is positive. Threshold zero can be rejected immediately; thresholds greater than degree plus one may be clipped to degree plus one without changing any update.

If \(k\ge |V|\), choose all vertices; if \(k=0\), test the empty set directly. Hence suppose \(1\le k<|V|\). Every vertex with \(f(v)>k\) is forced into \(S\), since an unchosen vertex has at most \(k\) selected neighbors. Define the forced set
\[
 F=\{v:f(v)>k\}.
\]
Reject if \(|F|>k\); put \(t=k-|F|\). Every feasible set is \(S=F\cup T\) with \(T\subseteq V\setminus F\), \(|T|\le t\). A necessary condition for an optional vertex \(v\in T\) is \(d(v)-f(v)+1\le k-1\), since no vertex is its own neighbor. Define the eligible set
\[
 P=\{v\notin F:d(v)-f(v)+1\le k-1\}.
\]
Then \(T\subseteq P\) and each \(v\in P\) has \(d(v)\le f(v)+k-2\le2k-2\). This bounds its total graph degree, not only degree in the induced candidate graph.

Define two families of nonnegative integer deficits:
\[
 b_v=(d(v)-f(v)+1-|N(v)\cap F|)_+,\quad v\in F,
 \qquad
 c_v=(f(v)-|N(v)\cap F|)_+,\quad v\notin F. \tag{2}
\]
For optional chosen vertices define also \(a_v=(d(v)-f(v)+1-|N(v)\cap F|)_+\). A feasible \(T\subseteq P\) must provide at least \(b_v\) neighbors in \(T\) for each forced vertex, at least \(a_v\) for each member of \(T\), and at least \(c_v\) for every unchosen optional vertex. Thus a positive \(c_v\) for a member of \(T\) is bypassed, not required as an additional neighbor count.

The total external deficit is
\[
 D=\sum_{v\in F}b_v+\sum_{v\notin F}c_v. \tag{3}
\]
For any feasible \(T\), the first sum and the terms \(c_v\) for \(v\notin F\cup T\) are bounded together by the number of edges from \(T\) to \(V\setminus T\), at most \((2k-2)|T|\). The remaining terms, at vertices of \(T\), are individually at most \(f(v)\le k\). Therefore
\[
                      D\le(3k-2)|T|\le3k^2. \tag{4}
\]
Reject when this bound fails. In particular the number of positive coordinates in (3) is at most \(3k^2\); vertices of zero demand need not be tracked in the covering dynamic program.

Enumerate every nonempty connected vertex subset \(C\subseteq P\) of size at most \(t\) in the graph induced by \(P\). There are at most \(|V|(2k)^{2k}\) such subsets, and they can be listed within this bound times polynomial overhead: every connected subset admits a spanning tree, whose depth-first tour is a walk of length \(2(|C|-1)\) visiting exactly its vertices. Enumerate all walks of lengths at most \(2t-2\) from every vertex in the bounded-degree induced graph, take the distinct vertices visited, and retain sets of size at most \(t\). The use of duplicate representations is harmless. For \(t=0\) the list is empty and the empty optional choice is tested.

Retain a connected subset \(C\) only if
\[
                   |N(v)\cap C|\ge a_v\quad(v\in C). \tag{5}
\]
Every connected component of the induced graph \(G[T]\) of a feasible choice satisfies (5), since there are no edges to other such components. Conversely any union of retained subsets satisfies the stability inequalities for its chosen optional vertices: adding more chosen neighbors cannot hurt (1).

For a retained \(C\), define its contribution vector on positive coordinates of (3):
\[
 z_C(v)=\begin{cases}
 \min(b_v,|N(v)\cap C|),&v\in F,\\
 c_v,&v\notin F,\ v\in C,\\
 \min(c_v,|N(v)\cap C|),&v\notin F,\ v\notin C.
 \end{cases} \tag{6}
\]
For disjoint retained subsets, add these contributions coordinatewise, truncating each coordinate at its target \(b_v\) or \(c_v\). If their union is \(T\), then complete coverage is equivalent to the remaining conditions of (1): forced deficits receive neighboring chosen vertices; an optional coordinate is already covered if its vertex is chosen, otherwise each selected neighbor is counted exactly once. This also works when distinct subsets have edges between them, since those edges can only improve their internal stability.

It remains to require disjointness without keeping vertex subsets in the state space.

## 3. Deterministic hash dynamic program

Give vertices distinct integer labels in \(\{0,\dots,n-1\}\), \(n=|V|\). We construct in polynomial time a family of maps into at most \(2k^2\) colors with the property that every vertex subset of size at most \(k\) is injectively colored by some map.

If \(n\le2k^2\), use the identity. Otherwise choose a prime \(p\) with \(n\le p<2n\) (Bertrand's postulate; trial division suffices in polynomial time), and enumerate the \(p(p-1)\) affine maps \(x\mapsto ax+b\bmod p\), \(a\ne0\). Compose with reduction modulo \(q=2k^2\). Any two distinct labels have uniformly distributed ordered distinct images before the final reduction, when \(a,b\) vary. A bucket of reduction modulo \(q\) has size at most \(\lceil p/q\rceil\); hence the collision probability for this pair is at most \((\lceil p/q\rceil-1)/(p-1)\le2/q\). The union bound over at most \(\binom k2\) pairs is strictly below one. Some map is injective on the given subset. The construction is deterministic by enumerating all maps, and uses at most \(q\) colors. This is a simple sufficient hash-family alternative to more optimized splitters; no claim about hash construction optimality.

For each map, discard any retained \(C\) with repeated colors. Associate to the others the color mask \(M_C\) and the vector \(z_C\) from (6). A dynamic program begins at the empty mask and zero vector. It may add any retained \(C\) whose mask is disjoint from the present mask and whose addition leaves at most \(t\) colors, marking the new union mask and capped sum vector as reachable. Process states by increasing mask size so that each transition is forward (all \(C\) are nonempty). Accept if a state has every coordinate at its target. Store predecessor pointers if a witness is desired.

Disjoint masks imply disjoint sets of vertices. Thus soundness follows from (5)–(6). For completeness take any feasible \(T\), choose a family map injective on it, and use the connected components of \(G[T]\). Every such component was enumerated and retained, their masks are disjoint, and (6) covers every demand. The algorithm reaches an accepting state.

There are at most \(2^{2k^2}\) masks. For the vector state space, with positive integer coordinate targets \(d_i\), use
\[
 \prod_i(d_i+1)\le 2^{\sum_i d_i}=2^D\le 2^{3k^2}. \tag{7}
\]
All state updates take polynomial time in the graph size and target vector length. The number of colorings is polynomial in \(n\); the number of retained subsets is \(n(2k)^{2k}\) up to a polynomial factor, itself \(2^{O(k\log(k+1))}n\). It follows that the whole procedure, including witnesses, runs in deterministic \(2^{O(k^2)}|I|^{O(1)}\) time.

## 4. Matching conditional lower bound

We use ETH in its usual sparse bounded-occurrence 3-SAT form: for some fixed constant occurrence bound, no deterministic algorithm solves all such formulas on \(N\) variables in \(2^{o(N)}\) time. This follows from ordinary ETH by the sparsification lemma of Impagliazzo, Paturi and Zane followed by linear-size occurrence splitting. For clarity, after sparsification a formula has \(O(N)\) clauses (with a fixed constant depending on the sparsification accuracy); replace each variable's occurrences by separate copies and impose equality along a cyclic chain using the two binary clauses encoding equality per link. Each copy then occurs only a bounded number of times, and the total variables and clauses remain linear. Binary clauses may be permitted as at-most-three-SAT clauses. The standard sparsification quantifiers give the stated bounded-occurrence consequence of ETH.

Let \(\Phi\) be such a formula with \(N\) variables and nonempty clauses. Partition the variables into \(g=\lceil\sqrt N\rceil\) groups, each of size at most \(g\), omitting any empty groups if necessary and using \(g'\le g\) for the number of nonempty groups. The universe \(U\) contains a marker for each group and an element for each clause. For every group and each assignment of all variables in that group, include one set containing its group marker and every clause for which this partial assignment satisfies at least one literal belonging to the group.

These sets have size at most \(s=1+Cg\), where \(C\) is the fixed occurrence bound: each variable in a group occurs in at most \(C\) clauses. Every universe element occurs in at least one set (a nonempty clause has a literal satisfiable by a partial assignment). The number of generated sets is at most \(g2^g\). There is a cover by at most \(g'\) sets iff \(\Phi\) is satisfiable. Covering the \(g'\) distinct marker elements forces exactly one set from each group. The clauses covered by their union are then satisfied by the assembled assignment, and the converse is immediate.

Convert this set system into a reversible critical-set instance as follows. Let \(a=1+\max_A |A|\), so \(2\le a\le s+1\), define the budget \(K=a+g'\), and create:

* \(a\) anchor vertices;
* \(K+1\) distinct candidate vertices for each set \(A\), all having the same neighbors;
* one element vertex for each member of \(U\).

Every candidate is adjacent to every anchor and to exactly its set's element vertices. No other edges occur. The graph is simple, bipartite with the candidates on one side and anchors plus elements on the other. Give every anchor threshold \(d(v)+1\), every candidate threshold \(a\), and every element threshold \(1\). All thresholds lie in the allowed range.

All anchors are forced selected: their degrees are at least \(K+1\) because there is at least one generated set, so their thresholds exceed \(K\). An element vertex cannot be selected in a solution of size at most \(K\): it belongs to at least one set, hence has at least \(K+1\) candidate neighbors, and its selected stability condition in (1) with threshold one requires all its neighbors selected. This would exceed the budget even without counting the element itself.

Given the forced anchors and unselected elements, every candidate is stable in the required sense whether chosen or not. A candidate left unselected sees all \(a\) selected anchors, reaching threshold \(a\). A chosen candidate has at most \(|A|\le a-1\) unselected neighbors (only its element neighbors), so cannot flip. Each unselected element reaches one precisely when at least one adjacent candidate is chosen. Thus the graph has a critical set of size at most \(K=a+g'\) iff the original set system has a cover by at most \(g'\) sets. Clones count separately, but selecting several clones of one set cannot improve coverage; simply remove duplicates when reading back the cover.

The graph is connected and has diameter at most four. Candidates share an anchor, hence have distance at most two. Every element has a candidate neighbor, hence is at distance at most two from any anchor and at most four from any other element through candidate–anchor–candidate. The remaining pairs are closer.

The budget satisfies \(K=O(\sqrt N)\) for fixed occurrence bound. The entire constructed graph and threshold input have bit length \(2^{O(\sqrt N)}\) and are produced in that time. A hypothetical deterministic \(2^{o(k^2)}|I|^{O(1)}\) algorithm would solve the bounded-occurrence satisfiability problem in
\[
          2^{o(K^2)}\,(2^{O(\sqrt N)})^{O(1)}
                       =2^{o(N)}.
\]
This contradicts ETH. The same argument applies along any variable counts and group sizes, since \(K\to\infty\) and \(K^2=O(N)\). Thus the exponent in the upper bound is conditionally sharp for the full threshold model, even on the stated connected bipartite class.

## 5. Scope, antecedents, and source distinctions

[M] Thiago Marcilon and Murillo Inácio da Costa Silva, *Parameterized complexity of the f-Critical Set problem*, Discrete Applied Mathematics 388 (2026), 222–236, DOI 10.1016/j.dam.2026.03.040, https://arxiv.org/pdf/2511.11546v4 . Actual §5 (printed p.235) identifies the \(k^{\Theta(k^3)}\) dependence and notes only a linear-in-k exponent ETH lower bound in the previous literature. Theorem 18 is the existing FPT result; our goal is the sharp parameter exponent, not FPT membership.

[H] Zixuan He, *No polynomial kernel for reversible critical sets parameterized by seed budget*, WRS-P005017-v1, December 10, 2026, https://worldresearchstate.com/research/papers/WRS-P005017/v/1/ . The actual primary abstract gives a Small Universe Set Cover reduction to the reversible critical-set problem on connected bipartite diameter-four graphs, also bounded vertex cover in the parameter. The no-polynomial-kernel conclusion is independently antecedent and not re-claimed here. Our lower reduction uses a different anchor/clone construction and sparse-SAT grouping to achieve the quantitative exponent. The complete He paper was independently inspected: its FPT references concern the source algorithm, and it contains no ETH or quadratic parameter-exponent statement. Thus its kernel obstruction is antecedent but does not subsume the quantitative results above.

[IPZ] Russell Impagliazzo, Ramamohan Paturi, and Francis Zane, *Which problems have strongly exponential complexity?*, Journal of Computer and System Sciences 63 (2001), 512–530. The sparsification lemma is the classical route to sparse bounded-occurrence consequences of ETH.

The basic combinatorial condition (1), bounded eligible degree, connected-set enumeration and finite coverage dynamic programming use standard algorithmic tools. The specific mechanism is the simultaneous quadratic total deficit rather than branching over the cubic-sized structure, together with a matching grouped-assignment lower reduction. No claim is made about faster algorithms for small fixed thresholds, for which other parameter dependencies may prevail, and no claim is made about an unconditional ETH separation.

There is a terminology caveat concerning [M, Table 1]: the irreversible one-step problem is exactly Vector Dominating Set (an outside vertex must have at least its demand number of selected neighbors). The older paper *On Bounded-Degree Vertex Deletion parameterized by treewidth*, Discrete Applied Mathematics (2012), Corollary 1, explicitly establishes W[1]-hardness for this problem with treewidth parameter. The table's irreversible open entries therefore do not create new general treewidth questions; we do not claim this known result as ours.

## Supplementary finite diagnostic

The standalone `ReversibleCriticalDeficitDiagnostic.js` checks the exact capped-coverage dynamic program with vertex-identity colors on 6,500 deterministic seeded small graph/threshold/budget cases against exhaustive critical-set enumeration. It reports 2,518 feasible cases and exact agreement for every case. It separately exhausts 1,121 affine-hash ordered-pair collision-count checks at small prime moduli, all satisfying the proved bound. This is supplementary finite replay, not evidence substituted for the all-input proof.

Independent review of the actual current source, earlier He paper, raw recent research registries and targeted related literature found no matching quadratic parameter-exponent theorem. The ETH consequence remains expressly conditional.
