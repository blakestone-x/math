# Simple Cayley graphs with no proper vertex-transitive covering target: weak covering conjecture via canonical clique fibers

**Review status:** Independent internal mathematical audits passed. Original frozen source SHA256 `8a41f33dc6a84dee5edfec11951113e1b90a2e0e69a116108ba81f178538fb71`. No external peer review or settled priority. The [quasi-transitive extension](quasitransitive.md) strengthens the simple-target result. The 2018 girth-only wording if identity is allowed is not contradicted; this result concerns the 2015 nonisomorphic/proper-cover question and standard locally bijective covers.

Independent internal mathematical audits passed; external priority remains provisional. This is a simple-graph upgrade of the multigraph digit and marker proof of the preceding note; it does not rely on target labels or on covering maps preserving radius-one induced subgraphs.

## 1. Result and source

There exists an infinite connected locally finite simple vertex-transitive Cayley graph Γ not quasi-isometric to the integer line such that every covering Γ→Δ onto a connected simple vertex-transitive graph Δ is an isomorphism. In particular no connected finite simple vertex-transitive graph is a covering target either.

The construction starts with an infinite Tarski monster of odd prime exponent and takes a direct product with a sufficiently large finite cyclic group. Every fiber of the finite cyclic factor is made a clique, and external edges encode the generator inversion classes by distinct base-three multiplicities. The key is that these cliques can be recognized canonically in *any* simple covering target, even if the covering creates new triangles. A pair-separation argument then recovers the unlabelled quotient action.

This resolves the simple-graph weak covering question stated by Leemann and de la Salle, *Cayley graphs with few automorphisms*, arXiv:1812.02199v2, discussion immediately after Theorem 15, https://arxiv.org/pdf/1812.02199#page=12. Their result handles coverings whose restrictions to radius-one balls are isomorphisms and explicitly leaves the remaining simple-graph coverings unresolved. Earlier Leemann, *Schreier graphs: transitivity and coverings*, arXiv:1505.03433v1, §6 Conjecture 6.1, https://arxiv.org/pdf/1505.03433#page=23, gives the weak conjecture in a graph convention also permitting multigraphs. His Proposition 6.5 provides the essential group-theoretic prior result that the Schreier graph of a Tarski monster with a proper nontrivial subgroup is not vertex-transitive, for any finite generating system. His label-compatible negative answer and the later orientation-rigid triangle approach are credited. The construction below addresses the simple-graph version; the earlier separate multigraph construction addresses the literal Leemann convention with arbitrary multigraph targets. Consequently the stronger Benjamini–Duminil-Copin formulation that also imposes a uniform girth bound and non-quasi-isometry on the simple transitive target cannot hold, since there is no proper simple transitive target at all.

The author's 2016 dissertation, *On subgroups and Schreier graphs of finitely generated groups*, records the label-compatible partial obstruction. Their later *Cayley graphs with few automorphisms: the case of infinite groups*, Ann. H. Lebesgue 5 (2022), 73–92, DOI 10.5802/ahl.118, concerns graphical regular representations rather than arbitrary graph quotient coverings. Direct conventional exact phrase/source screening found no exact solution, and the current research repository exact source-ID gate was negative before investment. This remains provisional; no first-priority or expert acceptance claim.

## 2. Algebraic marker preparation

Fix an infinite Tarski monster G of odd prime exponent p: all proper nontrivial subgroups are cyclic of order p (Olshanskii, *An infinite group with subgroups of prime orders*, Math. USSR Izvestiya 16 (1981), 279–289). In G, every nonidentity element has order p; any two elements outside a common cyclic subgroup generate G; choose noncommuting x,y, which therefore generate G.

Let D={x,x^{-1},y,y^{-1}} and M={x^a y^b : a,b∈{-1,+1}}. Put A=M∪M^{-1}. Let S be the finite symmetric set of nonidentity elements consisting of D,A and every relative difference a^{-1}b for distinct a,b in A and d^{-1}e for distinct d,e in D, with all inverses. Repetitions removed. Write [s]={s,s^{-1}} and enumerate the inversion classes in S by i=0,…,m−1 with representatives s_i. There are no involutions. Set w_i=2·3^i, d=2Σ_i w_i, and choose an integer L>2d. In the additive cyclic group C_L, choose any subset A_i of size w_i, e.g. the initial residue interval 0,…,w_i−1. We use A_i for offsets, as distinct from the marker set A.

The four elements in M have pairwise distinct inversion classes. Indeed x^a y^b=x^c y^d implies x^{a-c}=y^{d-b}. A single differing sign contradicts odd order; both differing signs imply equality of suitable squares, then equality of their square roots after raising to the inverse of 2 modulo p, contradicting noncommutation. For equality x^a y^b=y^{-d}x^{-c}, the four possible sign pairs (c,d) are: (-a,-b), giving commutation; (a,b), giving order two of the nonidentity product; (a,-b), giving conjugation by y^b which inverts x^a; or (-a,b), giving conjugation by x^a which inverts y^b. These are all impossible: a conjugation of order dividing odd p cannot induce inversion of order two on a nontrivial cyclic group it normalizes. Thus A has eight distinct elements.

## 3. The source graph

On the group G×C_L take the following finite symmetric generating set:

T={(1,a): a∈C_L\{0}} ∪ ⋃_i {(s_i,a):a∈A_i} ∪ ⋃_i {(s_i^{-1},-a):a∈A_i}.

No member is identity; the displayed portions are disjoint because of inversion classes and odd p. This defines an ordinary simple Cayley graph, with no parallel edges or loops. Its degree is L−1+d. It is connected: we can move freely inside each cyclic fiber and follow the projected generating steps of G. It is locally finite and vertex-transitive. Its large-scale metric is quasi-isometric to G: projection never enlarges distance for the generating set S, and a path of length k in Cay(G,S) lifts to a path of length k starting at any lift, then at most one fiber edge suffices to reach any desired terminal lift. G is infinite torsion and thus not virtually cyclic; the standard characterization of finitely generated groups quasi-isometric to the line as virtually infinite cyclic proves the required non-line property.

For g∈G denote the fiber F_g={g}×C_L. It is a clique of order L. Distinct fibers F_g,F_h have edges between them exactly when h=gs_i^ε for some i and sign ε, and every vertex in either of those two fibers has exactly w_i neighbors in the other. In particular each has at least two.

## 4. Canonical cliques in every simple covering target

Let φ:Γ→Δ be any graph covering onto a connected simple graph. Here covering means the map on neighbors at each source vertex is bijective onto the neighbors of its image. Surjectivity follows by path lifting (or is explicit in the hypothesis). The target is regular of degree L−1+d. A source edge cannot have its endpoints identified because the target is loopless. In particular φ maps F_g injectively onto an L-clique C_g.

**Lemma 1 (adjacent fibers remain disjoint).** If F_g and F_h are adjacent source fibers, their image cliques are disjoint. Otherwise x∈F_g and y∈F_h have φ(x)=φ(y). The vertex y has at least two neighbors in F_g. Choose one z≠x. Because F_g is a clique, z is adjacent to x as well as y, distinct vertices with equal images. This contradicts the injectivity of the neighbor map at z.

**Lemma 2 (any two L-cliques in the target meeting at a vertex coincide).** Let C=C_g be an image fiber and Q any L-clique sharing a vertex with C. For any two L-cliques meeting at v, their union lies in {v}∪N(v), whose cardinality is L+d. Hence their intersection has size at least L−d. Suppose Q≠C. Choose v∈Q∩C and w∈Q\C. They are distinct adjacent target vertices. Lift the edge from v to w at the unique vertex x∈F_g mapping to v. Its endpoint y belongs to some adjacent source fiber F_h, since w does not lie in C=φ(F_g). The image C_h is disjoint from C by Lemma 1 and contains w, so Q∩C_h has cardinality at least L−d as well. Since these intersections are disjoint subsets of Q, we would have L≥2(L−d), contrary to L>2d. Thus Q=C. Every target vertex is in at least one image fiber (surjectivity), and this argument shows it belongs to exactly one L-clique, intrinsically characterized by order alone. In particular the image cliques of all fibers give a partition P of VΔ into L-element cliques. Every graph automorphism of Δ permutes P.

Define Ψ:G→P by Ψ(g)=C_g. It is onto. The map φ restricts to a bijection F_g→Ψ(g). If Δ is vertex-transitive, its induced action on P is transitive.

## 5. The canonical weighted quotient and decoded incidences

For distinct target fibers C,B∈P, choose a source lift fiber F_g with Ψ(g)=C. For every vertex u∈C, take its unique lift in F_g. By the neighbor bijection the number of neighbors of u in B equals

N(C,B)=Σ_i w_i c_i(g,B),

where c_i(g,B) denotes the number of signs ε∈{-1,+1} such that Ψ(gs_i^ε)=B. Indeed every neighboring source fiber F_{gs_i^ε} maps bijectively onto one target fiber and contributes exactly w_i distinct source neighbors of the chosen lift, and local bijectivity maps these to exactly the external target neighbors. This number is therefore independent of u. Set N(C,C)=0: the count intends only external neighbors, and by Lemma 1 no adjacent source fiber maps to C. The row sum of N is d. Symmetry N(C,B)=N(B,C) follows by counting the undirected edges between the two blocks; both have size L. All N entries are preserved by automorphisms of Δ because the partition is canonical.

Divide N(C,B) by 2 and use w_i=2·3^i. The identity

N(C,B)/2=Σ_i 3^i c_i(g,B)

gives unique base-three digits, since c_i(g,B)∈{0,1,2}. Hence the digits c_i(C,B) are independent of the lift g, symmetric, have row sum 2 for each i, have no diagonal term, and are invariant under the transitive action on P when Δ is vertex-transitive. Denote them by c_s=c_{s^{-1}} for the relevant representatives.

This is the precise quotient vertex identity needed below. We do not assert the existence of a quotient covering map on individual weighted darts; no such assertion is needed.

## 6. Odd-prime orbit cycles give noncollapse and separation

Fix s∈S and g∈G. Along the orbit gs^j, j mod p, the cyclic sequence V_j=Ψ(gs^j) has the property that the multiset {V_{j-1},V_{j+1}} equals the two incidences in row V_j of c_s. Thus the entire support-connected component of V_0 consists of its finitely many visited vertices: every neighbor of one visited vertex occurs immediately before or after it in this closed walk.

Because there are no diagonal entries, a component with multiplicity-two off-diagonal incidence would be a pair of vertices traversed alternately, impossible for odd p. Otherwise every vertex has two different neighbors of incidence one. A finite connected ordinary 2-regular graph is a cycle, and the closed walk exhausts the two different neighbors at every step, so it traverses this cycle consistently in one direction. Its length divides p and is at least three; therefore it is exactly p. In particular Ψ(gs) and Ψ(gs^{-1}) are distinct, and both differ from Ψ(g). This conclusion did not require Δ to be infinite.

Whenever a,b are different elements of the marker set A, the list S contains a^{-1}b. Since adjacent source fibers remain disjoint, Ψ(ga)≠Ψ(gb). The same argument applies to different members of D. Therefore the eight marker images at every g and the four core generator images at every g are each pairwise distinct.

## 7. Coherent orientation and the Schreier obstruction

Suppose Ψ(g)=Ψ(h). The decoded x-pair and y-pair at their common block are identical, each with two distinct members. There exist unique signs σ,τ∈{-1,+1} with Ψ(gx)=Ψ(hx^σ) and Ψ(gy)=Ψ(hy^τ). Write C'=Ψ(gx), B'=Ψ(gy), a=x^{-1}y and b=x^{-σ}y^τ. The source steps from gx to gy and from hx^σ to hy^τ have respective inversion classes [a] and [b]. Hence c_a(C',B')>0 and c_b(C',B')>0.

At the lift gx, the latter fact means one of Ψ(gx b), Ψ(gx b^{-1}) equals B'. But Ψ(gx a)=B'. If [a]≠[b], this contradicts the pairwise separation of the distinct marker elements at the base gx. Therefore [a]=[b]. The four marker inversion classes proved distinct in Section 2 give σ=τ=+1.

Thus Ψ(gx), Ψ(gy) depend only on Ψ(g), and so do inverse steps (they are the uniquely other decoded neighbors of each color). The four induced step functions on P are permutations, inverse functions in pairs, as is seen by cancelling consecutive source steps. For any word in x^{±1},y^{±1}, evaluation starting at Ψ(g) gives Ψ(gw); this follows by induction on word length. Relations holding in G hold on P because Ψ is onto. Consequently these functions define a transitive right action of G on P. With H the stabilizer of Ψ(1), the vertex map identifies P with the right cosets H\G via Hg↦Ψ(g).

The unweighted graph on P with just the c_x and c_y incidences is now the exact Schreier graph Sch(G,H,{x,y}^±). Its four neighbors at each vertex are distinct by D separation, so it is simple and loopless. Since the canonical partition and quotient digits are preserved by AutΔ, if Δ is vertex-transitive then this Schreier graph is vertex-transitive.

H cannot equal G, because the x-color component has p distinct blocks. If a proper nontrivial subgroup H occurs, Leemann's Proposition 6.5 rules out vertex transitivity. Hence H={1}. It follows that Ψ is bijective on blocks, and since φ is bijective from each source fiber onto its target block and these blocks partition VΔ, φ is bijective on vertices. A simple graph covering which is vertex-bijective is a graph isomorphism by its local neighbor bijections. This proves the theorem. It also proves that there is no finite simple connected vertex-transitive target, because Γ is infinite.

## 8. Scope and prior context

The finite-factor clique construction is the additional mechanism turning the multigraph solution into an ordinary simple-graph result. It does not assume covers preserve induced neighborhoods or triangles. The uniqueness of each large clique follows solely from the source-neighbor collision obstruction and the strict size threshold L>2d. The use of a finite group factor preserves the defining Cayley/transitivity and non-line properties, and canonical target quotient counts recover the same digit invariants as the multigraph proof. This avoids the main prior obstacle noted after Leemann–de la Salle Theorem 15.

The conclusion here is for simple source *and simple target*. It does not assert that this same simple source has no nonisomorphic infinite multigraph covering target. The separate generating-multiset proof resolves the all-multigraph formulation using a different source. Both cases address the corresponding precise weak covering formulations, with original strong-simplicity and orientation-rigid antecedents credited. No priority or external verification claim.
