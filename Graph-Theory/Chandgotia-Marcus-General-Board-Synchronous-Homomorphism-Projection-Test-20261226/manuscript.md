# A finite projection test characterizes universal synchronous homomorphism gluing

Mathematical research manuscript, 26 December 2026. Independently internally audited; external review and publication priority remain provisional. This concerns the synchronous, same-vertex adjacency of Chandgotia–Marcus, not one-vertex-at-a-time graph recoloring or the usual exponential-graph Hom adjacency. It provides a finite necessary and sufficient test, the exact worst-case uniform diameter, finite witnesses for every finite diameter lower bound, and smaller structural criteria for bipartite and looped targets.

## 1. Source and conventions

Nishant Chandgotia and Brian Marcus, *Mixing Properties for Hom-Shifts and the Distance between Walks on Associated Graphs*, arXiv:1607.08357v4, Pacific Journal of Mathematics 294 (2018), §6B (arXiv §6.2), ask which finite graphs H have finite diameter of the associated walk graph for every connected undirected graph G without self-loops. Direct final-format PDF §6B p125 and arXiv PDF §6.2 p18 (see references) give the same question explicitly, with the walk graph adjacency defined as x_i∼_H y_i for every vertex i of G. The ambient paper studies infinite boards, including integer lattices, and the general-board question places no finiteness bound on G. We accordingly treat connected finite and infinite loopless boards. We also separately give the exact supremum across finite boards and explicitly distinguish a possible finite-only reading.

Graphs here are undirected, with no multiple edges; loops are allowed in the finite target H. A graph homomorphism preserves all edges including loops when present. For a board G, write W(G,H) for the graph with vertex set Hom(G,H), and with an edge between f and g whenever f(v)∼_H g(v) for every v∈V(G). A path means a finite sequence of such adjacent homomorphisms; its distance is infinity for points in different components. Loops in W(G,H) cause no issue, and the empty or singleton graph has diameter zero (equivalently we require the bound only for boards admitting homomorphisms). A board with no H-colorings has no pair to connect. The criterion can be used for disconnected H as well, though the source begins with a finite connected H. We allow H to have one vertex, with or without a loop.

Define the categorical (direct, tensor) square H×H by vertex set V(H)^2 and edge

    (a,b) ∼ (a',b') iff a∼_H a' and b∼_H b'.

Retain loops in this square. For each connected component C of H×H, there are two coordinate projection homomorphisms

    p_C(a,b)=a,  q_C(a,b)=b.

Define D(H)=max_C dist_{W(C,H)}(p_C,q_C), with infinity allowed, and set D(H)=0 for the vacuous empty target.

## 2. Main theorem

**Theorem 1.** For every finite target graph H,

    sup_{G connected finite loopless} diam W(G,H)
      = sup_{G connected loopless, arbitrary cardinality} diam W(G,H)
      = D(H).                                                (1)

Moreover:
- every connected loopless board G individually has finite diameter if and only if D(H)<infinity;
- D(H)<infinity is a finite decidable property: compute connected components C of H×H and test whether the two projections are connected in W(C,H);
- when D(H) is finite, the supremum in (1) is attained on a finite board;
- when H is itself loopless and D(H)=infinity, some finite connected loopless board already has disconnected walk graph;
- for arbitrary looped H and D(H)=infinity there is a countable connected loopless board with disconnected walk graph, and finite connected loopless boards with arbitrarily large diameters. We do not deduce from this alone that a finite board has disconnected walk graph in the partially looped case.

This is an exact finite characterization of the source's general-board condition, rather than merely a sufficient construction. If one reads that question as quantifying only over finite boards with no common bound, the theorem answers the all-finite uniform version, and also the finite-only version for loopless targets. These distinctions matter because all individual finite walk graphs may in principle be connected while their diameters are unbounded; our proof does not assume that cannot occur for partially looped H.

### Upper bound and sufficiency

Take any two maps f,g∈Hom(G,H), with G connected. By the universal property of the categorical product, their joint map

    F:G→H×H,    F(v)=(f(v),g(v))

is a graph homomorphism. Its image is contained in a single component C of H×H, even if G has infinitely many vertices. If p_C=h_0,h_1,...,h_t=q_C is a walk in W(C,H), then

    f=h_0∘F, h_1∘F, ..., h_t∘F=g

is a walk in W(G,H), since every composition remains a homomorphism and pointwise adjacency survives precomposition. Hence dist(f,g)≤dist(p_C,q_C). If D(H)<infinity this holds for every pair in every board, proving the claimed universal upper bound. If D(H)=infinity the upper bound in the extended nonnegative reals is automatic.

### Exact lower bound for loopless targets

If H has no loops, all C are connected loopless finite boards. In each C the projection pair itself witnesses that diam W(C,H)≥dist(p_C,q_C). Taking the maximum proves equality and the finite disconnected witness when D(H)=infinity. This also resolves all quantifier issues for loopless targets.

### Removing source loops for general targets

For a finite connected component C of H×H, and a positive integer s, define its loopless s-fold blowup G_s(C) as follows. Replace each vertex u∈C by s distinct clones (u,1),...,(u,s). Whenever u≠v are adjacent in C, join every clone of u to every clone of v. If C has a loop at u, join every two distinct clones of u (thus form a clique, not a loop). No other edges are used. The natural quotient map b:G_s(C)→C is a homomorphism. For a component having at least two vertices, or a singleton with a loop, the blowup is connected when s≥2. Indeed distinct clone classes joined in C are linked by complete bipartite edges, and clones within a class can be linked through a neighboring class, or directly if it has a loop. A singleton component without a loop needs no blowup: it is already an admitted connected loopless board and its projection distances can be used directly.

The pullbacks f_s=p_C∘b and g_s=q_C∘b are homomorphisms on the loopless board.

Suppose that for this pair there exists a synchronous walk

    f_s=F_0,F_1,...,F_t=g_s.

For each original vertex u, every clone has a full color trajectory

    (F_0(u,l),F_1(u,l),...,F_t(u,l)) ∈ V(H)^{t+1}.

There are at most h^{t+1} possibilities, where h=|H|. If s>h^{t+1}, then within each clone class corresponding to a looped u there are two distinct clones with the very same full trajectory, by pigeonhole. Choose one of these clones as representative of u. For each unlooped u choose any clone. For 0≤i≤t define h_i(u)=F_i(chosen clone of u). Every edge between distinct u,v is preserved by h_i, because the chosen clones are adjacent in G_s(C). Every loop at u is preserved by h_i as well, because the two clones with the same full trajectory are adjacent at every fixed time and have the same color, forcing that color to have a loop in H. This is exactly why requiring repeated complete trajectories, rather than repeated individual colors at each time, is necessary. Consecutive h_i,h_{i+1} are pointwise adjacent because each u uses the same chosen clone at all times. Finally h_0=p_C and h_t=q_C. We have pushed the walk down to C with exactly its length.

Consequently for any integer T≥0, choosing s>h^{T+1} prevents a walk of length≤T on G_s(C) unless a walk of that length already exists on C. If D_C:=dist(p_C,q_C)<infinity and D_C≥1, put T=D_C−1 and choose such s. The pulled-back pair has distance≥D_C, while the upper pullback construction gives distance≤D_C. Thus exactly D_C is witnessed on a finite loopless connected board. If D_C=0 then any pullback pair agrees and a trivial board witnesses distance zero. If D_C=infinity, every integer T gives a finite board with diameter>T (possibly infinite). This proves equality of the first supremum in (1), including attainment when finite, for all H.

Finally replace each vertex of C by countably infinitely many clones with exactly the same edge rules. This countable loopless blowup G_infinity(C) is connected except the already handled unlooped singleton case. For any purported finite walk the number of possible finite trajectories is finite, so the same repeated-trajectory selection descends it to C. Thus if D_C=infinity the two pulled-back projections are truly disconnected on this one connected countable board. This proves necessity of D(H)<infinity for the source's all-board question and completes the theorem.

### Algorithm and constructive bound

There are at most h² vertices in each C, and at most h^{h²} possible functions C→H. Enumerate them and retain those preserving every edge and loop. The adjacency test between two retained functions checks at most h² pointwise relations. Breadth-first search from p_C to q_C computes each exact component projection distance, or certifies it infinite. Thus D(H) is decidable by a finite graph computation depending solely on H. If finite, it is at most h^{h²}−1 (any shortest path is simple, except the zero-length case), and the same uniform diameter bound holds simultaneously for every board, however large. In fact the maximum exact value D(H) is sharp by the finite witnesses above. This elementary algorithm is not claimed polynomial time. Reachability can also be decided in polynomial space in h by an implicit graph search: a function uses O(h² log h) bits, an edge can be checked in polynomial time, and the logarithm of the vertex bound is O(h² log h); Savitch's reachability recursion therefore gives a polynomial-space decision algorithm without explicit enumeration storage.

## 3. Smaller structural characterizations and exclusions

The finite criterion is general. It also supplies a more elementary characterization in important target classes by testing identity homomorphisms instead of binary ones.

**Proposition 2 (target with a loop).** Let H be finite connected with a looped vertex c. The all-board condition holds if and only if the identity endomorphism id_H and the constant mapping u↦c are connected in W(H,H) (where the board H retains its own loops). Necessity follows by applying the all-board condition to the countable loopless blowup of H used above: pull back id_H and the constant via the quotient, and push down any finite walk by repeated trajectories at looped classes. (If H is a looped singleton the statement is trivial.) Sufficiency follows immediately by precomposition: any f:G→H is connected to the constant on G, so any two maps are connected. If the id-to-constant distance is s, the universal bound is at most 2s. The property and this criterion do not require H to be reflexive; all loops in the board H are checked during the identity walk. In the fully reflexive case the same necessary identity walk follows already from the finite board obtained by deleting loops in H, because every target vertex has a loop.

**Proposition 3 (bipartite loopless target).** Let H be finite connected bipartite with at least one edge uv. Define e:H→H by mapping the bipartition classes to u and v respectively. Then the all-board property is equivalent to connectivity of id_H and e in W(H,H), an ordinary finite loopless-board test. Necessity uses the board H itself. For sufficiency, precompose the endomorphism path with every f:G→H. All such maps produce e∘f into the target edge. Since G is connected, any two maps into that edge either agree or are its pointwise flip (a single synchronous edge). The same statement holds for the one-vertex board. Thus any two f,g are connected in at most 2s+1 steps, where s is the id-to-e distance. The connected bipartite singleton without a loop admits only singleton connected boards with homomorphisms and has the property vacuously, D(H)=0.

These conditions are broader in form than insisting on a single collapsing map whose iterates reach the terminal edge or looped point. If H is collapsible as in the source, iterating its map already gives the relevant path, restoring the source sufficient criterion. We do not assert that a one-step collapsibility criterion is necessary or equivalent to the path test.

**Proposition 4 (projective-core obstruction).** Let H be finite connected, loopless and nonbipartite. Suppose its core C_0 is projective, meaning every idempotent homomorphism C_0^k→C_0, k≥2, is a coordinate projection; two-projectivity alone suffices. Then H does not have the all-board gluing property. In particular every complete graph K_h, h≥3, fails for general boards, including K_4 despite the source's positive block-gluing statements for its lattice boards.

Proof. First the property descends to any retract C_0 of H: given two homomorphisms into C_0, compose them with the inclusion into H, take an H-valued synchronous homomorphism walk, and postcompose each step with the retraction. This remains a synchronous walk and restores the original endpoints. The finite graph core of a connected H is connected, every endomorphism of a core is an automorphism, and a retraction exists; these also follow by choosing an induced minimum-vertex homomorphically equivalent subgraph and composing maps so that the composite automorphism is inverted. For a loopless nonbipartite H the core is again loopless and nonbipartite: otherwise a homomorphism H→C_0→K_2 would make H bipartite.

Now C_0×C_0 is connected, since C_0 is connected and nonbipartite. To justify this without a product-graph theorem, any two vertices in each coordinate can be joined by walks of both parities (insert an odd closed walk via a path to an odd cycle), and lengths of the same parity can be increased in increments of two by backtracking. Hence choose coordinate walks of equal length and combine them pointwise.

Every homomorphism f:C_0²→C_0 has diagonal restriction a(x)=f(x,x) an endomorphism, hence automorphism. Then a^{-1}∘f is idempotent; by two-projectivity it is a projection. Thus every homomorphism out of this square is of one of the two forms a∘p or a∘q with an automorphism a. No map of the first form can be adjacent synchronously to a map b∘q of the second form: choose coordinates x,y with a(x)=b(y), using surjectivity, and the corresponding pointwise adjacency would require a loop in C_0. The two families are disjoint because |C_0|≥3. Therefore the projections lie in different components of W(C_0²,C_0). Theorem 1 proves failure for C_0 and hence H.

For complete graphs a direct proof of the two-projectivity used here is useful and self-contained. In K_h², two distinct points are adjacent exactly when both coordinates differ. Every independent set is contained in one row or one column: if it contains two points sharing a row but with distinct second coordinates, every other point must share the row in order not to be adjacent to one of those two. The column case is symmetric, and singleton sets are contained in rows/columns. Thus every independent set has size≤h, and one of size h is a whole row or column. A homomorphism K_h²→K_h is a proper h-coloring of h² points, so every color class has exactly h points, and all are whole rows or all whole columns (a row and a column would intersect). Therefore it is a projection followed by a vertex permutation, and in the idempotent case the permutation is identity. This proves the stated complete-graph example without relying on a separate projectivity theorem.

These structural consequences do not claim a full elementary list of the possible nonprojective nonbipartite cores; Theorem 1 already decides all their cases exactly. The projective-core exclusion is a strong illustration of why arbitrary boards differ from the lattice-only question, even for familiar targets.

## 4. Scope and sources

Primary source directly checked 2026-12-26:
- N. Chandgotia and B. Marcus, arXiv:1607.08357v4, https://arxiv.org/pdf/1607.08357, §6.2, and authors' final-format PDF https://personal.math.ubc.ca/~marcus/pubs_electronic/Mixng_Hom_Nishant.pdf §6B p125. The latter literally begins with connected undirected loopless G, defines pointwise adjacency, asks for which targets all such boards have finite walk diameter, and gives collapsible graphs as sufficient. The separately numbered lattice block-gluing decidability question is not answered here.
- Universal property of categorical product is classical; see Hammack, Imrich, Klavžar, *Handbook of Product Graphs*, 2nd ed., §5. The use of the finite projection pair as a worst-case synchronous-walk obstruction and the loopless infinite/finite blowup reduction are the contributions in this manuscript, not the product facts themselves.
- Standard core/projectivity notions: P. Hell and J. Nešetřil, *Graphs and Homomorphisms*, Oxford 2004, Definitions and Theorem2.43 on complete graphs. The projective-core obstruction is for synchronous walk adjacency. Related work on ordinary one-vertex reconfiguration and categorical products in Brightwell–Winkler and *A Brightwell-Winkler type characterisation of NU graphs*, arXiv:2208.04071, concerns different adjacency. No inference of those results as proving our synchronous criterion is made.
- Conventional exact source, author, general-boards and projection-square searches found the primary open question and adjacent graph reconfiguration work, not an exact matching synchronous characterization. Exact repository searches for 1607.08357 and Chandgotia Marcus returned empty. A 2026 work on undecidability of block-gluing classes of hom-shifts addresses lattice mixing, a different question. Further priority remains provisional; this is not proof of a lattice block-gluing decision algorithm, and we do not claim external review.

All proofs use only elementary finite graph theory and countable pigeonhole, with explicit treatment of loops and disconnected square components. The criterion yields decidability and an exact uniform bound/obstruction for precisely the arbitrary-board condition, with finite-only qualification stated above.
