# Exact counting of local ordering constraints on bounded-treewidth graphs, with polynomial-time planar perfect elimination counting

Blake Stone — January 1, 2027

## Abstract

We give an exact dynamic program for counting permutations of a graph that satisfy local earlier-neighbor, later-neighbor and later-neighbor-clique requirements. The running time is \(n^{O(w)}\) when a width-\(w\) tree decomposition is supplied. A state records the order of its bag, counts of processed vertices in inter-bag gaps, and whether each bag vertex has any processed outside neighbor earlier or later. The clique condition is enforced without storing identities of these outside neighbors: distinct child interiors have no cross edges. The method counts perfect elimination orderings, rooted or unrooted successive vertex orderings, and prescribed st-numberings on bounded-treewidth graphs. In particular counting perfect elimination orderings on arbitrary planar graphs is polynomial-time, since nonchordal graphs have zero such orderings and chordal planar graphs have treewidth at most three. This provides the positive side of another planar variant in the concluding open-problem discussion of Arenas–Schild–Subercaseaux (2026).

## 1. Source and theorem

M. Arenas, M. A. Schild and B. Subercaseaux, *Hardness of Counting Orderings: Taking Gadget Amplification to the Limit*, arXiv:2606.29157v2, November 4, 2026, https://arxiv.org/pdf/2606.29157v2, §1.1 defines perfect elimination orderings and proves their #P-completeness already on split graphs (Theorem 1.1). Sections 1.2 and 7 define and treat successive vertex orderings, st-numberings and shellings. Section 8, printed p.24, leaves the complexity of planar versions of the counting problems studied there open in general. We give a direct bounded-treewidth ordering algorithm and, as a consequence, polynomial-time computation for the planar perfect-elimination problem from that discussion. We do not claim that this answers unrestricted planar successive vertex orderings, st-numberings or shellings.

Let \(G=(V,E)\) be a finite simple undirected graph on \(n\) labeled vertices. A permutation \(\pi\) determines the earlier and later neighbor sets \(N^-_\pi(v),N^+_\pi(v)\) of every vertex. Let \(L,R,C\subseteq V\) be arbitrary designated vertex subsets (not necessarily disjoint). We require:

- \(N^-_\pi(v)\ne\varnothing\) for every \(v\in L\);
- \(N^+_\pi(v)\ne\varnothing\) for every \(v\in R\);
- \(N^+_\pi(v)\) is a clique for every \(v\in C\) (empty or singleton is automatically a clique).

**Theorem 1.** Given a tree decomposition of width \(w\) and polynomially many bags, the exact number of qualifying permutations is computable in \(n^{O(w)}\) time for \(w\ge1\) (and polynomial time for \(w=0\)), with polynomial-bit integer arithmetic. More explicitly, for a nice decomposition with \(M\) nodes the number of states per node is at most
\[
 S=(w+1)!\,4^{w+1}(n+1)^{w+2},
\]
and the number of arithmetic steps is \(O(M S^2 \operatorname{poly}(w,n))\). The result is XP in \(w\); no FPT claim is made.

**Corollary 2.** The number of perfect elimination orderings of an arbitrary planar graph can be computed in polynomial time. In fact it is polynomial-time for any fixed upper bound on the clique number of the input graph (zero on nonchordal input), and the algorithm supplies the same conclusion for all fixed bounded-treewidth graphs. Rooted/unrooted successive vertex ordering and st-numbering counts also have polynomial-time algorithms for every fixed treewidth bound. This corollary does not resolve their unrestricted planar cases.

## 2. Nice tree decomposition and separation properties

A tree decomposition is a tree \(T\) with a vertex bag \(B_t\) at each node, covering all graph vertices and all graph edges, such that the bags containing each given vertex form a connected subtree. Width is the maximum bag size minus one. We use a standard rooted nice decomposition with empty leaf/root bags and introduce, forget and join nodes. A supplied decomposition can be made nice with the same width and polynomial increase in size by inserting single-vertex changes along edges, binarizing branches with copied bags, and adding empty root/leaf chains. This standard transformation does not need a new graph property.

For a node \(t\), let \(V_t\) be the set of vertices present in any bag in the subtree rooted at \(t\). Let \(I_t=V_t\setminus B_t\) be its interior. The following basic separation facts are consequences of the defining connected-subtree and edge-cover conditions:

1. No vertex of \(I_t\) has a neighbor outside \(V_t\): the occurrence bags of an interior vertex cannot extend above \(t\), so every bag witnessing any incident edge lies within the subtree.
2. If \(t\) introduces \(u\) to a child bag, \(u\notin V_{\rm child}\). In particular \(u\) has no edge to the child's interior. To see this directly, if \(u\) appeared in that subtree but not in its root bag, its occurrence subtree would disconnect.
3. At a join, both child bags equal \(B_t\); their interiors are disjoint and there are no edges between them. Otherwise a vertex-occurrence subtree or an edge witness bag would violate connectedness/separation.

These facts hold for arbitrary nice decompositions, not only for clique trees.

## 3. State and exact invariant

For bag \(B=B_t\) of size \(b\le w+1\), a state consists of:

1. a permutation \(\sigma=(v_1,\ldots,v_b)\) of the bag;
2. gap cardinalities \(\mathbf g=(g_0,\ldots,g_b)\), nonnegative integers summing to \(|I_t|\). The gaps are before \(v_1\), between successive bag vertices, and after \(v_b\);
3. two bit vectors \(\ell,r\) indexed by the bag, recording for each bag vertex whether it has, among the interior vertices, at least one earlier neighbor and at least one later neighbor, respectively.

The table entry counts precisely the permutations \(\pi_t\) of \(V_t\) with the specified state, satisfying:

- for every required \(v\in I_t\cap L\) and \(v\in I_t\cap R\), its earlier or later neighbor nonemptiness condition, respectively, among \(V_t\);
- for every \(v\in C\cap V_t\), including the entire bag, its later neighbor set among \(V_t\) forms a clique.

The two nonemptiness conditions are postponed for bag vertices until they are forgotten, because future neighbors may still supply them. The clique condition is hereditary under restriction of a permutation and cannot be repaired if it already fails, so it is checked immediately for all processed vertices. Every interior vertex has no future neighbor outside \(V_t\), justifying this invariant. There is no need to remember the identities or relative order of the interior neighbors: their clique compatibility with every currently known later neighbor is guaranteed by the invariant, and the separation properties above determine what can happen with new vertices.

The table of an empty leaf has one entry: empty bag, a single zero-length gap, empty flags, count one.

In each transition below one accumulates contributions into the resulting state; states with impossible gaps or failed tests contribute zero.

## 4. Introduce, forget and join transitions

### 4.1. Introduce a vertex \(u\)

Let the child bag be \(B'\) and the parent bag \(B=B'\cup\{u\}\). The parent interior equals the child's interior. Take a child state and choose one of the \(b\) slots for \(u\) in its bag order (here \(b=|B|\)), thus obtaining the parent bag permutation \(\sigma\). The old gap of size \(g\) at that slot is split into two gaps of sizes \(j,g-j\) for each \(0\le j\le g\), while all other gaps are unchanged.

For each child permutation represented by the state, every such choice of slot and integer split describes exactly one position to insert the newly labeled vertex \(u\). Conversely deletion of \(u\) from a parent permutation recovers that slot, split and exact child permutation. Thus the transition has multiplicity one (not \(g+1\) for a fixed split, and not a binomial choice of subsets).

The bits of old bag vertices remain unchanged, since their interior set does not change, and the two bits for \(u\) are zero: the new vertex has no neighbor in the old interior by fact 2. To verify the clique invariant, first test that for every \(v\in C\cap B\) the later neighbors among the new bag form a clique, by direct adjacency and the known order \(\sigma\). Additionally, for each old bag vertex \(v\in C\cap B'\) for which \(u\) is a later neighbor, reject if the child's \(r(v)=1\). Indeed the old later interior neighbor would have to be adjacent to \(u\), which is impossible by separation. There are no other new later-neighbor pairs involving interior vertices: all old pairs already satisfy the child invariant; the new vertex itself has no interior neighbor, and an old interior vertex cannot gain any neighbor by this introduction. Hence these are exactly the necessary and sufficient new clique tests.

The earlier/later nonemptiness constraints for already interior vertices do not change. The parent entry receives the child count if the tests pass.

### 4.2. Forget a vertex \(u\)

The child bag is \(B'=B\cup\{u\}\), and the processed vertex set is unchanged. Take a child state. Before forgetting \(u\), enforce its postponed requirements: if \(u\in L\), there must be an earlier neighbor either in the known child bag order or certified by \(\ell(u)\); if \(u\in R\), a later neighbor either in the bag or certified by \(r(u)\). If either required test fails, discard the state. This is now final because \(u\) will be in the parent interior and has no neighbor outside the parent processed set by fact 1. Its clique property if required is already guaranteed by the invariant.

Delete \(u\) from the bag order; its two adjacent gap lengths \(g_j,g_{j+1}\) merge into \(g_j+1+g_{j+1}\), since \(u\) is now interior, and other gaps stay unchanged. For each remaining bag vertex \(v\) adjacent to \(u\), set \(\ell(v)=1\) if \(u\) preceded \(v\), or \(r(v)=1\) if \(u\) followed \(v\); preserve all existing true bits. Delete the bits for \(u\). No new clique tests are needed because the actual processed graph and full permutation have not changed, merely its description. Add the child count to this parent state, with multiplicity one. Each actual permutation has a unique state at the child and a unique induced parent state, so no overcount occurs when multiple child states merge.

### 4.3. Join two children with bag \(B\)

Combine any two child states having the same bag permutation \(\sigma\). Let their gap vectors be \(\mathbf g^1,\mathbf g^2\), and bits \(\ell_1,r_1,\ell_2,r_2\). The new gap counts are their componentwise sums, and the bits are their componentwise logical ORs. For every \(v\in C\cap B\), reject if both \(r_1(v)=1\) and \(r_2(v)=1\). Since there are no cross edges between distinct child interiors, two such outside later neighbors of \(v\) violate the required clique condition.

Conversely if no such conflict occurs, every qualifying later-neighbor set of a bag vertex lies in one child together with bag neighbors; the corresponding child's clique condition already checked precisely those pairs. Every interior vertex belongs to just one child and has no neighbor in the other interior; its relevant neighbor sets are unchanged. Its earlier/later nonemptiness and clique requirements thus remain valid. This proves the stated test is sufficient as well as necessary.

Within each gap, two fixed child permutations can be merged arbitrarily while retaining their internal orders, with exactly
\(\binom{g^1_j+g^2_j}{g^1_j}\)
possible interleavings in gap \(j\). Since the shared bag order is fixed, the choices for different gaps are independent and give exactly

\[
 W=\prod_{j=0}^b \binom{g^1_j+g^2_j}{g^1_j}
 \tag{1}
\]

merges of this pair of child permutations. Every parent permutation restricts uniquely to its two child permutations and hence to their states and this gapwise interleaving choice. The neighbor tests depend only on the state data, not the selected interleaving, because there is no graph edge between the interiors and every child order relative to bag vertices is preserved. Add the product of the two child counts and \(W\) to the parent entry. This counts every valid permutation exactly once.

## 5. Termination and complexity

By induction the stated invariant holds for all table entries (initialization and complete exact transitions have been established). At the empty root, its interior is the entire graph, and all requirements have therefore been enforced at all vertices. Its single-gap entry is precisely the sought count.

For fixed width \(w\), the maximum bag order contributes a factor \((w+1)!\), each bit pair contributes a factor 4 per bag vertex, and there are at most \((n+1)^{w+2}\) gap vectors (the sum constraint can only reduce this bound). This gives the state bound \(S\). An introduce transition chooses at most \(w+1\) slots and \(n+1\) splits and performs polynomially many bag adjacency tests. Forget is deterministic per state. A join can naively examine all pairs of child states, with a polynomially bounded cost per pair; no matching-state acceleration is needed for the claimed bound. Precompute binomial coefficients up to \(n\) by Pascal recurrence. Every table value counts permutations on a subset of at most \(n\) vertices and is at most \(n!\), so its bit length is \(O(n\log(n+1))\); the nonnegative contributions and partial sums are bounded by the resulting table counts because the counting proof gives disjoint contributions. Intermediate products can also be bounded directly by the same factorial or a fixed polynomial number of factorial-size factors, sufficient for polynomial bit lengths. This proves Theorem 1 with standard exact integer arithmetic.

## 6. Application to the source counting problems

**Perfect elimination orderings.** Take \(C=V,\ L=R=\varnothing\). A permutation is then a perfect elimination ordering (PEO) under the exact convention of ASS v2 §1.1. This yields an XP counting algorithm parameterized by a supplied tree decomposition.

For a planar graph, first apply standard chordality recognition. A graph has a PEO precisely when it is chordal, a classical equivalence (already recalled in ASS §1.1), so for nonchordal input the count is zero. A chordal graph of clique number \(\omega\) has a clique-tree decomposition of width \(\omega-1\), computable in polynomial time, for example via an ordinary PEO and maximal cliques. A planar graph has \(\omega\le4\), since \(K_5\) is not planar. Thus its chordal case has a computable width-at-most-three decomposition, and Theorem 1 runs in polynomial time. More generally the same argument works for a fixed clique-number bound on any graph, since nonchordal cases are zero without needing a decomposition. No promise of an embedding or chordality is needed for the planar-input algorithm.

**Rooted successive vertex orderings.** For a prescribed first vertex \(s\), take \(L=V\setminus\{s\}, R=C=\varnothing\). Then the first vertex must be \(s\): any other first vertex would violate its earlier-neighbor requirement. The condition that every later vertex has an earlier neighbor is equivalent to all nonempty prefixes inducing connected graphs, by induction. Thus the result counts rooted SVO exactly, including zero for disconnected graphs with more than one vertex. Sum over \(s\) to count unrooted SVO, using at most \(n\) table runs.

**Prescribed st-numberings.** For distinct \(s,t\) and \(n\ge3\), take \(L=V\setminus\{s\}\), \(R=V\setminus\{t\}\), \(C=\varnothing\). The first vertex must be \(s\) and the last \(t\); every internal vertex must have both an earlier and a later neighbor. Conversely, in ASS's prescribed st-numbering definition the first and last are \(s,t\) and every internal vertex has such neighbors. Its first internal vertex has only \(s\) earlier, so \(s\) has a later neighbor; its last internal vertex has only \(t\) later, so \(t\) has an earlier neighbor. Hence these endpoint requirements follow automatically when \(n\ge3\), and the qualifying permutations are exactly the source st-numberings. For \(n=2\) the prescribed order is uniquely determined and the internal condition is vacuous, even if the two vertices are nonadjacent, so return 1 separately; a source convention additionally requiring the edge \(st\) can simply be checked first. This proves the bounded-treewidth counting result without changing the source definition at small orders.

**Graph shellings (restricted scope).** A shelling of a graph is a successive vertex ordering of its line graph, as explicitly recalled in ASS §1.2. If a graph has treewidth at most \(w\) and maximum degree at most \(\Delta\), a width at most \((w+1)\Delta-1\) decomposition of its line graph is obtained by replacing each original bag by the set of all incident edges of vertices in that bag. Each original edge occurs in the union of the bag subtrees of its endpoints, a connected union because some bag contains both. Adjacent vertices of the line graph correspond to edges sharing an old vertex, and then appear together in every replaced bag of that old vertex. Thus the line graph conditions hold. The same SVO algorithm counts shellings in polynomial time for fixed \(w,\Delta\), treating the edgeless graph's empty order separately. It does not imply polynomial time for unrestricted planar shellings or even for bounded treewidth without controlling degrees.

## 7. Scope and prior attribution

The source's latest version directly defines PEO in §1.1 p.2 and states the planar-variant difficulty broadly in §8 p.24. The theorem here supplies the planar PEO answer by bounded-treewidth dynamic programming, without using the source's hardness method. It is a complement to the separate planar height-two #LE hardness solution using a pendant amplification gadget. It is not a claim that every planar ordering problem is easy or hard.

Bag relative-order dynamic programming, multinomial shuffling, and counting linear extensions on bounded-treewidth cover graphs are established antecedents. For example Eiben, Ganian, Kangas and Ordyniak, *Counting Linear Extensions: Parameterizations by Treewidth*, Algorithmica, DOI10.1007/s00453-018-0496-4, treats known polynomial-time counting for fixed treewidth and the parameterized hardness distinction. The present additional ordering-state information is the pair of outside-neighbor flags; the clique invariant and separation tests handle constraints that are not ordinary edge precedence constraints. Standard chordality recognition, chordal clique-tree construction and perfect elimination characterizations are classical (see ASS's reference Rose–Tarjan–Lueker [RTL76]). Prior work by Ibarra and others on generating all perfect elimination orderings, and work on counting acyclic moral orientations of chordal graphs, are adjacent but not the same tasks: counting orientations does not count all permutations inducing them.

Targeted exact searches for counting perfect elimination orderings of planar graphs, bounded clique number, or bounded treewidth identified these algorithmic antecedents, enumeration literature, and ASS general hardness, but not this explicit counting recurrence or planar answer. Raw WRS/AIRR exact PEO queries gave no hits. Independent scope and mathematical review requested. No first claim about clique-tree DP, FPT, exact planar SVO/st-counting, or unrestricted shellings is made.
