# The sharp degree complexity boundary for ternary adjacency-kernel bases

Mathematical proof independently checked by two internal reviewers, December 25, 2026. Not formalized, not externally reviewed; priority remains provisional.

## 1. Statement and source

For a finite simple graph G, let A(G) be the ordinary zero-diagonal real adjacency matrix. Say G has a ternary kernel basis if ker_R A(G) has a real linear basis consisting of vectors each with all coordinates in {−1,0,1}; the empty basis is allowed for nullity zero. This is Akbari–Cameron–Khosrovshahi's Question 1 (unpublished 2004 manuscript), reproduced as Problem 1.1 in K. Kranthi Priya and K. C. Sivakumar, *Open Problems on the Null Space and Image Space of the Adjacency Matrix*, arXiv:2611.08244v1, November 5, 2026, physical PDF p2. Their source describes forests, unicyclic graphs, cographs and additional families but no general recognition complexity. This paper addresses the computational boundary of Question 1, not the separately named ACK conjecture (Question 2, regarding binary vectors in row spaces).

**Theorem.** Deciding existence of a ternary adjacency-kernel basis is NP-complete even on connected simple bipartite graphs of maximum degree three, and for every fixed integer g≥3 on that same class restricted to girth at least g. Every finite simple graph of maximum degree at most two has such a basis, and it can be constructed in time linear in the graph plus the sparse output size. Thus the degree threshold is sharp. The hardness constructions additionally promise that the span of all ternary kernel vectors has codimension either zero or exactly one in the real kernel.

This is a computational answer (NP-completeness) to the classification question, not an explicit complete structural taxonomy of all yes graphs.

## 2. Linear-system core of the reduction

Reduce from positive one-in-three SAT, given n≥1 Boolean variables and m clauses, each a triple of pairwise distinct variables, and asking if exactly one variable in every triple is true. This is the classical NP-complete monotone one-in-three SAT problem [3]. If a formulation permits repeated variables, replace occurrences by new variables and connect each new occurrence x' to its original x by positive one-in-three clauses (x,a,b),(x',a,b) with fresh a,b, which force x=x' and always extend any shared Boolean value. One may discard unused variables or keep them; no connectivity assumption on clause hypergraph is needed. The case n=0 can be excluded without changing NP-hardness.

Introduce real variables s, x_i,y_i (1≤i≤n), and, for each clause j=(a,b,c), five new real variables p_j,q_j,z_j,v_j,w_j. Use the following homogeneous system:

    x_i + y_i − s = 0                         (i=1,...,n)
    x_a + x_b − p_j = 0                       (for each clause j)
    p_j + x_c − q_j = 0
    q_j − s − z_j = 0
    z_j + s − v_j = 0
    z_j − s − w_j = 0.                        (1)

All equations have exactly three distinct variables and coefficients ±1. The variable s and x_1,...,x_n are unrestricted free real coordinates: every other variable is uniquely defined by the displayed equations. Hence the solution space has dimension n+1. There are 1+2n+5m real variables and n+5m rows, so the rows are linearly independent. No integrality or Boolean assumption is involved in this rank calculation.

Let U be the subspace s=0, of dimension n. For each i choose s=0,x_i=1 and all other x_k=0. Then y_i=−1 and all other y zero; each p_j and q_j is either zero or one since the clause variables are distinct; z_j=q_j, v_j=w_j=z_j. Thus every such unit vector extends uniquely to a ternary solution of (1). These n ternary solutions form a basis of U by their free x-coordinate restrictions.

There exists a ternary solution with s≠0 if and only if the SAT instance is satisfiable. Indeed a simultaneous sign change allows us to take s=1. Since x_i+y_i=1 and both are ternary, x_i,y_i∈{0,1}. The constraints v_j=z_j+1 and w_j=z_j−1, with all coordinates ternary, force z_j=0. Thus q_j=s=1 and the three x's of each clause sum to one. Conversely, a satisfying assignment with s=1 gives ternary x and y=1−x, p_j∈{0,1}, q_j=1, z_j=0, v_j=1,w_j=−1. The extension is fully ternary, including the partial-sum auxiliaries. The partial sums were introduced precisely to keep each row at size three without losing these two classes of witnesses.

If satisfiable, any such solution with s=1 completes the n independent ternary vectors in U to a basis of the whole solution space. If unsatisfiable, every ternary solution lies in U, so no ternary basis exists despite the n independent ternary vectors already known. In fact the span of all ternary solutions then equals U, and its codimension in the kernel is exactly one. This handles the distinction between existence of a single small vector and existence of a full basis.

## 3. Signed occurrences become a 0/1 system with bounded degrees

We replace (1) by a homogeneous system Bz=0 whose matrix has entries zero or one, each row at most three ones, each column at most three ones, and full row rank. The conversion is described explicitly to ensure it preserves the real kernel and the ternary-basis predicate.

For every variable X of (1), create a distinct new coordinate P_o for each occurrence o of X in an equation. Store the sign σ_o∈{−1,1} of its coefficient. Replace each original equation by a new row consisting of the sum of its three occurrence coordinates, all coefficients +1. For every fixed X order its occurrences o_1,...,o_k arbitrarily. Connect successive occurrence coordinates as follows.

- If σ_(o_i) and σ_(o_(i+1)) are opposite, add the single row P_(o_i)+P_(o_(i+1))=0.
- If their signs agree, introduce a fresh bridge coordinate R_i and two rows P_(o_i)+R_i=0 and R_i+P_(o_(i+1))=0.

Every variable in (1) occurs at least once. Each occurrence coordinate contributes to exactly one original-equation row and at most two connecting rows; bridge coordinates contribute exactly twice. Each row has two or three distinct nonzero entries. In particular no repeated column within a row, loops, or weighted edge will be needed.

The linking path for X forces P_o=σ_o X for a unique real X: take X=σ_(o_1)P_(o_1) and propagate along the path. Bridge coordinates are then exactly −σ_(o_i)X. Conversely these assignments satisfy all linking rows. The three-occurrence rows after this substitution are exactly (1). Therefore the map from real solutions of (1) to ker B given by these signed copies is a linear bijection. Both it and its inverse take all-ternary vectors to all-ternary vectors, because every original coordinate appears with a sign and every new coordinate is a signed copy. So ternary bases, and the codimension of their span, are preserved.

For rank, the linking paths for each original variable, including bridges, are disjoint paths over coordinate vertices: if the total new coordinate count is C and original coordinate count is D=1+2n+5m, then the number of linking equations is C−D. Adding all original-equation rows gives R=C−D+n+5m=C−(n+1). Since the real kernel is isomorphic to (1), its dimension is n+1, and rank B=C−(n+1)=R. Thus B has full row rank. In particular we do not accidentally introduce a second unrelated left nullspace. Both C and R are O(n+m): there are 3(n+5m) occurrences, and bridge count is at most number of occurrences; original plus linking rows are bounded linearly. The transformation is an explicit polynomial-time procedure.

## 4. The graph reduction and NP membership

Construct the simple bipartite graph G_B with one vertex for every row of B and another for every column, and a row-column edge iff the entry equals one. Its maximum degree is at most three by the preceding construction. All variables in the original system communicate via equations to s: each x_i,y_i via the first group; clause variables p,q,z through the first two partial sums and q−s−z, and v,w via z and s. Thus its variable-equation incidence graph is connected (even if the original formula is disconnected or has unused x's). After replacing each variable by a connected linking path, every original adjacency is now attached to an occurrence of that variable, and every bridge/row lies on such a path or on an original equation. Hence G_B remains connected.

In the row and column vertex order,

    A(G_B) = [ 0  B ; Bᵀ  0 ].

A vector (u,z) is in the real adjacency kernel iff Bz=0 and Bᵀu=0. Full row rank of B implies u=0. Thus ker A(G_B) is precisely {0}×ker B, and its ternary-vector span is {0}×the ternary-vector span in ker B. The reduction proves equivalence to the SAT instance and the promised codimension dichotomy. It outputs a finite connected simple bipartite subcubic graph of linear size.

Membership in NP holds on all finite simple graphs: compute real rank of A exactly by rational elimination (equivalently rank over rationals, with polynomial-bit fraction-free elimination). A certificate is n−rank A ternary vectors annihilated by A, with polynomially many entries; checking their mutual linear independence by exact rank gives the certificate. No minimality or sparsity condition is required. Thus the problem is NP-complete on the stated restricted class.

## 5. Arbitrarily large fixed girth

Here is an elementary subdivision invariance for any finite simple graph H. Replace each edge {a,b} by a path of length L=4t+1 with disjoint new internal vertices, t a nonnegative integer. Write the entries of an adjacency-kernel vector along one such path x_0,...,x_L. At each internal vertex the kernel equation is x_(j−1)+x_(j+1)=0; therefore x_(2i)=(−1)^i x_0 and x_(2i+1)=(−1)^i x_1. Since L=4t+1, the endpoint x_L=x_1 and its preceding coordinate x_(L−1)=x_0. Consequently the adjacency equations at old vertices are exactly those of H and all internal coordinates are uniquely signed copies of one endpoint or the other. Restriction to old vertices is a linear isomorphism of kernels, with inverse as above, and both directions preserve ternary vectors. Thus subdivision by 4t new vertices per edge preserves existence of a ternary basis and the codimension of its span.

Connectivity and the maximum degree remain unchanged (new vertices have degree two); bipartiteness is preserved since all replacement paths have odd length. Every cycle of the subdivided graph traverses full replacement paths and contracts to a cycle of H; each length is multiplied by L. Choose the fixed t large enough that L≥g. All cycles then have length at least g (forests interpreted as infinite girth). This is a constant-factor size enlargement for each fixed g, establishing the claimed high-girth NP-completeness. The recurrence is a direct verification, not a claim of novelty for graph subdivision itself.

## 6. Degree at most two and finite regression

A simple graph with maximum degree at most two decomposes into isolated vertices, paths and cycles. An isolated vertex has the single unit null vector. A path with N≥2 vertices has endpoint equations x_2=x_(N−1)=0; the recurrence x_(j+1)=−x_(j−1) makes all even coordinates zero and odd coordinates alternate sign of x_1. If N is even then x_1=0, while odd N gives a one-dimensional kernel spanned by the alternating-odd-support vector with entries 0,±1. A cycle has recurrence with indices cyclic modulo N. If 4 divides N there are two independent solutions supported respectively on alternating parity, with signs alternating at each step-two; otherwise both initial coordinates must vanish since the nonzero solution corresponds to a rotation by a quarter-turn whose Nth power has fixed vectors only when N≡0 mod4. For a direct algebraic check, the recurrence is equivalent to the pair update (x_i,x_(i+1))→(x_(i+1),−x_i); the 1,2,3 mod4 powers fix only zero over R. Thus the cycle kernel either has dimension two with the displayed ternary basis, or is zero. Taking direct sums across components proves the positive result. Enumerating components and writing these sparse basis vectors is linear in n+e plus output size. Forest ternary bases are known [4], and these elementary degree-two cases are not claimed as novel in themselves.

The accompanying standard Node checker.js builds the displayed signed system, converts each occurrence and bridge to a column, checks maximum degree, connectivity and full row rank (exact mod 2 rank lower bound suffices since a full-row-rank minor over F_2 is a nonzero integer determinant). It exhausts 1,044 instances consisting of every positive three-distinct-variable clause family on n=1,...,5. For every s,x∈{−1,0,1}^{n+1} it checks the actual lifted matrix equations; it checks each ternary candidate's parameter restrictions, availability of all n free-direction unit vectors, and equivalence between Boolean satisfiability and presence of a ternary vector with s≠0. In total 750,582 assignments and 1,044 rank checks pass. This is a finite regression, not the proof of the universal reduction. The conversion rank and basis argument above are exact.

## 7. Prior credit and scope

[1] S. Akbari, P. J. Cameron, G. B. Khosrovshahi, *Rank and signatures of adjacency matrices*, unpublished manuscript (2004), cited as [2] in [2]. Question 1 is on ternary real adjacency nullspace bases; Question 2 is the different row-space conjecture.

[2] K. Kranthi Priya, K. C. Sivakumar, *Open Problems on the Null Space and Image Space of the Adjacency Matrix*, arXiv:2611.08244v1, https://arxiv.org/pdf/2611.08244v1 . Problem 1.1 and following literature paragraph p3 directly checked. Their Problems 1.1 and 1.2 are separate; no claim to answer 1.2.

[3] T. J. Schaefer, *The complexity of satisfiability problems*, STOC 1978, pp.216–226, DOI 10.1145/800133.804350. Classical positive one-in-three SAT NP-hardness, also explicitly recalled in *Using clausal graphs to determine the computational complexity of k-bounded positive one-in-three SAT*, Discrete Applied Mathematics 157 (2009), 1655–1659, DOI 10.1016/j.dam.2008.09.011. Repeated variables, if allowed in the chosen SAT presentation, are handled by the distinct-triple equality construction at the start of §2.

[4] S. Akbari, A. Alipour, E. Ghorbani, G. B. Khosrovshahi, *{−1,0,1}-Basis for the null space of a forest*, Linear Algebra Appl. 414 (2006), 506–511. Unicyclic and cograph classifications are recorded in [2].

[5] *Ternary kernel bases from equal-image subsets*, TruReturing, https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/Combinatorics/Graph/TernaryKernel/Fibers.html . Directly checked existing formal result identifying ternary-basis property with spanning by differences of indicator subsets in the same matrix-image fiber. This exact equivalence is credited, not claimed new; the Fibers result alone does not give the NP-completeness result; the separate Exact Cover theorem below does establish earlier unrestricted connected-bipartite NP-hardness.

[6] T. F. Coleman, A. Pothen, *The null space problem I. Complexity*, SIAM J. Algebraic Discrete Methods 7 (1986), DOI 10.1137/0607059. Prior sparsest-nullspace-basis NP-hardness is a different optimization question: sparsity does not constrain coefficients to {−1,0,1}. Likewise known difficulty in finding a nonzero ternary vector in arbitrary binary-matrix kernels does not automatically establish difficulty of a ternary basis on graph adjacency kernels; §2 guarantees all but one basis direction and §3–4 handles the adjacency construction.

[7] TruReturing, *Exact Cover and ternary adjacency-kernel bases*, 5 December 2026, https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/Combinatorics/Graph/TernaryKernel/ExactCover.html Theorems 1.1–1.3, earlier Lean-checked connected bipartite NP-hardness and codimension-zero-or-one construction. This overlaps the general complexity claim, while the distinct result here is subcubic and arbitrary fixed girth.

Internal exact GitHub source identifier query in the existing project returned zero. Conventional exact-source, author, ternary basis, adjacency kernel, subcubic graph, and NP-completeness queries found the primary source, TruReturing equal-image characterization, classical sparsest-basis work, and adjacent existence questions, not the subcubic high-girth boundary; the initial screen missed the earlier Exact Cover reduction, now credited. An independent direct WRS screen across 12,447 works returned zero for exact identifier 2611.08244, 'ternary nullspace basis NP-complete', and 'adjacency kernel basis subcubic Akbari Cameron Khosrovshahi'; the broader 'ternary nullspace' query returned one unrelated dissociated-subset work. This is provisional, not a universal absence certificate. Two independent mathematical reviews passed; no absolute priority, formal verification or external review claimed.

## 8. Exact review provenance

The prior-gated mathematical manuscript (16,363 UTF-8 bytes, SHA-256 `8e5eb1145c9b5720c54240ffa99827df8f1374f6f2d67d5cd3b05d10129a348f`) passed both the independent skeptical and director mathematical reviews. There are no proof changes in this version; a later attribution-only correction adds [7]. The accompanying receipts are `audit-independent.md` (5,494 UTF-8 bytes, SHA-256 `00c9b510434df0121bc64ee05d2f2efe5613c887cf4c83f52a0279df265fe477`) and `audit-director.md` (2,889 UTF-8 bytes). The exact checker.js (3,023 UTF-8 bytes, SHA-256 `63684964c1f26f4a4c6d3ebacd4e1cda39fb366ea21d9df62ac4ae1d514716b5`) also passed the independent skeptical reviewer's equivalent V8 runtime assertion replay (1,044 instances, 750,582 assignments, 1,044 rank checks). These are internal mathematical and finite computational checks, not human expert acceptance or formal proof.
