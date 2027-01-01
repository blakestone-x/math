# Prescribing the eventual coalescence partition of a finite Markov chain is NP-complete at three possible partitions

## Sharp complexity thresholds for uniform identical-row grand couplings

Blake Stone — January 1, 2027

### Abstract

We determine the computational complexity of prescribing a finite probability law of eventual coalescence partitions of an independent random-map grand coupling. For strictly positive identical-row transition matrices, Luongo's recent common-transversal construction gives an exact convex-hull feasibility test, which we explicitly credit. We show that the prescribed-law problem is in NP and is strongly NP-complete already for the uniform transition matrix, an equiprobable law on exactly three distinct partitions, and every block of every partition of size exactly three, with any two blocks from different partitions intersecting in at most one state. The reduction is from cubic graph edge-colorability and has a global color-permutation symmetry furnishing the required marginal inclusion probabilities, not merely a transversal. This is sharp in two directions: any two equal-stationary-mass partitions can be prescribed together (Luongo's Proposition 6.4), while any number of partitions with blocks of size at most two has a polynomial-time bipartiteness criterion. Thus passing from two partitions to three, or from blocks of size at most two to triples, causes genuine computational hardness even when the transition probabilities are perfectly uniform.

## 1. Exact problem and source scope

Let $S$ be a nonempty finite state set of size $n$, and let $\pi=(\pi_x)_{x\in S}$ be a strictly positive probability vector. Throughout the computational problem the transition matrix has **identical rows**, $P_{xy}=\pi_y$ for all $x,y$. A grand coupling is a law $\mu$ on the finite set of maps $S\to S$ such that $\Pr_{F\sim\mu}(F(x)=y)=\pi_y$ for all $x,y$. Let $F_1,F_2,\ldots$ be independent maps each with law $\mu$, and $H_t=F_t\circ\cdots\circ F_1$. The eventual coalescence partition $\mathcal C_\infty$ has two starting states in the same block exactly when $H_t$ merges them for some $t\ge0$.

The input is a positive rational vector $\pi$ and an explicitly listed law
$$
 \nu=\sum_{j=1}^s \theta_j\delta_{\mathcal C_j}
\tag{1}
$$
on pairwise distinct partitions $\mathcal C_j$ of $S$, with positive binary rationals $\theta_j$ summing to one. Ask whether there is some grand coupling of the identical-row matrix $P$ such that the distribution of $\mathcal C_\infty$ is **exactly** $\nu$, with no other possible partition. The problem includes specifying just the support family, since in this matrix model the feasibility criterion will depend only on the support and not on its positive probabilities. No polynomial algorithm is asserted here for arbitrary prescribed non-identical-row transition matrices.

The precise recent source is Paul Luongo, *On the number and sizes of coalescence classes in finite Markov chains*, arXiv:2612.29619v1, 17 December 2026 [L]. It studies open questions of Grimmett and Holmes, and supplies the equal-stationary-mass characterization for one prescribed partition (Theorem 6.3), the realization of **any two** prescribed equal-mass partitions with arbitrary probabilities (Proposition 6.4), and the reduction of attainable eventual partition laws for arbitrary irreducible chains to identical-row chains (Theorem 6.5). The proof of Theorem 6.5 explicitly constructs common transversals with inclusion probabilities $r\pi_x$, using minimum-rank images and a Cesàro limit, then assigns a randomly selected partition's blocks bijectively to the chosen transversal. These components are not claimed as discoveries here. We state the resulting feasibility criterion because it isolates the exact input to our new complexity reduction.

A previous own manuscript [GHSC] concerns computation of possible coalescence NUMBERS $K(P)$ for arbitrary finite $P$, including NP-hardness even for identical but nonuniform rows from equal-mass partition problems. That is a different task from prescribing a full distribution of named partitions when every row is uniform. In fact the source [L, Corollary 6.6] shows that for the uniform matrix the attainable class counts are simply the divisors of $n$, whereas the prescribed-law problem below is NP-complete for a particular simple list of equal-size partitions.

**Theorem.**

1. The prescribed-law feasibility problem (1) is in NP, and its yes-instances admit a polynomial-size exact construction of the coupling as a sampler.
2. With at most two listed partitions it is decidable in polynomial bit time. Equivalently, when the listed partitions all have the same number $r$ of blocks and every block has $\pi$-mass $1/r$, any such law on one or two partitions is attainable. This is the source [L, Theorem 6.3 and Proposition 6.4], recalled for the sharp comparison.
3. When there are exactly THREE listed partitions, feasibility is strongly NP-complete even with $\pi_x=1/n$ for every state, all three probabilities equal to $1/3$, and every block of each partition having size exactly THREE. The three partitions can moreover be required to be pairwise orthogonal: any blocks belonging to different partitions intersect in at most one state. In particular every listed partition separately is attainable, and every pair of listed partitions is jointly attainable; the obstruction is truly a simultaneous three-partition constraint.
4. If every block of every listed partition has size at most two, feasibility is polynomial-time decidable, with arbitrary list size and strictly positive rational $\pi$. After the equal-mass and common block-count tests, remove the forced singleton states. On the remaining states form the simple graph consisting of all the unordered pairs appearing as blocks. Then the law is attainable if and only if this graph is bipartite.

The novelty claimed is the precise strong NP-completeness under the uniform identical-row, three-thirds law, triple-block restrictions of part 3, and the sharp polynomial boundary in part 4. We explicitly credit the earlier common-transversal argument and the already established two-partition theorem.

## 2. The common-transversal feasibility criterion (Luongo's construction)

Let $\mathscr C=\{\mathcal C_1,\ldots,\mathcal C_s\}$. If the partitions do not all have the same number of blocks, the answer is no. This follows from the minimum-rank characterization of the almost sure eventual number of classes, proved by Grimmett–Holmes and recalled in [L, Theorem 4.2]. Thus suppose every partition has $r$ blocks.

A common transversal is a subset $R\subset S$ meeting each block of EACH partition in $\mathscr C$ in exactly one point. In particular $|R|=r$. Write $\mathbf1_R$ for its incidence vector. The feasibility criterion is
$$
 \boxed{\quad
 r\pi\in\operatorname{conv}
       \{\mathbf1_R:R\text{ is a common transversal of }\mathscr C\}.
 \quad}
\tag{2}
$$
An empty family of transversals gives an empty convex hull. For clarity, (2) is precisely the content of the construction and its necessary condition in [L, proof of Theorem 6.5], combined with the minimum-rank observations there. We give a self-contained derivation in this setting.

Necessity. Let $\mathscr T$ be the finite semigroup generated by the support of $\mu$ (include the identity if desired). Its minimum rank $r_0$ is attained by a finite word. Independent occurrences of that word in disjoint blocks of maps almost surely cause the image of the composition to have rank $r_0$, after which rank cannot decrease. Thus the eventual number of classes is $r_0=r$. Since the process has reached that rank at a finite time almost surely, each possible eventual partition of positive probability is the fiber partition of a rank-$r$ map in $\mathscr T$. Conversely one can also realize the fiber partition of any rank-$r$ word as the eventual partition by placing it at the beginning of the independent sequence.

If $g,h\in\mathscr T$ both have rank $r$, then $h$ is injective on $g(S)$, because otherwise $h\circ g$ would have rank less than $r$. Hence $g(S)$, a set of size $r$, contains exactly one point from every fiber of $h$. This is [L, Lemma 4.1]. In particular every minimum-rank image is a common transversal of all the positive-probability partitions in (1).

Fix such an image $R_0$ of size $r$, and consider $R'=F(R_0)$ for an independent random map $F\sim\mu$. It is again a minimum-rank image and $F$ is injective on $R_0$. Because the marginal image law of each state under $F$ is exactly $\pi$ in the identical-row model,
$$
 \Pr(y\in R')=\sum_{x\in R_0}\Pr(F(x)=y)=r\pi_y .
\tag{3}
$$
This proves (2). For a non-identical-row irreducible $P$ with stationary law $\pi$, [L] instead applies successive maps to $R_0$ and uses a Cesàro limit of distributions to obtain exactly the same inclusion law. The latter is already established in the source; our computational theorem concerns the identical-row case, where the simple one-step identity (3) suffices.

Sufficiency. Suppose a finite probability distribution on common transversals has inclusion probabilities $r\pi_y$. Independently choose $\mathcal C_j$ with probability $\theta_j$ and a transversal $R$ according to that distribution. Given the selected partition and $R$, choose a uniform bijection from its $r$ blocks onto the $r$ points of $R$ and map every state to the point assigned to its block. Thus for each state $x$ and each $y$,
$$
 \Pr(F(x)=y)=\frac1r\Pr(y\in R)=\pi_y .
\tag{4}
$$
Every allowed map's image is a transversal for every allowed map's fiber partition. A subsequent map is therefore injective on the image of its predecessor, and induction makes the fibers of $H_t$ exactly those of $F_1$ on every allowed sequence for $t\ge1$. Consequently the eventual partition law is precisely (1), as required.

This proves (2) and the independence of feasibility from the strictly positive support weights. It also shows necessity of the equal-mass tests: if $C$ is any block of any support partition, every common transversal meets it once, so summing inclusion probabilities over $C$ gives $1=r\sum_{y\in C}\pi_y$. The two explicit inputs “equal masses” and “common transversals with the correct marginal law” must not be conflated. For three partitions the latter can fail even when the former holds.

## 3. Polynomial-size certificates and the established two-partition boundary

Assume $\pi$ is rational. If (2) is feasible, Carathéodory's theorem in $\mathbb R^n$ gives a distribution on at most $n+1$ common transversals. Equivalently start with a basic feasible solution of the linear equations for the target inclusion vector and normalization. A certificate may list at most $n+1$ transversals, each given by $n$ bits. Check that each one meets every block of every explicitly given partition exactly once. Then use rational linear programming on at most $n+1$ probability variables to check
$$
 \sum_i\lambda_i\mathbf1_{R_i}=r\pi,\quad
 \sum_i\lambda_i=1,\quad \lambda_i\ge0.
\tag{5}
$$
This is polynomial in the input size. Alternatively the certificate may include the rational $\lambda_i$: select a basic feasible solution of (5), clear the right-hand denominator by multiplying by the product of the explicit denominators of the $\pi_y$, and use Cramer's rule. All matrix entries are 0 or 1, and the determinants of square submatrices of order at most $n+1$ are bounded by $(n+1)!$ by the determinant expansion. Both the numerator and denominator bit lengths are therefore polynomial. This proves NP membership and gives a polynomial-size exact sampler description: sample the listed transversal with its rational weight, independently sample the partition with its input weight, sample a uniform permutation of its blocks and the transversal, and output the resulting map. This describes a law on maps compactly; it does not require printing all $r!$ possible bijections. The sampler's rational selections and uniform permutation can be implemented by elementary exact rejection sampling with polynomial expected random-bit work.

For completeness, [L, Theorem 6.3] supplies sufficiency of the equal-mass test for one partition. Part 2 for two partitions is exactly [L, Proposition 6.4]. Here is its bipartite interpretation. Let $\mathcal A=(A_1,\ldots,A_r)$ and $\mathcal B=(B_1,\ldots,B_r)$ be equal-mass partitions. The matrix
$$
 M_{ij}=r\pi(A_i\cap B_j)
$$
is doubly stochastic. By the Birkhoff–von Neumann theorem, choose a random permutation $\sigma$ with probability $M_{ij}$ of $\sigma(i)=j$, and within each nonempty $A_i\cap B_{\sigma(i)}$ choose one point with probability proportional to its $\pi$-mass. The resulting set $R$ is a common transversal, and for $y\in A_i\cap B_j$,
$$
 \Pr(y\in R)=M_{ij}\frac{\pi_y}{\pi(A_i\cap B_j)}=r\pi_y.
$$
This proves (2) in the two-partition case. Only the block masses need actually be checked for the decision problem. The Birkhoff decomposition also gives a constructive polynomial representation, or (5) can be obtained via elementary decomposition of a weighted bipartite matching polytope. The two-partition theorem is explicitly earlier work, not a novel statement here.

## 4. Strong NP-completeness with exactly three partitions of triples

The generic relation between a list of three partitions and three-dimensional matching is classical: regard each state as a hyperedge joining the three block indices that contain it. A common transversal is an exact matching of the three partite vertex sets. However, mere existence of a perfect matching is not enough for (2), particularly when every state must have a positive prescribed marginal. Our reduction builds the required stationary marginal symmetry automatically, even with all weights uniform and all blocks of size three.

We reduce from 3-edge-colorability of finite simple cubic graphs, which is NP-complete by Holyer [H]. A proper 3-edge-coloring is one of the edges by colors $1,2,3$ with all three incident edge colors distinct at every cubic vertex. We need a separate proper **vertex** 3-coloring of the input graph; it is efficiently available as follows. Remove every connected component isomorphic to $K_4$, each of which is 3-edge-colorable by the three disjoint perfect matchings. This preserves the answer. Every remaining connected cubic simple graph has maximum degree three, is not complete, and is not an odd cycle. Thus Brooks' theorem gives a proper vertex 3-coloring, with polynomial-time construction (indeed linear time by Baetz–Wood [BW], completing the algorithmic Lovász proof). If the graph becomes empty, the source instance is a yes-instance; output the construction below applied to the fixed yes-instance $K_{3,3}$.

For the resulting nonempty graph $G=(V,E)$ choose a proper vertex 3-coloring with all three classes nonempty. If the returned coloring uses only two colors, split one class of size at least two by assigning a single vertex the unused third color. This remains a proper coloring because the old class was independent and the third color unused. A nonempty simple cubic graph with a proper 2-coloring has at least six vertices, so the size condition holds. Denote its three independent vertex color classes by $V_1,V_2,V_3$. These are purely auxiliary vertex labels, not a solution to the source edge-coloring problem.

Set $r=|E|$ and take the state set
$$
 S=E\times\{1,2,3\},\qquad |S|=n=3r,\qquad \pi_{(e,c)}=1/(3r).
\tag{6}
$$
Think of selecting a state $(e,c)$ to encode assigning edge-color $c$ to edge $e$.

For each $k=1,2,3$ build a partition $\mathcal C_k$ of $S$ as follows:

- For each vertex $v\in V_k$ and each $c\in\{1,2,3\}$ include the block
$$
 B_{v,c}=\{(e,c):e\in E\text{ is incident to }v\}.
\tag{7}
$$
Because the graph is cubic, this block has exactly three states.
- For every edge $e$ with no endpoint in $V_k$, include the block
$$
 A_e=\{(e,1),(e,2),(e,3)\}.
\tag{8}
$$

The blocks in (7) for a fixed $k$ are disjoint: vertices in $V_k$ are independent, so no edge is incident with two of them, and different $c$ give disjoint states. For edges not incident to $V_k$, the blocks (8) are disjoint and cover exactly their remaining states. Thus $\mathcal C_k$ is a genuine partition of $S$ into triples. It has $r$ blocks, each of stationary mass $1/r$. All three partitions are distinct. For if $k\ne k'$, choose any vertex $v\in V_k$; its block $B_{v,c}$ appears in $\mathcal C_k$ but not in $\mathcal C_{k'}$. It cannot be an edge block (8), since it uses three distinct edges of the same color. Nor can it be the block of another vertex $w\in V_{k'}$ in (7), because two distinct vertices in a simple graph share at most one edge, not all three incident edges. The classes are nonempty, so this argument applies for every ordered pair of indices.

The three partitions are also pairwise orthogonal. To see this, examine two distinct states $(e,c)$ and $(e',c')$. If $e=e'$ but $c\ne c'$, the two states share a block only in the unique edge block (8) at the missing endpoint class. If $e\ne e'$ and $c=c'$, they can share a block only at a common endpoint of the edges, which is unique if it exists in a simple graph. If both coordinates differ, they cannot share a block at all. Hence no pair of distinct states lies in a common block of two different partitions.

The target law is
$$
 \nu=\frac13(\delta_{\mathcal C_1}+
              \delta_{\mathcal C_2}+\delta_{\mathcal C_3}).
\tag{9}
$$

### 4.1. Transversals are precisely proper edge-colorings

Every edge $e=uv$ has its endpoints in two different vertex color classes, so its block $A_e$ appears in the partition for the **third** color class (and in no other partition). A common transversal therefore contains exactly one of the three states $(e,1),(e,2),(e,3)$ for every edge. This defines an edge-coloring.

For every vertex $v$ and every color $c$, the block $B_{v,c}$ occurs in the partition of its vertex color class. Meeting each such block once says exactly that one incident edge at $v$ receives color $c$. Since the vertex has degree three, this is equivalent to the three incident edge colors being distinct. Thus every common transversal determines a proper 3-edge-coloring of $G$.

Conversely any proper 3-edge-coloring gives a set of the selected $(e,c)$ states that meets every $A_e$ and every $B_{v,c}$ exactly once. These are precisely all the blocks of all three constructed partitions, proving it is a common transversal. Hence the existence of a common transversal is equivalent to the source edge-coloring problem.

### 4.2. The uniform marginal law is automatic when a coloring exists

Suppose the source has a proper edge-coloring $\gamma:E\to\{1,2,3\}$. For a uniformly random permutation $\tau$ of the three edge-colors let
$$
 R_\tau=\{(e,\tau(\gamma(e))):e\in E\}.
\tag{10}
$$
Every such recoloring is proper, so each $R_\tau$ is a common transversal. For every state $(e,c)$,
$$
 \Pr_\tau((e,c)\in R_\tau)=\frac13=r\pi_{(e,c)}.
\tag{11}
$$
Thus the exact convex-hull constraint (2) holds, witnessed by at most six transversals with their uniform permutation law. In fact a cyclic permutation of all three colors chosen uniformly already suffices. The construction of §2 then gives a grand coupling with the exact law (9); the flexibility of that construction also realizes any positive probabilities on these three partitions.

If the source graph is not 3-edge-colorable, no common transversal exists by §4.1, so no coupling can realize (9) by necessity in §2. We have proved the equivalence, not just a one-way implication.

The whole construction is polynomial: vertex coloring is efficient by [BW], listing the three partitions uses $O(r)$ states per partition, and if the uniform matrix is written fully it has $(3r)^2$ rational entries $1/(3r)$. All numerical denominators are bounded by $3r$ and all numerators are 1, with the support weights fixed at $1/3$. In particular there is no binary-encoded large numerical parameter; strong NP-hardness holds even under unary encoding of these denominators. NP membership from §3 applies. This proves part 3 of the theorem.

In contrast to the earlier coalescence-number problem, here $r$ is a divisor of $3r$, so the desired coalescence count is always feasible for the constructed matrix regardless of the source answer. Every prescribed partition separately is feasible by [L, Theorem 6.3], and every two of them is jointly feasible by [L, Proposition 6.4]. It is the compatibility of all THREE prescribed support partitions that is NP-complete.

## 5. Polynomial boundary for blocks of size at most two

Let (1) have an arbitrary number of support partitions, each of whose blocks has size one or two. Test first that they all have the same number $r$ of blocks and each block has $\pi$-mass $1/r$. These are necessary by §2 and are exactly decidable with rational arithmetic.

If $\{x\}$ is a singleton block of at least one partition, the equal-mass test gives $\pi_x=1/r$. Because all stationary weights are positive, $x$ cannot be paired with another state in any other equal-mass partition: such a block would then have mass greater than $1/r$. Thus every singleton state appears as a singleton in every prescribed partition and is forced into every common transversal. Remove them. In each remaining partition all blocks are pairs.

Let $G$ be the simple undirected graph on the remaining states whose edges are all pairs that appear as blocks in at least one partition. Every remaining state has a neighbor, and each edge $\{x,y\}$ satisfies
$$
 \pi_x+\pi_y=1/r .
\tag{12}
$$
A common transversal is exactly a set containing every removed singleton and exactly one endpoint of every edge of $G$. This implies a proper 2-coloring of $G$ by membership and nonmembership, so if $G$ is not bipartite, the answer is no.

Conversely suppose $G$ is bipartite. In each connected component choose its two bipartition classes $U,V$. Equation (12) propagated along alternating paths implies that all states in $U$ have a common weight $a$ and all states in $V$ have weight $b$, with $a+b=1/r$. Indeed along a path of two edges the endpoint weights coincide, and connectedness supplies such even-length paths within a bipartition class. Choose $U$ with probability $ra$ and $V$ with probability $rb$; these are positive probabilities summing to one. Independently make this choice in each component, and include every forced singleton state. The resulting set meets every pair block exactly once and every singleton exactly once, hence is a common transversal. Its inclusion probability at any remaining vertex $x$ is exactly $r\pi_x$, and at every forced singleton it is 1, again $r\pi_x$. Thus (2) holds and the exact law follows from §2.

Graph construction, bipartiteness, and all arithmetic tests take polynomial bit time in the explicit partition list and rational input. Empty remaining graphs and the all-singleton case are included. This proves part 4. Together with §3 and §4 it gives the sharp two-to-three thresholds in both support size and block size.

## 6. References and priority scope

[L] P. Luongo, *On the number and sizes of coalescence classes in finite Markov chains*, arXiv:2612.29619v1, 17 December 2026, https://arxiv.org/pdf/2612.29619v1 . Minimum-rank images and common transversals in Lemma 4.1, equal stationary masses in Theorem 4.2, one-partition and two-partition constructions in Theorem 6.3 and Proposition 6.4, and identical-row reduction and common-transversal inclusion law (37) in Theorem 6.5 (PDF pp.20–22). Our feasibility criterion is a direct reformulation of these established constructions, not a claimed new coalescence representation theorem.

[GHSC] B. Stone, *Computing every possible coalescence number of a finite Markov chain*, December 26, 2026, immutable manuscript https://github.com/blakestone-x/math/blob/9264cbc0d1a717953c3ebd8d4a18a74ac77e454a/Probability/Grimmett-Holmes-All-Coalescence-Numbers-Kernel-Graph-LP-Complexity-20261226/manuscript.md . Earlier own result on possible coalescence NUMBERS for arbitrary rational transition matrices, explicitly crediting Luongo's identical-row theorem. This is distinct from the present fixed uniform matrix and prescribed support law.

[H] I. Holyer, *The NP-Completeness of Edge-Coloring*, SIAM J. Comput. 10 (1981), 718–720, DOI 10.1137/0210055. https://epubs.siam.org/doi/abs/10.1137/0210055 ; author article copy https://telem-pub.openu.ac.il/users/duduam/22948/2003A/Edge%20Coloring%20is%20NP-complete.pdf . NP-completeness of 3-edge-colorability for cubic graphs.

[BW] B. Baetz, D. R. Wood, *Brooks' Vertex-Colouring Theorem in Linear Time*, arXiv:1401.8023, https://arxiv.org/abs/1401.8023 . The algorithmic Brooks coloring of each connected nonexceptional maximum-degree-three graph is an established input, not a complexity claim for general degree-four or unrestricted vertex coloring.

[La] P. K. Lange, *Strong Colorings and 1-Factorizations of Uniform Regular Hypergraphs*, SSRN 7360174, posted August 27, 2026, DOI 10.2139/ssrn.7360174, https://ssrn.com/abstract=7360174 . Its publicly indexed author abstract explicitly proves NP-completeness of proper 3-edge-colorability for simple 3-uniform 3-partite 3-regular hypergraphs. This concerns integral 1-factorizations, whereas (2) requires a convex combination of perfect matchings giving specified uniform marginals (not merely an integral partition, nor merely existence of a matching). The underlying graph-to-hypergraph construction of §4 may coincide with a construction in that paper; its full text was not accessible in this review. We therefore make no novelty claim for any general hypergraph 3-edge-coloring or 1-factorization hardness or for the abstract encoding itself.

The ordinary three-dimensional matching encoding, Birkhoff–von Neumann decomposition, Carathéodory sparsification, and elementary bipartite graph coloring are standard antecedents. The new task is feasibility of a fully prescribed eventual-partition law with a UNIFORM identical-row transition kernel, especially the sharp strong NP-completeness at three triple-block partitions. Mere NP-hardness of generic common-transversal existence is not the novelty because that condition alone misses the prescribed uniform inclusion probabilities; the color-permutation argument (10)–(11) addresses exactly this additional condition. No claim is made for a new general coalescence law, a new solution to the original class-count questions, or the complexity of prescribing the law for an arbitrary fixed non-identical-row transition matrix.
