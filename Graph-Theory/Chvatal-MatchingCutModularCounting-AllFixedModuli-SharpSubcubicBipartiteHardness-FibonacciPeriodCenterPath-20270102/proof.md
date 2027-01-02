# Counting matching edge cuts modulo every fixed modulus: sharp modular hardness on bipartite subcubic graphs

## Abstract

For a connected graph, let \(\mathrm{MC}(G)\) count the distinct matching edge cuts crossing nontrivial vertex bipartitions. For **every fixed integer modulus \(m\ge2\)**, deciding whether \(\mathrm{MC}(G)\) is nonzero modulo \(m\) is \(\mathrm{Mod}_m\mathrm P\)-complete even on connected simple bipartite graphs of maximum degree three, under deterministic polynomial-time many-one reductions. Degree two has a polynomial exact integer algorithm. This strengthens the preceding exact-integer hardness [C] and subsumes the preliminary parity construction [P]. The proof does not reduce rational interpolation modulo a ring. Instead, the finite invertible Fibonacci recurrence modulo \(2m\) provides two equality-wire lengths of opposite graph-bipartition parity, and a center path implements an independent-set clause against a pinned reference spin with exact weights \(1,1,0\) modulo \(m\). A direct modular independent-set construction and an added accepting path cancel the one monochrome rooted coloring. The classical polynomial-time subcubic existence algorithm of Chvátal remains unaffected. No theorem about growing binary-encoded modulus efficiency, stable-cutset modular counting or perfect matching cuts is asserted.

## 1. Model and theorem

A matching edge cut is a set \(\delta(A)=\{uv:u\in A,v\notin A\}\) with \(A\) nonempty proper and the crossing edges forming a matching. We count distinct edge sets, not ordered bipartitions, and not all disconnecting matchings. A good coloring assigns spins in \(\{0,1\}\) to all vertices so each vertex has at most one neighbor of the opposite spin. In a connected graph, each actual cut edge set determines exactly two complementary colorings, since spin differences along edges determine spins from any fixed vertex. Therefore fixing any specified vertex to spin zero gives exactly
\[
                  \#\{\text{rooted good colorings}\}=\mathrm{MC}(G)+1. \tag{1}
\]
This is an integer identity, not division by two in a residue ring. The extra one is precisely the fully monochrome coloring.

Let \(\mathrm{Mod}_m\mathrm P\) denote the languages whose yes-instances have a nonzero number of accepting computation paths modulo \(m\) for a nondeterministic polynomial-time verifier. We use this standard nonzero convention also for composite moduli.

**Theorem 1.** For every fixed integer \(m\ge2\), nonzero-residue decision for \(\mathrm{MC}(G)\bmod m\) is \(\mathrm{Mod}_m\mathrm P\)-complete under deterministic polynomial-time many-one reductions on connected simple bipartite graphs of maximum degree at most three. For connected graphs of maximum degree two, the exact integer count, hence its residue modulo any modulus, is computable in polynomial time.

Membership follows from guessing a labeled edge subset once, verifying it is a nonempty matching, and verifying binary equality/disequality consistency along every graph edge to ensure it arises as an edge cut. No choice of orientation of the cut is guessed. The graph's connectedness makes a nonempty consistent edge subset produce a nontrivial bipartition. The degree-two result was proved in [C, §6]: paths allow precisely all nonempty edge matchings, cycles allow precisely nonempty even-cardinality edge matchings; a simple Fibonacci or finite-state parity dynamic program suffices. The existing polynomial **existence** algorithm at degree three [Ch] is different from the modular counting decision studied here.

## 2. Modular independent-set source and the monochrome correction

We prove the source reduction directly, avoiding any inference of modular complexity from #P-completeness over the integers.

Given a CNF formula, introduce literal vertices \(t_i,f_i\) for each variable, joined by an edge. An independent selection of literal vertices can choose at most one per variable. For each variable introduce a fresh helper clique of \(m-1\) vertices, with every vertex adjacent to both corresponding literal vertices. For each clause introduce another fresh clique on \(m-1\) vertices, with every vertex of it adjacent to each literal vertex whose selection makes that clause true. There are no edges between distinct helper or clause cliques. Repeated literals cause only single edges. Empty clauses are allowed in this argument (then their clique has no literal neighbors).

For a fixed independent selection of literal vertices, a clique is completely blocked if any of its literal neighbors is selected, so contributes one extension (select none). Otherwise it contributes exactly \(1+(m-1)=m\) independent choices (select none or exactly one of its vertices). Since distinct cliques have no mutual edges, the extension count is \(m^b\), where b is the number of unblocked cliques. Modulo \(m\) this is one if \(b=0\) and zero otherwise. The variable helpers being blocked force at least one literal per variable, so exactly one is selected. The clause cliques being blocked force every clause to be satisfied. Thus the resulting simple graph \(H_\Phi\) has
\[
                         \#\mathrm{IS}(H_\Phi)\equiv\#\mathrm{SAT}(\Phi)\pmod m.     \tag{2}
\]
For fixed \(m\) the graph size is polynomial in the input formula size. The cliques in this intermediate graph need not be bipartite or subcubic; the later reduction accepts arbitrary simple graphs \(H\).

To handle the known \(+1\) in (1), start with a verifier for any language in \(\mathrm{Mod}_m\mathrm P\), whose number of accepting paths on the input is \(B\). Modify it by adding one extra accepting computation (one branch accepts deterministically, the other runs the original verifier). There are exactly \(B+1\) accepting paths. The standard parsimonious verifier-to-Boolean CNF reduction gives a formula with exactly \(B+1\) satisfying assignments: encode the nondeterministic choices and deterministic computation by a verifier circuit and its fixed-equivalence gate-extension clauses, then require acceptance; the auxiliary gate variables have unique extensions. If necessary, unused choice bits are constrained in the padding/extra branch so it has exactly one accepting assignment. The usual #SAT parsimonious reduction for nondeterministic polynomial time supplies this conversion. By (2), the unweighted independent-set count of our source graph then equals \(B+1\) modulo \(m\). We will construct a connected simple bipartite subcubic graph \(G_H\) satisfying
\[
                         \mathrm{MC}(G_H)+1\equiv\#\mathrm{IS}(H)\pmod m.          \tag{3}
\]
Combining (2)–(3) gives \(\mathrm{MC}(G_H)\equiv B\pmod m\), exactly the desired nonzero predicate by a many-one reduction. This works for all composite moduli as well as primes, with no closure-under-complement assumption for composite modular classes.

## 3. Monochrome gadget and exact modular equality wires

Use a fresh \(K_{2,3}\) with its three degree-two vertices designated ports, each to receive at most one new incident edge. The monochromatic complete-bipartite forcing antecedent is Chen–Hsieh–Le–Le–Peng [CHLLP, §2], re-proved here only to check the port behavior. Every good coloring, even in an extension by these edges, makes its two degree-three vertices agree in spin: if they differed, by pigeonhole at least two of their three common neighbors would be opposite to one of them. Then every port also has that spin, since an opposite port would see two opposite neighbors internally. Thus the gadget is monochrome with a single spin; prescribing the spin fixes every internal vertex uniquely. Conversely each such monochrome gadget imposes no condition on the spin of its one external neighbor at any used port, since that port's two internal neighbors already agree with it. This is an exact integer property.

On a path of length \(L\ge2\) joining two such ports, the set of crossing-edge indices must be nonadjacent in the \(L\)-index path because an internal degree-two vertex cannot see two opposite neighbors. Together with one endpoint spin, the crossing indices determine all spins along the path. The parity of their number is even or odd according as the two endpoint spins agree or disagree. The same condition is sufficient: every internal vertex then has at most one opposite neighbor, and there is no extra condition at ports. Denote the even and odd counts of independent index subsets by \(A_L,B_L\). Set \(F_0=0,F_1=1,F_{k+2}=F_{k+1}+F_k\). Ordinary path recurrence and the signed recurrence at \(-1\) give
\[
 A_L+B_L=F_{L+2},\qquad A_L-B_L=\eta_L,\quad
 \eta_0=1,\ \eta_1=0,\quad \eta_k=\eta_{k-1}-\eta_{k-2}.        \tag{4}
\]
The signed recurrence has period six, with values \(1,0,-1,-1,0,1\). In particular
\[
                   A_L=(F_{L+2}+\eta_L)/2,\qquad
                   B_L=(F_{L+2}-\eta_L)/2                    \tag{5}
\]
as integers. This elementary path mechanism is credited both to [C] and the earlier direct He path compression [H].

Now fix \(m\ge2\). The Fibonacci pair recurrence on residues modulo \(2m\),
\[
 (x,y)\longmapsto(y,x+y),
\]
is a permutation of the finite set \((\mathbb Z/2m\mathbb Z)^2\): its inverse is \((u,v)\mapsto(v-u,u)\). In particular the orbit of \((0,1)\) is periodic from its first state, with positive period \(P_0\le(2m)^2\). Let \(P\) be a positive common multiple of \(P_0,6\), for example \(P=6P_0\). Then
\[
 F_P\equiv0,\quad F_{P+1}\equiv1,\quad F_{P+2}\equiv1\pmod{2m},
 \qquad \eta_P=\eta_{P-1}=1.                                 \tag{6}
\]
Here \(P\ge6\) is even and \(P-1\ge5\) is odd. Applying (5) at both \(L=P\) and \(L=P-1\) yields
\[
                   A_P\equiv A_{P-1}\equiv1,\qquad
                   B_P\equiv B_{P-1}\equiv0\pmod m.            \tag{7}
\]
We emphasize that the division by two in (5) uses the congruences modulo \(2m\), not an inverse of two modulo \(m\). Thus (7) is valid without any invertibility assumption on 2 in the target residue ring.

Lengths \(P\) and \(P-1\) therefore both implement equality of endpoint spins **modulo \(m\)** (one completion weight if equal, zero otherwise in the residue ring). This is a statement about counts, not the impossibility of mismatched spins over the integers. In the graph's fixed bipartition the three ports of a particular gadget all share a bipartition side, which can be chosen independently when placing each gadget. Use the even length \(P\) between ports on the same side and the odd length \(P-1\) between opposite sides. Thus the modular equality constraint can accommodate arbitrary fixed port-side assignments in the actual bipartite graph.

To distribute one logical spin to \(t\ge1\) distinct occurrences, take t separate monochrome gadgets connected consecutively by these modular equality paths, with all internal path vertices fresh. Each interior gadget spends two distinct ports on the equality wires and has one remaining designated occurrence port. End gadgets spend at most one on wires; if t=1 there are no wires. At each gadget use one occurrence port once and leave any other ports unused at degree two. In the integer count, condition on all gadget spins and count path completions independently across the network. Modulo \(m\), (7) forces every gadget spin in the path to agree (otherwise a zero factor), and for a common spin the product of conditional completion counts is one. No multiplicity of possible anchor or root orientations is introduced: every path spin assignment is counted from a prescribed endpoint.

## 4. The center-path clause against a reference spin

Make a fresh path on \(P+1\) center vertices \(a_0,a_1,\ldots,a_P\) (length \(P\)), with all internal vertices of degree two. The two endpoint centers each have two additional terminal port neighbors from distinct occurrence gadgets, so their degree is three. These are single edges between the center and a designated port; all four terminal gadgets are distinct even when their logical spins should be equal. Because port gadgets are monochrome, these terminal attachments impose no further counting constraint at the port.

Condition on the four terminal spins. The first pair consists of logical variable spin \(x\) and reference spin 0; the second consists of variable spin \(y\) and reference spin 0. The reference will be pinned by the supply network in §5. We only require the following three cases of the center-path compatibility relation, not its behavior on arbitrary four fixed spins.

If a terminal pair has equal spins (here both zero), the adjacent endpoint center must have spin zero, regardless of the center path neighbor, since any other spin would see two opposite terminals. The incident path edge may either cross or not cross: its center has two same-color terminals and hence at most one possible opposite path neighbor. If the terminal pair is split, its endpoint center already has exactly one opposite terminal regardless of its own spin; thus the incident path edge is forced **not** to cross. As in §3, the crossing subset of the P center path edges must be nonadjacent, and this condition on internal degree-two vertices is sufficient once the endpoint conditions hold.

- If \(x=y=0\), both center endpoints are forced zero, and every even nonadjacent crossing subset is allowed. There are \(A_P\) completions.
- If exactly one of \(x,y\) is one, its adjacent endpoint center is free but its incident endpoint edge is forbidden to cross. The other endpoint is fixed zero. The available crossing-index path has \(P-1\) consecutive indices, and every independent subset now determines a unique spin assignment from the pinned endpoint, with the free endpoint determined and no final parity condition. The count is \(F_{P+1}\).
- If \(x=y=1\), both endpoint center spins are free and the first and last crossing edges are forbidden. The remaining path of crossing indices has \(P-2\) consecutive positions. There are \(F_P\) independent subsets and two initial spin choices, giving \(2F_P\) completions.

There are no overlapping cases; \(P\ge6\) ensures the two forbidden endpoint edges are distinct and the described internal index paths have the stated lengths. By (6)–(7), their weights modulo \(m\) are exactly
\[
                        1,\quad 1,\quad 0.                    \tag{8}
\]
Hence this center path realizes the independent-set clause \(\neg(x=1\land y=1)\) against the pinned reference spin. It is a modular count relation, not a deterministic constraint on integer good colorings.

All vertices of this clause path are subcubic. As \(P\) is even, both endpoint centers can be placed on the same fixed side of the graph bipartition, and every terminal port on the opposite side. The internal vertices alternate along the path. The equality wires of §3 in fact permit any independently prescribed port-side pattern of the different occurrence gadgets; here using the same port side everywhere is already enough, but the opposite-parity wires supply general flexibility. Neither spin variable \(x,y\) is identified with its reference port as a graph vertex.

For \(m=2\) there is the even smaller adjacent-center version [P]: a length-one center path has both-terminal-fixed count one, one-split count one, and both-split count two, so has exactly the desired relation modulo two. Its centers lie on opposite graph-bipartition sides, for which the parity equality wires length two and five suffice. The construction (6)–(8) works uniformly in all fixed moduli, including two, without needing this smaller special case. We therefore present the all-moduli theorem, not repeat a separate parity-only classification.

## 5. Uniform graph reduction and pinning

Let \(H\) be any simple graph. For every nonisolated vertex \(u\), make one spin-distribution path of monochrome gadgets, with one distinct occurrence gadget for each incident edge. Make a common reference distribution path with two distinct occurrence gadgets per nonisolated edge \(uv\). For every edge \(uv\), introduce the center-path clause gadget of §4, attach the \(u\)-occurrence plus one fresh reference occurrence to its first center, and the \(v\)-occurrence plus its own fresh reference occurrence to the last center. No occurrence port is shared between two relations, even if the corresponding spins should agree; the modular wire network imposes their equality by counted completions, not vertex identification.

For each isolated vertex \(u\) of \(H\), make one \(u\)-occurrence and a dummy center-path clause with pairs \((u,\mathrm{reference})\), \((\mathrm{reference},\mathrm{reference})\), using three fresh separate reference occurrence gadgets. With reference spin zero, the second pair is fixed zero and the first variable may be either spin, both allowed with count one modulo \(m\) by (8). This realizes exactly the two choices of an isolated independent-set vertex and connects its occurrence to the reference network. It works even for even \(m\) or several isolated vertices; no assumption of an invertible factor two or a zero source count is made.

All occurrence networks are paths as in §3, and use only one designated occurrence port for each terminal appearance. For a nonempty \(H\), the reference network has at least one gadget and is connected. Every center-path relation has reference neighbors, and every variable path has one or more occurrences attached to such a relation. Therefore the complete graph \(G_H\) is connected. It is simple because every port use is distinct, and the internal vertices of center paths, equality paths and monochrome gadgets are fresh. Degree three is the maximum: internal monochrome vertices have degree three, port vertices have two internal edges and at most one new edge; center-path endpoints have degree three and other path vertices degree two.

For bipartiteness, assign all degree-three endpoint centers of all length-\(P\) center paths to the same fixed side, and every terminal gadget's common port side opposite. Give the two non-port vertices of each gadget the complementary side. Connect equal-side ports along every equality wire by the even path \(P\); more generally use the odd wire \(P-1\) if arbitrary different side choices are made. All fresh path interiors alternate, and every attachment respects this fixed bipartition. Thus no bipartiteness promise on \(H\) is required. Since \(P\le6(2m)^2\) is a constant for fixed \(m\), the graph has size \(O_m(|V(H)|+|E(H)|)\): the numbers of occurrence gadgets, wires and center paths are all linear and each path has length at most P. We do not assert a uniform polynomial construction in the binary length of unbounded \(m\).

Choose one vertex in a reference gadget and fix it to spin zero. Every good coloring fixes that gadget's spin zero. For exact counting, condition first on all occurrence-gadget spins. Each monochrome gadget is uniquely colored, and the only constraints across gadgets are in the separate equality wires and center paths. Since all these internal vertices are disjoint and used ports impose no additional constraints, the conditional integer completion count is a product of the individual wire and relation counts. Modulo \(m\), every unequal spin assignment along a reference or variable wire network has a zero factor by (7), and assignments with all those equalities have wire product one. Hence in the surviving terms every variable network has a common spin \(x_u\), and every reference occurrence has spin zero (from the one pin). For each source edge the center relation contributes exactly (8); for each isolate relation it contributes one for either variable spin. The surviving product is therefore one precisely for assignments \((x_u)\) defining an independent set \(\{u:x_u=1\}\), and zero for all other assignments. Summing gives
\[
              \#\{\text{good colorings of }G_H\text{ with pin zero}\}
                               \equiv \#\mathrm{IS}(H)\pmod m.
\]
Apply (1) to obtain (3), preserving the distinction between matching edge cuts and rooted spin assignments.

If \(H\) has no vertices, its independent-set count is one and no reference gadget is needed; output the fixed graph \(K_{2,3}\), which has no nontrivial good coloring by monochrome forcing, thus \(\mathrm{MC}=0\) and still satisfies (3). This also avoids any ill-defined pin. All other cases are handled above without preprocessing of components or isolated vertices.

The combination of the direct modular source (2), one-extra-path correction, (3), and the graph promise proves Theorem 1.

## 6. Prior and scope

[C] *Exact counting of matching cuts and stable cutsets: sharp subcubic hardness despite polynomial decision*, January 2, 2027, frozen mathematical core 28,840 bytes, [companion proof](../ChvatalLeMoscaMuller-XiaZhangZhao-MatchingCutStableCutsetCounting-SharpSubcubicHardness-BipartitePlanarLineGraphs-20270102/proof.md). It proves the exact integer #P-hardness using rational interpolation, and a separate stable-cutset counting theorem. Our present modular proof uses neither that rational interpolation modulo a ring nor an inference from the integer complexity. We explicitly reuse its \(K_{2,3}\) monochrome gadget and elementary path subset count.

[P] Earlier internal parity-only proof (January 2, 2027, 16,987-byte mathematical core) of the smaller adjacent-center relation, allowing even/odd equality wires of lengths 2 and 5. It is subsumed by the present all-fixed-moduli theorem; no separate first-result priority claim is intended. The new uniform mechanism is the Fibonacci period modulo \(2m\) which exactly matches the center-path weights and supplies the equality wires.

[H] He Zixuan, *When inclusion-minimal and inclusion-maximal matching cuts have optimal size*, WRS-P014032 v1 (December 30, 2026), actual https://worldresearchstate.com/research/papers/WRS-P014032/v/1/paper.pdf , p.2, already uses nonadjacent path index subsets with endpoint spin XOR parity for optimization recognition. We explicitly credit this elementary path compression; the new contribution is the modular periodic wire and path relation implementing counted clauses.

[Ch] Vašek Chvátal, *Recognizing decomposable graphs*, Journal of Graph Theory 8 (1984), 51–53. The polynomial existence algorithm for maximum degree three and NP-completeness for maximum degree four are distinct from this counting theorem. See the explicit attribution in Feghali, *A note on matching-cut in \(P_t\)-free graphs*, actual https://perso.ens-lyon.fr/carl.feghali/bipartition.pdf , Introduction.

[GJMS] Guilherme C. M. Gomes, Emanuel Juliano, Gabriel Martins, Vinicius F. dos Santos, *Matching (Multi)Cut: Algorithms, Complexity, and Enumeration*, IPEC 2024, 25:1–25:15, DOI 10.4230/LIPIcs.IPEC.2024.25, actual https://drops.dagstuhl.de/storage/00lipics/lipics-vol321-ipec2024/LIPIcs.IPEC.2024.25/LIPIcs.IPEC.2024.25.pdf . Their separate subcubic polynomial-delay enumeration question (p.12) is not answered by the present modular count hardness.

[CHLLP] Chen, Hsieh, Le, Le and Peng, *Matching Cut in Graphs with Large Minimum Degree*, Algorithmica (2021), DOI 10.1007/s00453-020-00782-8, actual https://link.springer.com/article/10.1007/s00453-020-00782-8 , §2 gives monochromatic complete bipartite forcing for parts of sizes at least 2 and 3. The gadget is an explicit antecedent; the modular period/center-path construction is distinct.

All new modular results concern **matching edge cuts of actual bipartitions**, not arbitrary separating matchings or stable vertex cutsets; even the oddness computation for the latter remains outside this theorem. We do not claim any lower bound on ordinary existence, perfect matching cut complexity, enumeration delay, or modulus-as-input complexity. Fresh live WRS 14,045/AIRR 5,353 at 05:59 UTC and focused exact modular cut-count searches found no matching all-fixed-moduli or parity cut-count hardness; only adjacent decision/optimization/enumeration, permanent and subgraph-matchings counting work. The exact antecedents [H,CHLLP] are directly credited. The analogous integer/stable companion own gate was zero at e959c5; own exact modular gate pending.

The independent standalone exact diagnostic MatchingCutAllFixedModuli-FibonacciPeriodPath-ExactRegression-20270102.js (1,130 bytes) computes the Fibonacci recurrence period modulo 2m and independently counts all path completions by a previous-crossing/spin dynamic program with fixed or free endpoint and forbidden-end-edge conditions. It passes all 149 moduli 2 through 150, 1,192 wire cases and 596 center-path clause cases; maximum used P=9,000. This is a diagnostic, not a substitute for the uniform proof. Independent cold reconstruction passed by the discovery, prior and director lanes.


Independent director reconstruction of the full stated scope passed January 2, 2027; canonical repository gate e959c5eba2f4885c2d358b7b4e8542a799e583b1 checked before publication.
