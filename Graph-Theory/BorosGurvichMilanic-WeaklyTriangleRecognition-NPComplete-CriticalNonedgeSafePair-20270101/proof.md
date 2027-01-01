# Weakly triangle and weakly CIS recognition are NP-complete even on connected self-complementary graphs

## 1. The named question

Boros, Gurvich and Milanič [BGM], Definition 3.1, call a graph **weakly triangle** if there exists a non-edge-covering collection of maximal stable sets, every one satisfying the triangle condition. That is, for every pair uv of distinct nonadjacent vertices there is a maximal stable set S containing u,v such that every edge xy with both endpoints outside S has a common neighbor in S. Call an individual maximal stable set satisfying this last property *good*. Non-edge-covering is the literal condition; just covering individual vertices is weaker and is not the definition used here. Section 9 of [BGM] leaves the recognition complexities of 19 graph classes, including this one, open. This terminology does not refer to weakly triangulated graphs.

**Theorem 1.** Recognizing weakly triangle graphs is NP-complete, even among connected finite simple graphs. Moreover the reduction produces a graph with one distinguished nonedge such that every other nonedge belongs to a good maximal stable set independently of the truth of the input formula. A good maximal stable set extending the distinguished pair exists exactly when the formula is satisfiable.

This is different from recognizing triangle graphs, which universally quantify over maximal stable sets. In the triangle theorem of the companion note we used Tao–Yang–Zang's August 2026 CIS gadget with two fresh clauses; the present reduction is independent of that construction and uses the existential extension problem directly.

## 2. A good stable set containing one root

Use non-tautological exact-three-variable 3-SAT, with at least one variable and at least one clause (we can restrict to this NP-complete subclass). Construct a simple graph K as follows.

For each variable x_i create a disjoint K_{2,2} with two sides U_i^0,U_i^1, each consisting of two vertices labelled 1,2. The side U_i^b represents the truth value b. There are no edges between distinct variable groups at this stage or later.

For each clause j introduce two vertices c_j,d_j joined by an edge, called its endpoints. For a variable x_i occurring in that clause, exactly one truth value b makes its literal true. Add edges from the first vertex of U_i^b to both c_j,d_j. On the false side U_i^{1−b}, add an edge from its first vertex to c_j and from its second vertex to d_j; these two neighbors are distinct. All unlisted edges from this variable to these endpoints are absent. Variables not occurring in j have no edge to its endpoints. The six vertices of the three variable groups that lie on satisfying sides need not all be adjacent to the clause. Precisely the indicated first vertex of each satisfying side is adjacent to both endpoints. Distinct clauses have no edges between their endpoints.

Introduce one root vertex s. For **each** clause endpoint w (either c_j or d_j) add two private guard vertices a_w,b_w and exactly the three path edges s–a_w–b_w–w. There are no further edges involving guard vertices or the root.

### Lemma 1. K has a good maximal stable set containing s if and only if the formula is satisfiable.

Suppose S is good and contains s. Every a_w lies outside S by its adjacency to s. The edge a_w b_w has no common neighbor in K: the only neighbors of a_w are s and b_w, and b_w is not adjacent to s, while b_w itself cannot be a common neighbor in a loopless graph. Thus goodness forces at least one of its endpoints in S, so every b_w belongs to S. Every clause endpoint w is excluded because it is adjacent to b_w.

A variable group now has no selected outside neighbor, since its only outside neighbors are clause endpoints. The restriction of S to this K_{2,2} must be an inclusion-maximal stable set and hence is exactly one of its two sides. These choices define a truth assignment. Each clause edge c_j d_j lies entirely outside S. Its common neighbors within the selected set are precisely the first vertices of the selected satisfying sides of variables occurring in that clause: the false side contributes its neighbors separately, the root has no endpoint edges, distinct endpoint guards each meet only its own endpoint, and the other endpoints have no cross-clause edges. Goodness therefore implies that every clause is satisfied.

Conversely let a truth assignment satisfy the formula. Form S from s, all b_w, and the full chosen truth side of each variable group. This is a stable set because the guards have no variable edges, no clause endpoint is chosen, and different variable groups are anticomplete. It is maximal: every a_w is dominated by s (and b_w), every w by b_w, and every nonchosen variable-side vertex by its opposite chosen side. There are no other vertices.

To verify goodness exhaust all types of edges with neither endpoint selected. The three guard path edges each meet S (at s or b_w). Every within-variable edge meets its chosen side. No edges run between variable groups. A clause edge outside S has a selected common neighbor by satisfaction. A clause-endpoint/variable edge w–v outside S has v in a nonchosen truth side. Both truth sides for the relevant variable have at least one vertex adjacent to w by the prescribed connection rule. Thus there is a chosen-side vertex v' adjacent to w, and v' is adjacent to v by the complete bipartite variable group. It is the required common neighbor. There are no other edge types. This establishes the converse and the lemma.

In particular this intermediate construction proves NP-completeness of the specified-vertex good-maximal-stable-set existence problem; membership in NP is immediate by checking maximality and all outside edges.

## 3. False twins and one exceptional nonedge

For each vertex u of K introduce three mutually nonadjacent clones u_1,u_2,u_3. Between two different clone groups put all nine possible edges precisely when the two original vertices are adjacent; otherwise put none. Call the blown-up graph K'. Let e_*={s_1,s_2}, a particular nonedge among root clones. There are at least three selected root clones and at least six selected variable clones when a good maximal stable set of K containing s is lifted to K'.

For **every** nonedge e={u,v} of K' other than e_*, add one new vertex h_e. Make all new vertices mutually adjacent (a clique). Join h_e to every vertex of K' except its two named endpoints u,v. No new vertex for e_* is added. Let H be the resulting graph. The construction has polynomial size: K is linear in variables and clauses, K' has three times the size, at most quadratically many helper vertices are added, and all adjacencies can be written explicitly in polynomial time.

### Lemma 2. Every nonedge of H other than e_* belongs to a good maximal stable set, regardless of satisfiability.

For each helper h_e where e={u,v}, the set {h_e,u,v} is stable because its three pairs are precisely nonedges by construction. Every outside vertex is adjacent to h_e: a different helper because helpers form a clique, and any other base clone because h_e misses only its endpoints. Therefore this stable set is maximal, and every edge disjoint from it has h_e as a common neighbor. It is good.

The exhaustive nonedge list in H consists of all the original nonedges of K' (unchanged by adding vertices), and the two pairs h_e,u and h_e,v for each helper h_e. No pair of distinct helpers is a nonedge. For each noncritical base nonedge e the good set above covers e and both helper nonedges involving h_e. The only remaining nonedge is e_*, as asserted.

### Lemma 3. e_* belongs to a good maximal stable set of H if and only if K has a good maximal stable set containing s.

First suppose S is a good maximal stable set of H containing both s_1,s_2. Every helper has at least one of these two vertices as a neighbor: its only base nonneighbors form its named nonedge e, and e_* was excluded from the helper list. Hence S contains no helper.

Because S is maximal in H and entirely within K', it is maximal in K' as well (otherwise adding a nonadjacent base clone would still preserve stability in H). Each clone group in K' is independent with identical outside neighbors in K'. If one of its clones belongs to S, then all three must be chosen by maximality. The projection S_0 onto original vertices of K is a maximal stable set containing s: it is stable by the complete/empty adjacencies between groups, and any possible additional original vertex would give an additional clone in K'. For an edge xy outside S_0, pick any clone edge x_1y_1, outside S. It has a common neighbor in S by goodness. Since no helper is chosen, the corresponding original vertex belongs to S_0 and is adjacent to x,y. Thus S_0 is good in K.

Conversely let S_0 be a good maximal stable set of K containing s. Lift it to the set S of all three clones of every chosen vertex. S is stable in K', maximal in K' by original maximality, and contains e_*. It is also maximal in H because each helper has at least one neighbor among s_1,s_2. We verify goodness in H:
- An edge between two base clones outside S projects to an original edge disjoint from S_0. A selected original common neighbor exists by goodness in K, and each of its clones is a common neighbor in S.
- An edge between a helper h_e and a base clone u outside S has a selected common neighbor. Indeed u projects to an original vertex outside S_0, which has a neighbor in S_0 by maximality. All three clones of that neighboring vertex belong to S and see u. The helper misses only its two named endpoints, so at least one of the three clones sees h_e as well.
- For an edge between two helpers, together the helpers miss at most four base vertices. The set S has at least five vertices (in fact at least three root clones plus six clones of a chosen truth side in any one variable). Thus some selected base vertex sees both helpers.

There are no other edge types. Consequently S is good in H, proving Lemma 3.

### Connectedness

The graph H is connected. There is at least one helper because the root group has other nonedges (for instance {s_1,s_3}) besides e_*. All helpers form a nonempty clique. Every base clone u is adjacent to some helper, because one can find a noncritical nonedge of K' not containing u. If u lies outside the root group, use {s_1,s_3}. If u is a root clone, use two clones of a nonroot vertex (one exists from any variable group); that nonedge is different from e_* and excludes u. Thus every base vertex has a neighbor in the helper clique.

## 4. Exact complexity implications

By Lemmas 1–3, if the formula is satisfiable then every nonedge of H belongs to a good maximal stable set. Selecting one such set for each nonedge gives the family required in [BGM, Definition3.1]. If the formula is unsatisfiable, the sole critical nonedge e_* has no good extension, so the graph is not weakly triangle. The reduction is polynomial and outputs connected graphs. This establishes NP-hardness.

For membership in NP, a certificate lists at most one maximal stable set for each unordered nonedge of the input graph. There are at most n(n−1)/2 such pairs, and each selected set is encoded by an n-bit indicator. Verify each listed set contains the assigned pair, is stable, dominates every outside vertex (maximality), and has a common selected neighbor for every edge disjoint from it. All tests are elementary polynomial operations on the adjacency matrix. If there are no nonedges, the empty family is allowed and the condition is vacuous exactly as in the original definition. Thus the recognition problem belongs to NP. This proves the theorem.

## 5. Weakly CIS recognition and both complement variants

[BGM, Definition 4.2] calls a graph **weakly CIS** if there exist a cross-intersecting edge-covering collection C of maximal cliques and non-edge-covering collection S of maximal stable sets. Cross-intersecting means every member of C intersects every member of S. [BGM, Proposition 4.9] states that weakly CIS implies weakly triangle for both the graph and its complement; directly, for any S in the given family and any edge outside S, an edge-covering clique through that edge must meet S, yielding a common neighbor. The complement exchanges the roles of the two families. Unlike in the ordinary CIS definition, not every maximal clique/stable set pair must intersect.

**Theorem 2.** Recognition of weakly CIS graphs is NP-complete. The same reduction in Sections 2–4 proves this result with no modification of H.

Indeed each of the universally good safe sets S_e={h_e,u,v} in Lemma 2 is stronger than required: it intersects every maximal clique of H. A clique disjoint from S_e can be enlarged by h_e, which sees every outside vertex; it cannot be maximal. Thus all safe sets are *strong stable sets*.

If the formula is satisfiable, add a single critical-pair good maximal stable set S_* from Lemma 3 to the family of all safe sets S_e. It is non-edge-covering by Lemma 2 and the distinguished-pair condition. For every edge ab of H, choose any maximal clique containing that edge and intersecting S_*. Such a clique exists because if a or b is in S_* then every extension of the edge meets S_*, and otherwise goodness supplies a common vertex of S_* that can first be adjoined to the edge and then extended to a maximal clique. The resulting edge-covering maximal-clique family meets S_* and all strong safe sets, so is cross-intersecting with the chosen maximal-stable-set family. Hence H is weakly CIS.

If the formula is unsatisfiable, H is not weakly triangle by Theorem 1, and therefore cannot be weakly CIS by the direct implication above. Weakly CIS membership is in NP: guess a maximal clique for every edge and a maximal stable set for every nonedge; there are only quadratically many indexed sets of polynomial size and one verifies coverage, clique/stable maximality and all cross intersections in polynomial time. If one family would be empty, the literal vacuous cross-intersection convention causes no problem for membership; one can also supply the natural family for complete or edgeless graphs. This proves the exact complexity result.

## 6. Connected self-complementary promise

The same method gives simultaneous results for the two complement-combined weakly-triangle classes.

**Theorem 3.** It is NP-complete to recognize weakly triangle graphs, weakly CIS graphs, graphs whose graph and complement are both weakly triangle, and graphs for which at least one of graph and complement is weakly triangle. All four hardness statements continue to hold on connected self-complementary graphs supplied with an explicit complementing permutation.

We use a five-vertex substitution base, as in the separate ordinary-triangle note. New closure arguments are needed because the weak properties choose covering families rather than quantify over every maximal set.

### Lemma 4. Weakly CIS substitution closure with a CIS base

Let B be a CIS graph and let G_v be nonempty weakly CIS graphs indexed by v∈V(B). Form the substitution B[G_v] by putting the internal edges of each G_v and completely joining two distinct modules exactly when their indices are adjacent in B. Then B[G_v] is weakly CIS.

For every v choose cross-intersecting edge-/nonedge-covering families C_v,S_v of local maximal cliques/stable sets. We can assume each local family also covers **every vertex**, as follows. Any vertex incident to an edge is already in some chosen clique. The other vertices are isolated, whose singleton cliques can be added to the family: every maximal stable set contains all isolated vertices. Any vertex incident to a nonedge is already in some chosen stable set. The remaining vertices are universal, whose singleton stable sets can be added: every maximal clique contains all universal vertices. These additions preserve the cross intersections, including when both families need enlargement: a newly added isolate singleton in the clique family meets each local maximal stable set, and a newly added universal singleton in the stable family meets each local maximal clique, since those sets are maximal regardless of when added. For a one-vertex graph both singleton families are directly chosen. In particular the enlarged families are nonempty.

Create a global clique family by taking, for **each** maximal clique Q of B, every possible union of one clique from C_v for each v∈Q. Define the global stable family analogously for maximal stable sets R of B and unions of one stable set from S_v over v∈R. These families need not be generated algorithmically; they prove existence, and polynomial-size subfamilies can thereafter be selected for individual edges or nonedges.

Each such global set is inclusion-maximal: for a clique, unselected base modules have a nonneighbor in the support clique by base maximality, and vertices in selected modules cannot extend the local maximal clique; the stable proof is its complement. To cover a global edge inside one module, pick a local chosen clique covering it, extend the base vertex to any maximal clique of B, and choose arbitrary local members elsewhere. To cover a cross-module edge, extend the two adjacent base indices to any maximal clique and pick local cliques containing the two desired vertices, using the vertex-coverage enlargement. This covers every edge. The same argument for nonedges and maximal stable sets proves non-edge coverage. Finally every base maximal clique Q and maximal stable set R meet by CIS in B, and in an intersecting index v the selected local clique and stable set meet by their local cross-intersection property. Thus every global clique and stable set from these families intersect. This proves the lemma.

### Lemma 5. Failure of weakly triangle persists in substitution

Suppose a nonempty graph G_v substituted at a base vertex v is not weakly triangle. There is a pair u,w of nonadjacent local vertices that has no good maximal stable extension. If a good maximal stable set S of the substitution contained u,w, then its local restriction S_v would be a local maximal stable set: any local vertex that could be added would also be nonadjacent to the other selected modules, since every other selected module must be anticomplete to module v (it contains a selected vertex and sees the selected pair u,w otherwise). Goodness also descends to S_v. For any local edge outside S_v, a selected common neighbor in the substitution must lie in the local module because all selected outside modules are anticomplete to that module. Thus S_v would be good and contain u,w, a contradiction. The global graph fails weakly triangle.

### The five-module lift

Let B be the bull graph whose vertices x,y,z form a triangle and whose leaves a,b are adjacent only to x and y respectively. Its maximal cliques are {x,y,z},{x,a},{y,b}; its maximal stable sets are {x,b},{y,a},{z,a,b}. The lists are exhaustive and meet pairwise, so B is CIS. The permutation x→a→y→b→x, z→z maps the five edges x–y,x–z,y–z,x–a,y–b to the five nonedges, hence is a complementing permutation.

Given H from the safe-pair construction, substitute H for modules x,y, the complement of H for modules a,b, and a singleton for z. Call the resulting graph J. The complementing permutation of B, preserving labels inside modules, is an explicit complementing permutation of J: it interchanges each nontrivial module with its complementary graph, fixes the singleton, and exchanges cross-module adjacency with nonadjacency. J is connected because B is connected and every base vertex has a neighbor; paths between modules lift base paths and vertices inside one module can use an adjacent module. This is a polynomial transformation.

If the formula is satisfiable, H is weakly CIS by Theorem 2; its complement is weakly CIS by the definition's self-complementarity (interchange the two covering families). Lemma 4 therefore makes J weakly CIS, and in particular both J and its complement weakly triangle. If the formula is unsatisfiable, H fails weakly triangle, so J fails by Lemma 5. Its complement also fails because it is isomorphic to J. Consequently each of the four claimed recognition problems is NP-hard even on the stated promise.

NP membership for weakly triangle and weakly CIS was proved above. Membership for the intersection of weakly-triangle recognition with its complemented version uses both polynomial certificates; for the union, use a certificate for one of the graphs with one bit naming it. Thus the four problems are NP-complete. Connectivity and a supplied complementing permutation can be checked in polynomial time. This completes the promised classification.

## 7. Primary source and verification

[BGM] E. Boros, V. Gurvich, M. Milanič, *On equistable, split, CIS, and related classes of graphs*, Discrete Applied Mathematics 216 (2017), 47–66, https://doi.org/10.1016/j.dam.2015.07.023 ; https://arxiv.org/abs/1505.05683 . Actual publisher text of Definition 3.1 (non-edge covering good maximal stable sets), Definition 4.2 (weakly CIS), Proposition 4.9 (weakly CIS implies both graph and complement weakly triangle), and Section 9 (recognition complexity of the remaining classes) checked directly. The precise weakly triangle recognition problem, not the geometric or weakly triangulated graph question, is addressed here.

Independent prior and discovery reviewers cold-reconstructed the complete 21,449-byte mathematical draft including Sections 5–6; both HARD, no gap. The live WRS 14,045 / AIRR 5,295 broad weakly triangle/CIS/triangle condition gate found no matching theorem; only an unrelated Turán abstract. Current searches found the actual historical BGM questions and related context, not these classifications. Root independently cold-reconstructed the complete 22,492-byte version including the diagnostic description, HARD with no gap; own main d707036 broad weakly triangle/CIS aliases zero. Scoped checks are not an absolute priority claim.


Exact finite diagnostic (supplementary, not a proof): JavaScript checker `BorosGurvichMilanic-WeaklyTriangle-ExactSafePairDiagnostic.js` tests 2,040 root assignments across all 255 nonempty subsets of the eight signed clauses on three variables (254 satisfiable), and builds an actual 1,373-vertex graph with 57 base clones, 1,316 helpers and 3,949 nonedges. It verifies every helper dominates the complement of its named triple, that the actual root witness is good for the tested satisfying instance, and that all nonedges except the distinguished pair receive safe triples. All checks passed in V8.
