# An exact counting trichotomy for spanning subgraphs admitting homomorphisms to a fixed graph

Blake Stone — January 1, 2027

## Abstract

For each fixed finite undirected graph \(H\), consider the number of spanning edge subsets of an input simple graph \(G\) that admit a homomorphism into \(H\). This counts subgraphs, not homomorphisms. We prove a complete classification under deterministic single-query polynomial-time metric reductions: a loop or an edgeless target gives a polynomial-time formula; a loopless bipartite target with an edge gives #P-completeness; every loopless nonbipartite target gives projected-NP counting completeness. The complementary count has corresponding projected-coNP completeness. The proof for nonbipartite targets works on arbitrary cores, including non-vertex-transitive and nonprojective ones. It combines the classical Boolean primitive-positive interpretation with exponential-reliability amplification of encoding tuples: synchronized random core blowups supply constants, edge-disjoint Latin-square tests enforce clauses on majority Boolean classes, and independent finite selectors implement projected literal choices with exact dyadic probabilities. A single exact oracle result is decoded at a rational radix. The reduction is deterministic. We also characterize GapP membership exactly by NP contained in SPP for all loopless nonbipartite targets. This is the edge-subset feasibility-count analogue of the Hell–Nešetřil decision dichotomy, not a first decision or numerical homomorphism-count dichotomy.

## 1. Statement

For a fixed finite undirected graph \(H\), possibly looped, and a variable simple loopless graph \(G=(V,E)\), let
\[
 F_H(G)=\#\{A\subseteq E:(V,A)\to H\},\quad
 \overline F_H(G)=2^{|E|}-F_H(G).
 \tag{1}
\]
Here a homomorphism maps every edge to an edge, possibly a loop, and each qualifying subset is counted once irrespective of the number of maps. The classes \(\#\!\cdot\!\mathrm{NP}\) and \(\#\!\cdot\!\mathrm{coNP}\) count polynomial-length binary strings satisfying NP and coNP predicates respectively. A single-query metric reduction makes one exact counting query after polynomial-time preprocessing, and decodes its binary integer answer in polynomial time; no parsimonious claim is made.

**Theorem 1.** For every fixed \(H\):
1. If \(H\) has a loop, \(F_H(G)=2^{|E|}\). If it is nonempty edgeless, \(F_H(G)=1\). If it is empty, \(F_H(G)=1\) when \(V\) is empty and zero otherwise. Both counts are in FP.
2. If \(H\) is loopless bipartite with an edge, both counts are #P-complete under single-query polynomial-time metric reductions.
3. If \(H\) is loopless nonbipartite, \(F_H\) is \(\#\!\cdot\!\mathrm{NP}\)-complete and \(\overline F_H\) is \(\#\!\cdot\!\mathrm{coNP}\)-complete under single-query polynomial-time metric reductions.

In case 3, furthermore
\[
 F_H\in\mathrm{GapP}\iff \overline F_H\in\mathrm{GapP}
                  \iff\mathrm{NP}\subseteq\mathrm{SPP}.
 \tag{2}
\]
In particular neither count lies in #P under the standard negation of the last containment. These hardness statements are unconditional, not unconditional separations of complexity classes.

The decision analogue is Hell–Nešetřil [HN90]. Counting the *number* of homomorphisms to \(H\), e.g. the Dyer–Greenhill dichotomy, is a different problem. The function (1) counts subgraphs satisfying an existential decision predicate. Our preceding work [S] introduced a single-query exact reliability-amplification and radix method for Hamiltonian spanning-subgraph counts; its techniques and the subsequent edge-lattice GapP criterion are credited. The present proof needs new machinery because partial graph gadgets can create extra homomorphisms and the Boolean interpretation of a nonprojective graph need not have single-color representatives.

The trivial cases and membership follow directly: for a bipartite loopless target with an edge its feasibility predicate is bipartiteness, which is in P, while for every fixed target the homomorphism predicate is in NP. Guess the incidence string of the spanning subset and test the appropriate predicate. Its negative is in coNP. We now prove hardness.

## 2. The bipartite case

Every bipartite loopless \(H\) with an edge is homomorphically equivalent to \(K_2\). Write \(B(G)\) for the number of bipartite spanning subsets and \(b_j(G)\) for the number with \(j\) edges. Replace each edge of \(G\) by a length-\(t\) path with private new vertices, \(t\) odd. A retained subset of this expanded simple graph is bipartite iff the original graph restricted to fully retained paths is bipartite. Indeed incomplete paths cannot participate in a cycle, and entire paths preserve the parity of every cycle. Each incomplete path has \(2^t-1\) possible edge subsets. Thus with \(m=|E(G)|\),
\[
 B(G^{(t)})=\sum_{j=0}^m b_j(G)(2^t-1)^{m-j}.
 \tag{3}
\]
Choose odd \(t>m+2\). Since all coefficients are at most \(2^m\), one exact oracle value and ordinary radix extraction give every coefficient in polynomial time.

Reduce #Not-All-Equal 3Sat, #P-complete under many-one counting reductions [CH93]. Its clauses must have at least one true and one false literal. For each Boolean variable create two vertices representing its two complementary literals, joined by a fresh length-three path. For each clause put fresh length-three paths for all three unordered pairs of literal occurrences, with all path interiors private. If a pair has the same literal endpoint, it forms a triangle from that vertex through two new vertices and back; the graph remains simple. Distinct paths have disjoint interiors, so other repeated endpoints likewise cause no parallel edges. Let \(X\) be the resulting graph, \(s\) the number of variables, \(c\) the number of clauses.

Given binary values on the literal vertices, a length-three path attains at most three crossing edges if its endpoints differ (one choice of internal assignment) and at most two if equal (three choices). The latter assertion also holds for the triangle returning to the same endpoint. Each variable path attains its maximum three precisely when complementary literal values are respected. Each triple of clause paths attains its maximum eight precisely when the literals are not all equal, in which case two paths have different endpoints and one has equal endpoints, giving three internal assignment choices. Hence every cut of \(X\) has at most \(U=3s+8c\) crossing edges. The number of labeled binary vertex assignments attaining \(U\) is exactly \(3^c Z\) for \(Z\) the number of satisfying NAE assignments, including zero if unsatisfiable.

The maximum number of edges of a bipartite subgraph equals the maximum cut size. Every bipartite subset attaining the maximum is the entire crossing-edge set of a maximizing binary assignment (otherwise add crossing edges). Within each original connected component, the crossing edges of a maximum cut form a connected spanning graph: if a proper nonempty component of crossing edges existed, flipping its vertices would make every original boundary edge cross (none crossed before), gain at least one crossing edge by original connectedness, and lose none. This contradicts maximality. Isolated vertices are included as components. Consequently each maximum-size edge subset corresponds to exactly \(2^\kappa\) labeled binary assignments, where \(\kappa\) is the number of connected components of \(X\). It follows that
\[
                        Z=2^\kappa b_U(X)/3^c.
 \tag{4}
\]
If the upper bound \(U\) is unattainable, both sides are zero; if \(U>|E(X)|\) use coefficient zero by convention. Equation (3) provides this coefficient with a single simple-graph query and polynomial bit lengths. This establishes #P-hardness for \(B\); its complement is equivalent by subtracting from \(2^{|E|}\). This proves case 2. The older #NAE counting and MAX-CUT machinery are prior, not claimed anew.

## 3. Primitive-positive Boolean interpretation in an arbitrary nonbipartite core

Assume henceforth \(H\) loopless and nonbipartite. Replace it by its finite core \(J\), homomorphically equivalent to \(H\); every graph is homomorphic to one precisely when homomorphic to the other. Thus this changes no edge-subset predicate in (1). The core is loopless nonbipartite. Write \(h=|J|\). Its endomorphisms are automorphisms. It has no isolated vertex and no distinct \(a,b\) with \(N_J(a)\subseteq N_J(b)\), since mapping \(a\) to \(b\) and every other vertex to itself would be a noninjective endomorphism. In particular,
\[
                 \bigcap_{v\in N_J(a)} N_J(v)=\{a\}.
 \tag{5}
\]
We do not assume vertex transitivity or projectivity.

We use the known primitive-positive interpretation theorem in a specific form. A pp graph formula with constants uses adjacency, equality, singleton constants naming target vertices, existential quantification and conjunction. There exist a fixed dimension \(d\), a nonempty pp-definable domain \(D\subseteq J^d\), a surjection \(\phi:D\to\{0,1\}\), and for each signed Boolean OR clause relation \(R\) of arity \(r=2,3\) a pp formula defining exactly
\[
     \{(x^{(1)},\ldots,x^{(r)})\in D^r:
                           R(\phi(x^{(1)}),\ldots,\phi(x^{(r)}))\}.
 \tag{6}
\]
The many representatives of a Boolean value are allowed.

Here is the prior algebraic justification, not an inference from NP-hardness assuming \(P\ne NP\). Endow \(J\) with all its idempotent polymorphisms as basic algebra operations. These are precisely the edge-preserving operations preserving all named singleton relations. Its generated idempotent variety is not Taylor: Barto–Kozik [BK12, Theorem 4.2] guarantees a cyclic term of every prime arity exceeding the domain size for a finite algebra generating a Taylor variety. But choose a sufficiently large odd prime \(p>|J|\), and an odd closed walk of length \(p\) in \(J\) by adding even backtracks to an odd cycle. Its cyclic shift is coordinatewise adjacent to the original tuple, so a cyclic polymorphism would give a loop in \(J\), impossible. This is exactly [BK12, Corollary 4.16]. Taylor's projection-algebra characterization, [BK12, Theorem 1.2], then yields a two-element projection algebra in the variety. To see the finite-power form, the free algebra of this variety on two generators embeds in the term-function power indexed by the finitely many assignments of these two generators to \(J\); hence its carrier is a finite subalgebra \(D\subseteq J^d\) for some finite \(d\). Its natural algebra homomorphism onto the two-element projection algebra is surjective and is denoted \(\phi\). Every relation (6) is preserved by every idempotent polymorphism, since the induced operation on the quotient is a projection. The finite Pol–Inv theorem of Geiger and Bodnarchuk–Kalužnin–Kotov–Romov, recalled in [BK12, §1.4], then gives pp definitions for \(D\) and all (6), with singleton constants. Equivalently this is the pp-interpretation theorem stated in [BP, Theorem 1.2]. This proves the exact prior form required.

Since \(J\) is fixed, \(d,D,\phi\) and the finitely many formulas in (6) are fixed finite data. If desired they can be found by finite constant-size preprocessing: enumerate candidate pp formulas and finite domains and test all their relations and candidate surjections over \(J\), in increasing description size, until these properties hold. Existence guarantees termination independently of the input graph/formula. No efficient uniform interpretation search as \(H\) varies is claimed.

### 3.1. Normalization: no external terminal identifications

A pp formula can contain equality atoms, and identifying external ports during graph cloning would invalidate a reliability argument. We remove this obstacle explicitly. Delete any coordinate constant on all of \(D\), substituting the named value in every formula. Identify any coordinates universally equal on \(D\), keeping one representative and using the known reconstruction of removed coordinates. The domain and Boolean classes are unchanged up to this bijective re-encoding, and at least one coordinate remains. Call the new dimension \(d\). Now no coordinate is constant and no distinct positions are universally equal on \(D\).

Collapse equality classes of variables in each pp formula, substituting constants where forced. No class can identify two different coordinates within one terminal tuple, or identify a terminal coordinate with a constant: each signed OR relation has full unary Boolean projection and is required to hold for **every** representative in each participating Boolean class. No class can identify external coordinates in two different terminal tuples either. For a ternary signed OR, the Boolean projection to any pair of variables is all four pairs, so any such universally enforced coordinate equality would force both coordinate functions constant on all of \(D\). For a binary signed OR, the three allowed Boolean pairs form a connected bipartite graph on the two classes in each position. Universal equality of coordinates on those allowed pairs first makes each coordinate constant on each individual Boolean class (each class has a partner), then the three equalities between those four constants make all equal, again forcing a constant coordinate. This excludes identifications even by a chain of equality atoms. The domain formula also cannot identify distinct remaining terminal coordinates or force constants on them, by normalization.

Thus singleton and equality atoms can be removed by substitutions of constants and internal variables while all external tuple positions remain distinct graph vertices. Remove edges whose endpoints are both constants: these atoms must be true since each defining relation is nonempty, and when normalized anchors have the named colors they add no condition. No loop adjacency atom can remain, again by nonemptiness and the loopless target. Merge duplicate edge atoms. The remaining gadgets are simple graph gadgets with distinct terminal vertices and named constant anchors; internal vertices are private in each instantiation. Furthermore **every direct edge confined to one terminal tuple and/or fixed anchors is valid for every tuple of \(D\)**, by the full unary class projection and the requirement on all representatives in (6).

Boolean equality and complement of encoded tuples can be expressed respectively by two clauses \((\neg a\vee b)\wedge(a\vee\neg b)\) and \((a\vee b)\wedge(\neg a\vee\neg b)\) using the two normalized OR gadgets with separate internal vertices. Denote these composite graph formulas by \(E(x,y)\) and \(N(x,y)\). They enforce equality or complement of **Boolean classes**, not equality of arbitrary individual target colors. They use no identifications of distinct ports. This is why we do not use a primitive pp equality formula of unknown terminal-identification structure.

## 4. A reliable random core anchor

For each \(a\in J\), create a group \(T_a\) of \(L\) vertices with one distinguished anchor \(r_a\). For each edge \(ab\) of \(J\) include all \(L^2\) cross-edges between \(T_a,T_b\), and no other edges among the groups. Every occurrence of named constant \(a\) in any later gadget refers to \(r_a\). For analysis of the exact count, retain every physical edge independently with probability \(1/2\); the graph construction itself will be deterministic.

Put \(\epsilon=1/(16h)\), \(q=\lceil\epsilon L\rceil\). Consider the event that between every adjacent pair of groups every pair of \(q\)-subsets has a retained edge, and every vertex has at least \(L/4\) neighbors in every adjacent group. The failure bound is
\[
        |E(J)|2^{2L-q^2}+2|E(J)|L e^{-L/16}
                        \le C_J e^{-c_J L}
 \tag{7}
\]
for effective positive constants and all sufficiently large \(L\), by union bounds and the usual Chernoff half-mean bound in the second term (mean \(L/2\)). The first term uses at most \(2^{2L}\) pairs of subsets.

Take any homomorphism of the retained anchor graph to \(J\) on this event. In each group \(T_a\) choose a most frequent image \(f(a)\), attained at least \(L/h\ge q\) times for large \(L\). The retained-edge property forces \(f(a)f(b)\in E(J)\) for every edge \(ab\). Hence \(f\) is an endomorphism, therefore an automorphism. For any alternate color \(b'\ne f(a)\), property (5) supplies a neighbor \(w\) of \(a\) with \(b'\) not adjacent to \(f(w)\). Since \(T_w\) has a dominant class of size at least \(q\), there cannot be \(q\) vertices of color \(b'\) in \(T_a\). Thus the total number of nondominant vertices in any group is less than \((h-1)q<L/8\) for large \(L\). Any individual alternate-color vertex in \(T_a\) has at least \(L/4\) neighbors in \(T_w\), some of the dominant color \(f(w)\), contradiction. All groups are therefore monochromatic with images \(f(a)\). Composing the entire homomorphism with \(f^{-1}\), the anchors may be treated as exactly their named colors.

Conversely assigning all vertices of \(T_a\) color \(a\) works in the full anchor graph and all its retained subsets. Unlike a universal equality gadget, this construction need not allow a distinguished port to have arbitrary colors across different automorphism orbits. We use it **only to synchronize constants** and do not assert any stronger equality property.

## 5. Amplify Boolean variables and clauses

Take a CNF formula with \(k\) distinguished Boolean variables and the rest existential, whose projected satisfying-assignment count is to be found. This projected count is \(\#\!\cdot\!\mathrm{NP}\)-complete under parsimonious reductions: encode the polynomial-time verifier and its witness and gate variables in CNF with the counted variables distinguished. Drop tautological clauses, reduce repeated literals, and replace a unit clause \(l\) by \((l\vee z)\wedge(l\vee\neg z)\) with a fresh existential variable. An empty clause is decided directly; if \(k=0\), add one distinguished Boolean variable constrained true. Thus we may take \(k\ge1\), all clauses of arity two or three, and distinct variables in each clause. Unused variables are allowed. Write \(n,m\) for the numbers of variables and clauses after preprocessing.

For each Boolean variable \(v\) create \(L\) disjoint \(d\)-vertex tuple copies \(x_{v,i}\), \(1\le i\le L\). At each copy put a private domain gadget for \(D\), and also all direct edges confined to a single terminal tuple and constant anchors that occur in any terminal position of the finitely many normalized clauses and composite \(E,N\) formulas. Those additional edges hold for all \(D\) tuples by Section 3.1. Duplicate edges are a single physical edge. All edges confined to anchors alone were removed. Call a tuple copy **certified** if its entire domain gadget and these intra-tuple/anchor edges are retained. At most a fixed number \(b_D\) of edges are used, so certification probability is at least \(p_D=2^{-b_D}>0\). Distinct certification sets are edge-disjoint, even though the anchors are shared vertices. By Chernoff the probability any variable has fewer than \(p_D L/2\) certified copies is at most
\[
                              n e^{-p_D L/8}.
 \tag{8}
\]
Given any homomorphism on the good anchor event, certified copies lie in \(D\). A most frequent Boolean class among each variable's certified tuples is represented by at least \(q_D=\lfloor p_D L/4\rfloor\) copies when (8)'s good event holds; for large \(L\), \(q_D\ge p_D L/8>0\).

For each clause of arity two or three, instantiate its normalized signed-OR graph gadget for **every** choice of one tuple copy of each of its variables. All clause-internal vertices are private to that instantiation. Direct edges confined to one tuple and anchors were already included in certifications; if direct edges between distinct tuple ports occur in multiple instantiations include each physical edge only once. Call an instantiation intact outside its certified port edges if every other edge of the gadget is retained. Each uses at most a fixed number \(b_C\) of such edges, and has probability at least \(p_C=2^{-b_C}>0\) to be intact. We do not assert independence across all instantiations.

For each clause require the following event: whenever \(q_D\) copy indices are selected from each of its variable groups, at least one instantiation among the selected combinations is intact outside its certified port edges. For fixed selections one can find \(q_D^2\) instantiations whose remaining physical-edge sets are pairwise disjoint. For arity two take all pairs. For arity three index each selected set by \(0,\ldots,q_D-1\) and take the triples
\[
                         (i,j,i+j\bmod q_D).
 \tag{9}
\]
Every pair of indices from two distinct groups then appears exactly once. A direct cross-port edge appears in at most one chosen gadget, while all edges involving an internal vertex are private to their gadget and intra-port/anchor edges were excluded. This proves the asserted disjointness even in the presence of shared direct edges in other, unselected instantiations. Thus the chance no intact instantiation exists for a fixed selection is at most \((1-p_C)^{q_D^2}\). There are at most \(2^{3L}\) selections per clause. The probability some clause fails the uniform event is at most
\[
                      m\,2^{3L} e^{-p_Cq_D^2}
                               \le m e^{-c_C L^2}
 \tag{10}
\]
for all sufficiently large \(L\), with effective \(c_C>0\) (e.g. \(p_Cp_D^2/128\) after absorbing \(3L\log2\) by a fixed threshold).

On the good events of Sections 4–5, every homomorphism of the retained graph induces a satisfying Boolean assignment by choosing a majority class among the certified tuple copies of each variable. If a clause were false for those classes, take \(q_D\) certified copies of the chosen class in each of its variable groups. By (10) some clause gadget on these copies is intact outside the already retained certified-port edges. The full formula (6) is enforced, a contradiction. Necessity holds simultaneously for all candidate colorings of the retained graph, not merely a random coloring.

Conversely every satisfying assignment extends to a coloring of the full graph constructed so far: choose any domain representative of its value at every tuple copy, extend all private domain and clause gadgets using (6), and use the named colors on anchors. All shared intra-port/anchor edges hold for these representations. This coloring works for every retained subset. We now add independent selector restrictions to the Boolean assignment without needing to fix a unique domain representative per class.

## 6. A literal selector with an exact independent state

Fix a representative \(u\in D\) with \(\phi(u)=1\). A selector has one private \(d\)-vertex tuple \(y\), shared among its later links but disjoint from every other selector and main tuple. Consider the graph formula
\[
                        D(z)\wedge D(y)\wedge E(z,y),
 \tag{11}
\]
where \(z\) is another tuple, and all formula-internal vertices are private. Define the **local selector edge set** on \(y\) and anchors as the union of:
- all direct edges of (11) confined to \(y\) and anchors, after the normalization (no anchor-only edges);
- all edges from each \(y_i\) to the anchor of every neighbor of the fixed target color \(u_i\).

The latter pin edges force \(y_i=u_i\) when all retained, by (5). Merge duplicates. The count \(b_0\) of these edges is fixed, and they are disjoint from the corresponding edges of all other selectors.

For a retained local state \(S\), define \(\mathcal A(S)\subseteq\{0,1\}\) as follows. In (11) keep **all** edges except the local-selector edges on \(y\) and anchors, which are kept precisely according to \(S\); also include the pin edges retained in \(S\). The constants have their named colors. Take the set of values \(\phi(z)\) for feasible assignments of this fixed-size graph. The full domain formula \(D(z)\) has no \(y\), hence \(z\in D\). The set \(\mathcal A(S)\) always contains 1, since choosing \(y=z=u\) extends even with all pin edges. For the full local state, pins force \(y=u\) and full \(E(z,y)\) forces class 1. For the empty local state, any representative of either class chosen as \(y=z\) extends the unpinned formula, hence its retained subset with all local edges absent. Thus
\[
         \mathcal A(S)\in\{\{1\},\{0,1\}\},\qquad
         \mathcal A(S_{\rm full})=\{1\},\
         \mathcal A(\varnothing)=\{0,1\}.
 \tag{12}
\]
Call the first state active, the second inactive. The exact inactive probability under fair independent retention of the local edges is a dyadic number
\[
               z_* = a_*/b_*,\qquad
               b_*=2^{s_*},\ s_*\ge1,\quad a_*\text{ odd},\
                         0<a_*<b_*,
 \tag{13}
\]
in lowest terms. Compute this constant by enumerating every local subset and possible assignment of (11); its strict bounds follow from (12). This does not depend on any Boolean input formula. A partially retained selector may allow \(y\) outside \(D\) or many target colors; we do not assume that partial gadgets act as a single edge. The test (11) explicitly handles their feasibility and uses the **fully enforced domain of \(z\)**.

### 6.1. Reliable link to an arbitrary main tuple representative

A selector is positive or negative for a designated distinguished variable. For each main tuple copy \(x\) of that variable attach the following link:
\[
     E(x,z)\wedge D(z)\wedge D(y)\wedge E(z,y)
                          \quad\hbox{(positive)};
 \tag{14}
\]
for a negative selector replace the first formula by \(N(x,z)\). The intermediate tuple \(z\) is **fresh per link**, and all domain/relation-internal vertices of every link are private. The tuple \(y\) is shared only within that selector. Include the already specified selector-local edges and already specified intra-\(x\)/anchor certification edges as shared physical edges. Both signs have exactly the same shared local-selector edge set, since the \(z,y\) section is (11) in both, and the first relation mentions only \(x,z\). There is no direct edge from \(x\) to \(y\), and no equality-atom port identification: the normalized composite OR gadgets from Section 3.1 give distinct \(x,z,y\) port vertices and private internal vertices. Therefore every remaining link edge has at least one private vertex. For each selector-main-copy pair put \(R\) links of its sign, each with independently fresh intermediate tuple and internal vertices. The remaining-edge sets of those \(R\) links are disjoint, even though they share \(x,y\) and anchors.

Each individual link has at most a fixed \(b_L\) remaining edges, and probability at least \(p_L=2^{-b_L}>0\) of being intact outside the shared certification and selector-local edges. A union bound over all pairs gives failure probability
\[
                         S_{\rm tot}L e^{-p_L R},
 \tag{15}
\]
where \(S_{\rm tot}\) is the number of selectors, for the event that every selector-main-copy pair has at least one intact link. Only independence of the \(R\) disjoint physical-edge sets within each pair was used.

**Necessity.** On the good anchor and link events, take any certified main copy \(x\) in an actual homomorphism. An intact link has its full first Boolean class relation retained, because the shared \(x\) edges are certified and all its other edges are intact. Its second part is exactly (11) with the actual local state \(S\), so \(\phi(z)\in\mathcal A(S)\). For an active selector this equals 1. Thus every certified copy of the variable, including its selected majority class, is true for an active positive selector and false for an active negative selector. No additional constraint is needed in the necessity statement for inactive selectors.

**Sufficiency.** Given a satisfying source assignment respecting all active selectors, choose any domain representative of its Boolean value for all main copies, and extend the full anchor, certification and clause graph as in Section 5. For each selector its required intermediate class is the variable's value for positive or its complement for negative. It belongs to \(\mathcal A(S)\) by (12) and the assumed active restrictions. Choose one witness of (11) with this class, including its colors of \(y,z\) and private auxiliary vertices. Color the shared \(y\) by those values, and in each independent private link copy the witness for (11), using a fresh \(z\) of the selected representative. The full first relation in (14) holds for **every** representative \(x\) of its correct Boolean class, by (6) and the composite two-clause definition. Extend its private auxiliary vertices independently. All shared \(y\) edges that actually exist in the retained selector state are satisfied by the witness; the \(x\) shared edges are satisfied by the main representative. Hence every retained edge of every link is satisfied, even if some of those links are not intact. This sufficiency implication needs no good event. The existential witness for a selector is shared only through its own \(y\), never through the fresh \(z\) of another link. In particular conflicting partial selector gadgets on different representative tuples are not silently assumed compatible.

The use of the intermediate \(z\) is essential: it isolates the local \(y\)-dependent partial graph from the representative of \(x\). Direct \(x\)–\(y\) edges or identified terminal coordinates could make repeated links dependent; the normalization and the separated composition eliminate both.

## 7. Recover projected counts with one unweighted graph query

For each of the two literal choices of each of the \(k\) distinguished variables, instantiate \(K\) selectors of that sign. All are independent in their local retained-edge states: these edge sets are disjoint, even though anchors are shared vertices. Say a literal is forced if at least one of its own \(K\) selectors is active, otherwise unforced. The independent unforced probability is
\[
                  z=z_*^K=(a_*/b_*)^K.
 \tag{16}
\]
There are \(M=2k\) choices. For a set \(T\) of forced literals let \(g(T)=1\) if the CNF has some satisfying completion respecting every chosen literal, and zero otherwise. If \(|T|=k\) and \(g(T)=1\), precisely one literal per variable was forced: both opposite literals cannot be respected, and if any variable were unforced then by cardinality another would have both. Conversely a projected satisfying assignment determines exactly one such size-\(k\) set. Thus the desired projected count is
\[
                     Z(F)=\sum_{|T|=k}g(T).
 \tag{17}
\]
Set \(b_j=\sum_{T:M-|T|=j}g(T)\). The independent literal experiment has feasibility probability
\[
 P(z)=\sum_{j=0}^M b_j z^j(1-z)^{M-j}
       =\sum_{i=0}^M c_i z^i,\quad
 c_i=\sum_{j\le i}(-1)^{i-j}{M-j\choose i-j} b_j .
 \tag{18}
\]
Then \(Z(F)=b_k\), the transform has diagonal one, and
\[
           |c_i|\le {M\choose i}2^i\le 3^M
 \tag{19}
\]
by \(0\le b_j\le {M\choose j}\). All arithmetic is integral.

Construct the full graph of Sections 4–6 with \(L,R\) chosen below (there are \(MK\) selectors). Write \(p\) for the probability that a uniformly random edge subset admits a homomorphism to \(J\). This is the exact integer oracle answer \(F_H(G_{\rm new})\) divided by \(2^{|E(G_{\rm new})|}\). By Sections 5 and 6, on the intersection of the good anchor, certification, clause-intact, and link events, the graph feasibility indicator equals \(g(T)\). Outside that event their absolute difference is at most one. The local selector states have their exact independent law (16) **unconditionally**, since the states are functions of disjoint sets of retained physical edges. We do not condition their distribution on the good events. Taking expectations and using (7),(8),(10),(15) gives the deterministic approximation
\[
          |p-P(z)|\le C_Je^{-c_JL}+n e^{-p_D L/8}
                    +m\,2^{3L}e^{-p_Cq_D^2}+MKL e^{-p_LR}.
 \tag{20}
\]
Independence of all global events is unnecessary. The uniform bound (20) controls an exact count, not a sampling estimate.

### 7.1. Exact rational radix and polynomial precision

Take \(K=4M+4\), \(A=a_*^K\), \(B=b_*^K=2^{s_*K}\). Thus \(z=A/B\), \(\gcd(A,B)=1\), \(0<A<B\), and \(B>2\cdot3^M\). Make
\[
                             |p-P(z)|<\tfrac14 B^{-M}.
 \tag{21}
\]
This is achieved with polynomial block and link sizes. All constants in (20), \(p_D,p_C,p_L,c_J,C_J\), and the lower thresholds required in Sections 4–5 depend only on fixed \(H\) and its interpretation, and are effective. Choose integer
\[
 L=C_H(s_*KM+n+m+MK+1),\qquad
 R=C'_H(s_*KM+MK+L+1)
 \tag{22}
\]
where \(C_H,C'_H\) are sufficiently large fixed positive integers. For example choose positive rational lower bounds to the positive exponential-rate constants and an integral upper bound to \(C_J\); take \(C_H\) large enough that the first two terms of (20) are \(<B^{-M}/16\), using \(\log n\le n\), \(\log2<1\), and that the fixed large-\(L\) thresholds hold. The third term is then at most \(m e^{-c_C L^2}\) by (10); enlarge \(C_H\) to make it \(<B^{-M}/16\) using the same inequalities. The final term is \(<B^{-M}/16\) by choosing \(C'_H\) large enough since \(MKL\le e^{MK+L}\). These choices follow from explicit elementary inequalities, are independent of the input formula except through (22), and can be made by predetermined rational bounds; no numerical real-precision assumptions are used. If \(m=0\) omit the clause term. This gives (21).

Round the exact rational \(B^M p\) to the nearest integer, obtaining exactly
\[
                 J_0=B^M P(A/B)=\sum_{i=0}^M c_i A^i B^{M-i}.
 \tag{23}
\]
The highest coefficient is recovered by reducing modulo \(B\) and multiplying by the inverse of \(A^M\) modulo \(B\). This inverse exists since \(A\) is odd and \(B\) a power of two. Take the unique representative in \([-B/2,B/2)\), which is exactly \(c_M\) by (19); subtract \(c_M A^M\) and divide by \(B\). Continue recursively for the lower coefficients. Negative coefficients and intermediates are allowed. The same proof works with \(\gcd(A,B)=1\) generally; the dyadic form ensures that condition automatically. This is the rational extension of balanced-radix decoding from [S]. Then invert the triangular binomial transform (18), recovering \(b_k=Z(F)\).

The entire graph is simple and of polynomial size for fixed \(H\). It has \(hL\) anchor vertices, \(O_H(L^2)\) anchor edges, \(O_H(nL)\) vertices/edges in certifications, \(O_H(mL^3)\) clause gadget size (arity at most three), \(O_H(MK)\) selector-local size and \(O_H(MKLR)\) links. Every gadget has fixed finite size. All direct intra-port edges and duplicate cross-port edges are a single physical edge, private vertices are fresh, and the normalization eliminates loops and unwanted external equalities. No graph edge weights, specified retention probabilities or subset promises are supplied to the oracle: every ordinary subset is counted on exactly the same terms.

The integers \(F_H(G_{\rm new})\) and \(2^{|E(G_{\rm new})|}\) have polynomial bit length. So do (23) and all coefficient-decoding intermediates, bounded by \(O(M\log B+M+\log(M+1))\) bits up to a fixed constant. The complete construction, exact rational rounding, modular inverse computations, coefficient extraction, and triangular inversion are polynomial-time integer computations. Thus we have a deterministic single-query metric reduction from projected SAT counting, with no random sampling in the computation. The retained-subgraph model is used only to prove a rigorous deterministic error guarantee for the rational derived from the exact oracle answer.

Together with membership, this proves completeness for \(F_H\). For a \(\#\!\cdot\!\mathrm{coNP}\) function complement its predicate, reduce the resulting NP-predicate count by the preceding construction, and use a query to \(\overline F_H\) at the same graph, subtracting from \(2^{|E|}\) before decoding. Subtract the recovered projected count from the known total number of polynomial-length witness strings. This is again a single-query metric reduction. This establishes the full Theorem 1. \(\square\)

## 8. GapP criterion, source comparison, and scope

Let \(\chi_H(G)=\mathbf1[G\to H]\). Ordinary Möbius inversion on edge subsets with all vertices fixed gives
\[
 F_H(V,E)=\sum_{A\subseteq E}\chi_H(V,A),\qquad
 \chi_H(V,E)=\sum_{A\subseteq E}(-1)^{|E|-|A|}F_H(V,A).
 \tag{24}
\]
GapP is closed under signed sums indexed by polynomial-length strings and under subtraction. Therefore \(F_H\in\mathrm{GapP}\) iff \(\chi_H\in\mathrm{GapP}\), and replacing \(F_H\) by its complement gives the same condition. When \(H\) is loopless nonbipartite the decision predicate is NP-complete by Hell–Nešetřil; for a zero-one characteristic function, GapP membership is exactly SPP membership of its language. Closure of SPP under polynomial-time many-one reductions gives (2). This is the edge-lattice argument as in [S, §7] and the induced analogue of [PZ26, Theorem 5.2]. We do not claim GapP closure under the rational-radix decoder, and if NP is contained in SPP the equivalence does not additionally assert #P membership.

In particular every fixed proper \(q\)-colorability predicate with \(q\ge3\) falls in the projected-complete case, the bipartite case is #P-complete and \(q=1\) gives the constant count. Every fixed odd-cycle target, and every nonbipartite nonprojective graph core, is also covered. No arbitrary-color equality indicator or uniform-in-\(H\) algorithm is asserted. The core anchoring argument synchronizes constants only; the variable objects may be high-dimensional, nonunique encodings. The count is not the number of homomorphisms or the number of proper colorings, nor a prescribed-size vertex-induced subgraph count.

## References

[HN90] Pavol Hell and Jaroslav Nešetřil, *On the complexity of H-coloring*, J. Combin. Theory B 48 (1990), 92–110, https://doi.org/10.1016/0095-8956(90)90132-J . Decision dichotomy explicitly prior.

[BK12] Libor Barto and Marcin Kozik, *Absorbing Subalgebras, Cyclic Terms, and the Constraint Satisfaction Problem*, Logical Methods in Computer Science 8(1:7), 2012, https://lmcs.episciences.org/673/pdf . Actual Theorem 1.2 (Taylor's characterization by absence of two-element projection algebra), §1.4 (finite Pol–Inv theorem), Theorem 4.2 (cyclic term at large prime arity) and Corollary 4.16 (odd closed-walk argument) establish the prior algebraic input. We reconstruct the exact finite-power Boolean interpretation for (6), not a conjectural implication from decision hardness.

[BP] Libor Barto and Michael Pinsker, *Topology is irrelevant (in a dichotomy conjecture for infinite domain constraint satisfaction problems)*, arXiv:1909.06201, actual text https://www.dmg.tuwien.ac.at/pinsker/papers/topologyirrelevant/pinsker_topologyirrelevant.pdf ; Theorem 1.2 records the finite all-constants stabilizer clone-to-projections equivalence with pp interpretation of all finite structures. We need only the finite statement.

[CH93] Nadia Creignou and Miki Hermann, *On #P-completeness of some counting problems*, INRIA Research Report 2144, 1993, https://www.lix.polytechnique.fr/~hermann/publications/satcount.pdf . Prior #Not-All-Equal 3Sat #P completeness under counting reductions. [CH96] *Complexity of generalized satisfiability counting problems*, Inf. Comput. 125 (1996), 1–12, https://doi.org/10.1006/inco.1996.0016 , the wider Boolean counting dichotomy.

[S] Blake Stone, *Hamiltonian spanning-subgraph counting is projected-counting complete even on simple bipartite graphs*, January 1, 2027. Preceding manuscript, specifically exact reliability amplification, balanced radix and edge-lattice GapP equivalence. [Immutable published manuscript](https://github.com/blakestone-x/math/blob/a6297726a4e217f710d4aad08c4ee9ff16d029fd/Theoretical-Computer-Science/Pak-GruneWulf-HamiltonianSpanningSubgraphs-ExactProjectedCountingCompleteness-Bipartite-20270101/paper.md). The present proof extends that mechanism to all graph targets with pp tuple interpretations, robust synchronized anchors, Latin-square clause tests and finite dyadic selectors.

[PZ26] Igor Pak and Sylvester W. Zhang, *Computational complexity of counting I. Groups, graphs and orbits*, arXiv:2612.26025v1, https://arxiv.org/html/2612.26025v1 , §5.3 Theorem 5.2 and Remark 5.3. Their theorem is about induced Hamiltonian subgraphs, not (1); the projected counting and inclusion-exclusion scope is credited.

[D15] Markus Dod, *Domination in graphs with application to network reliability*, PhD thesis, TU Bergakademie Freiberg, 2015, https://d-nb.info/1220912212/34 , §7.3, pp.119–120, Theorem 7.30. Defines the bipartite subgraph polynomial and its Möbius inversion; this is direct antecedent for the bipartite-subgraph counting object. The theorem does not supply the present #P-hardness reduction.

Classical numerical homomorphism-counting dichotomies (e.g. Dyer–Greenhill) and parameterized induced-subgraph counting have distinct counting objects. Broad targeted current, historical, own-repository and raw WRS/AIRR searches for spanning H-colorable subgraphs, graph homomorphism reliability, edge-subset colorability counts and relevant author/source terms found no matching full classification. The classification is only for the existential edge-subset feasibility predicate. Independent mathematical reconstruction and scoped current/primary/own/raw priority checks found no gap or matching full classification.
