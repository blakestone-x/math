# Fixed-size degree-preserving switch reachability in simple uniform hypergraphs is PSPACE-complete

January 2, 2027. A complexity consequence of the new exact degree-fiber universality construction. The previously answered question of existence of a universal bounded switch size is explicitly credited to He [H]; the present theorem concerns the computational complexity of reachability between two specified realizations under a fixed local move rule.

## 1. Result and move conventions

Fix an integer \(k\ge3\). The input consists of two simple \(k\)-uniform hypergraphs \(E_0,E_1\) on the same explicitly labeled vertex set, with exactly equal degree vectors. An \(r\)-switch replaces \(r\) distinct present edges by \(r\) distinct previously absent edges, preserving the degree of each vertex. Edges shared by the states before and after the move are not counted in its size. Every intermediate state is simple. The matching-switch variant requires that the deleted edges are pairwise disjoint and the added edges are pairwise disjoint. Another convention bounds the number of vertices affected by any change in their incident edge sets.

**Theorem.** For every fixed \(k\ge3\), degree-preserving switch reachability is PSPACE-complete for the fixed switch size
\[
                             T_k=30(k+1).                           \tag{1}
\]
This holds in each of the following settings:

* every move replaces exactly \(T_k\) edges, or every move replaces at most \(T_k\) edges;
* either ordinary switches or the matching-switch variants just defined;
* arbitrary simple \(k\)-uniform hypergraphs even with all positive pairwise distinct degrees, or prescribed \(k\)-partite simple \(k\)-uniform hypergraphs with distinct positive degrees inside each part (all states must be transversal hypergraphs);
* for the corresponding bounded-affected-vertex convention with budget \(kT_k\), rather than counting deleted edges.

The result also holds for the exact switch size \(30M\) for every fixed integer \(M>k\). For every fixed integer
\[
                       Q\ge30(k+1),                          \tag{2}
\]
the at-most-\(Q\) variants are PSPACE-complete, as are the at-most-\(kQ\) affected-vertex variants. We make no claim about minimum hardness thresholds or the smaller fixed switch sizes.

In fact the reduction realizes an exact graph isomorphism between the reconfiguration graph of a given four-list-coloring instance of maximum degree four and the entire degree fiber with its chosen switch adjacency. It introduces no extraneous states or paths. This is distinct from an existence obstruction to bounded switches, already supplied by He [H], and from previous work about sampling or connectivity in unrestricted degree fibers.

## 2. Imported degree-fiber theorem and the extra matching-distance fact

We use exactly the companion theorem [P], independently audited. This states that for any positive exact-one three-variable formula \(\mathcal F\) with distinct variables in each clause, and with each variable \(i\) occurring \(r_i\ge1\) times, and any integer repetition \(M>k\), there is a deterministic construction of a simple \(k\)-uniform degree fiber whose states correspond bijectively to all satisfying assignments \(x\) of \(\mathcal F\). The construction uses integer kernel weights and row-stars of an incidence system with a cyclic bipartite \((k-1)\)-regular core for each variable and repeated complementary triple columns for each clause. Every state has the same fixed family of positive-weight edges; for each variable it contains exactly the \(Mr_i\) left row-stars or exactly the \(Mr_i\) right row-stars according to its Boolean value. All these special stars are distinct. All final degrees are positive and distinct. The same is true of the prescribed-partite version within parts, with one part per backbone shift and the final part containing the clause columns. The edge-distance identity for corresponding state sets \(E(x),E(y)\) is
\[
              |E(x)\setminus E(y)|=|E(y)\setminus E(x)|
                            =M\sum_{i:x_i\ne y_i}r_i.               \tag{3}
\]
The proof of that result is not repeated here. It uses the arbitrary-formula small-support rowspace lemma of [P, §4], the exact weights, and the saturation step due to the classical sources credited there. It is polynomial-time constructible for fixed \(k,M\).

We first extract a useful stronger fact about those very fibers. For two satisfying assignments \(x,y\), any backbone pair column of a variable not changed by the transition is unaffected, and every backbone pair column of a changed variable belongs to exactly one removed row-star and one added row-star: each assignment selects exactly one endpoint of that pair, and changing the variable interchanges these endpoints. For a positive triple column of any clause, each assignment selects exactly one of its three row-stars. If the selected one is unchanged, the column is unaffected by deletions or additions. Otherwise exactly one selected star is removed and exactly one is added. For the complementary triple column, the same conclusion holds: the selected pair of row-stars is the complement of the positive selected singleton, so replacing the singleton interchanges exactly one member of the complementary selected pair. This argument is independent of the repetition index.

All changed edges are row-stars from the fixed encoding. Therefore every vertex (column) in the symmetric-difference support is in exactly one deleted edge and one added edge; no other vertex is touched. In particular the exclusive edge families are matchings, on precisely the same vertex support. Since each edge has size \(k\), the number of affected vertices is exactly
\[
                              k\,|E(x)\setminus E(y)|.              \tag{4}
\]
This does not assert that all the edges in a realization form a matching; only the deleted and added families in the difference of any two states do. It proves that the matching-switch and affected-vertex interpretations agree with the edge-count threshold on all the special fibers constructed by [P]. Conversely any degree-preserving step between these states has to change all the exclusive edges, so it cannot evade either budget by a different description of the move.

## 3. A parsimonious and distance-exact positive exact-one code for list colorings

Let \(G\) be a simple graph of maximum degree at most four, equipped with arbitrary lists \(L(v)\subseteq\{1,2,3,4\}\). A valid list coloring assigns \(c(v)\in L(v)\) and has different colors on adjacent vertices. We encode this set of colorings by a positive exact-one formula with a precise occurrence-distance property. All clauses contain exactly three distinct Boolean variables. A repeated clause is counted as another occurrence in the metric, though naturally it does not change the set of satisfying assignments.

Start with a forced-zero gadget, on six fresh variables \(a,b,z,d,e,f\), using the four clauses
\[
                        (a,b,z),\ (a,b,d),\ (z,d,e),\ (a,e,f).
                                                                    \tag{5}
\]
As in [P], the first two give \(z=d\), the third gives \(z=d=0,e=1\), the fourth gives \(a=f=0\), and the first gives \(b=1\). It has precisely one satisfying assignment. In every satisfying extension of any of the formulas here, \(z=0,e=1\) are fixed.

### 3.1. Color variables and the three pairings

For each vertex \(v\), create four Boolean variables \(x_{v,c}\), \(1\le c\le4\), representing the chosen color. There are exactly three unordered partitions of the four colors into two unordered pairs:
\[
                12|34,\qquad13|24,\qquad14|23.
\]
For each of these three pairings separately, say \(\{a_1,a_2\}|\{b_1,b_2\}\), create two fresh variables \(u,v'\) local to that vertex and pairing, and impose
\[
            (x_{v,a_1},x_{v,a_2},u),\quad
            (x_{v,b_1},x_{v,b_2},v'),\quad (u,v',z).                \tag{6}
\]
Since \(z=0\), the third clause requires \(u+v'=1\); hence exactly one of the four color indicators equals 1, by summing the first two. Conversely for any one-hot color choice the variables \(u,v'\) are determined and satisfy the three clauses: each is the complement of the sum of the two indicators in its pair. Thus all three pairing gadgets hold, with unique auxiliary values, exactly on the same four color choices.

For a forbidden color \(c\notin L(v)\), add the clause \((x_{v,c},e,z)\). Because \(e=1,z=0\), it pins that color indicator to zero and has no further auxiliary variables. Thus exactly the allowed color choices survive. In a transition between two valid assignments no forbidden color indicator can change, so these extra occurrences never contribute to its change distance.

### 3.2. Edge inequalities and balancing multiplicities

For each graph edge \(vw\) and each color \(c\), introduce one new Boolean slack \(s_{vw,c}\) and the clause
\[
                         (x_{v,c},x_{w,c},s_{vw,c}).                 \tag{7}
\]
It requires not both indicators one, and if this is satisfied the slack is uniquely \(1-x_{v,c}-x_{w,c}\). Thus these clauses exactly enforce proper list colorings.

For each vertex \(v\) of degree \(\delta_v\le4\) and each color \(c\), if \(\delta_v<4\), introduce a new Boolean variable \(q_{v,c}\) and repeat the clause
\[
                           (x_{v,c},z,q_{v,c})                       \tag{8}
\]
exactly \(4-\delta_v\) times. The same new variable appears in all of these copies. It is uniquely \(q_{v,c}=1-x_{v,c}\), so the repetitions change no logical constraint; their purpose is to balance occurrence weights. When \(\delta_v=4\), omit this variable and all its clauses, so there is no unused variable.

All aux variables in the three pairings and the slacks are fresh and distinct, and vertices of the graph are distinct on each edge. The forced gadget variables are fresh and occur. The construction uses only positive exact-one triples of distinct variables, with every named variable occurring at least once. Indeed all four color indicators occur in (6), even if forbidden or if the vertex is isolated. Each list coloring extends uniquely: the forced gadget is fixed, pairing slacks and edge slacks given as above, and complement variables specified by (8). Conversely all satisfying assignments recover a list coloring by the one-hot choices and edge/list clauses. The number of clauses is linear in the graph size here since the degree bound and list size are fixed.

### 3.3. Exact occurrence distance

For satisfying assignments \(X,Y\) define their occurrence-weighted Hamming distance by
\[
                            D(X,Y)=\sum_{\xi:X_\xi\ne Y_\xi}r_\xi,  \tag{9}
\]
where \(\xi\) ranges over all Boolean variables in our formula and \(r_\xi\) counts its occurrences with multiplicity.

Suppose the list colorings differ at exactly one vertex \(v\), from allowed color \(c\) to a distinct allowed color \(c'\). Exactly two color indicators change at \(v\), and none elsewhere. For each changed indicator \(x_{v,c}\), its occurrences outside (8) consist of one per pairing (three total) and one per incident edge (exactly \(\delta_v\)); it is allowed, hence has no forbidden-color occurrence. Under (8) it has \(4-\delta_v\) more occurrences and its complement \(q_{v,c}\), if present, has \(4-\delta_v\) occurrences and also changes. Consequently each changed indicator and its possibly present complement contribute exactly
\[
                     (3+\delta_v)+2(4-\delta_v)=11-\delta_v        \tag{10}
\]
to (9). This formula holds also when \(\delta_v=4\), since the complement is then omitted and the corresponding term is zero.

For the pairing auxiliaries in (6), each of the two variables occurs twice. Two distinct colors are in the same pair in exactly one of the three pairings and in opposite pairs in exactly two. In the first pairing the two sums are unchanged, so neither auxiliary flips. In each of the latter two all two auxiliary bits flip, since the single occupied pair changes. There are exactly four changed auxiliary variables, each of occurrence weight 2, contributing 8 to (9).

For each edge incident with \(v\), the neighbor's color is neither \(c\) nor \(c'\), because both endpoint colorings are proper and the neighbor does not change. In (7) the slacks for colors \(c,c'\) flip, and those for the other colors do not. These are distinct auxiliary variables each occurring once, contributing exactly \(2\delta_v\). No other variable changes, including the entire forced gadget.

Summing (10) for the two changed color indicators and the other contributions, every legal single-vertex recoloring has exact occurrence distance
\[
                          2(11-\delta_v)+8+2\delta_v=30.            \tag{11}
\]
For colorings differing at two or more vertices, each such vertex has exactly two changed color indicators and associated complements, each pair's contribution (10) at least \(7\). This gives at least \(4\cdot7=28\) before counting pairing auxiliaries. But the pairing auxiliaries also contribute exactly 8 at each changed vertex, independent of changes at other vertices, since (6) is local. Consequently at least two changed vertices have distance at least
\[
                              2(2\cdot 7+8)=44.                    \tag{12}
\]
There may be additional changed slack variables from (7), but their contributions are nonnegative. Equations (11)–(12) are the exact gap needed: one recoloring always costs 30, any change of two or more colors at different vertices costs at least 44. No assertion of an exact distance formula for simultaneous recolorings is needed.

## 4. Fixed threshold and PSPACE-hardness

The precise occurrence accounting in (11) gives the switch size and (12) separates this threshold. For clarity the thresholds are
\[
 T_k=30(k+1),\qquad
 T=30M\ (M>k),\qquad
 Q\ge30(k+1).                                                  \tag{13}
\]
We prove these exact constants in what follows.

Apply [P] to this formula with repetition \(M>k\). Its entire degree fiber is in exact bijection with the list colorings of \(G\); all satisfying assignments are their unique extensions. By (3),(11),(12), a degree-preserving move of exactly \(30M\), or of at most \(30M\) edges, occurs between two distinct complete states exactly when the associated list colorings differ at precisely one vertex. In fact replacing just the exclusive edges is such a move, with no shared edge counted or intermediate invalid state. There is no other possible state in the degree fiber. Thus the directed or undirected adjacency conventions (switches and recolorings are reversible) give the same undirected reconfiguration graph up to the explicit bijection. By (4), the correspondence is unchanged if one requires the removed/added families to be matchings or bounds the number of affected vertices by \(30kM\). The same proof works with the prescribed-partite fiber, with degrees distinct within parts and no other admissible states. The construction is polynomial time for every fixed \(k,M\).

For any fixed \(Q\) such that \(30M\le Q<44M\), exactly the same graph isomorphism holds for moves of at most \(Q\) edges, or at most \(kQ\) affected vertices. For the full range of fixed \(Q\) in (13), choose \(M=\lfloor Q/30\rfloor\ge k+1\). Then \(30M\le Q\le30M+29<44M\), since \(14M\ge56>29\). This proves the large-threshold assertion (with these constants).

Now use the actual source theorem of Osawa, Suzuki, Ito and Zhou [OSIZ, 2018], which proves PSPACE-completeness of **four-list-edge-coloring reconfiguration** on planar graphs of maximum degree three (indeed bounded bandwidth). It does not claim ordinary non-list four-edge-coloring hardness on those graphs, and we do not use such a claim. Pass from their graph \(H\) to the line graph \(G=L(H)\); each vertex represents an edge of \(H\) and inherits its list. Each edge of a simple maximum-degree-three graph meets at most four other edges, so \(G\) is simple of maximum degree at most four. The same bound holds if source parallel edges are distinguished and the line graph is made simple. Proper list edge colorings correspond literally and one-to-one to proper list vertex colorings of \(G\); recoloring one edge is recoloring exactly one corresponding vertex. No claim on planarity of the line graph is needed. The source presents two valid list edge colorings, and we can construct their two exact hypergraph realizations without solving any satisfiability problem, by the explicit degree-fiber map [P]. Thus deciding reachability between these two realizations is PSPACE-hard under the fixed switch conventions in (13) and all the restrictions stated above.

## 5. Polynomial-space membership

For fixed uniformity \(k\), represent a state by its bit vector on all \(\binom nk\) potential edges of the input vertex set, or on the specified admissible transversal subset. This uses polynomial space in the explicit input size, since \(k\) is fixed. Verify that its degrees are those of the initial state. Two states can be checked for adjacency in polynomial time: count the deleted and added edges and require exact or at-most size as prescribed, check pairwise disjointness when required, or take the union of the exclusive edges to count affected vertices. The condition on affected vertices is exactly that their incident edge families change, equivalently that they are contained in some exclusive edge. Simplicity, transversality, and equal labeled degrees are checked explicitly. These tests use no existential choice of intermediate edges in a move.

The state space has at most \(2^{\binom nk}\) elements. If two states are connected, they can be joined by a simple path of length less than this number, by removing repeated vertices from a path. A nondeterministic machine stores one current state and one guessed next state, together with a binary step counter of at most \(1+\binom nk\) bits; at each step it checks adjacency and stops if it reaches the target. It accepts precisely reachability and uses polynomial space. By \(\mathrm{NPSPACE}=\mathrm{PSPACE}\), the problem is in PSPACE. This applies also to all the restricted variants.

Combining with §4 proves PSPACE-completeness at the stated thresholds. Since degrees are pairwise distinct (or distinct within prescribed parts), the graph of isomorphism classes has precisely the same states after the canonical degree relabeling, so the result also holds if the endpoints are furnished up to the corresponding isomorphism convention. No claim for arbitrary unlabeled degree sequences with repeated degrees is required.

## 6. Promised-realizable inputs: another realization, exponentially coarse approximate counting, and uniform sampling

There is a separate important consequence of the parent universal fiber theorem for the sampling problem discussed by Dyer–Greenhill–Kleer–Ross–Stougie [DGKRS] and Hubai et al. [HMB+]. General decision NP-hardness already rules out unrestricted approximate counting by distinguishing zero from positive counts. It does **not**, on its own, rule out sampling or approximate counting on the promised class of feasible degree sequences, particularly if a valid initial realization is supplied. The following reduction keeps every output degree vector realizable and furnishes one realization explicitly.

**Theorem 2.** Fix \(k\ge3\). Even for simple \(k\)-uniform degree vectors with positive pairwise distinct entries and accompanied by a specified valid realization, the following hold:

1. Deciding whether there is another realization is NP-complete, and deciding uniqueness is coNP-complete. Counting remains #P-hard under a one-query exact arithmetic reduction (not a parsimonious reduction from functions that can vanish).
2. There is an explicit \(c_k>0\) such that no randomized polynomial-time algorithm can always approximate the number of realizations within multiplicative factor \(2^{c_kn}\), with success probability at least \(3/4\), unless \(\mathrm{NP}=\mathrm{RP}\). Here \(n\) is the number of hypervertices. In particular an FPRAS on this promised class would imply that collapse.
3. For every fixed \(\varepsilon<1\), no randomized polynomial-time sampler can, on all these promised inputs, have output distribution within total variation distance \(\varepsilon\) of the uniform distribution on the degree fiber, unless \(\mathrm{NP}=\mathrm{RP}\). The conclusion still holds if the distance guarantee is \(1-n^{-C}\) for a fixed \(C>0\). It holds also for the usual formulation with a polynomial-time probability of a sample at least \(3/4\) and the distance bound conditional on successful output.

All statements carry over to the prescribed-partite setting with distinct positive degrees within parts and supplied valid partite realization. They also carry over to counting or sampling isomorphism classes in these distinct-degree regimes, by canonical degree labeling. The sampler claim does not address favorable subclasses, numerical heuristics without guarantees, or algorithms for multihypergraphs.

### 6.1. Selector formula with a unique fallback and exponentially many active states

Start from an arbitrary Boolean 3-CNF satisfiability instance \(F\) with \(v\) original variables and \(m\) clauses. We may assume every clause has exactly three literals in the ordinary disjunctive sense, by repeating literals to pad shorter nonempty clauses; a syntactically empty clause is handled as an immediate negative instance. Put \(A=v+m+1\) and introduce a selector \(b\) and \(A\) independent amplifier variables \(y_1,\ldots,y_A\).

The formula \(G\) on these and the original variables is intended to have the precise satisfying set
\[
 \{b=0,\ x=0,\ y=0\}\ \cup\
 \{b=1,\ F(x)=1,\ y\in\{0,1\}^A\}.                                 \tag{14}
\]
Implement the first requirement by adding \(b\lor\neg x_i\) for each original variable and \(b\lor\neg y_j\) for each amplifier. The second requirement is \(\neg b\lor C\) for every original clause \(C=(\ell_1\lor \ell_2\lor\ell_3)\). To keep clauses of width at most three, introduce a fresh gate \(g_C=\ell_1\lor\ell_2\), encoded by the three clauses
\[
 (\neg\ell_1\lor g_C),\quad(\neg\ell_2\lor g_C),\quad
 (\ell_1\lor\ell_2\lor\neg g_C).
\]
Replace the gated original clause by \((\neg b\lor g_C\lor\ell_3)\). These gate values are uniquely determined by the other bits, regardless of the selector. Thus the resulting 3-CNF has exactly one assignment with \(b=0\), and exactly \(2^A\#F\) assignments with \(b=1\), where \(\#F\) is the original number of satisfying assignments. It has at most \(2A\) variables (including gates) and at most \(5A\) clauses. Its fallback assignment is explicitly computable by setting all original, selector and amplifier bits to zero and evaluating the gates. Even if a variable has no original occurrence in \(F\), it occurs in a selector clause and its counting freedom when \(b=1\) is correct.

Next turn this width-three CNF into positive exact-one triples with distinct variables and exact unique extensions, retaining the original Boolean bits as named variables. This can be done by the standard parsimonious local clause gadget of Hunt–Marathe–Radhakrishnan–Stearns [HMRS, Thm3.8]; to keep the size constant explicit, here are its relevant details. Adjoin the unique constant gadget (5), using fresh names, which provides \(z=0,e=1\). For each of the at most \(2A\) Boolean variables \(x\) of \(G\), adjoin a complement variable \(\bar x\) and clause \((x,\bar x,z)\); this forces the value \(1-x\) uniquely. Every old literal is now a corresponding positive variable, and its negation is the partner variable. Treat the newly available zero \(z\) and one \(e\) as complementary constants. For each ordinary disjunctive clause of \(G\), pad its list of literals to three with the forced zero \(z\) (if needed), and denote its three Boolean inputs by \(a_1,a_2,a_3\), and their opposite-value variables by \(\bar a_1,\bar a_2,\bar a_3\). Use five fresh auxiliary variables \(u,v',w,t,x'\) and the four **positive exact-one** clauses
\[
           (a_1,u,v'),\quad(\bar a_2,u,w),\quad
                  (v',w,t),\quad(\bar a_3,v',x').                   \tag{15}
\]
These are the ordinary three-literal HMRS gadget after replacing its negative literals by the unique named complements.

For completeness the exact extension property follows at once from the binary equations. The first gives \(u+v'=1-a_1\); the second \(u+w=a_2\); the fourth \(v'+x'=a_3\); the third determines \(t=1-v'-w\). If \(a_1=1\), then \(u=v'=0,w=a_2,x'=a_3,t=1-a_2\) is the unique solution. If \(a_1=0\), then \(u+v'=1\). Taking \(u=1,v'=0\) works exactly when \(a_2=1\) and gives the unique remaining values \(w=0,x'=a_3,t=1\). Taking \(u=0,v'=1\) works exactly when \(a_2=0,a_3=1\): then \(w=0,x'=0,t=0\). Thus the two choices cannot both work and at least one works exactly when the disjunction holds. This also proves the same assertion for padding by zero or repeated literals. Each new exact-one clause contains three distinct variables because its one input, if present, is among the original or named complement/constant variables and its two auxiliaries are fresh; the third clause consists entirely of distinct fresh variables. The constant and complement clauses also have distinct variables. Every introduced variable occurs. The reduction is deterministic, linear-size and uniquely extendible on every satisfying old assignment, and does not add a planarization stage.

Consequently the resulting positive exact-one formula \(\mathcal F\) has the exact number of assignments
\[
                         |\operatorname{Sol}(\mathcal F)|
                                  =1+2^A\#F.                       \tag{16}
\]
It has at most \(4+2A+4(5A)=22A+4\le26A\) clauses and a known satisfying assignment, namely the unique extension of the selector fallback. From any satisfying assignment of \(\mathcal F\) the old \(b\) and original variables of \(F\) are recovered by reading their names. No counting oracle is used to compute the fallback or any such recovery.

### 6.2. Promised fiber size and another-solution complexity

Apply [P] with \(M=k+1\). The resulting ordinary or prescribed-partite degree vector is positive and distinct in the specified sense, has exactly the count (16) of realizations, and comes with a polynomial-time computable explicit realization \(E_{\mathrm{base}}\) of the fallback. The number of hypervertices satisfies
\[
                   n\le C_k A,\qquad
                   C_k=26(3k-1)(k+1).                              \tag{17}
\]
The construction time is polynomial for each fixed \(k\), including the explicit fallback hypergraph.

If \(F\) is unsatisfiable, there is exactly one realization, the supplied one. If satisfiable, there are at least \(2^A\) other realizations. Hence finding another realization or deciding whether one exists is NP-hard even with the supplied realization. Its decision version is in NP by exhibiting a different edge bit vector and verifying the degrees, and uniqueness is the complementary coNP-complete question on this promise class. All degrees are distinct in the relevant label regime, so being a different realization is equivalent to being a different isomorphism class as specified in §1. Given an exact count of the realized fiber, \((|\operatorname{Sol}(\mathcal F)|-1)/2^A\) recovers \(\#F\). Thus exact counting is #P-hard by this one-query arithmetic recovery even on the promised feasible input class with witness. It is not claimed parsimonious from a potentially zero-valued source, because our target count is always positive. The earlier parent theorem gives the parsimonious result without this promise.

### 6.3. Exponentially coarse approximation implies RP=NP

Set \(c_k=1/(4C_k)\) with \(C_k\) as in (17). Suppose a randomized polynomial-time algorithm, given the promised degree vector and even the explicit starting realization, returns an approximate count \(\widehat Z\) satisfying
\[
            Z/2^{c_kn}\le\widehat Z\le Z\,2^{c_kn}
                       \quad\text{with probability at least }3/4,
                                                                    \tag{18}
\]
where \(Z\) is the true number of realizations. The usual numeric approximation output is represented in binary and comparable to explicit binary rational thresholds. Here \(2^{c_kn}\le2^{A/4}\). If \(F\) is unsatisfiable, \(Z=1\), so on the good event \(\widehat Z\le2^{A/4}\). If satisfiable, \(Z\ge2^A+1\), so on the good event \(\widehat Z>2^{3A/4}\). The threshold \(2^{A/2}\) strictly separates these cases; it can be tested without irrational arithmetic by comparing \(\widehat Z^2\) with \(2^A\), treating a negative output as invalid. Every query is on the promised class with an explicit feasible witness. Thus ordinary SAT has a randomized polynomial-time two-sided-error decision algorithm with success probability at least \(3/4\).

To obtain the claimed one-sided consequence, use SAT self-reduction rather than identify two-sided approximation with an RP procedure. Repeating the decision subroutine independently \(O(\log(v+2))\) times and taking majority makes its error at most \(1/(100(v+1))\) for each query. At each variable, ask whether the current formula has a solution with that variable fixed to zero; choose zero if the answer is affirmative and otherwise choose one. The query is again a width-three CNF (append unit clauses, or simplify) so the same selector construction and promised realization apply, with its own parameter \(A\). On satisfiable inputs, conditional on all prior calls being correct, the current restriction remains satisfiable and a correct next decision maintains this property. The probability that any of the at most \(v\) calls fails is at most \(1/100\), by the uniform error bounds conditional on earlier queries and fresh randomness. Finally check the full assignment against the original formula deterministically and accept only if it satisfies. Hence unsatisfiable formulas can never be accepted, and satisfiable ones are accepted with probability at least \(99/100\). The total time remains polynomial. This is an RP algorithm for SAT. Since SAT is NP-complete and \(\mathrm{RP}\subseteq\mathrm{NP}\), (18) implies \(\mathrm{NP}=\mathrm{RP}\). In particular any FPRAS would, by choosing a fixed small relative error, give an algorithm satisfying this much weaker factor guarantee.

### 6.4. Approximate uniform sampling on the supplied-realization promise

The construction also directly addresses a worst-case almost-uniform sampler given a feasible starting state. If \(F\) is satisfiable, its active-branch realizations (those with \(b=1\)) form a fraction at least
\[
                \frac{2^A}{1+2^A}\ge1-2^{-A}
\]
of all realizations. On any returned state, verify that it is a valid realization of the prescribed degrees and partition if applicable. Then recover the Boolean assignment (the [P] map is explicitly invertible), and check that \(b=1\) and the decoded original assignment genuinely satisfies \(F\). Accept only in that case. On unsatisfiable inputs this is impossible even if the caller supplies an invalid state or the sampler is wrong.

On satisfiable inputs, a total variation guarantee \(\varepsilon<1\) gives probability at least \(1-2^{-A}-\varepsilon\) of returning an active realization. For a fixed \(\varepsilon<1\), this is at least \((1-\varepsilon)/2>0\) for all sufficiently large \(A\); finitely small inputs can be brute-forced. Repeating a fixed number of times depending on \(\varepsilon\) produces an RP algorithm. If the guarantee is instead \(\varepsilon_n=1-n^{-C}\) for a fixed \(C>0\), the active probability is at least \(n^{-C}-2^{-A}\ge n^{-C}/2\) for sufficiently large \(A\), by (17); polynomially many independent trials suffice. In the usual variant that guarantees a sample only with probability at least \(3/4\), the lower bounds are multiplied by at least \(3/4\), with no substantive change. If sampling time is merely expected polynomial, one may apply a polynomial time cutoff chosen large enough that the failure probability is below a fixed fraction of the lower bound, by Markov's inequality (using \(O(n^C)\) extra overhead in the inverse-polynomial case). Thus the claimed impossibility is genuinely on promised feasible inputs and holds even when the algorithm is given a valid initial realization.

These are worst-case complexity assertions. They do not rule out rejection-sampling or Markov-chain methods on favorable sparse/regular classes, nor replace the existing general hardness observation based on potentially empty fibers.

## 7. Exact sources and scope

[P] Companion *Universality of simple uniform-hypergraph degree fibers: exact Boolean solution spaces, parsimonious #P-completeness, and all distinct degrees*, January 2, 2027. Its Theorems 1–2 and exact metric (1) are imported as stated. Immutable public proof https://github.com/blakestone-x/math/blob/8962f7149d4efea8de6a69879d49df18b7d01e71/Combinatorics/DezaLevinMeesumOnn-FerraraReiniger-HypergraphDegreeFiberUniversality-ParsimoniousAllUniformitiesDistinctDegrees-ExactOneRepeatingCyclePorts-20270102/proof.md (blob 7430457591e994d000b10fb6a5447deafd55b8f3). The matching/vertex-distance upgrade in §2 is derived directly from its explicit pair/triple column construction and exact-one selection; no general assertion that arbitrary hypergraph degree switches are matching switches is made.

[OSIZ] Hiroki Osawa, Akira Suzuki, Takehiro Ito, Xiao Zhou, *The Complexity of (List) Edge-Coloring Reconfiguration Problem*, IEICE Transactions on Fundamentals E101-A(1) (2018), 232–238, DOI https://doi.org/10.1587/transfun.E101.A.232 . Actual publisher https://globals.ieice.org/en_transactions/fundamentals/10.1587/transfun.E101.A.232/_p , lines 16–18 and 88–91. The four-list-edge-coloring maximum-degree-three PSPACE-completeness theorem is precisely the result invoked. The list distinction is essential.

[BEFHRST] Behrens, Erbes, Ferrara, Hartke, Reiniger, Spinoza, Tomlinson, *New Results on Degree Sequences of Uniform Hypergraphs*, Electron. J. Combin. 20(4) (2013), P14, DOI https://doi.org/10.37236/3414 . Actual §3 and its switch question. [B] Sarah Lynne Behrens, *Graph centers, hypergraph degree sequences, and induced-saturation*, 2015 PhD thesis, §3.1.2, actual https://scispace.com/pdf/graph-centers-hypergraph-degree-sequences-and-induced-215rckkftq.pdf : defines degree-fiber graphs and finite simple-state transformations by switches.

[H] He, *Unbounded switch sizes in simple uniform hypergraphs*, WRS-P010366 v1, Dec19 2026, actual https://worldresearchstate.com/research/papers/WRS-P010366/v/1/ . Exact prior for the unrestricted negative bounded-switch question of Ferrara–Reiniger, via a cubic prism star construction and weighted saturation; distinct from the present computational reachability theorem. [DLMO] Deza–Levin–Meesum–Onn, *Hypergraphic Degree Sequences are Hard*, arXiv:1901.02272, and their 2018 optimization paper, actual https://arxiv.org/pdf/1901.02272 ; [HMB+] Hubai et al., *Constructing and sampling partite, 3-uniform hypergraphs with given degree sequence*, PLOS ONE 2024, DOI https://doi.org/10.1371/journal.pone.0303155 ; exact prior general degree-sequence decision hardness and positive saturation, already credited by [P].

The switch theorem of §1 concerns reachability of two given states, not whether an entire fiber is connected, the minimum switch size for any particular fiber, all local thresholds, polynomial-time sampling, or the complexity of reconfiguration with repeated hyperedges allowed. It supplies a graph-isomorphic reduction, not a claim about shortest sequences on arbitrary other fibers. [HMRS] Harry B. Hunt III, Madhav V. Marathe, Venkatesh Radhakrishnan, Richard E. Stearns, *The Complexity of Planar Counting Problems*, SIAM J. Comput. 27 (1998), 1142–1167, actual https://arxiv.org/abs/cs/9809017 , DOI https://doi.org/10.1137/S0097539793304601 ; actual HTML lines 249–266 give the local unique-extension three-literal gadget used in (15). Its original negative literals are represented by forced complements here, and its exact assignment property is checked directly. [DGKRS] Martin Dyer, Catherine Greenhill, Pieter Kleer, James Ross, Leen Stougie, *Sampling hypergraphs with given degrees*, Discrete Mathematics 344(11) (2021), 112566, DOI https://doi.org/10.1016/j.disc.2021.112566 , actual author's PDF https://pure.mpg.de/pubman/item/item_3273545_1/component/file_3273546/arXiv%3A2006.12021.pdf , p. 2, explicitly observes unrestricted approximate-counting hardness by distinguishing zero from positive counts and sampling difficulty from construction hardness. Their rejection algorithm on specified favorable degree classes is not contradicted. Our §6 distinct result is worst-case hardness on promised feasible vectors with an explicitly supplied realization, including a multiplicative exponential factor, almost-uniform sampling and another-realization decision. Independent live native dual scope gate at 17:24 UTC (AIRR 5,408 and WRS 14,045), and refreshed at 17:31 UTC (AIRR 5,409 and WRS 14,045) for the promised exact count, approximation and sampling claims, with direct searches through 17:34 UTC, found no matching theorem in these precise scopes. Exact prior He unbounded switch sizes and DGKRS unrestricted feasibility-based observations are credited above. All three independent mathematical cold audits (geometry, discovery and prior) reconstructed both the switch theorem and the supplied-realization companion HARD; Director's independent reconstruction likewise HARD on both. Exact portable diagnostics are `HypergraphSwitchReconfiguration-ExactListColorOccurrenceMetricDiagnostic-20270102.js` (3,030 bytes), PASS six graph/list instances, 390 assignments and 53,050 metric pairs (1,469 single, 51,581 multi; minimum multi 56), and `HypergraphDegreeFiberPromisedSampling-ExactSelectorUniqueExtensionDiagnostic-20270102.js` (2,567 bytes), PASS eight local truth rows, five formulas including repeated literals and empty/unsatisfiable cases, and 189 independent extensions (184 active and five fallback). These checks support but do not substitute for the general proofs. Director independently replayed both diagnostic files PASS, with all listed counts exact. Actual canonical main 46425cb complete recursive Combinatorics, Discrete-Mathematics, Graph-Theory, Optimization, Probability, Statistics and Theoretical-Computer-Science trees independently screened the corresponding main degree-fiber aliases with no exact target. Parent immutable public proof pinned above.
