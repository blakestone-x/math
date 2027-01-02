# Maximum nullity is strictly smaller than zero forcing on infinitely many connected circulants

2 January 2027. Manuscript with independent mathematical reconstruction.

## Abstract

Duong, Kroschel, Riddell, Vander Meulen and Van Tuyl (2020) ask whether maximum nullity equals the zero forcing number for every circulant graph. We give a negative answer on an explicit infinite family of connected circulants of orders \(11^h\). The first tower instance proved here has \(h=2\), hence 121 vertices, and the difference grows unboundedly thereafter. The argument uses lexicographic powers of the complement of the square of the eleven-cycle. For unrestricted Hermitian matrices with the required graph, allowing arbitrary signature, we prove a recursive lower bound on rank by intersections of nondegenerate subspaces in a spectral form factorization. For ordinary zero forcing we give a recursive upper bound on the number of initially white vertices that can eventually be forced, using independence of heavy fibers and the first-force constraint. Their growth rates differ, so the maximum nullity is strictly below the zero forcing number. No PSD assumption or restriction to circulant matrices is used in the rank lower bound. This addresses the precise general concluding question, not the separate torus-product subquestions.

## 1. Source and statement

The source is Linh Duong, Brenda K. Kroschel, Michael Riddell, Kevin N. Vander Meulen and Adam Van Tuyl, *Maximum nullity and zero forcing of circulant graphs*, Special Matrices 8 (2020), 221–234, DOI 10.1515/spma-2020-0106, author PDF https://arxiv.org/pdf/1906.03079 . In the actual author version, §6 “Concluding comment”, PDF p.13, they explicitly ask whether \(M(G)=Z(G)\) holds for every circulant graph. The publisher abstract likewise records this open question. Their notation is the ordinary maximum nullity over real symmetric matrices and the ordinary zero forcing number, not their positive semidefinite counterparts. We use that precise convention.

For a nonempty finite simple graph \(G\) on \(N\) vertices, let \(M(G)\) be the maximum nullity of real symmetric \(N\times N\) matrices \(A\) whose off-diagonal entries are nonzero exactly for the edges, with diagonal unrestricted. Equivalently \(M(G)=N-\operatorname{mr}_{\mathbb R}(G)\). Define the ordinary zero forcing process as follows: initially some vertices are blue and all others white; a blue vertex with exactly one white neighbor in the whole graph may force that neighbor blue. The minimum initial blue cardinality allowing all vertices to turn blue is \(Z(G)\). Set
\[
                               w(G)=N-Z(G),
\tag{1}
\]
the maximum possible number of initially white vertices in a successful ordinary forcing process.

We use the connected circulant lexicographic powers \(G_h\), \(h\ge1\), from our separate rank-separation results [P] and [L]. The base graph is
\[
                       G_1=\operatorname{Circ}(11,\{\pm3,\pm4,\pm5\}).
\tag{2}
\]
The complement has as edges the cyclic distances one and two. For \(h\ge2\), define \(G_h=G_1[G_{h-1}]\), the lexicographic product: replace each vertex \(i\) of \(G_1\) by a group containing a copy of \(G_{h-1}\), with all edges between groups precisely when their base vertices are adjacent, and otherwise no cross-group edges. Label each group \(i\) by the least significant base-eleven digit of a vertex in \(\mathbb Z_{11^h}\); inside it use the remaining base-eleven digits. Then \(G_h\) is exactly the circulant whose edge differences have least significant **nonzero** digit in \(\{\pm3,\pm4,\pm5\}\subset\mathbb Z_{11}\). This follows directly by taking differences between distinct group residues, or dividing differences inside the same group by eleven. The graph is connected, since the difference 3 is an edge and generates \(\mathbb Z_{11^h}\).

**Theorem.** For every \(h\ge2\),
\[
                              M(G_h)<Z(G_h).
\tag{3}
\]
In fact let \(r_h=\operatorname{mr}_{\mathbb R}(G_h)\), and \(w_h=w(G_h)\). Then
\[
 \begin{gathered}
       r_1=w_1=4,\qquad r_{h+1}\ge\left\lceil\frac{10}{3}r_h\right\rceil,\\
       w_2=13,\qquad w_{h+1}\le3w_h+3
                        \quad(h\ge1).
\end{gathered}
\tag{4}
\]
The same lower bound for rank holds even for arbitrary complex Hermitian matrices. In particular \(r_2\ge14,w_2=13\), giving \(Z(G_2)=108>M(G_2)\) where \(M(G_2)\le107\). Also \(r_3\ge47,w_3\le42\), so
\[
                        Z(G_3)-M(G_3)=r_3-w_3\ge5 .
\tag{5}
\]
Since \(G_2\) has \(11^2=121\) vertices, it gives a concrete finite connected circulant counterexample. For all \(h\ge3\), the difference tends to infinity, with explicit bound
\[
                  Z(G_h)-M(G_h)\ \ge\
              47(10/3)^{h-3}-\frac{87\cdot3^{h-3}-3}{2}.
\tag{6}
\]
We do not claim this is the smallest possible counterexample or that any of the ranks or forcing numbers for \(h\ge2\) take the bound values exactly.

## 2. Exact base and the standard forcing inequality

By the independent construction in [P, §4], the graph \(G_1\) has real PSD minimum rank four, and the minimum is still at least four for unrestricted complex Hermitian matrices, via two independent pairs of column vectors orthogonal in a nondegenerate form. Its integral radical Gram witness uses \(s=(33+\sqrt{1705})/14\) and an exact eleven-vector list in dimension four, with 55 pair checks recorded there. Thus \(r_1=4\), in both fields, without assuming positivity for the lower bound.

For completeness the elementary standard inequality \(M(G)\le Z(G)\), equivalent to \(w(G)\le\operatorname{mr}_{\mathbb R}(G)\), holds also with complex Hermitian maximum nullity. If a vector in the kernel of a matrix with graph \(G\) has zero entries at all initially blue vertices, a legal force \(u\to v\) implies its entry at \(v\) also vanishes: the \(u\)-th row of the kernel equation has only the term indexed by \(v\) potentially nonzero, besides terms already zero, and the coefficient at \(v\) is nonzero. The diagonal contribution vanishes because \(u\) is blue. Induction forces the whole vector to be zero; thus restriction of the kernel to any zero forcing set is an injective linear map into a coordinate space of that dimension, giving the bound. This is classical (AIM Minimum Rank–Special Graphs Work Group, 2008, also reviewed in Duong et al.).

Hence \(w_1\le r_1=4\). The initial white set \(\{0,1,2,4\}\) in \(G_1\) is forceable using the sequence
\[
                          3\to0,\quad 0\to4,\quad
                          4\to1,\quad 5\to2 .
\tag{7}
\]
For the first force, 3 is initially blue and among the four white vertices it is adjacent only to 0 (distance three, while the others have distances two, one, one). After it, 0 is adjacent among \(\{1,2,4\}\) only to 4. Next, 4 is adjacent among \(\{1,2\}\) only to 1. The last remaining white 2 has blue neighbor 5. Thus \(w_1\ge4\), proving equality.

## 3. Unrestricted signed rank amplification

We prove the following general lemma, which does not assume the final matrix is positive semidefinite or circulant.

**Lemma 2.** Let \(K\) be any nonempty graph with minimum Hermitian rank \(d\) over a fixed field \(\mathbb R\) (symmetric) or \(\mathbb C\) (Hermitian). Then every corresponding matrix with graph \(G_1[K]\) has rank at least \(\lceil10d/3\rceil\).

Proof. Take a matrix \(A\) with that graph and rank \(R\). A spectral factorization over its field gives \(A=V^*JV\), where the \(R\)-dimensional Hermitian form \(J\) is diagonal with entries \(1\) or \(-1\) and is nondegenerate. This follows by retaining all nonzero eigenvalues in the spectral decomposition and absorbing their absolute square roots into \(V\). It applies to arbitrary signature.

Let \(L_i\) be the span of all columns of \(V\) corresponding to group \(i\in\mathbb Z_{11}\). The principal submatrix in group \(i\) has graph \(K\), so its rank is at least \(d\). This ensures \(L_i\) contains a \(d\)-dimensional **nondegenerate** subspace \(U_i\) for the restricted form. Indeed the rank of the form on \(L_i\) is the rank of its Gram matrix in any generating family of \(L_i\), which here is exactly the group principal submatrix. To see it directly, choose a basis of \(L_i\) and write the coordinate matrix \(C\) of the group columns in that basis; \(C\) is surjective onto the basis coordinate space. The principal matrix is \(C^* J_i C\) with \(J_i\) the form matrix on the basis, and by surjectivity and injectivity of \(C^*\) its rank equals that of \(J_i\). Diagonalizing the Hermitian matrix \(J_i\), take any \(d\) nonzero eigendirections to obtain the required \(U_i\). Choosing nondegenerate subspaces is essential because the ambient form need not be positive definite.

For each \(i\), all columns of two groups with cyclic distance one or two are orthogonal under \(J\), since every cross-group matrix entry then vanishes by the graph definition. In particular \(U_i\perp_J U_{i+1},U_{i+2}\). All three consecutive \(U_i,U_{i+1},U_{i+2}\) are pairwise \(J\)-orthogonal and nondegenerate. Their sum is direct (a vector in a nondegenerate subspace orthogonal to it is zero), so has dimension \(3d\). Thus \(R\ge3d\). Moreover \(U_i\) and \(U_{i+3}\) are both contained in the \(J\)-orthogonal complement of \(U_{i+1}\oplus U_{i+2}\); by nondegeneracy of the ambient form that complement has dimension \(R-2d\), and each of the two subspaces has dimension \(d\). Consequently
\[
                  \dim(U_i\cap U_{i+3})\ge2d-(R-2d)=4d-R .
\tag{8}
\]
Put \(k=R-3d\ge0\). Formula (8) states that the intersection codimension in either subspace is at most \(k\). For any three equal-dimensional \(d\)-spaces \(E,F,G\), one has
\[
                    \dim(E\cap G)\ge
                    \dim(E\cap F)+\dim(F\cap G)-d ,
\tag{9}
\]
because \((E\cap F)\cap(F\cap G)\) is a subspace of \(E\cap G\) and has at least the displayed dimension by dimension addition within \(F\). Apply (9) repeatedly to the chain \(U_0,U_3,U_6,U_9\), using (8) each time. It gives
\[
                             \dim(U_0\cap U_9)\ge d-3k .
\tag{10}
\]
But \(9=-2\bmod11\), so \(U_9\perp_J U_0\) and nondegeneracy of \(U_0\) gives zero intersection. Thus \(d\le3k\), or \(R\ge3d+d/3=10d/3\). Integrality proves the lemma. \(\square\)

Every step of the proof works over either field with signed eigenvalues. In particular the lower bound applies to the maximum nullity question as stated, not just minimum PSD rank. Applying the lemma recursively and using the exact four-dimensional base from §2 proves the \(r_h\) lower recurrence in (4).

## 4. Upper bound on the number of forceable whites

Let \(K\) be a connected nontrivial graph, as every \(G_h\) is. Consider any successful standard zero forcing process on \(G_1[K]\). Call a group *heavy* if it initially contains at least two white vertices; all other groups contain at most one initially white vertex. We bound the total number of initially white vertices in such a process.

**Heavy groups are independent in \(G_1\).** If two adjacent groups were both heavy, consider the earliest force reducing the white set in either group. At that time the target group still contains at least two white vertices. An outside source adjacent to that target would be adjacent to all of its white vertices, by complete inter-group adjacency, and could not force. An inside source would be adjacent to every white vertex of the other heavy group, which likewise has at least two white vertices at that time, and hence also could not force. This rules out the earliest such force, contradicting overall success. Therefore the heavy groups form an independent set in \(G_1\).

The independence number of \(G_1\) is exactly three: three consecutive residues are pairwise at cyclic distance at most two, hence independent. Conversely if at least three mutually independent vertices are given, translate one to residue 0. All others must be among \(\{-2,-1,1,2\}\) modulo eleven. The allowed pairs among those four are exactly \(\{-2,-1\},\{-1,1\},\{1,2\}\); no triple among those four is mutually independent, because every other pair has cyclic distance three or four. Thus there are at most three independent vertices, and any triple is three consecutive residues up to cyclic translation.

**A heavy group has at most \(w(K)\) initially white vertices.** Until only one white vertex remains in that group, every force into it must originate inside it, because an outside source would see at least two white target-group neighbors. These inside forces are also legal if replayed within the isolated copy of \(K\): the source is blue at the relevant step by the previous inside forces and the initial configuration, and sees exactly its forced white neighbor in that copy (a legal global force has exactly one white neighbor in the graph). At the stage where there is just one white vertex left, it can be forced within the isolated \(K\), since \(K\) is connected with at least two vertices, so it has a neighbor, and every other vertex in the copy is blue. Thus the initial white set in a heavy group is independently forceable in \(K\). The definition of \(w(K)\) proves the bound. This argument does not suppose the global process uses no external forces at later times, or assume any equality of \(M(K)\) and \(Z(K)\).

**First-force constraint.** If there are any initial white vertices, there is a first legal force in the successful process. Its blue source belongs to a group \(i\). Every vertex of each of the six adjacent groups of \(G_1\) is a neighbor of that source. Because exactly one white neighbor in the full graph is permitted, at most one of those six adjacent groups has any white vertex, and that group has precisely one if it exists. In particular none of the six is heavy and at least five distinct outside-heavy groups are initially entirely blue. If the number of heavy groups is \(m\le3\), there are hence at most \(11-m-5=6-m\) white vertices outside the heavy groups, as each nonempty nonheavy group has just one. The initial number of white vertices is at most
\[
                    m\,w(K)+6-m
                          =m(w(K)-1)+6\le 3w(K)+3 .
\tag{11}
\]
Here \(w(K)\ge1\) because any single white vertex can be forced by one of its neighbors in a nontrivial connected graph. If all vertices were blue initially the same bound is immediate. Maximizing over successful processes proves \(w(G_1[K])\le3w(K)+3\). Applying recursively yields the claimed upper recurrence in (4).

## 5. Sharpening the second level: exact zero forcing on 121 vertices

For \(K=G_1\) we know \(w(K)=4\). If at most two groups in \(G_2=G_1[G_1]\) are heavy, the sharper expression in (11) gives total white count at most \(2(4-1)+6=12\). Hence it suffices to treat exactly three heavies, which must be three consecutive residues by the independence analysis of §4. Translate them to \(\{0,1,2\}\). Their common set of nonneighbors, allowing the vertex itself in each respective nonneighbor set, is exactly \(\{0,1,2\}\): intersect the radius-two cyclic intervals centered at 0,1,2, obtaining precisely those three indices. The first source cannot be adjacent to any heavy by the first-force argument, so its group is one of these three heavy groups.

If the first force stays within its source group, it already uses its unique white neighbor there, so **all six** adjacent groups of the base are white-free. Of the eight groups outside the three heavies, at most two then contain a white vertex. The three heavy groups contribute at most \(3\cdot4=12\); the total is at most fourteen.

If the first force crosses to another group, the source must have zero white neighbors within its own heavy group. We claim that a locally forceable four-white configuration in \(G_1\) cannot contain a blue vertex having no white neighbors. For if it did, its four white vertices must be exactly the four nonneighbors of that blue vertex, since \(G_1\) has six neighbors and four distinct nonneighbors among the other ten vertices. By a cyclic translation assume the blue vertex is 0 and the four white vertices are \(\{-2,-1,1,2\}\). This white set is not forceable at all: the number of white neighbors of 0 is zero, and for blue residues \(3,4,5,6,7,8\) these numbers are respectively \(2,3,4,4,3,2\), by the cyclic-distance adjacency criterion. Thus no initial force is possible. This proves the claim.

Every heavy group is locally forceable as proved in §4. Thus if the first force crosses, the source heavy group has at most three white vertices by the claim, and the other two heavy groups have at most four each. The total within heavy groups is at most eleven. The general first-force bound of five outside-heavy empty groups gives at most three single whites outside heavies. Again the total is at most fourteen. Both cases give \(w_2\le14\), as asserted.

### 5.1 Excluding fourteen whites and attaining thirteen

The preceding argument proved \(w(G_2)\le14\). We exclude a successful initial configuration with exactly fourteen white vertices. The number \(m\) of heavy groups (groups with at least two white vertices) must be three, since for \(m\le2\) inequality (11) is at most \(m(4-1)+6\le12\). The three heavy groups are three consecutive residues modulo eleven; translate to \(0,1,2\). Any first source group is one of these three since their common closed nonneighbor set is exactly \(\{0,1,2\}\).

The exact upper bound of 14 in the bound has two cases, whose equality configurations we now track:

* If the first force is inside its own heavy group \(i\), all six base neighbors of \(i\) are empty of whites. Thus fourteen whites require every heavy group to contain four whites and the two outside-heavy nonneighbor groups of \(i\) to contain one white each.
* If the first force crosses to a different group, the source heavy group \(i\) has at most three whites, by the four-white-fort observation above. The other two heavy groups have at most four apiece, and at most three single whites occur outside heavy groups. Thus fourteen total requires precisely these maximal counts: three whites in source group \(i\), four in the other two heavies, and three singleton groups outside heavies. Exactly one singleton group is adjacent to \(i\), since it is the force target and all other adjacent groups are already white-free. The other two singleton groups are the two outside-heavy nonneighbors of \(i\). After the first (cross) force the unique adjacent singleton is gone; the two other heavies still contain their four white vertices each, and precisely the two outside-heavy nonneighbor groups of \(i\) each have one white.

In both cases, at or after the first step the situation is therefore: the two heavy groups other than \(i\) still have exactly their four initial white vertices; outside the three heavy groups there are just two singleton groups with whites, precisely the outside-heavy nonneighbors of \(i\); all remaining whites are in group \(i\) (which may be reduced internally). We show no further force can change any whites except those in \(i\), and that after any such internal reductions, the other whites remain stuck.

Suppose a first force after this stage would change a white outside group \(i\). Before that force, the two other heavy groups still have their four whites, and both singleton groups are still white. By cyclic reflection about residue 1, cases \(i=0\) and \(i=2\) are equivalent, so it suffices to inspect \(i=0,1\).

**Case \(i=0\).** The remaining heavy groups are 1 and 2, and the singleton groups are 9 and 10. Any legal source group must belong to the common closed nonneighbor set of groups 1 and 2, since if it were adjacent to one of them it would see at least four white vertices. This set is precisely \(\{0,1,2,3\}\): intersect the cyclic radius-two intervals centered at 1 and 2. Source group 0 has no edges to either remaining heavy or either singleton group, so cannot force outside itself. Source group 1 sees the white singleton in group 9 (distance three), but not the singleton in group 10; its own heavy white set of size four is locally forceable by the preceding section, and as shown above, no blue vertex in that group can have zero internal white neighbors. Thus any blue source in 1 sees its internal white neighbor(s) plus the singleton in 9, and cannot force. Source group 2 sees both singleton groups 9 and 10 (cyclic distances four and three respectively), so cannot force. Source group 3 also sees both singleton groups 9 and 10 (cyclic distances five and four), so cannot force. The list exhausts the possible sources independently of how many whites remain in group 0. None can perform the claimed first change outside group 0.

**Case \(i=1\).** The remaining heavy groups are 0 and 2, and the singleton groups are 10 and 3. Any legal source group now belongs to their common closed nonneighbor set \(\{0,1,2\}\). Source group 1 is nonadjacent to all four groups outside itself that contain whites, so cannot force outside itself. Source group 0 sees singleton group 3, but its own four-white local configuration is forceable; no blue source has zero internal white neighbors, so no force from 0 is legal. Source group 2 sees singleton group 10 (cyclic distance three), and is blocked by its own four-white local configuration in the same way. This again exhausts the possible sources, regardless of the whites remaining in group 1.

Both cases contradict the existence of a first change outside \(i\); such a change is necessary for success. This rules out fourteen whites, hence \(w(G_2)\le13\).

For the opposite inequality, give each of groups \(0,1,2\) the locally forceable white set \(\{0,1,2,4\}\) in its internal copy of \(G_1\), and place just one additional white vertex in group 9 (arbitrary local position). All other vertices are blue. There are thirteen whites. Group 0 is nonadjacent to heavy groups 1 and 2 and to singleton group 9; it can therefore execute its entire internal local forcing list \(3\to0,0\to4,4\to1,5\to2\) without interference from any external white neighbors. It becomes entirely blue. At this point every source vertex in group 3, an entirely blue group, is adjacent to the singleton in group 9 (cyclic distance five), but not to the two remaining heavy groups 1 and 2 (distances two and one), and there are no other white vertices. Thus it can force the singleton blue. Groups 1 and 2 are mutually nonadjacent, and have no other external whites, so they can then each execute the same internal four-step forcing list. Every vertex is now blue; hence \(w(G_2)\ge13\).

This proves \(w(G_2)=13\) exactly.


## 6. Comparison and growth

We have proved \(r_1=4\), \(r_2\ge\lceil40/3\rceil=14\), \(r_3\ge\lceil140/3\rceil=47\). Meanwhile \(w_2=13\) and \(w_3\le3\cdot13+3=42\). The difference \(Z(G_h)-M(G_h)\) is exactly \(r_h-w_h\) by (1) and the definition of maximum nullity. This proves (5), and at level two gives \(r_2-w_2\ge1\), hence \(M(G_2)\le107<108=Z(G_2)\).

For \(h\ge3\), discard ceilings in the rank recurrence to obtain \(r_h\ge47(10/3)^{h-3}\). Solving the upper recurrence from \(w_3\le42\) gives \(w_h+3/2\le (42+3/2)3^{h-3}\), hence
\[
                         w_h\le\tfrac12(87\cdot3^{h-3}-3).
\]
This proves (6). Its right side is positive at \(h=3\), and after division by \(3^{h-3}\) is at least \(47(10/9)^{h-3}-87/2\), which is always at least \(7/2>0\) and diverges with \(h\). Including level two, this proves (3) at every level \(h\ge2\) and yields an unbounded additive gap.

## 7. References and scope

[D20] L. Duong, B. K. Kroschel, M. Riddell, K. N. Vander Meulen, A. Van Tuyl, *Maximum nullity and zero forcing of circulant graphs*, Special Matrices 8 (2020), 221–234, DOI 10.1515/spma-2020-0106. Actual author PDF https://arxiv.org/pdf/1906.03079 , §6 “Concluding comment”, PDF p.13. Their concluding general question is answered negatively here. Their several separate torus, Cartesian-product and related restricted questions are neither asserted nor needed.

[P] *All three Deaett–Meyer minimum-rank separations: a prime-eleven radical certificate and cocktail-party graphs*, same date, immutable parent https://github.com/blakestone-x/math/blob/f1d48764cfc8a8a3a5f0e35b949e9f369569e980/Graph-Theory/DeaettMeyer-CirculantMinimumRank-Question73-AllThreeSeparations-PrimeElevenAndCocktailParty-20270102/proof.md . The present proof uses its explicit \(G_1\) rank-four Gram and unrestricted signed lower bound; it does not need the circulant rank separation beyond choosing this base graph.

[L] *Unbounded separation between circulant and unrestricted minimum rank on connected circulants*, same date, separate companion manuscript. Its description of the cyclic lexicographic tower is reproduced here. No spectral-coset minimum circulant rank theorem from that companion is used in the current unrestricted signed rank and ordinary forcing comparison.

[AIM] AIM Minimum Rank–Special Graphs Work Group, *Zero forcing sets and the minimum rank of graphs*, Linear Algebra Appl. 428 (2008), 1628–1648. Classical \(M\le Z\) relationship, included elementarily in §2.

The theorem gives counterexamples for every \(h\ge2\) and quantitative divergence, not the least counterexample order, the exact minimum ranks of the larger graphs, or a general formula for all circulants. It is not restricted to PSD matrices, and uses ordinary forcing rather than PSD forcing or an alternate color-change rule. No unverified numerical computations enter the proof. The exact companion `DuongCirculant121-ExactZeroForcingWitnessAndFortDiagnostic.js` passed independent exact adjacency replay of the base four-white force list, the seven blue fort degrees (0,2,3,4,4,3,2), the three deadlock source cases, and all thirteen legal forces in the 121-vertex witness. These finite checks supplement, not replace, the combinatorial upper proof.

Verification: director, prior and combinatorics lanes independently reconstructed the rank recurrence, forcing bounds and exact 121-vertex refinement, all HARD. Fresh direct current and dual native AIRR (5,393 entries) and WRS (14,045 entries) literature checks at 14:12 UTC January 2 found no exact antecedent to the strict ordinary circulant maximum-nullity/zero-forcing counterexamples or the unbounded-gap tower. The 2025 eight-vertex classification was inspected and makes no general circulant conclusion; the closest actual deposited papers concern ordinary bipartite one-cubic-shore forcing, skew forcing, generic minimum-rank ILP and unrelated cyclic permutations. These are scoped literature checks and internal proof reconstructions, not external peer review or a minimum-order/absolute-priority claim.
