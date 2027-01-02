# Hypergraphs with exactly p perfect matchings: eventual constant excess, sharp small-p values, and an effective finite core for the at-most-p problem

January 2, 2027. Complete proof; internally independently reconstructed.

## 1. The historical problem and the exact answer

For integers k≥2 and m≥1, a k-uniform hypergraph H is simple, with vertex set of size km. Write Φ(H) for its number of perfect matchings (collections of disjoint k-edges partitioning its vertices). Let f_k(m,p) be the maximum cardinality of E(H) among graphs with Φ(H)=p, whenever such graphs exist. Let U_k(m)=f_k(m,1).

Bal, Dudek and Yilma, *On the maximum number of edges in a hypergraph with a unique perfect matching*, Discrete Mathematics 311 (2011), 2577–2580 [BDY], Theorem 1.1, determine U_k(m) exactly for every k≥2. Dudek and Schmitt [DS] establish for ordinary graphs (k=2) that f_2(m,p)−m² is eventually constant for every fixed p. The 2012 REGS problem list, Douglas West, *Hypergraphs with p Perfect Matchings*, presented by Derrick Stolee from the work of Bal, Dudek and Yilma [REGS], asks expressly (first Problem 2, actual lines 18–20):
whether for every k≥3 and fixed p there is a function g_k(p) such that f_k(m,p)=f_k(m,1)+g_k(p) for all sufficiently large m, and what bounds hold on g_k(p). We give an affirmative answer for **every** k and p. We also obtain an effective finite-core reduction for the neighboring at-most-p problem, and a bounded exceptional-support structural restriction for exact-p extremals.

**Theorem 1 (exact-p stabilization).** For every k≥2 and every positive integer p, f_k(m,p) is defined for all sufficiently large m, and there exists an integer g_k(p) such that
\[
 f_k(m,p)=U_k(m)+g_k(p)
 \qquad\text{for all sufficiently large }m.
 \tag{1}
\]
The surplus f_k(m,p)−U_k(m), from the first feasible m onward, is nondecreasing and bounded above by p−1. In particular
\[
 -U_k(3\lfloor\log_2 p\rfloor+1)\le g_k(p)\le p-1\quad(p\ge2),
 \qquad g_k(1)=0 .
 \tag{2}
\]
The lower bound is −O_k((1+log p)^k). For the explicit range
\[
 1\le p\le P_k:=\tfrac12\binom{2k}{k}
\]
the sharp value is attained already on two blocks, and this is **the entire equality range**:
\[
 \boxed{\quad g_k(p)=p-1\quad\Longleftrightarrow\quad p\le P_k,\quad}
 \qquad f_k(m,p)=U_k(m)+p-1\quad(m\ge2,\ p\le P_k).
 \tag{3}
\]
For p>P_k every feasible hypergraph in every size has surplus at most p−2. Moreover, in any hypergraph attaining surplus p−1, all alternative matchings are localized two-block swaps, their support graph is a star or triangle, and every block outside their bounded core belongs to every perfect matching. These claims are proved in §5.1.
On the unbounded sequence \(p_m=(km)!/((k!)^m m!)\) of perfect matching counts of complete k-graphs, k fixed,
\[
 g_k(p_m)\ge c_k\left(\frac{\log p_m}{\log\log p_m}\right)^k
 \tag{4}
\]
for large m and some c_k>0. We do not claim positivity for every p, a formula for every g_k(p), an optimal order in p, or an effective universal stabilization index for the **exact-p** problem.

For the at-most-p version define
\[
 F_k(m,p)=\max\{|E(H)|:1\le\Phi(H)\le p,\ |V(H)|=km\}.
\]
**Theorem 2 (effective at-most-p stabilization).** Put \(B=\max(1,k(p-1))\). Then for every \(m\ge B\),
\[
 F_k(m,p)=U_k(m)+G_k(p),\qquad
 G_k(p)=\max_{1\le s\le B}\{F_k(s,p)-U_k(s)\}.
 \tag{5}
\]
The right-hand side is an effective finite enumeration at a number of vertices depending only on k,p, and \(0\le G_k(p)\le p-1\). In fact \(G_k(p)=\max_{1\le q\le p} g_k(q)\), and (4) implies the all-p lower bound \(G_k(p)\ge c'_k(\log p/\log\log p)^k\) for sufficiently large p.

The precise structural companion holds for every p-extremal H from the explicit first feasible size in (2), not only after its exact-p surplus stabilizes. For any chosen perfect matching M of such an H, there is a set of at most
\[
 k\bigl(2(p-1)+U_k(3\lfloor\log_2 p\rfloor+1)\bigr)
 \tag{6}
\]
of its matching blocks, such that every collection S of at most k matching blocks **not entirely contained in that exceptional set** has exactly the classical unique-matching extremal number of k-edges whose touched matching blocks are precisely S. The number of positive-excess support groups is at most p−1, and their total positive excess is at most p−1. This is a bounded support-count exception result; it does not classify the actual individual edge sets, the entire second REGS Problem 2, nor all extremal constructions.

We explicitly credit [BDY] for the entire p=1 theorem, its support/composition argument and its extremal one-block extension; we use a quantitative refinement of their covering count rather than claiming a new p=1 proof. The exact-p stabilization and effective at-most-p finite core address the later historical question for k≥3. The k=2 stabilization is prior [DS], [HSWY]. 

## 2. The BDY formula and the one-block extension

Fix k. For 2≤ℓ≤k let \(N_{k,\ell}\) be the number of k-subsets of the union of ℓ disjoint k-element blocks that meet every one of these blocks. Inclusion-exclusion gives
\[
 N_{k,\ell}=\sum_{j=0}^{\ell-1}(-1)^j\binom{\ell}{j}\binom{k(\ell-j)}k,\qquad
 b_{k,\ell}=\frac{\ell-1}{\ell}N_{k,\ell}.
\]
By [BDY, Theorem 1.1],
\[
 U_k(m)=m+\sum_{\ell=2}^k b_{k,\ell}\binom m\ell .
 \tag{7}
\]
As usual binomial coefficients are zero when their upper integer is smaller than the lower one. The constants \(b_{k,\ell}\) are integers: by symmetry of the ℓ blocks and the k vertices in each, a specified vertex belongs to exactly \(N_{k,\ell}/\ell\) such k-sets (count all vertex-set incident pairs). For reference, \(b_{k,2}=(\binom{2k}k-2)/2\). In particular \(U_k(m)=O_k(m^k)\).

The extremal one-block extension of [BDY, §2, Claim 2.1 and Corollary 2.2], works without change for **any** initial H, not just a uniquely matchable H. Add a new block \(M_{m+1}\) of k vertices, designate a vertex x in it, and add (i) the edge \(M_{m+1}\), (ii) every k-set of the enlarged vertex set meeting \(M_{m+1}\) but avoiding x. Retain exactly the preexisting edges on old vertices. The only edge containing x is \(M_{m+1}\); hence every perfect matching must use that block edge. Deleting it bijects the enlarged perfect matchings with those of H; the number p is preserved exactly.

There are
\[
 1+\binom{k(m+1)-1}k-\binom{km}k
                        = U_k(m+1)-U_k(m)
 \tag{8}
\]
added edges. The equality is [BDY, Corollary 2.2]; it also follows directly from (7), since in a support group containing the new block and ℓ−1 old blocks, precisely the \(b_{k,\ell}\) spanning edges avoiding x are included, and the new singleton block edge contributes one. Thus the exact surplus \(|E(H)|-U_k(m)\) is invariant under extension, and the number of perfect matchings is invariant. In particular feasible exact-p sizes persist and
\[
 f_k(m+1,p)-U_k(m+1)\ \ge\ f_k(m,p)-U_k(m)
 \tag{9}
\]
whenever the right side is defined. The same argument holds for F_k.

## 3. A quantitative covering count: each excess edge costs a perfect matching

Let H be any k-uniform hypergraph with at least one perfect matching \(M=\{M_1,\ldots,M_m\}\). Fix this matching, whose edges partition the vertex set into blocks. The **support** of an edge E is
\[
 \operatorname{supp}_M(E)=\{i:E\cap M_i\ne\varnothing\}.
\]
Every k-edge has a unique nonempty support of size at most k. For each index set S⊆[m] of size ℓ≥2 with ℓ≤k, write \(E_S=\{E\in E(H):\operatorname{supp}_M(E)=S\}\). Put
\[
 e_S=|E_S|,\qquad d_S=e_S-b_{k,\ell}.
 \tag{10}
\]
Singleton supports have exactly one edge, M_i, because the parts are k-element blocks and M is contained in H. Thus
\[
               |E(H)|-U_k(m)=\sum_{2\le|S|\le k}d_S .
 \tag{11}
\]

A **cover of S** is a partition of \(\bigcup_{i\in S}M_i\) into ℓ k-edges all having support exactly S. We need a lower bound on the number of covers actually present in H. To prove it, partition the universe of spanning k-edges by composition type \(\mathbf a=(a_1,\ldots,a_\ell)\), the decreasing rearrangement of their positive intersection sizes, with sum k. This is exactly the type partition introduced in [BDY, Definitions 3.1 and 3.2]. Let \(\mathcal U_{\mathbf a}\) denote all spanning edges of this type, \(N_{\mathbf a}=|\mathcal U_{\mathbf a}|\), and let \(\mathcal C_{\mathbf a}\) be the family of all covers of S consisting wholly of type \(\mathbf a\). The family is nonempty: use the ℓ cyclic permutations of \(\mathbf a\) as the intersection pattern of the ℓ edges, so for every block the ℓ prescribed sizes sum to k; partition that block accordingly. Each constructed edge spans S, has k vertices, and has the specified type.

By permutations of the blocks and independent permutations within the blocks, the symmetry group acts transitively on \(\mathcal U_{\mathbf a}\) and preserves \(\mathcal C_{\mathbf a}\). Consequently every universal edge of type \(\mathbf a\) lies in the same strictly positive integer number \(\lambda_{\mathbf a}\) of covers, and
\[
 \lambda_{\mathbf a}N_{\mathbf a}
                    =\ell|\mathcal C_{\mathbf a}|.
\]
Nonemptiness and transitivity imply \(\lambda_{\mathbf a}\ge1\). These assertions reproduce the exact regularity argument used for the unique-matching upper bound in [BDY, §3, pp. 4–5 of arXiv v3].

Set \(h_{\mathbf a}=|E_S\cap\mathcal U_{\mathbf a}|\). Each missing edge destroys at most \(\lambda_{\mathbf a}\) covers; summing over missing edges (possibly overcounting destroyed covers) leaves at least
\[
 |\mathcal C_{\mathbf a}|-(N_{\mathbf a}-h_{\mathbf a})\lambda_{\mathbf a}
        =\lambda_{\mathbf a}\left(h_{\mathbf a}
                     -\frac{\ell-1}{\ell}N_{\mathbf a}\right)
 \tag{12}
\]
intact covers of that type. If the parenthesized number is positive, \(\lambda_{\mathbf a}\ge1\) bounds it above by the intact count. If it is nonpositive, it is automatically bounded above by the intact count, which is nonnegative. This works even without individually proving integrality of the type-specific fraction. Distinct types give disjoint families of covers, because every edge of a cover counted here has that single type. Since \(\sum_{\mathbf a}N_{\mathbf a}=N_{k,\ell}\) and \(\sum_{\mathbf a}h_{\mathbf a}=e_S\), the number A_S of all intact covers of S (including the possibly mixed-type covers we did not count) obeys
\[
                  A_S\ \ge\ \max(0,d_S).
 \tag{13}
\]

For every intact cover C of S, replace in the original M precisely the blocks indexed by S by those ℓ covering edges. This creates another perfect matching of H, whose removed original block edges are **exactly** \(\{M_i:i\in S\}\). To verify exactness, all covering edges meet every block of S, and ℓ≥2, so none is itself any M_i. Outside S no edge is changed. Thus distinct supports S give different global perfect matchings, and different covers on a given S likewise give different matchings. This is a single injection over all S, not a separate multiplicity bound that might count one alternative several times. The resulting matching is never M. Hence
\[
 \sum_{2\le|S|\le k} A_S\le \Phi(H)-1.
\]
Combining (11) and (13) gives the exact universal estimate
\[
 \boxed{\quad
 |E(H)|-U_k(m)\ \le\
 \sum_{2\le|S|\le k}\max(0,d_S)\ \le\ \Phi(H)-1 .
 \quad}
 \tag{14}
\]
In particular the number of overfull supports is at most \(\Phi(H)-1\), because each positive d_S is an integer at least one, as b_{k,\ell} is integral. This is the new quantitative modification of the BDY destruction argument and works for every matching M of H.

## 4. Every exact count is feasible on logarithmically many blocks

We give a direct construction rather than assume existence for every p. Fix p≥2, write its binary expansion as a leading one followed by L=\(\lfloor\log_2 p\rfloor\) bits. Construct a directed acyclic graph D with distinguished sink t and a vertex v_0=t, so the length-zero t-to-t path has count 1. For i=1,...,L add three new vertices v_i,x_i,y_i, add arcs \(v_i\to x_i,v_i\to y_i,x_i\to v_{i-1},y_i\to v_{i-1}\), and, if the i-th following bit is 1, add \(v_i\to t\). All new vertices are distinct, v_{i-1}=t is allowed for i=1, and these arcs are simple because x_i,y_i differ from t. At each step the path count from v_i to t equals twice the count from v_{i-1} plus the bit, by disjoint cases of the initial arc. This inductively gives exactly p directed paths from s=v_L to t. All arcs decrease the level, with the two intermediate vertices between the consecutive levels, so D is acyclic; s has no incoming arcs and t no outgoing arcs.

Temporarily add the arc \(t\to s\) and a loop at each vertex other than s,t. A directed permutation cycle cover (loops allowed in this auxiliary object only) must contain \(t\to s\), since t has no other outgoing arc. Its unique nonloop cycle is exactly \(t\to s\) followed by one directed s-to-t path in the underlying acyclic D: any nonloop cycle needs the arc \(t\to s\), and cycles in a permutation are vertex-disjoint. Every remaining vertex uses its loop, available since it is not s or t. Conversely each s-to-t path extends uniquely in this manner. Thus there are precisely p cycle covers.

Now take the ordinary simple bipartite graph on left and right copies of these \(m_0=3L+1\) vertices, with an edge between left u and right v whenever the auxiliary digraph has arc \(u\to v\), including the copy-to-copy edge for an auxiliary loop. A perfect matching selects exactly one outgoing arc for every vertex and one incoming arc for every vertex, so bijects these p permutation covers. No loops or multiedges occur in the bipartite graph. Replace left copy u by a private (k−1)-element bundle B_u, right copy v by a private singleton a_v, and replace each bipartite edge uv by the k-edge \(B_u\cup\{a_v\}\). This simple k-uniform hypergraph has \(k m_0\) vertices. Every hypergraph perfect matching chooses exactly one edge containing each bundle (all its incident edges contain the entire bundle), and exactly one containing each right vertex. Thus its perfect matchings biject those of the bipartite graph, exactly p. For p=1 use one full block. The extension of §2 now shows feasibility of all m≥m_0, and that
\[
 f_k(m,p)-U_k(m)\ge -U_k(m_0)\qquad(m\ge m_0).
\]
The construction is explicit and no general representation theorem for perfect matching counts is needed.

## 5. Stabilization and two sharp lower examples

For any fixed feasible k,p, the exact integer surplus from §2 is nondecreasing and from (14) bounded above by the integer p−1. Starting at m_0 of §4 it is finite. A bounded nondecreasing integer sequence is eventually constant: every strict increase is at least one, so there can be only finitely many strict increases. This gives the value g_k(p) and (1)–(2). It does not give an effective bound on the index of its final increase; its existence is all that is required in the first historical question. The formula \(U_k(m)=O_k(m^k)\) gives the stated logarithmic lower bound. This completes exact stabilization for every fixed p and k.

For the range (3), take exactly 2k vertices with no a priori constraints. All k-sets are grouped into unordered complementary pairs \(\{E,V\setminus E\}\); there are \(P_k=\binom{2k}k/2\) such pairs, each a potential perfect matching. Choose p of the pairs and retain both edges of each; from all other pairs retain exactly one of their two edges. There are exactly p perfect matchings, because on 2k vertices a perfect matching must be one such complementary pair. The number of retained edges is \(2p+(P_k-p)=P_k+p\). On two blocks (7) gives \(U_k(2)=2+(\binom{2k}k-2)/2=P_k+1\). Thus this hypergraph has surplus p−1, which meets the universal upper bound (14). Extending by forced blocks proves (3) for every m≥2. This holds also for p=1, and for k=2 includes only the already known small ordinary-graph range.

For the subsequential estimate (4), the complete k-graph on km vertices has \(p_m=(km)!/((k!)^m m!)\) perfect matchings. Its edge count is \(\binom{km}k\). The leading coefficient of (7) comes from ℓ=k, since a spanning edge on k blocks chooses exactly one vertex in each:
\[
 N_{k,k}=k^k,\qquad b_{k,k}=(k-1)k^{k-1}.
\]
Therefore as m→∞ for fixed k,
\[
 \binom{km}k-U_k(m)=\frac{k^{k-1}}{k!}m^k+O_k(m^{k-1}).
 \tag{15}
\]
The left side is a feasible exact-\(p_m\) surplus, and forced-block extension shows \(g_k(p_m)\) at least that large. Stirling's formula gives \(\log p_m=(k-1)m\log m+O_k(m)\), and consequently \(m\asymp_k \log p_m/\log\log p_m\), proving (4). This is an unbounded subsequence lower, not a bound for every integer p.


### 5.1 The complete equality range of the universal bound

We now prove the *only-if* direction of (3), and extract more structure of any extremal attaining the numerical bound (14). Fix an arbitrary chosen perfect matching M of a hypergraph H with \(\Phi(H)=p\), and suppose \(|E(H)|-U_k(m)=p-1\). The p=1 case has no other matchings and all support counts equal the unique-matching bound by (14). Assume p≥2. Every inequality in
\[
 p-1=\sum_S d_S\le\sum_S\max(0,d_S)\le\sum_S A_S\le p-1
 \tag{17}
\]
is an equality. In particular there are no negative d_S, each A_S=d_S, and the injection of §3 from the intact full-span covers onto alternative perfect matchings is now a bijection. Every alternative matching is thus one of these localized covers.

**Only two-block positive supports.** For \(\ell=|S|\ge3\), the universal covering degree \(\lambda_{\mathbf a}\) in (12) is at least two, for every composition type. Indeed fix any edge E of the type and any one cover through it, possible by transitivity. Choose two other edges F,G in this cover (\(\ell\ge3\)). They both meet every block of S. Interchange a chosen vertex of F with a chosen vertex of G from the same block. Their intersection sizes with every block are unchanged, and they remain disjoint and jointly cover exactly their previous union; the other covering edges, including E, are unaffected. Both F,G contain vertices in another block, so their altered edges cannot equal the other original edge; each differs from its own original edge and no other edge of the cover can equal it because all are disjoint. This constructs a second distinct unordered cover of the same type through E. Thus \(\lambda_{\mathbf a}\ge2\), including all balanced types and k=ℓ=3. If \(d_S>0\), summing (12) over the types with positive parenthesized surplus shows
\[
 A_S\ge2\sum_{\mathbf a}
       \max\{0,h_{\mathbf a}-(\ell-1)N_{\mathbf a}/\ell\}
       \ge 2d_S >d_S.
\]
This contradicts (17). Hence all positive supports have size two, and all alternative perfect matchings are obtained by replacing just two of the original matching blocks by two complementary spanning edges, called swaps in what follows. For a two-block support, the universal spanning edges form \(b_{k,2}=P_k-1\) complementary pairs (the pair of the original full blocks is excluded). Write B for the number of pairs with both edges present, and D for the number with neither present. Then \(A_S=B\), \(d_S=B-D\). Equality \(A_S=d_S\) forces D=0: every complementary pair has **at least one** edge present, even in a support with positive surplus.

**The positive-support graph is a star or triangle.** Let J be the simple graph whose vertices are the matching blocks and whose edges are the positive two-block supports. Each edge AB of J supplies at least one actual swap. If two disjoint edges AB,CD existed, choose one swap on each and carry both out in M. They are independent disjoint replacements, giving a perfect matching differing on exactly four original blocks, which is not one of the two-block swaps. This contradicts the bijection in (17). Hence J has no two disjoint edges. Its nonisolated edge family is either a star (including a single edge) or the three edges of a triangle. To see this, take two intersecting edges AB,AC; if some edge does not contain A, it must meet both and is BC. Any edge meeting all three of AB,AC,BC is one of those three, proving the assertion. If every edge contains A we have a star. Every block outside this positive-support graph belongs to every perfect matching, since every alternative is a two-block swap; this is an actual forced-block conclusion in the equality case, stronger than a mere support-count restriction. For p≥2 the number of changed blocks is at most p: a star has at most p−1 positive edges and hence at most p vertices, and the triangle requires at least three alternatives, thus p≥4. Outside this bounded core all support counts are at the unique-matching bound by (17).

**A block partition cannot be shared by two neighbors.** A swap on AB gives a nontrivial unordered bipartition of the k vertices of A, according to the two replacement edges' intersections with A, and likewise one in B. Suppose AB and AC are two distinct positive supports and that an actual swap in each uses the same unordered bipartition \(\{A_1,A_2\}\) of A. Relabel their two replacement edges within each swap so that they have the forms
\[
 AB:\quad A_1\cup B_1,\quad A_2\cup B_2,
 \qquad
 AC:\quad A_1\cup C_1,\quad A_2\cup C_2 ,
\]
where the nonempty pairs \(\{B_1,B_2\},\{C_1,C_2\}\) partition B,C. Since each edge has size k, \(|B_1|=|C_1|=|A_2|\) and \(|B_2|=|C_2|=|A_1|\). The two edges \(B_2\cup C_1\) and \(B_1\cup C_2\) are complementary k-sets spanning BC. At least one belongs to H by the no-missing-pair conclusion, regardless of whether BC is positive. If the first belongs, the three disjoint edges
\[
           A_1\cup B_1,\quad A_2\cup C_2,\quad B_2\cup C_1
\]
cover exactly A∪B∪C. Otherwise use \(A_2\cup B_2,\ A_1\cup C_1,\ B_1\cup C_2\). In either case every edge meets exactly two of those blocks, and no original matching edge survives on them. Replacing the three old blocks yields an alternative matching differing on three blocks, not a localized two-block swap. The contradiction is valid for equal or unequal partition halves, with no requirement that different partitions themselves cross. It proves that every unordered nontrivial bipartition of any one block can occur in actual swaps with **at most one** of its positive neighbors.

**Counting the possible swaps.** For a half-size \(a=1,\ldots,\lfloor k/2\rfloor\), let \(N_a\) be the number of unordered bipartitions of a k-set whose smaller part has size a, so
\[
 N_a=\begin{cases}
       \binom{k}{a}, & a<k/2,\\
       \tfrac12\binom{k}{a}, & a=k/2 .
      \end{cases}
\]
Two endpoint partitions can produce a swap only when their smaller sizes coincide, since a k-edge consists of two parts of complementary sizes. For a fixed pair of such partitions there are exactly \(w_a=1\) possible complementary edge-pairings when \(a<k/2\) (small with large on each side), and \(w_a=2\) when \(a=k/2\) (the two bijections between equal halves). Actual swaps may be a subset of these possibilities.

Fix a. At each block x, allocate its N_a distinct partitions among incident positive supports by which neighbor uses them. The preceding result makes these allocations disjoint. Let \(t_{xy}\) be the number allocated to neighbor y. Then \(\sum_y t_{xy}\le N_a\), and there are at most \(w_a t_{xy}t_{yx}\) actual swaps of half-size a on edge xy.

If J is a star centered at x, summing over its leaves y bounds this by
\(w_a\sum_y t_{xy}t_{yx}\le w_a N_a\sum_y t_{xy}\le w_a N_a^2\).
If J is a triangle on A,B,C, write \(N=N_a\). For upper bounds we may add unused partitions to one neighboring allocation until each vertex allocates exactly N, since all product terms are nonnegative and nondecreasing in each allocation holding the others fixed. Write
\[
 (t_{AB},t_{AC})=(x,N-x),\quad
 (t_{BA},t_{BC})=(y,N-y),\quad
 (t_{CA},t_{CB})=(z,N-z).
\]
The total divided by w_a is bounded by
\[
                  xy+(N-x)z+(N-y)(N-z).
\]
This expression is affine in each variable holding the other two fixed, so its maximum on the box \([0,N]^3\) occurs at a corner (successively replace each coordinate by a maximizing endpoint). At each corner every vertex allocates all partitions to a single neighbor. At most one edge has both endpoints allocating toward each other on a triangle, so the corner value is at most \(N^2\). Therefore the same upper \(w_a N_a^2\) holds for the triangle.

Every alternative matching is exactly one of the swaps counted, so summing over a gives
\[
 p-1\le \sum_{a=1}^{\lfloor k/2\rfloor}w_a N_a^2
       =\frac12\sum_{a=1}^{k-1}\binom{k}{a}^2
       =\frac12\binom{2k}{k}-1=P_k-1.
 \tag{18}
\]
The second equality combines the symmetric unequal-half terms and the balanced term with w=2 when k is even; the third is Vandermonde's identity. Thus equality in (14) is possible only when \(p\le P_k\). Since the explicit two-block construction realizes the entire range, (3) is an if-and-only-if. For p>P_k the surplus is integral, so the universal bound improves to p−2, even before eventual stabilization. The star/triangle and forced-block statements hold for every equality-attaining hypergraph, not just the two-block example or a sufficiently large m. This supplies a concrete structural answer in the full numerical saturation range of the historical extremal problem.

## 6. Effective finite core for at-most-p and bounded support exceptions for exact-p

For any H with \(1\le \Phi(H)\le p\), fix M and put
\[
 C=\bigcup\{S:2\le |S|\le k,\ d_S>0\}\subseteq[m].
\]
By (14) its constituent support groups number at most p−1, so \(|C|\le k(p-1)\). If C is nonempty, consider the induced hypergraph H_C on the union of its matching blocks. It has at least one perfect matching (the restriction of M). Every perfect matching of H_C extends to H by appending the unchanged M-blocks outside C, injectively. Thus \(1\le\Phi(H_C)\le p\). Its surplus above \(U_k(|C|)\), computed with the restricted M, is exactly \(\sum_{S\subseteq C,2\le|S|\le k}d_S\) because each edge whose support is contained in C belongs to the induced hypergraph, and no other edge does. All terms of (11) not wholly contained in C are nonpositive by definition; therefore
\[
                 |E(H_C)|-U_k(|C|)\ \ge\ |E(H)|-U_k(m).
 \tag{16}
\]
If C is empty the full surplus is nonpositive, and a single-block hypergraph with one matching has surplus zero, which can serve instead as a one-block core.

It follows from (16) that every at-most-p surplus at every size is bounded above by the finite maximum over s≤B appearing in (5). Conversely take a hypergraph attaining that finite maximum; it has some \(1\le q\le p\) perfect matchings and can be extended by §2 to every size m≥B, without changing either its surplus or q. This proves (5) exactly. Finite enumeration is straightforward: enumerate all simple k-graphs on each of k,2k,...,kB labelled vertices, count their perfect matchings and maximize among the feasible graphs. No efficiency in k,p is claimed. The p=1 case has B=1 and gives zero, in agreement with BDY. The upper bound \(G_k(p)\le p-1\) is (14), and \(G_k(p)\ge0\) comes from p=1 witnesses admitted by the at-most-p definition. Finally, as the finitely many exact-q sequences for q≤p all stabilize, for large enough m their maximum is \(\max_{q\le p}g_k(q)\), which equals G_k(p) by (5). For large p choose the largest m with complete-core matching count p_m≤p. This sequence is increasing and Stirling shows both log p_m and log p_{m+1} are of order m log m, with consecutive ratios tending to one; from (4), G_k(p)≥g_k(p_m)≥c'_k (log p/loglog p)^k. Thus the positive lower order holds for every large p in the at-most-p problem, unlike the exact-p lower subsequence.

This finite core is for at-most-p, not exact-p. The induced core H_C can have fewer than p matchings: a perfect matching with a large changed block-support need not be among the localized covers counted in §3. We explicitly do not turn this fact into an unwarranted effective stabilization index or finite classification for the exact-p problem.

For the bounded exceptional-support statement in (6), let p≥2 and \(m\ge m_0\) as in §4, and H be p-extremal. Write \(P^+=\sum_S\max(0,d_S)\), \(P^-=\sum_S\max(0,-d_S)\), summing over 2≤|S|≤k. From (11), (14) and the lower bound in §4,
\[
 P^+\le p-1,\quad P^+-P^-=|E(H)|-U_k(m)\ge-U_k(m_0),
\]
which gives \(P^-\le p-1+U_k(m_0)\). These are nonnegative integers. Consequently there are at most \(P^++P^-\le2(p-1)+U_k(m_0)\) supports with nonzero d_S. The union of all of them has at most k times that many blocks, proving (6). Every support not entirely contained in the union has exactly b_{k,\ell} edges (and singleton group exactly one). The argument works for any M, including different choices in the same H. This local-count structural constraint follows without a hypergraph analogue of the Lovász Cathedral Theorem. We make no claim that the edge-set structure outside this bounded union is unique.

## 7. Sources and exact scope

- [BDY] Deepak Bal, Andrzej Dudek, Zelealem B. Yilma, *On the maximum number of edges in a hypergraph with a unique perfect matching*, Discrete Mathematics 311 (2011), 2577–2580; actual arXiv:1104.3158v3, July 7, 2011, https://arxiv.org/pdf/1104.3158 . Theorem 1.1 gives formula (7), §2 gives exactly the one-block construction with designated vertex; Claim 2.1, Corollary 2.2 yield (8). Definitions 3.1, 3.2 and the proof of Theorem 1.1 (PDF pp. 3–5) give cyclic composition covers and symmetry count. All these antecedents are explicit. Our new ingredient is retaining the number of intact covers and injecting them into distinct alternative full perfect matchings.
- [REGS] Douglas B. West, *Hypergraphs with p Perfect Matchings (2011)*, presented by Derrick Stolee, REGS 2012, actual https://dwest.web.illinois.edu/regs/pextremal.html (lines 18–20 first Problem 2, and lines 22–23 second identically numbered structural problem). This explicitly asks eventual constant surplus for uniformity k≥3. The exact question, prior k=2 status and distinctions are given in §1.
- [DS] Andrzej Dudek and Jonathan Schmitt, *On the size and structure of graphs with a constant number of 1-factors*, Discrete Mathematics 312 (2012), 1807–1811. The k=2 stabilization and upper p−1 are prior, not claimed as new.
- [HSWY] Stephen G. Hartke, Derrick Stolee, Douglas B. West and Matthew Yancey, *Extremal graphs with a given number of perfect matchings*, J. Graph Theory (2013); exact source cited by [REGS]. Their graph-only structural classification and upper/lower conjecture are distinguished from the hypergraph question. Recent *On the structure and size of extremal graphs with a given number of perfect matchings*, arXiv:2612.03436, December 2026, and AIRR ARR-2026-30SCYNA6FB87NBAP, *Dense graphs with a prescribed number of perfect matchings*, December 20, 2026, concern ordinary graphs, not the general uniformity result here.

Current novelty scope: complete literal first REGS Problem 2 for k≥3, exact numerical equality range p≤P_k and its support structure, effective finite at-most-p reduction and bounded support-count exceptions. No first graph-only result, no exact universal stabilization index, no full second structural Problem 2 claim and no all-p positivity claim. Own actual canonical main 1b7d7352d555427edc12e11be231cb8bad283a36 relevant complete subtree inventory (Combinatorics 347, Graph-Theory 554, Discrete-Mathematics 66, Theoretical-Computer-Science 168 entries, all untruncated) gave no related author or exact hypergraph-prescribed-PM target. Fresh independent current direct and native screening at 16:26 UTC (AIRR 5,406; WRS known complete 14,045 cached after live 403) found no exact k≥3 stabilization. Final exact scope gate at 16:33 UTC also found no equality-range or star/triangle saturation antecedent in uniformity k≥3. Root, geometry, discovery, and prior independently reconstructed the core; geometry and prior independently reconstructed the full integrated equality-range argument. An independent finite diagnostic (BDY-HypergraphPrescribedPerfectMatchings-ExactSaturationDiagnostic-20270102.js) passed seven homogeneous composition types (661 edge regularity checks), 268,740 exact perfect-matching patterns (all graphs on six vertices containing the designated matching; all 3-uniform two-block patterns; deterministic sampled 3-uniform three-block patterns), 19,749 equality cases, and 246,015 triangle allocation triples. The diagnostic is corroboration, not a proof dependency; no external peer review or full formalization is claimed.

The director's independent final reconstruction covered the integrated equality-range and finite-core theorem in full, and the final canonical own tree gate at d28b6a865 inspected the complete untruncated recursively expanded Combinatorics (3,611 paths), Graph-Theory (5,901), Discrete-Mathematics (894), and Theoretical-Computer-Science (1,831) subtrees using broad author and problem aliases, with no exact match. The proof and separate diagnostic are frozen.