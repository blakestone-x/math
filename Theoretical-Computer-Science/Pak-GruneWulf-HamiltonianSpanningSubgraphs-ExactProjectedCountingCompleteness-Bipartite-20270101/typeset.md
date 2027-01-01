# Hamiltonian spanning-subgraph counting is projected-counting complete even on simple bipartite graphs

Blake Stone — January 1, 2027

## Abstract

Igor Pak's 2024 survey asks whether counting Hamiltonian spanning subgraphs, or counting their non-Hamiltonian complements, can belong to #P. We prove that these two functions are respectively complete for projected NP counting and projected coNP counting under single-query deterministic polynomial-time metric reductions, even on simple bipartite graphs. The construction combines the literal-preserving Hamiltonian-cycle reduction of Plesník (as recorded explicitly in the SSP framework by Grüne and Wulf) with a new unique-entry directed block amplification. A random subgraph of each block is Hamilton-connected except with exponentially small probability. Thus ordinary unweighted spanning-subgraph counts simulate a multivariate edge-availability experiment to arbitrarily small error using a polynomial-size graph. One exact oracle value, rounded and decoded in an integer radix, recovers the projected satisfying-assignment count. No randomized reduction or numerical heuristic is needed. We also show that either spanning-subgraph function belongs to GapP if and only if NP is contained in SPP, giving the conditional negative answers to Pak's Open Problem 5.1 and Conjecture 5.2. The latter equivalence is the direct edge-subset analogue of Pak and Zhang's recent theorem for induced subgraphs, which is explicitly credited.

## 1. Statements, definitions, and prior distinctions

For a finite simple undirected graph \(G=(V,E)\), let
\[
 f(G)=\#\{A\subseteq E:(V,A)\text{ has a Hamiltonian cycle}\},
 \qquad
 \bar f(G)=2^{|E|}-f(G).
 \tag{1}
\]
A Hamiltonian cycle is a single cycle using all vertices; its existence is a yes/no property, so an edge subset which admits multiple Hamiltonian cycles contributes only once. We take a Hamiltonian cycle in a simple undirected graph to have at least three vertices. For simple directed graphs, use the analogous existence property of a directed spanning cycle. The proof uses graphs with at least three original vertices, so conventions on empty graphs and directed cycles of length two do not affect hardness.

Write \(\#\!\cdot\!\mathrm{NP}\) for functions of the form
\[
 F(x)=\#\{a\in\{0,1\}^{p(|x|)}:\ (x,a)\in L\},\quad L\in\mathrm{NP},
 \tag{2}
\]
where \(p\) is a polynomial; \(\#\!\cdot\!\mathrm{coNP}\) is defined analogously with \(L\in\mathrm{coNP}\). These are the predicate-count classes (not the class of nondeterministic machines with an NP oracle, which has a different standard meaning). A single-query polynomial-time metric reduction from \(F\) to \(g\) consists of polynomial-time maps \(h,d\) satisfying \(F(x)=d(x,g(h(x)))\). The output of \(g\) is encoded in binary. We make no parsimonious or many-one equality-of-counts claim.

**Theorem 1.** The function \(f\) on simple bipartite graphs is \(\#\!\cdot\!\mathrm{NP}\)-complete under single-query polynomial-time metric reductions. The function \(\bar f\) on the same graph class is \(\#\!\cdot\!\mathrm{coNP}\)-complete under the same reductions. The graphs produced have polynomial size, without weights, parallel edges, loops or promises about the subgraphs supplied to the count. The same completeness holds when allowed all simple graphs, or when counting directed spanning subgraphs of simple digraphs.

**Theorem 2.** For either \(g=f\) or \(g=\bar f\), and even for the restriction of either function to simple bipartite graphs,
\[
       g\in\mathrm{GapP}\quad\Longleftrightarrow\quad
                   \mathrm{NP}\subseteq\mathrm{SPP}.
 \tag{3}
\]
In particular, under the usual hypothesis \(\mathrm{NP}\not\subseteq\mathrm{SPP}\), neither count is in \(\#\mathrm P\). Our proof does not assert unconditional separations of complexity classes.

Pak [P24, §5.2, printed pp. 14–15] defines exactly (1) for spanning subgraphs, and asks Open Problem 5.1 for \(f\) and Conjecture 5.2 for \(\bar f\), under standard complexity assumptions as explained in his footnote 19. Pak and Zhang [PZ26, §5.3, Theorem 5.2] prove the equivalence with NP contained in SPP for the **induced** Hamiltonian-subgraph count. Their Remark 5.3 explicitly distinguishes Pak's earlier question about **spanning edge subsets** and cites the projected-counting hardness for the prescribed-size induced problem [KST89, §6]. The spanning function is not the induced function. Theorem 2 below is the immediate analogous inclusion-exclusion argument (with edges instead of vertices), and we credit that prior method. The main new content is Theorem 1: a single query, no prescribed size, an unweighted simple bipartite graph, and no condition on which edges the counted subgraph must retain. The proof does not use a counting version of an unproved complexity conjecture.

## 2. The prior literal-preserving decision reduction

Let \(F(x_1,\ldots,x_k,y_1,\ldots,y_b)\) be a CNF formula with the displayed split of variables. Its projected satisfying-assignment count is
\[
     Z(F)=\#\{a\in\{0,1\}^k:\exists y\ F(a,y)=1\}.
 \tag{4}
\]
Counting (4) is \(\#\!\cdot\!\mathrm{NP}\)-complete under parsimonious reductions: given (2), encode the deterministic verifier for \(L\) with its existential certificate in a Boolean circuit and then in a CNF with additional existential gate variables and the \(p(|x|)\) original guessed bits as the distinguished variables. Each of their assignments is counted once if there is some completion. The number of existential extensions does not matter. Empty or unit clauses can be eliminated or replaced by equivalent CNF with fresh existential variables, e.g. \(l\) by \((l\vee z)\wedge(l\vee\neg z)\). Variables not occurring can be retained explicitly or forced to occur in tautological clauses. We may pad with an existential dummy variable and a tautology so that the constructed graph has at least three vertices. The case of zero distinguished bits is simply a verifier-existence predicate; it can also be reduced to the case \(k\ge1\) by adding one distinguished bit constrained to be true. All these operations preserve (4).

Use the following **prior** decision reduction, not a claimed contribution of this paper.

**Literal-arc property (Plesník 1979; Grüne–Wulf 2026).** In polynomial time one constructs a loopless simple directed graph \(D=(W,A)\) and distinct designated arcs \(e(l)\in A\) for all literals \(l\) of the CNF, such that
- each satisfying total assignment has some directed Hamiltonian cycle whose intersection with the designated arcs is exactly the set of arcs of its true literals;
- each directed Hamiltonian cycle has as that intersection exactly the arc set of some satisfying total assignment.

This is the SSP reduction to directed Hamiltonian cycle, explicitly recorded in Grüne and Wulf [GW26, §5.1, journal p. 11, citing Plesník [Pl79]]. SSP (subset search problem) reduction means that the injection of source literals into target arcs identifies the projected family of solution subsets exactly, not merely that satisfiability and existence are equivalent. The actual original Plesník paper [Pl79, pp. 199–201] constructs a directed-cycle skeleton with literal choices, OR couplings guaranteeing at least one true literal in each clause, and exclusive-OR couplings enforcing consistent values and complementary literals; its Section 2 conditions (i)–(iii) express both directions of this assignment correspondence. Grüne and Wulf's cited directed SSP property is precisely the property used here. We do not need Plesník's planarity or degree bound. We require the graph and distinguished arcs, not unique extension of an assignment to a cycle.

In \(D\), keep the \(M=2k\) designated arcs for the two literals of each distinguished variable as the optional set \(C\subseteq A\). All remaining arcs, including designated arcs for existential variables, are mandatory in a quotient-graph test. For \(S\subseteq C\) set
\[
 h(S)=\mathbf1\{(W,(A\setminus C)\cup S)
                   \text{ has a directed Hamiltonian cycle}\}.
 \tag{5}
\]
By the literal-arc property, \(h(S)=1\) implies that \(S\) includes at least one arc from each of the \(k\) opposite-literal pairs. If \(|S|=k\), it contains exactly one from each pair, so it specifies a unique assignment of the distinguished variables. The same property in both directions gives
\[
        Z(F)=\sum_{S\subseteq C:\ |S|=k} h(S).
 \tag{6}
\]
In particular, (6) counts possible assignments, not their witness multiplicities or the number of Hamiltonian tours.

## 3. A reliability polynomial and how to recover it from one rational value

For \(0\le z\le1\), independently disable each optional arc with probability \(z\), and keep the mandatory arcs. Let
\[
 b_j=\sum_{S\subseteq C:\ |C\setminus S|=j} h(S),\quad 0\le j\le M.
\]
The probability that this random quotient graph is Hamiltonian is
\[
       P(z)=\sum_{j=0}^M b_j z^j(1-z)^{M-j}
            =\sum_{i=0}^M c_i z^i,
 \quad
 c_i=\sum_{j=0}^i(-1)^{i-j}{M-j\choose i-j}b_j.
 \tag{7}
\]
All \(b_j,c_i\) are integers, with \(0\le b_j\le {M\choose j}\), and
\[
 |c_i|\le \sum_{j=0}^i {M\choose j}{M-j\choose i-j}
        ={M\choose i}2^i\le 3^M.
 \tag{8}
\]
The desired count (6) is \(b_k\), since \(M=2k\). Equation (7) is a triangular integer transform with diagonal entries one and can be inverted in \(O(M^2)\) integer arithmetic operations.

Choose
\[
       K=4M+4,\quad B=2^K,\quad z=B^{-1}=2^{-K}.
 \tag{9}
\]
Then \(B>2\cdot3^M\). If a rational number \(p\) is available with
\[
             |p-P(1/B)|<\tfrac14 B^{-M},
 \tag{10}
\]
round \(B^M p\) to the nearest integer. The result is exactly
\[
              J=B^M P(1/B)=\sum_{i=0}^M c_i B^{M-i}.
 \tag{11}
\]
For each \(c_i\), its absolute value is strictly less than \(B/2\). Therefore recover the signed coefficients uniquely starting with \(c_M\) as the balanced residue of \(J\) modulo \(B\) in \([-B/2,B/2)\), subtract and divide by \(B\), and iterate. The same argument applies to negative coefficients, since Euclidean residue and the chosen signed representative are well-defined for every integer. Here \(J\ge0\), but intermediate values need not be positive. This uses at most \(O(M)\) elementary big-integer operations on numbers of \(O(KM)\) bits, followed by the triangular inversion. Thus one rational probability at very high precision suffices; no oracle interpolation at exponentially many points is required.

We next construct a polynomial-size graph whose ordinary unweighted random-edge-subset Hamiltonian probability automatically has the deterministic error (10). The small error will not come from a Monte Carlo estimate, but from the exact counting oracle.

## 4. Exponentially reliable directed blocks

For an integer \(L\ge100000\), retain each arc of the loopless complete directed graph on \(L\) vertices independently with probability \(1/2\). Let \(U\) be the undirected graph retaining the edge \(\{u,v\}\) exactly when both arcs \(uv,vu\) were retained. Then \(U\) has the exact independent-edge law \(G(L,1/4)\), and any undirected Hamilton path in \(U\) can be traversed in either direction using retained directed arcs.

**Lemma 3.** With probability at least \(1-e^{-L/200}\), every two distinct vertices of the retained directed graph are joined by a directed Hamiltonian path.

**Proof.** Set \(d=\lfloor L/16\rfloor\ge L/32\). We show \(U\) has independence number \(\alpha(U)\le d\) and vertex connectivity \(\kappa(U)\ge d+1\) except on a set of probability at most \(e^{-L/200}\).

First, the minimum degree is at least \(2d\) except with probability at most \(L e^{-L/100}\). Indeed, each degree has mean \((L-1)/4\), and \(2d\le L/8\le 2((L-1)/4)/3\) for \(L\ge4\). The Chernoff bound for the lower tail at one third of the mean gives \(\Pr(\deg<2d)\le e^{-(L-1)/72}\le e^{-L/100}\) for \(L\ge4\); take the union bound.

On the minimum-degree event, if deleting a set \(S\) of at most \(d\) vertices disconnects \(U\), every remaining component has at least \(2d-|S|+1\ge d+1\) vertices. In particular there is a partition into \(S,X,Y\) with \(|X|,|Y|\ge d\), no edge between \(X\) and \(Y\). The probability that any such partition exists is bounded by
\[
             3^L(3/4)^{d^2}\le
                  \exp(L\log 3 -L^2/4096)\le e^{-L},
 \tag{12}
\]
where \(\log(4/3)\ge1/4\) and \(L\ge100000\). The number of partitions was bounded by all three-label assignments, independently of the minimum-degree event. Thus the connectivity condition fails with probability at most \(L e^{-L/100}+e^{-L}\). For a complete graph use the usual convention \(\kappa=L-1\), which meets the condition. Deletion of at most \(d\) leaves at least two vertices, so there is no convention dependence concerning singleton graphs.

The chance of some independent set of size \(d+1\) is at most
\[
           2^L(3/4)^{d(d+1)/2}
              \le\exp(L\log2-L^2/8192)\le e^{-L}.
 \tag{13}
\]
The Chvátal–Erdős Hamilton-connectedness theorem [CE72, actual Theorem 3, pp. 112–113] says a graph of connectivity at least \(d+1\) and independence number at most \(d\) is Hamilton-connected. On the good event we can therefore find a path through every vertex for every ordered pair of distinct endpoints, and it works in the retained digraph because every edge used is available in both directions. The total failure bound is
\[
             L e^{-L/100}+2e^{-L}\le
                   (L+2)e^{-L/100}\le e^{-L/200}
\]
for \(L\ge100000\). The final inequality follows from \(\log(L+2)\le L/200\), valid at 100000 and thereafter by differentiation. This proves the lemma. \(\square\)

## 5. Deterministic graph construction with a unique entry per block

Let \(D=(W,A)\), \(C\subseteq A\) be the quotient digraph and its \(M\) optional arcs. Write \(N=|W|\ge3\). Choose the explicit polynomial integer
\[
         L=100000(KM+N+1).
 \tag{14}
\]
In particular \(L\ge100000\) and \(L-1\ge K\). Form a simple digraph \(\widetilde D\) as follows.

1. For each vertex \(v\in W\), create a disjoint block \(W_v\) of \(L\) vertices. One vertex \(s_v\) is called its entry. Label the remaining \(L-1\) vertices \(t_{v,1},\ldots,t_{v,L-1}\). Include **all** \(L(L-1)\) distinct internal directed arcs.
2. For each directed quotient arc \(e=(v,w)\in A\), create the cross-arc bundle from \(t_{v,i}\) to \(s_w\) for \(1\le i\le K\) if \(e\in C\), and for \(1\le i\le L-1\) otherwise.
3. Include no other arcs. In particular all cross-arcs entering a block arrive at its one entry, and none leave a block from its entry.

The original graph has no parallel arcs or loops; distinct bundles cannot share an ordered pair, even if they reuse their source exit vertices, because their ordered quotient endpoints differ. Internal arcs and cross-arcs are disjoint. Thus the new graph is simple, with
\[
        NL\text{ vertices},\qquad
        Q=NL(L-1)+M K+(|A|-M)(L-1)\text{ arcs}.
 \tag{15}
\]
These are polynomial in the original formula length. This construction is deterministic; in the following argument we inspect a uniformly random subset of these \(Q\) arcs only to analyze the ordinary count.

Call a quotient arc available if at least one arc in its bundle was retained. Distinct bundle availability indicators are independent. In particular each optional arc is unavailable with probability exactly \(2^{-K}=1/B\). A mandatory arc is unavailable with probability \(2^{-(L-1)}\). Every internal-block event of Lemma 3 depends only on arcs internal to that block.

There is a simple exact projection property, valid for every retained subset, even if a block fails the good event. Any directed Hamiltonian cycle of the retained \(\widetilde D\) must visit each block in a single consecutive run (interpreting a cycle cyclically). For each block at least one entering cross-arc is necessary because \(N\ge2\) and the cycle is spanning and connected. At most one entering cross-arc can be used because all enter at its single entry \(s_v\), visited once by the cycle. A cycle that leaves and later reenters a block would have two entering cross-arcs, which is impossible. Each run therefore starts at \(s_v\), visits every vertex of \(W_v\), ends at some exit \(t_{v,i}\), and then uses a retained cross-arc. Compress the runs to obtain a directed Hamiltonian cycle in the quotient graph consisting of available arcs.

Conversely, assume that every retained internal block has the Hamilton-connectedness property of Lemma 3. Given a directed Hamiltonian cycle of the available quotient graph, choose one retained member of the bundle for each of its quotient arcs. For each \(v\), the chosen outgoing member uses some \(t_{v,i}\), and the incoming member enters \(s_v\); these endpoints are distinct. Choose a spanning directed path in \(W_v\) from the entry to that exit as permitted by the good event. Concatenate these paths and the chosen cross-arcs in the cyclic order. The resulting directed cycle visits each vertex of every block exactly once, so it is a Hamiltonian cycle. The paths of different blocks use disjoint internal vertices, and the use of one bundle member in a block does not restrict the internal path beyond its prescribed endpoints.

On the event \(\mathcal G\) that all blocks have the Lemma 3 property and all mandatory bundles are available, the Hamiltonicity indicator of the retained expanded graph consequently equals \(h(S)\), where \(S\) is precisely the retained optional availability set from (5). Outside \(\mathcal G\) the absolute difference of these indicators is at most one. The unconditional optional availability experiment has exactly the distribution in (7) at \(z=1/B\). This is important: one need not condition on \(\mathcal G\) when taking its expectation. It follows that the ordinary Hamiltonian-subgraph probability \(p\) of \(\widetilde D\) satisfies
\[
 \begin{aligned}
      |p-P(1/B)|
       &\le \Pr(\mathcal G^c)\\
       &\le N e^{-L/200}+|A|2^{-(L-1)}
           < \tfrac14\, 2^{-KM}.
 \end{aligned}
 \tag{16}
\]
For explicit verification of the last inequality, \(|A|\le N^2\), \(N\le e^N\), and hence the first term is at most \(\exp(N-L/200)\) and the second at most \(2^{2N-L+1}\), since \(N^2\le2^{2N}\). With (14) each is strictly smaller than \(2^{-KM-3}\) (use \(\log2<1\) for the first). Thus (10) holds. The failure term is exponentially small in a *polynomial* block size; neither the number of optional configurations \(2^M\) nor the number of Hamiltonian cycles is used as a graph-size multiplier.

This amplification is different from making edges robust against a small adversarial deletion budget by clique-and-star gadgets. Grüne and Wulf [GW26, §5.1] employ such gadgets for interdiction, which is a decision problem with an existential deletion set. Here individual physical arcs are independently retained, the directed unique-entry structure enforces the quotient projection for every subset, and the high-probability internal property allows exact decoding of a counting function. The close methodological antecedent is credited; we do not need the invulnerability gadget proof or its adversarial-deletion guarantees.

## 6. Convert to an unweighted simple bipartite graph

For any loopless simple digraph \(H\) with at least two vertices, replace each vertex \(v\) by four distinct vertices
\[
          v_{\mathrm{in}}-a_v-b_v-v_{\mathrm{out}}
 \tag{17}
\]
on a three-edge path, and replace every directed arc \(v\to w\) by the ordinary undirected edge \(\{v_{\mathrm{out}},w_{\mathrm{in}}\}\). Call the resulting undirected graph \(U(H)\). It is simple and bipartite: assign \(v_{\mathrm{in}}, b_v\) to the first side and \(a_v,v_{\mathrm{out}}\) to the second. Oppositely directed arcs between two original vertices become different undirected edges, not parallel copies.

In any spanning edge subset of \(U(H)\) admitting a Hamiltonian cycle, all three edges of each path (17) must be present and used. Indeed the two middle vertices have no other incident edges and must each have Hamiltonian-cycle degree two. The cycle thus passes through every vertex gadget as one path. Orient its traversal so that it passes through one chosen gadget from in to out. Its next cross-edge goes from that out vertex to another in vertex; therefore the next gadget is also traversed from in to out. Iterating around the connected Hamiltonian cycle shows all gadgets have that orientation. Compression yields a directed Hamiltonian cycle of exactly the original arcs corresponding to the retained cross-edges. Conversely a spanning directed cycle yields an undirected spanning cycle by expanding each vertex along (17). This correspondence is between existence predicates; the multiplicity or orientation count of cycles plays no role.

As a result, adjoining all internal path edges provides a bijection between Hamiltonian spanning *arc subsets* of \(H\) and Hamiltonian spanning *edge subsets* of \(U(H)\). Consequently, writing \(f_{\mathrm{dir}}\) for the directed version of (1),
\[
                f(U(H))=f_{\mathrm{dir}}(H).
 \tag{18}
\]
The presence of forced path edges is not a promise on inputs to the counting function; any subgraph omitting one simply fails the property. Notice also that the total number of subsets of \(U(H)\) is larger than that of \(H\), so we use (18) for the numerator, not an equality of the two edge-retention probabilities.

Apply (18) to \(H=\widetilde D\). A single oracle query gives the exact integer \(f(U(\widetilde D))\); the probability in (16) is
\[
                  p=f(U(\widetilde D))/2^Q
 \tag{19}
\]
where \(Q\), from (15), is the number of directed arcs, not the number of undirected edges after the transformation. The numerator has at most \(Q+1\) bits and the denominator \(2^Q\) has \(Q+1\) bits. Multiply by \(B^M=2^{KM}\) and round using integer arithmetic. Sections 3 and 5 prove that the rounded value is exactly (11), and balanced-radix decoding and the triangular system give \(Z(F)=b_k\).

All operations, including construction of the graphs, exact binary arithmetic, remainder extraction and binomial integer inversion, run in polynomial time. In particular \(K=O(M)\), \(L=O(M^2+N)\) with an absolute constant, \(Q=O(NL^2+N^2L)\), and the number of undirected graph edges added in (17) is \(3NL\), still polynomial. Even the seemingly very small precision \(B^{-M}=2^{-O(M^2)}\) is obtained exactly from a polynomial-length binary oracle output; we have not used an approximate counting oracle.

This proves the claimed single-query hardness for \(f\) on simple bipartite graphs. For the directed version omit the transformation (17), with the identical decoding. The membership of each \(f\) in \(\#\!\cdot\!\mathrm{NP}\) is immediate from guessing the edge- or arc-subset incidence vector and using existence of a Hamiltonian cycle as the inner NP predicate. A polynomial-length padding convention makes these incidence vectors fit (2) exactly. This establishes the \(f\) completeness assertions.

For \(\bar f\), membership is the corresponding coNP predicate. Any \(\#\!\cdot\!\mathrm{coNP}\) function with witness length \(p(|x|)\) has an NP-predicate complement count \(F(x)=2^{p(|x|)}-G(x)\). Reduce \(F\) by the above construction to the single query \(f(U(\widetilde D))\). If the complement oracle is available instead, use its answer to compute \(f(U(\widetilde D))=2^{|E(U(\widetilde D))|}-\bar f(U(\widetilde D))\), run the same exact decoding, and subtract the resulting \(F(x)\) from \(2^{p(|x|)}\). All integers again have polynomial bit length. This gives a single-query metric reduction for \(G\) itself, with no additional queries, and completes Theorem 1. \(\square\)

## 7. Exact GapP criterion and Pak's two questions

We give the short analogue of the Pak–Zhang induced-subgraph argument explicitly, because the source question is about the spanning count. Let \(\chi(G)\) be the characteristic function of the Hamiltonian-cycle decision problem. For any fixed vertex set \(V\), the subset-lattice equations are
\[
       f(V,E)=\sum_{A\subseteq E} \chi(V,A),
 \qquad
       \chi(V,E)=\sum_{A\subseteq E}(-1)^{|E|-|A|} f(V,A).
 \tag{20}
\]
The inverse follows by swapping the sums: the coefficient of \(\chi(V,T)\) is \(\sum_{T\subseteq A\subseteq E}(-1)^{|E|-|A|}\), zero unless \(T=E\), when it is one. Every graph in these formulas keeps all vertices. If \(G\) is simple bipartite, every tested spanning subgraph remains simple bipartite.

If \(f\in\mathrm{GapP}\), the second expression in (20) is in GapP by closure under signed exponentially indexed sums with a polynomial-length index and polynomial-time composable summand. This closure can also be seen directly by a nondeterministic machine guessing \(A\), simulating the appropriate gap machine, and interchanging accept/reject for odd parity. Thus the zero-one valued function \(\chi\) is in GapP, exactly the condition that its language belongs to SPP. The Hamiltonian-cycle decision problem is NP-complete, also on simple bipartite graphs by Plesník's directed NP-completeness theorem followed by (17). Since SPP is closed under deterministic polynomial-time many-one reductions, this implies \(\mathrm{NP}\subseteq\mathrm{SPP}\). If instead \(\bar f\in\mathrm{GapP}\), use \(f=2^{|E|}-\bar f\) and closure under subtraction, reaching the same implication.

Conversely, if NP is contained in SPP, then \(\chi\in\mathrm{GapP}\). The first expression in (20) is in GapP by closure under summation, and the complement count is too by subtraction. These arguments apply unchanged to the bipartite restriction and prove (3). They do not use Theorem 1 or attempt to infer GapP membership/nonmembership through the integer-radix decoding, which is not a known GapP closure operation. In the unlikely case \(\mathrm{NP}\subseteq\mathrm{SPP}\), the theorem does **not** assert either function belongs to \(\#\mathrm P\), only GapP. Under the negation of that containment, GapP and hence \(\#\mathrm P\) membership are excluded, giving the two conditional negative answers exactly in the sense of Pak's footnote 19. \(\square\)

## 8. References and scope

[P24] Igor Pak, *What is a combinatorial interpretation?*, in Open Problems in Algebraic Combinatorics, Proc. Symp. Pure Math. 110, AMS, 2024, 191–260; actual final version https://math.ucla.edu/~pak/papers/Polemic6-OPAC.pdf , §5.2 Open Problem 5.1 and Conjecture 5.2 (printed pp. 14–15), footnote 19 for the allowed standard complexity assumptions.

[PZ26] Igor Pak and Sylvester W. Zhang, *Computational complexity of counting I. Groups, graphs and orbits*, arXiv:2612.26025v1, December 16, 2026, https://arxiv.org/html/2612.26025v1 , §5.3 Theorem 5.2 proves the GapP equivalence for the induced-subgraph count; Remark 5.3 explicitly identifies the spanning-subgraph source question and cites [KST89] for the prescribed-size induced version. Their general counting-predicate terminology and containment criterion are used here. We give the immediate edge-lattice variant for completeness, and claim no first discovery of the induced analogue or of the general inclusion-exclusion method.

[Pl79] J. Plesník, *The NP-completeness of the Hamiltonian cycle problem in planar digraphs with degree bound two*, Inf. Process. Lett. 8 (1979), 199–201, DOI https://doi.org/10.1016/0020-0190(79)90023-1 ; actual scan https://www.aya.or.jp/~babalabo/DownLoad/Plesnik%208.4.192-196.pdf . Section 2 conditions (i)–(iii), pp. 200–201, provide the literal-choice decision construction.

[GW26] Christoph Grüne and Lasse Wulf, *The complexity of blocking all solutions*, Theor. Comput. Sci. 1069 (2026), 115820, DOI https://doi.org/10.1016/j.tcs.2026.115820 ; actual PDF https://publications.rwth-aachen.de/record/1030399/files/1030399.pdf . Section 5.1, page 11 of the PDF/journal article, explicitly identifies [Pl79] as giving an SSP reduction for directed Hamiltonian cycle. Their Lemma 1 gives the analogous literal-edge property for undirected cubic graphs. Their clique-and-star invulnerability reduction is a close antecedent, but concerns a bounded adversarial deletion budget and does not give our random-subset amplification or the exact one-query counting reduction. No first literal-preserving decision reduction claim is made.

[CE72] V. Chvátal and P. Erdős, *A note on Hamiltonian circuits*, Discrete Mathematics 2 (1972), 111–113, actual PDF https://combinatorica.hu/~p_erdos/1972-02.pdf ; Theorem 3 gives Hamilton-connectedness under the strict connectivity versus independence inequality. The random block estimate is a direct elementary consequence.

The broad own-repository search of Hamiltonian spanning subgraphs, Hamiltonian reliability, Pak Hamiltonian, counting Hamiltonian subgraphs, and Grüne–Wulf terms found index/related graph hits but no matching theorem. The direct recent Pak–Zhang paper and Pak's current author notes explicitly distinguish induced and spanning versions; older counting and reliability literature contains #P-hardness results for various Hamiltonian-subgraph problems, not the stronger projected-counting classification proved here. Theorem 1 is stated only for the exact unweighted spanning-subgraph function and the stated single-query metric reductions. Independent raw/current/own review found no exact matching classification beyond the cited antecedents.


## 9. Reproducible finite diagnostic

The standalone JavaScript checker `PakHamiltonianProjectedCountingDiagnostic.js` accompanies the proof. Executing the exact integer and exhaustive finite checks gave:

```text
PASS 668 bipartite forced-path tests, 65536 unique-entry projection tests, 256 good-block converse tests, 278 exact balanced-radix tests
```

These are exhaustive small fixtures for the gadget projection, converse under internal spanning-path availability, forced-edge transformation, and signed integer coefficient decoding. They are not a substitute for the general proof, the cited SSP reduction, or the probabilistic block estimate.
