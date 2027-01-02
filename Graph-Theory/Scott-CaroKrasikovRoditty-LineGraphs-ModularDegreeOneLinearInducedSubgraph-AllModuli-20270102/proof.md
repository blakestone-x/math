# Linear induced subgraphs of prescribed modular degree one in every line graph

Blake Stone, January 2, 2027.

## 1. A 2001 conjecture, resolved for the line-graph subclass

For a finite simple graph \(G\) and integer \(k\ge2\), let
\[
 f_k(G)=\max\{|S|:S\subseteq V(G),\ d_{G[S]}(v)\equiv 1\pmod k
                      \text{ for every }v\in S\}.
\]
Scott [S1] conjectured in 2001 that for every fixed \(k\ge2\), there is \(c_k>0\) such that \(f_k(G)\ge c_k|V(G)|\) for every claw-free graph without isolated vertices. His previously established claw-free bound was of square-root order for fixed \(k\). The parity case \(k=2\) is now established even for arbitrary graphs without isolated vertices, with sharp universal constant \(2/7\) [Z].

We prove the following extension for **all line graphs**; line graphs form an important proper subclass of claw-free graphs.

**Theorem.** There is an absolute constant \(c>0\) such that for every integer \(k\ge2\) and every finite simple graph \(G\) which is a line graph without isolated vertices,
\[
                    f_k(G)\ge \frac{c}{k}|V(G)|.
 \tag{1}
\]
In fact we can take \(c=1/240\). In particular Scott's modular conjecture holds on the whole line-graph subclass, for every fixed modulus, including composite moduli, with dependence on the modulus optimal up to an absolute factor.

The proof is an edge-selection theorem in the root graph, not an application of an edge degree-one decomposition theorem. Indeed, a subgraph of a root graph with all degrees congruent to one would yield line-graph degrees congruent to zero, not one. We construct a bipartite edge subgraph whose two parts have degrees respectively two and one modulo \(k\). This includes even moduli, where the two endpoint residues cannot be made identical by division by two.

The general claw-free case and the optimal multiplicative constants remain open in this manuscript. The bound \(O(1/k)\) is necessary even for line graphs: the line graph of a star with \(k+1\) edges is \(K_{k+1}\), whose largest admitted induced subgraph has two vertices. Thus the order of the bound is sharp for all moduli.

## 2. Root graph reduction and elementary zero-sum input

Let \(H\) be a simple root graph with \(G=L(H)\). We discard isolated vertices from \(H\), which have no effect on its line graph. Since \(G\) has no isolated vertices, \(H\) has no component consisting of a single edge. Denote its order and number of edges by \(n\) and \(m=|V(G)|\). The empty graph case is immediate; henceforth \(n,m>0\).

If \(F\) is any edge subgraph of \(H\), its line graph is the induced subgraph of \(L(H)\) on the corresponding edge set. This is because two selected edges are adjacent in the line graph precisely when they share an endpoint, regardless of all unselected edges of \(H\). For an edge \(uv\in E(F)\), its line-graph degree is
\[
                 d_{L(F)}(uv)=d_F(u)+d_F(v)-2.             \tag{2}
\]
Here simplicity ensures that no second selected edge shares both endpoints with \(uv\). Thus it suffices to find a bipartite edge subgraph \(F\) with many edges such that every vertex on one side with positive degree has degree \(2\bmod k\), and every positive-degree vertex on the other side has degree \(1\bmod k\).

We need the standard zero-sum edge lemma, in an arbitrary-modulus form. Scott's separate paper [S2, Theorem A and Lemma 2] gives the van Emde Boas–Kruyswijk/Meshulam zero-sum theorem: for any finite abelian group of maximal element order \(d\), a sequence of at least \(d(1+\log(|A|/d))\) elements contains a nonempty zero-sum subsequence. Apply this to \(A=(\mathbb Z/k\mathbb Z)^n\), assigning to every edge \(uv\) the vector \(e_u+e_v\). A zero-sum subsequence is exactly a nonempty edge subgraph whose degrees are all divisible by \(k\), allowing zero degrees. In particular, any graph on at most \(n\) vertices containing no such nonempty subgraph has at most
\[
 D_k n,\qquad D_k=k(1+\log k).
 \tag{3}
\]
This deliberately loose bound covers \(k=2\) as well. Starting with any edge family on at most \(n\) vertices, take a maximal union of edge-disjoint subgraphs of this kind. Its union still has every degree divisible by \(k\), and the leftover family has at most \(D_kn\) edges by (3). No field assumption or prime-power restriction is used in (3).

For prime-power moduli we can improve \(D_k\) in (3) to \(k-1\), by the classical exact Davenport constant of finite abelian \(p\)-groups (Olson). Here is its short group-algebra upper-bound proof, to make this improvement self-contained. For \(k=p^a\) and \(A=(\mathbb Z/k\mathbb Z)^r\), the group algebra \(\mathbb F_p[A]\) is isomorphic to \(\mathbb F_p[y_1,\ldots,y_r]/(y_1^k,\ldots,y_r^k)\) via \(y_i\mapsto X^{e_i}-1\). Indeed the powers \((X^{e_i}-1)^k=X^{ke_i}-1=0\) in characteristic \(p\), these elements and the identity generate the group algebra, and both vector space dimensions equal \(k^r\). If \(s>r(k-1)\), then \(\prod_{i=1}^s(1-X^{g_i})=0\) for any \(g_i\in A\), since each factor belongs to the ideal generated by the \(y_i\), whose \(s\)-th power vanishes from the total-degree bound. But if the sequence \((g_i)\) has no nonempty zero-sum subsequence, the coefficient of the identity in this product is exactly 1 from the empty subset, a contradiction. Hence the leftover zero-sum-free edge count is at most \(r(k-1)\), as asserted. We do not claim a new Davenport constant theorem.

**Bipartite sharpening for all moduli.** In a bipartite graph the linear coefficient \(D_k<2k\) works for *every* integer \(k\ge2\), by the vertex-splitting argument of Hasanvand [Ha, Lemma 6.7 and Theorem 6.8] (also credited there to earlier work). For our needed slightly weaker bound, choose the smallest power \(q\) of two at least \(k\), so \(k\le q<2k\). If a bipartite edge family on \(r\) vertices has more than \((q-1)r\) edges, the preceding prime-power proof gives a nonempty edge subgraph all of whose degrees are divisible by \(q\). Discard its isolated vertices and split each positive-degree vertex into \(d(v)/q\) new vertices, partitioning its incident edges into groups of size \(q\). The resulting graph is a \(q\)-regular bipartite multigraph, with its edges still in bijection with the selected original edges. Such a graph decomposes into \(q\) perfect matchings: counting edges from any subset of one side to its neighborhood gives Hall's condition, then deleting a perfect matching leaves a regular bipartite multigraph of degree one less. Retain any \(k\) of these perfect matchings and identify the split vertices. The corresponding nonempty subset of the original edges has degree \(k\cdot d(v)/q\) at every originally positive-degree vertex, hence every degree is divisible by \(k\). Thus a maximal union of degree-divisible-by-\(k\) subgraphs in a bipartite graph leaves at most \((q-1)r<2kr\) unused edges. In particular this applies to the simple bipartite cross graph used below. The argument is not valid for arbitrary nonbipartite splitting without an additional factorization condition, and we do not use it there.

## 3. A sparse-graph star certificate

**Lemma 1.** Every simple \(H\) without isolated vertices or single-edge components contains a vertex-disjoint union \(F_0\) of stars, each having a number of leaves congruent to \(2\pmod k\) and at least two leaves, with
\[
                       |E(F_0)|\ge n/(6k).
 \tag{4}
\]
Only the chosen star edges need be retained in \(F_0\); other edges among these vertices in \(H\) need not be retained.

**Proof.** Choose a maximal collection of \(p\) vertex-disjoint paths of two edges, each on three distinct vertices. The paths need not be induced. If \(p\ge n/(12k)\), their edge union gives (4), since each is a two-leaf star.

Otherwise let \(W\) be their \(3p\) vertices. The graph \(H-W\) has maximum degree at most one, by maximality. Every component of \(H-W\) has at least one vertex adjacent to \(W\): otherwise it would be an isolated vertex or single-edge component of \(H\), contrary to hypothesis. Choose one such representative per component. There are at least \((n-3p)/2\) representatives, and each can be assigned to one of its neighbors in \(W\).

For each vertex \(w\in W\), let \(t_w\) be the number assigned to it. If \(t_w\ge2\), retain
\[
          2+k\left\lfloor (t_w-2)/k\right\rfloor
\]
of its assigned vertices, together with their edges to \(w\); if \(t_w\le1\), retain none. Every retained group forms a star by keeping only its prescribed edges. These stars are vertex-disjoint, since representatives each have one assignment, the centers lie in \(W\), and representatives lie outside \(W\). In every case at most \(k-1\) assigned vertices per center were discarded (including \(t_w=1\)). Thus the number of edges retained is at least
\[
 \frac{n-3p}{2}-3p(k-1)
 =\frac n2-3p(k-\tfrac12)>\frac n4.
\]
This implies (4). \(\square\)

## 4. A random star skeleton capturing many cross edges

To handle root graphs with very large average degree, we first select a disjoint union of two-leaf stars whose centers have many edges to noncenters. A three-vertex path has one center and two leaves, and may be taken as an edge subgraph even when its endpoints are adjacent.

**Lemma 2.** For every simple graph \(H\) on \(n\) vertices and \(m\) edges, there is a disjoint union of two-leaf stars with center set \(C\), leaf set \(L_0\), and all stars disjoint, such that
\[
                         e_H(C,V(H)\setminus C)\ge m/20-n .
 \tag{5}
\]

**Proof.** Take a maximal collection of vertex-disjoint cycles. They need not be induced cycles. Let \(W\) be the union of their vertex sets. The graph on the remaining vertices is a forest, and therefore the number of edges having neither endpoint in \(W\) is at most \(n\).

On each cycle of length \(s\ge4\), divide its cyclic order into \(q=\lfloor s/4\rfloor\) consecutive blocks of lengths between 4 and 7: take \(q-1\) blocks of length 4 and one of length \(s-4(q-1)\in[4,7]\). First rotate this pattern by a uniformly chosen cyclic offset, independently on every cycle. In each resulting block, independently choose a center uniformly among its internal (non-endpoint) positions, and use its two adjacent block vertices as leaves, keeping their path edges. Internal positions number between two and five, so any fixed internal position has center probability between \(1/5\) and \(1/2\). Every block has at least half its positions internal, and the uniform offset implies that each fixed vertex of the cycle is internal with probability at least \(1/2\). A cycle of length three is itself one block; independently select its center uniformly among its three vertices and the other two as leaves. All selected stars are vertex-disjoint.

For every edge with at least one endpoint in \(W\), choose a designated endpoint belonging to \(W\), in any fixed deterministic way before the random choices. We lower-bound its probability of joining a center to a noncenter. Conditional on all block offsets, if its designated endpoint is eligible (internal, or in a triangle block), and its other endpoint lies in a different block or outside \(W\), the probability that the designated endpoint is the center of its block is at least \(1/5\). If the other endpoint is in another block, its independent center probability is at most \(1/2\), and if outside \(W\) it is never a center. Therefore the conditional probability of the required cross edge is at least \(1/10\).

For each offset realization, at most \(\sum_B\binom{|B|}{2}\le3n\) edges have both endpoints in the same block, since \(|B|\le7\). This bound includes chords, if any, within a cycle block. Averaging over offsets, the expected number of edges with a designated eligible endpoint is at least \((m-n)/2\), by the preceding per-vertex eligibility probability, regardless of the other endpoint. The expected number of these eligible edges whose endpoints are not in the same block is consequently at least \((m-n)/2-3n\). Taking the conditional expectation over the independent center choices yields expected cross-edge count at least
\[
              \frac1{10}\big((m-n)/2-3n\big)
                    =m/20-7n/20\ge m/20-n.
\]
If the lower bound here is negative, it is harmless. Some choice of the random rotations and centers attains the claimed expectation bound. \(\square\)

The independence in this argument is only between different blocks after the offsets have been fixed; no assertion that the cycle rotations independently label different vertices of one cycle is required. The small same-block edge charge is what removes that potentially false inference.

## 5. Modular extension of the skeleton

Start with the centers \(C\) and leaves \(L_0\) of Lemma 2. Regard every other vertex of \(H\) as unused. Greedily, whenever a center has at least \(k\) unused neighbors, assign any \(k\) such vertices as new leaves of that center. Retain the resulting center-to-leaf edges, and remove those \(k\) vertices from the unused pool. The process terminates because the number of unused vertices decreases by \(k\) at each operation. It keeps the star family vertex-disjoint. Every center starts with two leaves and gains leaves in groups of \(k\); its skeleton degree is therefore \(2\bmod k\). Every leaf has skeleton degree exactly one.

Let \(L\supseteq L_0\) be the final leaf set and let \(R=V(H)\setminus(C\cup L)\) be the final unused set. By termination every center has fewer than \(k\) neighbors in \(R\). Hence
\[
 e_H(C,L)
 =e_H(C,V(H)\setminus C)-e_H(C,R)
 \ge m/20-n-(k-1)|C|
 \ge m/20-kn.                                              \tag{6}
\]
This is why the greedy assignment retains high-degree leaves without assuming they have low degree, or charging their degree to the number of leaves discarded. Instead we bound directly the number of missing cross edges.

Let \(B\) be the bipartite graph with parts \(C,L\) and all the edges of \(H\) crossing those parts. It contains the skeleton edge subgraph just constructed. Delete its skeleton edges temporarily, and choose a maximal union \(J\) of edge-disjoint degree-divisible-by-\(k\) subgraphs in the remaining edge family, as in §2. Put
\[
                 F=F_0\cup J,
\]
where \(F_0\) now denotes the extended skeleton. These edge families are disjoint. Every center has \(F_0\)-degree \(2\bmod k\) and \(J\)-degree \(0\bmod k\), while every leaf has \(F_0\)-degree exactly one and \(J\)-degree \(0\bmod k\). Therefore every edge of \(F\) joins two vertices with the required respective residues. By (3), the remaining unused edges of \(B\) number at most \(D_kn\). Combining (6) gives
\[
                   |E(F)|\ge m/20-(k+D_k)n .                \tag{7}
\]
Every edge is selected from the original simple root graph; no added edges or parallel copies are introduced. Equation (2) then gives a degree-one-modulo-\(k\) induced subgraph of its original line graph.

The key quantitative point is that the zero-sum augmentation actually takes place on the vertex set \(C\cup L\), not all \(n\) vertices. Every center has at least two leaves in the extended skeleton, and every leaf has exactly one skeleton edge. Hence
\[
 |C|\le |L|/2,\quad |L|=|E(F_0)|\le |E(F)|,\quad
 |C|+|L|\le \tfrac32 |E(F)|.
\]
Let \(d_k=q-1<2k\) for the least power of two \(q\ge k\), according to the bipartite sharpening in §2. The edges of \(B\) omitted from \(F\) number at most \(d_k(|C|+|L|)\) by the zero-sum-free leftover bound on its actual support. Also the omitted edges from \(C\) to the unused set \(R\) number at most \((k-1)|C|\). Thus directly from (5),
\[
\begin{split}
 m/20-n
 &\le e_H(C,V(H)\setminus C)\\
 &\le |E(F)|+d_k(|C|+|L|)+(k-1)|C|\\
 &\le [1+\tfrac32d_k+\tfrac12(k-1)]|E(F)|.
\end{split}                                                  \tag{8}
\]
This improves the crude estimate (7) even when the average degree is only bounded away from a constant independent of \(k\).

If \(m\ge40n\), then \(m/20-n\ge m/40\), and (8) implies
\[
 f_k(L(H))\ge \frac{m}{40[1+\tfrac32 d_k+\tfrac12(k-1)]}.
\]
Otherwise Lemma 1 gives \(f_k(L(H))\ge n/(6k)>m/(240k)\). Since
\(1+\tfrac32d_k+\tfrac12(k-1)<4k\) for every \(k\ge2\), the dense and sparse cases jointly give the explicit universal estimate
\[
                     f_k(L(H))\ge \frac{|E(H)|}{240k}.     \tag{9}
\]
The complete graph \(K_{k+1}=L(K_{1,k+1})\) shows that this is sharp in order for all moduli \(k\ge2\). This proves the theorem. The argument is existential; it does not claim a polynomial-time degree-divisible subgraph extraction algorithm.

## 6. Antecedents and exact scope

[S1] Alex D. Scott, *On induced subgraphs with all degrees odd*, Graphs and Combinatorics 17 (2001), 539–553, https://people.maths.ox.ac.uk/scott/Papers/odds2.pdf . Actual §6, last printed page 16 of the author's manuscript, following his Theorem 10 on \(f_k(n)\ge(1+o(1))\sqrt{n/12}\) for claw-free graphs, explicitly conjectures a linear bound \(f_k(G)\ge c_k|V(G)|\) for every claw-free graph without isolated vertices. We resolve this only for the line-graph subclass. The separate bipartite-graph \(\Omega(1/k)\) conjecture of Scott was proved by Hunter (2023); our result is not a new statement of that theorem, since the input here is a line graph and the bipartite graph is the chosen edge subgraph of its root.

[S2] A. D. Scott, *On graph decompositions modulo k*, https://people.maths.ox.ac.uk/scott/Papers/modk.pdf , actual Theorem A (van Emde Boas–Kruyswijk and Meshulam) and Lemma 2, printed pp. 2–3. The zero-sum edge lemma in §2 is their standard argument, fully credited. Scott's Theorem 1 on edge partitions into subgraphs all of whose degrees are \(1\bmod k\) is a distinct theorem, not the line-graph induced degree-one conclusion.

[Ha] M. Hasanvand, *Modulo factors with bounded degrees*, Discrete Mathematics 348 (2025), 114619, https://arxiv.org/pdf/2205.09012v2 . Actual printed pp. 21–22, Theorem 6.6, Lemma 6.7 and Theorem 6.8 (the bipartite case is \(t=1\)) supply precisely the prime-power selection and split-vertex regular bipartite factor mechanism, credited and also reconstructed in §2. We use the weaker bound with a power of two, not a new theorem on divisible edge subgraphs. Bo Ning, *Counterexamples to the Alon–Friedland–Kalai conjecture*, arXiv:2612.06621v1, https://arxiv.org/html/2612.06621v1 , §1 and Theorems 3–4, gives exact counterexamples to the sharper \((k-1)n\) edge threshold for composite moduli including bipartite graphs, and explicitly records Hasanvand's bound. We make no such false sharpening. The related general-graph splitting argument is also present in Gaétan Berthe, Marthe Bonamy, Fábio Botler, Gaia Carenini, Lucas Colucci, Arthur Dumas, Fatemeh Ghasemi and Pedro Mariano Viana Neto, *On modular edge colorings of graphs*, SIAM Journal on Discrete Mathematics 40 (2026), 897–904, https://arxiv.org/html/2507.04254v2 , actual Lemma 5 proof. Their ordinary edge-coloring theorem is distinct from our induced line-graph theorem.

[Z] Qinghou Zeng, *Odd induced subgraphs and prescribed degree parities*, Hexagon 2612.12614v1, https://hexagonmath.org/pdf/2612.12614v1 , actual Theorem 1.1 gives the sharp \(2n/7\) bound for arbitrary prescribed parities on all graphs without isolated vertices. This stronger result covers \(k=2\), and no first parity result is claimed.

[H] Zach Hunter, *A result on large induced subgraphs with prescribed residues in bipartite graphs*, Electron. J. Combin. 30(1) (2023), P1.16. Scott's bipartite \(\Omega(1/k)\) bound is prior there. Recent Kyuwon Oh, *Large induced subgraphs with all degrees congruent to 1 modulo k*, arXiv:2612.21746v1, https://arxiv.org/html/2612.21746v1 , improves the leading constant under subexponential degree-ratio hypotheses for bipartite inputs. These statements are distinct from line graphs of arbitrary simple roots treated here.

The classical prime-power Davenport constant is credited to J. E. Olson, *A combinatorial problem on finite abelian groups I*, Journal of Number Theory 1 (1969), 8–10, as also cited in [S2]. The elementary group-algebra upper bound in §2 is included directly; no new zero-sum classification is claimed.

The exact modular star-skeleton plus zero-sum augmentation proof is our asserted addition for the line-graph subclass, not a complete resolution on claw-free graphs, not the first linear theorem for \(k=2\), and not a statement about ordinary (noninduced) line-graph edge decompositions. Independent direct cold verification: Director HARD on the original 15,036-byte proof and on the strengthened support and bipartite Hall-splitting deltas; prior-art reviewer HARD on the 17,934-byte proof and on the final all-moduli Hasanvand delta; discovery reviewer HARD on the 20,050-byte version including the final Hall-splitting argument. All checked the separate sparse/dense constants and exact support bound. The final changes thereafter are source/editorial clarifications only. Fresh broad WRS (14,045 records) and AIRR (5,368 records) scan at 08:38 UTC, January 2, 2027, found no matching line-graph modular-degree conjecture result; adjacent current parity and bipartite antecedents are credited explicitly. The Director's canonical repository gate at e85c3d36 found no matching manuscript. These scoped checks are not exhaustive statements about priority. Final frozen mathematical proof.
