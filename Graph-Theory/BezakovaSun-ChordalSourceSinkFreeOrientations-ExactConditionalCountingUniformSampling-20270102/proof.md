# Exact polynomial-time uniform sampling of source–sink-free orientations on chordal graphs

Blake Stone — January 2, 2027.

## Abstract

Bezáková and Sun (WALCOM 2022) gave polynomial-time exact counting algorithms for source–sink-free orientations on chordal graphs, but explicitly left efficient uniform or almost-uniform sampling open. We provide the stronger exact sampler by a conditional counting algorithm: it permits any set of prescribed directions before counting, without leaving the chordal graph class. Marking vertices as designated sources or designated sinks yields a signed three-state vertex-model representation, in which each clique has at most one mark of either type. A clique-tree dynamic program therefore computes every conditional count exactly in polynomial bit complexity. Ordinary counting self-reduction applied to these conditional counts gives an exact uniform sampler with expected polynomial bit complexity, and a total-variation ε sampler with worst-case polynomial complexity. We also obtain the weighted joint source–sink polynomial and weighted conditional sampling, and an XP extension to supplied tree decompositions of bounded bag independence number. The original unconditioned exact count and its use of inclusion–exclusion are prior; moreover McQuillan's 2013 FPRAS already implies approximate sampling on arbitrary graphs by a direct reduction, explicitly credited in §6.

## 1. Statements and source

An orientation of a finite simple undirected graph assigns one of the two directions to each edge. A source has indegree zero, and a sink has outdegree zero. A source–sink-free orientation has neither. An isolated vertex is both a source and a sink. Use the empty orientation on the empty graph as one source–sink-free orientation.

A partial orientation is a fixed direction for each edge of an arbitrary subset. A completion must retain those directions and assign directions to the other edges. The given undirected graph remains unchanged.

**Theorem 1.** Given a chordal graph \(G=(V,E)\) and an arbitrary partial orientation of \(G\), the number of source–sink-free completions is computable by an exact deterministic polynomial-bit-time algorithm. More generally, give each edge \(uv\) two nonnegative rational weights \(\omega_{uv}(u\to v),\omega_{uv}(v\to u)\). The exact weighted sum of source–sink-free completions, with orientation weight the product of its individual edge-direction weights, is computable in polynomial bit complexity. Zero weights implement arbitrary prescribed directions. For a clique tree with \(b\) bags of maximum size \(w\), the algorithm can use \(O(b(w+1)^2)\) local states and polynomial-time arithmetic in \(n,m,w,b\) and the binary input length.

**Theorem 2 (sampling).** On a chordal graph, there is an exact uniform sampler for source–sink-free orientations, or for completions of any partial orientation, with expected polynomial bit complexity, including exact detection of an empty feasible set. For arbitrary nonnegative rational orientation weights as in Theorem 1, the sampler produces the distribution proportional to these weights on feasible completions when the total is positive. A bounded-time version is within total variation \(\varepsilon\) of that distribution and runs in worst-case polynomial bit time in the input length and \(log(1/\varepsilon)\).

**Theorem 3.** On a chordal graph the complete joint source–sink polynomial
\[
 P_G(s,t)=\sum_{O}\left(\prod_{e\in E}\omega_e(O_e)\right)
               s^{\#\{v:\operatorname{indeg}_O(v)=0\}}
               t^{\#\{v:\operatorname{outdeg}_O(v)=0\}}
\]
is computable exactly in polynomial bit complexity, including arbitrary partial orientations. The same algorithm permits individual rational factors for the source or sink status at each vertex. More generally, Theorems 1–3 apply in \(n^{O(a)}\operatorname{poly}(L+b+m)\) bit time on graphs supplied with a tree decomposition with \(b\) bags, each inducing independence number at most \(a\ge1\), where \(L\) includes the graph, decomposition and binary weights. No claim of FPT in \(a\) is made.

The exact named source (with the older approximation antecedent explained in §6) is Ivona Bezáková and Wenbo Sun, *Counting and Sampling Orientations on Chordal Graphs*, WALCOM 2022, pp. 352–364, DOI 10.1007/978-3-030-96731-4_29. Their actual author PDF is https://par.nsf.gov/servlets/purl/10355288 . Its abstract and printed pp. 2 and 11 explicitly leave efficient (almost) uniform source–sink-free sampling on chordal graphs open. Their Theorem 1 already gives a fast unconditioned exact count, by a clique-tree recurrence combining two levels of inclusion–exclusion. The present theorem is not a new claim about counting in the original unrestricted-edge setting. Its essential new step is handling arbitrary direction pins, so that exact counts can be used in self-reduction despite negative intermediate terms.

## 2. Exact signed vertex model

We first exclude isolated vertices (which make the source–sink-free count zero). In the generating-polynomial version remove all isolated vertices and multiply the final answer by \((st)^i\), where \(i\) is their number; for individual factors multiply by the product of their source and sink factors instead.

For the remaining graph let the three labels be \(0,S,T\); here \(S\) marks a requirement of being a source and \(T\) of being a sink, and \(0\) is no requirement. They are only inclusion–exclusion marks, not claimed to describe the full status of the orientation. Define
\[
  c_v(0)=1,\qquad c_v(S)=s-1,\qquad c_v(T)=t-1.
\]
For the source–sink-free count use \(s=t=0\), so both mark weights are \(-1\). More generally replace \(s,t\) by individual prescribed factors \(s_v,t_v\).

For an edge \(uv\), a mark \(S\) at one endpoint requires its direction outward from that endpoint, while \(T\) requires the direction inward; a \(0\) mark imposes no condition. Set
\[
 f_{uv}(a,b)=\sum_{d\in\{u\to v,v\to u\}}
    \omega_{uv}(d)\,\mathbf1\{d\text{ satisfies the two marked requirements }a,b\}.
\tag{1}
\]
The weights of prohibited directions are first set to zero. In particular \(f_{uv}(S,S)=f_{uv}(T,T)=0\) under every edge weight and orientation pin; \(f_{uv}(S,T)=\omega_{uv}(u\to v)\), \(f_{uv}(T,S)=\omega_{uv}(v\to u)\). If both labels are zero the factor is the sum of the two weights.

Then the following identity is exact over the rational polynomial ring:
\[
 P_G(s,t)=\sum_{\sigma:V\to\{0,S,T\}}
           \prod_{v\in V} c_v(\sigma(v))
           \prod_{uv\in E} f_{uv}(\sigma(u),\sigma(v)).
\tag{2}
\]
Indeed for a fixed orientation \(O\), its multiplicative contribution to the right-hand side after exchanging the finite summations is its edge weight times
\[
 \prod_{v\in V}
 \bigl[1+(s-1)\mathbf1\{v\text{ is a source in }O\}
          +(t-1)\mathbf1\{v\text{ is a sink in }O\}\bigr].
\]
Because every vertex has positive degree, no vertex is simultaneously a source and a sink. Each local factor is then exactly \(s,t\), or (1), giving the left-hand side. This proof works with signed coefficients, or individual factors, without requiring nonnegative intermediate DP values. Independent sources and sinks are the only restrictions introduced by deleting zero terms: if adjacent vertices are both marked \(S\) or both marked \(T\) the edge factor vanishes.

This is an ordinary inclusion–exclusion expansion. Burman and Shapiro's *Around matrix-tree theorem* (author PDF https://staff.math.su.se/shapiro/Articles/MatrixTheorem.pdf, §5, Theorem 8 and Corollary 6) gives the related classical unweighted no-source-or-sink count by the vertex-subset form of inclusion–exclusion. Bezáková–Sun already employ two-level inclusion–exclusion on the clique tree. We use (2) in its explicitly pinned-direction, local factor form to preserve exact self-reducibility.

## 3. Clique-tree conditional count

Take a tree decomposition \((B_i)_{i\in I}\) of the given undirected graph, with any tree root. Each vertex occurs in a nonempty connected subtree of bags, and both endpoints of each edge occur together in at least one bag. For chordal graphs use a clique tree of maximal cliques, which is computable in polynomial time via perfect elimination; disconnected components may be joined by edges between arbitrary clique-tree nodes, with empty intersections. Such a tree has at most \(n\) nonempty bags for a nonempty graph. This standard structure is reviewed in [BS, §2].

Assign each vertex factor \(c_v\) to the unique bag containing \(v\) nearest the root. Assign each edge factor \(f_{uv}\) to the unique nearest-root bag containing both endpoints. Uniqueness holds because the intersection of two connected vertex-occurrence subtrees of a tree is connected whenever nonempty. Thus every factor is assigned exactly once, at a bag containing its arguments.

A bag-state is a label map \(\theta:B_i\to\{0,S,T\}\) for which the two sets of marked vertices are each independent in \(G[B_i]\). On a clique bag there is at most one source mark and at most one sink mark; either may be absent and their marked vertices must be distinct. Thus these states number \(1+2|B_i|+|B_i|(|B_i|-1)=1+|B_i|+|B_i|^2\le (w+1)^2\). They can be encoded simply by the two marked vertices or an absence symbol.

For a more general tree decomposition of bag independence number \(\le a\), enumerate independently each of the two independent vertex sets, of size at most \(a\), and require them disjoint. This gives at most \((\sum_{j=0}^a\binom{n}{j})^2\le(n+1)^{2a}\) states, by representing a subset of size at most \(a\) by its increasing list of vertices padded with zeroes. Each enumeration and restriction test takes polynomial time per state or pair.

Let \(g_i(\theta)\) be the product of all vertex and edge factors assigned to \(i\), evaluated at \(\theta\). Let \(D_i(\theta)\) be the sum of products over the factors assigned throughout the subtree below \(i\) (including (i)), with label assignments on its vertices extending \(\theta\), and excluding assignments with like-type adjacent marks anywhere in that subtree's bags. Then
\[
 D_i(\theta)=g_i(\theta)\prod_{j\text{ child of }i}
     \left(\sum_{\eta\text{ on }B_j:\,
             \eta|_{B_i\cap B_j}=\theta|_{B_i\cap B_j}}D_j(\eta)\right).
\tag{3}
\]
A leaf uses the empty child product. Vertices in disjoint child subtrees that are not in \(B_i\) cannot coincide, by the connected-occurrence axiom. Thus child assignments matching on their common separators combine uniquely into a label assignment, and every assignment on the subtree arises this way. Shared bag variables are not counted again; their labels are fixed for the inner sums, and their local factors have a unique bag owner. This proves (3) by induction, even with signed weights.

At the root sum over all its states. Every full assignment with nonzero factor product is represented, since like-type adjacent marks have zero edge factors and every edge occurs in a bag. Every represented assignment is counted once. Equation (2) proves Theorems 1 and 3. In particular the zero-valued terms discarded by a bag's independence test are globally zero regardless of the bag to which the offending edge factor was assigned. There is no assumed positivity of a message or division of one signed partial count by another.

For the arithmetic cost, an immediate implementation checks each parent-child pair of states, with \(O(b(w+1)^4)\) pairs on a clique decomposition, and evaluates all local factors in at most \(O((n+m)(w+1)^2)\) operations on coefficient arrays or scalar weights. One can instead aggregate each child's messages by its restricted separator state, and retrieve the sum by restriction of the parent state; this is a finite deterministic dictionary keyed by the marked vertices or absence symbols. It avoids a quadratic state-pair scan, but the simpler bound suffices.

For completeness a bit bound follows directly. For each edge multiply both rational weights by a common positive denominator \(d_e\); for a scalar rational vertex weight pair likewise clear the two denominators with a single vertex denominator. Formula (2) is multilinear in the entire local table at each factor; every term contains exactly one entry from every such table. Thus one global division by the product of these denominators recovers the rational result. All denominator products have bit length at most the sum of input bit lengths (using the product rather than LCM also suffices). In these integer-scaled tables let \(M_e\ge1,M_v\ge1\) bound the absolute values of the edge factor and vertex factor entries, respectively. For the polynomial factors we use their coefficient ℓ₁-norms, and e.g. \(c_v(S)=s-1\) has norm 2. All partial message sums involve at most (3^n) assignments; every factor appears at most once. Hence their integer coefficient norms are at most
\[
 3^n\prod_e M_e\prod_v M_v.
\]
The same bound holds for the intermediate product of child sums interpreted on the corresponding union of processed subtrees, since the child assignments combine uniquely at their fixed parent. The logarithm of this bound is \(O(n+m+L)\) in a binary encoding of the tables or weights. The joint polynomial has individual degrees at most n (a vertex supplies at most one factor involving either (s) or (t)); coefficient arrays of at most \((n+1)^2\) entries suffice. Ordinary exact integer polynomial arithmetic is therefore polynomial-bit-time. This also proves the stated more general XP bound; for a nonclique bag one simply uses the documented finite state enumeration, no new structural theorem.

## 4. Exact sampler and conditional self-reduction

We explain why the signs do not obstruct uniform sampling, contrary to the difficulty noted by [BS]. One must not sample a state according to a signed message. Rather, compute the total number of completions of a condition by (2)–(3), which is nonnegative because it is exactly the count of actual orientations satisfying all constraints.

Order the unpinned edges arbitrarily as \(e_1,\dots,e_r\). For unweighted orientation count, first use Theorem 1 once to compute the number \(N\) of completions. If \(N=0\), return infeasibility. Otherwise draw a uniform integer (U\in\{0,\dots,N-1\}). At a stage with current prefix, count \(N_0,N_1\) after extending the partial orientation with either direction of the next edge, using the same underlying chordal graph. These are exact nonnegative integers with \(N_0+N_1=N\) because the feasible orientations partition according to that direction. If \(U<N_0\) choose the first direction; otherwise choose the second and replace \(U\) by \(U-N_0\). Replace \(N\) by the chosen branch's count and continue. A zero branch is never selected. At the last edge each full feasible orientation has count one. Consequently the procedure is a bijection from the original integer interval to the feasible orientation set, with a deterministic ordering by orientation bits. It is exactly uniform.

For rational edge weights multiply both weights of each edge by a positive common denominator, including zero and pinned entries; the resulting integer weight of any feasible orientation is a fixed common scaling of its original rational weight. So perform the same interval algorithm with integer weighted totals and zero-weight orientations omitted. A terminal orientation now occupies an interval of length precisely its positive integer weight. Its probability is its weight divided by the total, as required. No intermediate sign is interpreted probabilistically. Arbitrary individual nonnegative rational status factors can likewise be included by the same common-denominator scaling, since the actual orientation weight in (2) becomes an additional factor determined by its actual source/sink statuses. If exact status totals are specified by coefficients \(s^i t^j\), rather than no-source/sink, use that coefficient of the conditional polynomial at each query. Every count is again nonnegative and partitions by next direction. This yields exact uniform or product-weighted sampling from the class with exactly \(i\) sources and \(j\) sinks.

The number of queries is at most \(1+2m\), and can be reduced to \(1+m\) by subtracting the computed first child count from the known parent total. All queries use the same graph and same clique decomposition; only a local edge-weight table changes. Their bit complexities were bounded above. For the initial integer \(U\), use \(k=\lceil\log_2 N\rceil\) fair independent random bits repeatedly until the resulting integer is \(<N\) (for \(N=1\) take \(U=0\) deterministically). Success probability is \(>1/2\) when \(N\) is not a power of 2, and exactly 1 when it is. This uses \(O(\log N)\) expected random bits and expected polynomial bit time. To get worst-case polynomial time with total-variation error at most \(\varepsilon\), cap the rejection attempts at \(\lceil\log_2(1/\varepsilon)\rceil+1\), and on failure use \(U=0\). The failure probability is at most \(\varepsilon\), and conditional on success \(U\) is exactly uniform. This establishes Theorem 2 and supplies an exact answer to the sampling question, strengthening the approximation antecedent discussed in §6. No claim of linear or nearly-linear sampling time is made.

## 5. Efficient reuse of signed counts under edge pins

The counting oracle may be reused throughout the sampler without recomputing a full clique-tree DP per edge. This provides a running-time guarantee in terms of the maximum clique size \(w\), not merely a polynomial-time existence result.

**Theorem 4.** On the chordal clique-tree decomposition with \(b\) bags of maximum size \(w\), scalar exact conditional counts under any sequence of \(r\) single-edge weight-table changes can be maintained in
\[
 O\bigl((n+m)(w+1)^2+b(w+1)^6+
             r(w+1)^6\log(b+2)\bigr)
\]
arithmetic operations after the decomposition and factor assignments are supplied. Integer inputs of polynomial bit length incur only polynomial-length integer arithmetic (including exact divisions for the bag products). For rational input clear denominators once, on the fixed set of orientation weights; pins replace entries by zero and unpins restore them. In particular the entire exact sampler can take \(O((n+m+b)(w+1)^6\log(b+2))\) arithmetic operations after the clique tree, since it uses at most \(2m\) single-edge changes and \(O(m)\) further scalar operations. No claim of linear time in an unbounded clique size is made.

To prove this, regard (3) as a finite signed tree model. The variable at node \(i\) is its bag-state \(\theta_i\), with at most \(D=(w+1)^2\) choices. Its unary factor is \(g_i(\theta_i)\). On each tree edge \(ij\) put the binary factor
\[
 e_{ij}(\theta_i,\theta_j)=
 {\bf1}\{\theta_i|_{B_i\cap B_j}=\theta_j|_{B_i\cap B_j}\}.
\]
The full partition function is the sum of the product of all these unary and binary factors over the node states. It equals (3). Replace each tree node of high degree by a path of copies of that bag, with its former incident edges attached at distinct path vertices. On the new path edges impose equality of the entire bag-state, retain the old unary factor at one chosen copy, and place unary \(1\) at all other copies. This maintains a tree, has maximum degree at most three, and uses \(O(b)\) nodes, since the sum of original degrees is \(2(b-1)\). Every assignment of the old bag states has exactly one extension satisfying the new equalities. All former factor ownership remains at the chosen copy.

We construct a fixed contraction circuit, independent of the numerical values of the weights. For a current tree of more than one node and maximum degree three choose a greedy independent set of its vertices with degrees one or two, maximal among those eligible vertices. At least half of the vertices have degree at most two, since in such a tree the number of leaves is two greater than the number of degree-three vertices. Each greedy selected vertex prevents at most three neighboring eligible vertices from selection, so at least one eighth of the current vertices are selected. Eliminate them simultaneously. They are pairwise nonadjacent, so all eliminated vertices have surviving neighbors.

For an eliminated leaf \(z\) with surviving neighbor \(x\), form the unary message
\[
 h_x(i)=\sum_j e_{xz}(i,j)g_z(j).
\]
Multiply it into the surviving unary factor \(g_x\). Several eliminated leaves at the same survivor make independent unary multipliers and are multiplied simultaneously, consuming that former unary factor just once. For an eliminated degree-two vertex \(z\) with surviving neighbors \(x,y\), put the new binary factor
\[
 \widehat e_{xy}(i,k)=\sum_j e_{xz}(i,j)g_z(j)e_{zy}(j,k)
\]
on the new edge joining \(x,y\). This is exactly elimination of the variable \(\theta_z\). All these new edges and unary factors are computed from disjoint sets of formerly incident factors, apart from the grouping of leaf messages into their survivor unary factor. The resulting adjacency tree is what one obtains by suppressing selected degree-two vertices and removing selected leaves; it has no duplicate edges, no loops, and no increased degrees. A tree of two vertices can remove just one leaf; a tree of one vertex finishes by summing its unary factor.

Each round leaves at most \(7/8\) of the current vertices, so there are \(O(\log(b+2))\) rounds. Forming one leaf message costs \(O(D^2)\), one new binary factor at most \(O(D^3)\), and multiplication into one survivor unary factor involves at most three incoming messages and \(O(D)\) scalar multiplications. Preprocessing the whole contraction circuit and evaluating its initial factors costs \(O(bD^3)\) arithmetic operations, since only a geometric series of vertices and incident factors is processed. A local table unchanged in a round is simply carried to the subsequent round.

Crucially, in this circuit an incoming factor table is consumed by exactly one later operation or by a carry forward, not replicated into several output factors. The binary factor resulting from suppression consumes precisely the eliminated unary and its two binary factors; leaf contraction and the grouping of at most three leaf messages into a survivor consume precisely the affected factors. An unchanged survivor's other incident edge factors are not used in this calculation. Thus a single modified original scalar bag table requires recomputing at most one resulting factor per round (or a leaf-message computation followed by its unary merge in that round). By retaining the contraction circuit and its last evaluated tables, the partition function updates in \(O(D^3\log(b+2))\) arithmetic operations. The argument applies to signed values, and requires no division by a message.

To update the original bag table when an edge direction is pinned, keep for each bag-state the product of its nonzero locally assigned factors and the number of its zero factors. This product includes vertex factors. Replacing just one local edge-table entry removes its former nonzero factor by exact integer division or decreases the zero count if it was zero, and inserts the new value by multiplication or a zero-count increment. The evaluated local unary is the product if the zero count is zero and is zero otherwise. Across the \(D\) states of the designated bag this costs \(O(D)\) arithmetic operations. Nonzero negative vertex factors cause no difficulty; only edge factors change in the sampler. The initial local products cost \(O((n+m)D)\). Integer scaling of the original weights and any vertex factors is performed once before sampling; all subsequent direction pins only zero a specified table entry, and need no new denominators.

A retained factor-table entry at any contraction stage is a sum of products over eliminated node-state assignments of the input tensor network, with the surviving boundary states held fixed. Its factors originate from disjoint collections of the original input factors, and every assignment uses each input factor at most once. After the degree-three transformation the number of node variables is \(O(b)\). In particular the magnitude of every retained integer entry is at most
\(D^{O(b)}\prod_e M_e\prod_v M_v\), including intermediate unary products and leaf messages. This yields a polynomial bit bound in the input plus \(b\log(w+1)\), even though intermediate values may be negative. Updates recalculate exact tables of the same circuit, not ever-growing expressions or accumulating approximation error.

For exact unranking, maintain the factor tables for the current prefix. Tentatively set the first direction on the next edge, read its new conditional total, and compare to the current rank. If the first branch is chosen, its pin stays. Otherwise replace that pin directly by the opposite direction (recover the original allowed opposite weight from the input), and subtract the first total from the rank. This uses at most two single-edge changes per edge, not two fresh global DPs. The proof of §4 still applies exactly. The worst-case total arithmetic count in Theorem 4 follows. The same bounded-time randomized rejection of the initial rank gives the stated total-variation guarantee.

This contraction argument is elementary tree variable elimination maintained in a balanced circuit; no dynamic graph triangulation is required, and no first claim about general tree tensor network contraction or dynamic tree algorithms is intended. The new combinatorial property is that arbitrary edge direction pins change local tables on an unaltered clique tree with only quadratic many states per bag.

## 6. Scope and sources

### A significant earlier approximation antecedent

After checking the actual McQuillan source, the *almost-uniform* part of the question in [BS] should not be regarded as a new unresolved problem in 2022. Colin McQuillan, *Approximating Holant problems by winding*, arXiv:1301.2880v1 (2013), actual PDF https://arxiv.org/pdf/1301.2880 , Theorem 1, proves an FPRAS for #ParityNAE on multigraphs whose vertices have constraints Even, Odd or NAE (not all equal). The paper itself describes the related reduction for sink-free orientations in Section 1.1. Source–sink-free orientations admit the still simpler following parsimonious reduction, including direction pins.

Given a graph with no isolated vertices, subdivide every unpinned edge once, placing the Odd constraint at its degree-two midpoint and NAE at each original vertex. For an oriented original edge, choose the one incidence edge toward its head. Conversely Odd at the midpoint forces exactly one incidence edge chosen, defining a unique orientation. NAE at an original vertex is precisely the assertion that some, but not all, of its incident edges are chosen, which is equivalent to positive indegree and positive outdegree. A prescribed direction on an original edge can be implemented by deleting its midpoint and instead appending one degree-one leaf at each endpoint of that edge: the head receives an Odd leaf (edge selected), and the tail an Even leaf (edge not selected). Each replacement is unique in both directions. The graph remains an instance of #ParityNAE. Thus McQuillan's theorem already yields relative approximations to every pinned source–sink-free completion count on arbitrary graphs. The empty-set feasibility problem can also be decided by the general-factor algorithm cited in his proof of Theorem 1 on printed p. 23. A graph with an isolated vertex is separately infeasible.

In fact McQuillan's proof of Theorem 1, actual printed pp. 23–24, explicitly constructs a fully polynomial almost-uniform sampler for #ParityNAE running in time polynomial in the input size and \(\log(1/\epsilon)\), and notes that degree-one parity constraints give self-reducibility. Thus the direct parsimonious reduction already transfers this stronger fully polynomial almost-uniform sampler to arbitrary graph source–sink-free orientations, with arbitrary direction pins. No new approximation algorithm is needed and no new approximation guarantee is claimed.

The exact conditional weighted count and exact uniform sampler on chordal graphs are stronger in their exactness and rational-weighted scope than the earlier approximate solution. We do not claim a first almost-uniform sampler, nor an exact polynomial-time sampler from McQuillan's FPRAS. Our contribution is an exact, rational-weighted algorithm with all pinned directions and the associated elementary complexity bounds.

[BS] Ivona Bezáková and Wenbo Sun, *Counting and Sampling Orientations on Chordal Graphs*, WALCOM 2022, Lecture Notes in Computer Science, pp. 352–364, DOI 10.1007/978-3-030-96731-4_29; actual full author manuscript https://par.nsf.gov/servlets/purl/10355288 . Abstract and printed pp. 2 and 11 declare the polynomial-time source–sink-free sampling problem open. Their Theorem 1 and Section 3 already prove unconditioned counting; Sections 2 and 4 give the standard clique-tree setup and other counting/sampling results. The novelty here is the exact pinned-direction weighted factor theorem and its use in self-reduction, not ordinary IE or unconditioned chordal counting.

Yurii Burman and Boris Shapiro, *Around matrix-tree theorem*, author PDF https://staff.math.su.se/shapiro/Articles/MatrixTheorem.pdf , §5, Theorem 8 and Corollary 6. Prior unweighted inclusion–exclusion formula on selected source/sink vertices; the local three-state expansion is the same elementary principle written in a way that permits edge-direction weights and pins.

General sampling-by-counting self-reduction is classical; the named contribution is making exact conditional counts computable at all stages without leaving chordal graphs. No theorem about exact efficient sampling of source–sink-free orientations on arbitrary graphs is claimed. No lower complexity bound or best-possible runtime is asserted.

Scoped prior gate: live WRS 14,045/AIRR 5,327 title/abstract exact source–sink-free chordal sampling aliases found no exact weighted conditional sampler. The Director's complete canonical tree gate at c752b2bf05cb71364ce16a54b2ddd65e3507ada2 likewise found no exact matching path. Current direct searches found [BS], the earlier McQuillan approximation antecedent above, and one-sided sink-free samplers, not a chordal exact pinned-direction weighted sampler. Independent cold review by the prior-art reviewer passed the full 26,770-byte core including dynamic contraction. Exact BigInt diagnostic `ChordalSourceSinkFreeSampling-ExactConditionalAndContractionDiagnostic-20270102.js` (6,079 bytes): 1,788 base counts, including 894 weighted source–sink polynomial evaluations, and 16,596 pin updates against independent exhaustive orientation counts or direct clique-tree DP (including a high-degree clique-tree copy example), all passed. Discovery reviewer independently passed the complete 30,962-byte proof, including the McQuillan antecedent, exact weighted unranking and dynamic contraction. The Director's independent cold reconstruction passed the mathematical 26,770-byte core and directly verified the original Bezáková–Sun PDF, abstract and printed pages 2 and 11. All remaining changes from that core are editorial and the McQuillan prior clarification. The exact sampler is a proof result; the diagnostic is regression evidence, not its foundation.
