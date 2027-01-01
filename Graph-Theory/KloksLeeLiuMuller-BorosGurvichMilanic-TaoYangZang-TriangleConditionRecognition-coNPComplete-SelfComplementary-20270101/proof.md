# Recognition of the triangle condition is coNP-complete, even on connected self-complementary graphs

## 1. Scope and precise result

A finite simple graph is a **triangle graph** in the stable-set sense if, for every inclusion-maximal stable set S and every edge uv with both endpoints outside S, some vertex of S is adjacent to both u and v. This terminology is unrelated to intersection graphs of geometric triangles or to graphs whose vertices represent triangles of another graph.

The recognition complexity was explicitly conjectured to be coNP-complete by Kloks, Lee, Liu and Müller in their work on general partition graphs [KLLM]. Boros, Gurvich and Milanič [BGM], Section 9, restate that conjecture and the open recognition complexity for related classes. We establish it, with a stronger promise.

**Theorem.** Recognizing triangle graphs is coNP-complete under polynomial-time many-one reductions. This remains true when the input graph is connected and self-complementary, even if the input includes an explicit complementing permutation. Recognizing graphs for which both the graph and its complement satisfy the triangle condition, or at least one of them does, is also coNP-complete under the same promise.

More generally, write CIS for graphs in which every inclusion-maximal clique meets every inclusion-maximal stable set. On connected self-complementary input, the reduction establishes coNP-hardness of recognition of *any graph class* C satisfying CIS ⊆ C ⊆ Triangle. It gives coNP-completeness for those classes whose membership is in coNP; no membership-in-coNP assertion is made merely from the inclusions. This applies to the general partition (semi-weakly CIS), strongly equistable, and equistable classes, including their complement-intersection and complement-union versions. Section 6 further proves coNP membership for both equistable and strongly equistable, yielding coNP-completeness for them. It does not imply any recognition result for properties not satisfying the inclusions.

**Essential attribution.** The main SAT gadget is due entirely to Rongchuan Tao, Mengxi Yang and Wenan Zang [TYZ], arXiv:2608.11289v1 (11 August 2026), whose paper settles the historical CIS recognition question. We directly inspected their primary construction (5)–(8), structural statements (11)–(12), and full proof. Our new consequence is that adding two independently satisfiable fresh clauses to their formula exposes an actual triangle-condition failure, not merely a disjoint maximal clique and stable set. We then preserve this distinction under a five-module self-complementary CIS substitution. We reproduce the relevant gadget argument explicitly for clarity. This is a short consequence of recent antecedent work, not a first CIS theorem or a claim that the antecedent gadget was independently discovered.

## 2. SAT input and the credited construction

Start with 3-SAT on clauses having three distinct variables (the usual NP-complete non-tautological exact 3-CNF form). Introduce six fresh variables a,b,c,d,e,f and add the two clauses

    A = (a OR b OR c),      B = (d OR e OR f).

The new formula is satisfiable precisely when the old formula is. It has at least six variables and each clause uses three distinct variables. The two special clauses have disjoint variable sets. No literal occurs in every clause. We do not need any assumption that both signs of every literal appear; the argument below applies even to fresh variables occurring only positively. The graph size is polynomial in the input.

Use the [TYZ] construction as follows. For each variable i create two literal vertices i and ¬i joined by an edge, with different variable pairs anticomplete. Call their union F. For each clause j let T_j be its three literal vertices, and Z_j the set of variables absent from that clause. Create a clause group H_j consisting of:
- one vertex c_j;
- two copy vertices i^j and (¬i)^j joined by an edge, for each i in Z_j;
- no other internal edges.

Distinct H_j are completely joined. For each literal vertex σ:
- if σ belongs to T_j, join σ to all of H_j;
- if its variable occurs in clause j with opposite sign, join σ to none of H_j;
- if its variable belongs to Z_j, join σ to just its same-sign copy σ^j in H_j.

These rules determine all edges. The number of vertices is 2n + m(1+2(n−3)); no multiplicity, directed edge or color is used.

## 3. All maximal stable sets and the two possible outcomes

Call an assignment set I a stable set consisting of one literal vertex from each of the n variable pairs. It corresponds exactly to the truth assignment declaring its chosen literals true.

### Lemma 1. Literal-only maximal stable sets

A maximal stable set entirely in F is precisely a satisfying assignment set.

Indeed every unrepresented variable pair allows adding a vertex, so every maximal stable set contained in F is an assignment set. If any clause j is false, its clause vertex c_j has no neighbor in that set, so the set cannot be maximal. Conversely if every clause has a selected true literal, that literal is adjacent to all of its H_j. Every missing literal is adjacent to the opposite selected literal, hence every vertex outside the assignment is dominated. The assignment is thus maximal in the full graph.

### Lemma 2. Clause-group maximal stable sets

If a maximal stable set S meets H_j, it meets no other H-group. It contains c_j, excludes all of T_j, contains the opposite literals of T_j, and, for every variable absent from clause j, contains one literal σ and the opposite-sign copy (¬σ)^j.

These conditions characterize all such sets. To prove necessity, complete joins exclude all other H-groups. Every T_j vertex sees all of H_j and hence is excluded. The clause vertex c_j is nonadjacent to all permitted vertices of F and to other vertices of H_j, so maximality forces c_j. The three opposite literals have no permitted neighbors except their own excluded opposite literals, so are selected. For every absent variable, the four vertices of the two literal and copy pairs induce a 4-cycle, with the literal and copy edges and the two same-sign correspondence edges. Their only outside potential neighbors are in other H-groups or among T_j, all excluded from S. Hence maximality on this induced 4-cycle forces one of the two opposite vertex pairs, an original literal and its opposite-sign copy. Conversely, such a set is stable and dominates every outside vertex: each variable pair and copy pair is hit, the clause's true-sign literals are dominated by c_j or the opposite literals, and all other clause groups are dominated by c_j. This proves the characterization.

### Lemma 3. Every clause-group maximal stable set intersects every maximal clique

Let S be as in Lemma 2, and suppose a clique K is disjoint from S. We prove that K can be extended by a vertex of S and so is not maximal.

A clique disjoint from S contains at most one literal vertex π, since F is a matching and S hits every variable edge. If K is disjoint from H_j, choose an extension vertex as follows. If there is no literal in K, or the literal π belongs to T_j, choose c_j. If π is an absent-variable literal, choose its same-sign copy π^j: that copy belongs to S since the opposite literal ¬π belongs to S. The remaining possibility, namely π is a clause variable's opposite literal, is excluded since it belongs to S. In either permitted case the chosen vertex of H_j is adjacent to all nonliteral vertices of K (they are in other H-groups) and also to π whenever present. It extends K.

Otherwise K contains a vertex of H_j. It cannot contain c_j and can contain at most one unselected copy ω^j, because the edges in H_j are a matching and each meets S. The opposite copy (¬ω)^j belongs to S. If no literal π is present, or if π belongs to T_j, the opposite copy extends K: it is adjacent to ω^j, any π in T_j, and all vertices in other H-groups. In the remaining case π is an absent-variable literal. The edge from π to ω^j then forces π=ω by the construction. But π is outside S, so Lemma 2 forces its same-sign copy π^j into S, contradicting ω^j∈K disjoint from S. Thus the remaining case is impossible.

The lemma follows. This is the structural property proved in [TYZ], statement (12), with the above argument explicitly covering the fresh-variable padding.

### Proposition 1. Unsatisfiable ⇒ CIS; satisfiable ⇒ not triangle

If the formula is unsatisfiable, Lemma 1 excludes literal-only maximal stable sets. Lemmas 2–3 imply that the graph G is CIS. Any CIS graph is triangle: an edge lies in at least one maximal clique K, and if both endpoints are outside S, any vertex of K∩S is their common neighbor.

If the formula is satisfiable, choose a satisfying assignment set S, which is maximal by Lemma 1. The distinguished clause vertices c_A and c_B lie outside S and are adjacent since their H-groups are completely joined. A literal vertex sees c_j precisely when that literal is in clause j. The literal sets of A and B are disjoint, so no vertex of F, hence none of S, is adjacent to both c_A and c_B. This is an actual violation of the triangle condition, not just a witness that the graph is non-CIS.

Consequently the graph G is CIS on every NO instance of 3-SAT, and is not triangle on every YES instance. In particular it proves the coNP-hardness of every recognition problem whose graph class is sandwiched between CIS and Triangle. A triangle-condition failure is certified by S and the edge, verifiable in polynomial time by checking stability and domination of S and the absence of common neighbors in it. Thus triangle recognition is in coNP and is coNP-complete.

The two fresh positive clauses are the only change to the [TYZ] SAT construction needed for the strengthened distinction.

## 4. Connected self-complementary promised inputs

For a base graph B and nonempty graphs G_i indexed by its vertices, form the substitution B[G_i] by replacing each base vertex i by a disjoint copy of G_i. Internal edges are exactly those of G_i, and two distinct modules are completely joined if and only if their base vertices are adjacent.

### Lemma 4. Substitution facts

(i) If B and every G_i are CIS, the substitution is CIS.

(ii) If any G_i is not triangle, the substitution is not triangle, regardless of B.

For (i), an inclusion-maximal stable set projects to a maximal stable set of B, and its nonempty intersections with selected modules are maximal stable sets therein. To see projection maximality, any base vertex outside the projection nonadjacent to all of it would allow adding any local vertex, contradicting maximality. The local maximality is equally immediate since all selected modules are mutually anticomplete. The corresponding statements for maximal cliques follow by complementing. Hence the projected maximal stable set and projected maximal clique have a common base vertex i by CIS in B; their local restrictions intersect by CIS in G_i. The original sets intersect.

For (ii), take a maximal stable set S_i and an edge in module i witnessing failure. Extend base vertex i to an inclusion-maximal stable set Q of B. Choose arbitrary nonempty maximal stable sets from each other module indexed by Q. Their union with S_i is a maximal stable set of the substitution by the same local and projection facts: unselected base modules each have a neighbor in Q, and vertices in selected modules are locally dominated. The original edge still has no selected common neighbor: other selected modules are anticomplete to i. This proves (ii).

### Lemma 5. Explicit self-complementary CIS base

Let B be the bull graph: its vertices x,y,z form a triangle, and a,b are two leaves attached respectively to x,y. Its maximal cliques are {x,y,z},{x,a},{y,b}. Its maximal stable sets are {x,b},{y,a},{z,a,b}. These lists are exhaustive by considering the unique possible chosen triangle vertex (a stable set missing all triangle vertices can extend by z), and every pair of a maximal clique and maximal stable set meets. Thus B is CIS. The permutation

    x ↦ a ↦ y ↦ b ↦ x,     z ↦ z

is a complementing isomorphism of B: directly, the complement edges are x–b, y–a, z–a, z–b and a–b, the images of the five original edges x–y, x–z, y–z, x–a and y–b. Since it is a permutation on ten unordered distinct pairs and exchanges the five edges with five nonedges, it also exchanges nonedges with edges.

Take G_x=G_y=G, G_a=G_b=the complement of G, all on copies of the same labelled vertex set, and G_z a singleton. The substitution H = B[G_x,G_y,G_z,G_a,G_b] is self-complementary: apply the above base permutation, retaining the local vertex label, and fix the z singleton. Nontrivial module transitions exchange a graph with its complement, the singleton trivially has no distinct pairs, and cross-module adjacencies are exchanged by the complementing base permutation. This is an explicit polynomial-size certificate. H is connected because B is connected, all modules are nonempty and each base vertex has a neighbor: one can walk between different base modules along a base path, and any two vertices of the same module can be connected via a vertex of an adjacent module.

If the input formula is unsatisfiable, G is CIS by Proposition 1; the complement is also CIS since clique and stable-set roles are interchanged. Lemmas 4(i),5 imply H is CIS. If it is satisfiable, G is not triangle and Lemma 4(ii) implies H is not triangle. Since H is isomorphic to its complement, its complement is also not triangle. This proves all the promised hardness results.

For the versions requiring both G and its complement to be triangle, a NO certificate is a choice of one of the two graphs and a stable-set/edge witness. For the version requiring at least one to be triangle, a NO certificate is one witness for each. Thus both are in coNP, as is the single-graph version on unrestricted inputs. Under a supplied complementing-permutation promise, one can also verify that certificate and connectedness in polynomial time. The reductions always meet the indicated promise.

## 5. A common separator for related graph classes

The general partition class consists of graphs that can be represented by nonempty vertex-associated subsets of a finite ground set, with two vertices adjacent exactly when their subsets intersect, and with each maximal stable set's subsets partitioning the ground set. Equivalently [KLLM, Theorem1], the graph has an edge-cover by strong cliques, where a clique is called strong when it intersects every maximal stable set (isolated vertices can be represented by private singleton ground-set elements). To verify the equivalence directly, an element of the ground set defines a clique of all vertices receiving that element, which is strong by the partition axiom; conversely assign an index to each clique in the cover and each isolated singleton, and each vertex receives all indices of cliques containing it. Intersection then gives exactly adjacency, while a maximal stable set meets each strong clique exactly once.

Every CIS graph has such a cover by its maximal cliques. Every general partition graph is triangle because each edge belongs to a strong clique, which intersects any maximal stable set outside that edge in a common neighbor. The same inclusions hold for both complement-union and complement-intersection variants relative to the corresponding triangle variants; restricted to self-complementary graphs these reduce to the same inclusion sandwich used above.

The theorem therefore establishes coNP-hardness of general partition (semi-weakly CIS) recognition even on connected self-complementary graphs, as well as its two complement-combined variants. Moreover [BGM, §3] explicitly gives the inclusion chain GeneralPartition ⊆ StronglyEquistable ⊆ Equistable ⊆ Triangle, with the final implication credited in their Theorem 3.2 to Miklavič–Milanič. Applying the same sandwich theorem yields coNP-hardness for recognizing strongly equistable and equistable graphs, and their complement-intersection and complement-union versions, also under the self-complementary promise. Section 6 gives coNP certificates for equistable and strongly equistable and hence the full coNP-completeness classifications. For general partition recognition we claim only coNP-hardness. Weakly CIS is not asserted to belong to this ordinary triangle sandwich. The triangle case itself, with and without complementation conditions, is an exact complexity classification.

## 6. A polynomial NO certificate for equistable and strongly equistable recognition

The preceding sandwich hardness combines with a short affine-row certificate to give an exact complexity classification for two more classes.

**Corollary.** Recognition of equistable graphs and recognition of strongly equistable graphs are both coNP-complete, even on connected self-complementary graphs supplied with a complementing permutation. Their complement-intersection and complement-union recognition problems are also coNP-complete, with the same promise.

We use the nonnegative-weight definitions in [BGM, §2]. Equistable means there is one weight vector w∈R_{≥0}^n such that a vertex subset has total weight exactly 1 if and only if it is a maximal stable set. Strongly equistable means that for every nonempty subset T not maximal stable and every real c≤1 there is a nonnegative weight vector with all maximal stable sets weighing 1 but T's weight unequal to c. [BGM, Theorem 2.1] credits Mahadev–Peled–Sun for StronglyEquistable⊆Equistable. The older exponential-time linear-programming/hyperplane-avoidance recognition criterion, attributed to Igor Zverovich in *Equistable chordal graphs* and *Equistable distance-hereditary graphs*, is an explicit antecedent. The contribution here is that the criterion has short NO certificates, combined with our reduction's coNP-hardness; no first claim is made for its geometric formulation. The earlier own paper *Strongly equistable graphs are not closed under substitution* (December 31, 2026), immutable `https://github.com/blakestone-x/math/blob/aed21131/Graph-Theory/MahadevPeledSun-StrongEquistability-SubstitutionConjecture-Counterexample-20261231/manuscript.tex`, Section 2 Lemma 2 gives the analogous positive affine row-space identity for normal edge weightings in strongly equistarable graphs. Its actual theorem is a substitution counterexample, not a recognition complexity theorem; the present arbitrary MIS augmented-row certificate extends the same elementary linear algebra. We use only CIS substitution above, not closure of strong equistability under substitution (which that prior paper disproves).

Assume n≥1 (empty graphs can be checked separately). Let a_S be the 0–1 incidence row of a maximal stable set S, and let
\[
 W=\{w\in\mathbb R^n:a_Sw=1\text{ for every maximal stable }S\}.
\]
The affine set W may be empty. Every equistable weight vector is strictly positive: for any vertex v choose a maximal stable set S containing it. If its weight at v were zero, the proper subset S minus {v} would also weigh 1, contradicting the defining iff. The assertion also holds for an originally singleton S, whose weight must be 1 directly. In particular existence of a positive point of W is necessary for either property, using the known implication StronglyEquistable⊆Equistable. The empty set, which cannot weigh 1, introduces no additional restriction for n≥1.

Suppose W contains a positive point, so the positive portion of W contains a nonempty relatively open set in its full affine hull. For an incidence row b of a nonmaximal-stable vertex subset, the equation bw=1 can either hold identically on W or cut a proper affine subspace of W (which may be empty). A finite union of proper affine subspaces cannot cover a nonempty relatively open set of W, including the zero-dimensional case where proper affine subspaces are empty. Thus:
- Equistable holds precisely if W contains a positive point and no such b has bw identically 1 on W. This is the finite hyperplane-avoidance criterion.
- Strongly equistable holds precisely if W contains a positive point and there is no nonempty nonmaximal-stable subset row b whose value bw is constant on W with constant c≤1. In one direction such an identity rules out that T,c in the defining quantification even for nonnegative weights. In the other direction, for each T,c≤1 either the functional on W is a different constant, or is nonconstant and therefore its equality to c cuts a proper affine subspace. A positive point avoiding that subspace exists. Thus every required individual witness exists; we do not require the same weight vector for all real c.

Both failures now have polynomial-size certificates:

1. **No positive feasible weights.** Guess at most n+1 maximal stable sets (verified by stability and domination) whose augmented rows (a_S,1) span the row space of all such augmented rows; the verifier needs only see that the selected equations themselves admit no strictly positive solution. This is decidable by a rational linear program: maximize δ subject to w_i≥δ for all i, δ≤1, and the selected equalities. Infeasibility or optimum at most 0 is precisely nonexistence of a positive solution. Linear programming in this finite rational system has polynomial bit complexity. Such a guessed subset exists when the full system has no positive solution, since any basis of its augmented row span, of cardinality at most n+1, defines exactly the same affine set W. The verifier need not certify that the guessed subset spans every unseen row: failing positive feasibility of just these actual constraints already suffices for soundness.

2. **A forced forbidden weight.** Guess a nonmaximal-stable incidence row b (nonempty if strong equistability is tested), at most n+1 actual maximal-stable-set rows, and rational coefficients expressing a forced affine equality bw=c as a linear combination of their equations a_Sw=1. For equistability require c=1; for strong equistability require c≤1. Verify b is not a maximal stable set, all guessed rows are maximal stable sets, the coefficient equality in the n coordinates, and the equality of c to the coefficient sum. Equivalently one may compute by Gaussian elimination whether (b,c) is in the span of the augmented 0–1 rows. If the actual affine set W is nonempty and bw is constant c on W, then b is in the row space of the equations' coefficient matrix, because it annihilates the homogeneous nullspace. Writing b as a row combination and evaluating at a feasible point identifies the coefficient sum as c. Choosing independent augmented rows yields a representation in at most n+1 rows. Such a rational representation, including c if not explicitly 1, has polynomial binary length by Cramer's rule applied to a nonsingular square submatrix of the selected integer row system, whose entries are 0 or 1. Alternatively a verifier solves a polynomial-size exact linear system and checks its constant. Thus the certificate is complete. Soundness does not require checking unseen rows, because the identity holds for every solution of just the listed actual equations and hence for every true admissible weight vector.

This proves coNP membership for both graph classes with their exact real-weight definitions. The coNP-hardness under the connected self-complementary promise follows from Section 5. For each complement-intersection variant, nonmembership has a certificate identifying which of the two graphs fails its property; for the complement-union variant, nonmembership has one certificate for each graph. These are again polynomial. On the promise, hardness holds because the graphs and their complements are isomorphic. Therefore all the stated classifications are coNP-complete.

Note that no corresponding coNP membership is inferred for general partition graph recognition: choosing strong cliques and testing that they intersect *all* maximal stable sets involves a different feasibility condition, and the preceding affine criterion does not apply to it.

## 7. Sources and receipt

[KLLM] T. Kloks, C.-M. Lee, J. Liu, H. Müller, *On the Recognition of General Partition Graphs*, WG 2003, LNCS 2880, pp. 273–283. Their Definition 2 is the triangle property used here; Theorem 1 gives the general partition characterization. Conjectured complexity also recorded in the authors' *A Guide to Graph Algorithms*, chapter 4, and [BGM], Section 9. Primary conference text accessible through https://www.researchgate.net/publication/220752588_On_the_Recognition_of_General_Partition_Graphs.

[BGM] E. Boros, V. Gurvich, M. Milanič, *On equistable, split, CIS, and related classes of graphs*, Discrete Applied Mathematics 216 (2017), 47–66, https://doi.org/10.1016/j.dam.2015.07.023, https://arxiv.org/abs/1505.05683. Section 9 restates triangle recognition coNP-completeness as the conjecture of Kloks et al. Their triangle graph is the stable-set notion, not a geometric intersection graph.

[Zverovich antecedent] The LP and finite hyperplane-avoidance criterion attributed to Igor Zverovich is stated directly in *Equistable chordal graphs*, Section 1, https://citeseerx.ist.psu.edu/document?doi=d27e2bfa1b8276c90589710d1fb3c1e1d2440d9f&repid=rep1&type=pdf and also in *Equistable distance-hereditary graphs*, https://www.sciencedirect.com/science/article/pii/S0166218X07003113 . Their exponential recognition criterion is explicitly credited (the chordal paper is U. N. Peled and U. Rotics, Discrete Applied Mathematics 132 (2003)); the short row-space certificates above concern the complexity class rather than the existence of such a criterion.

[TYZ] R. Tao, M. Yang, W. Zang, *How Difficult Is It to Recognize CIS Graphs?*, arXiv:2608.11289v1, 11 August 2026, https://arxiv.org/html/2608.11289v1; published Discrete Applied Mathematics article https://www.sciencedirect.com/science/article/pii/S0166218X26006517. The entire graph reduction and maximal stable set dichotomy are due to [TYZ], actual Section 2 (5)–(8), (11)–(12). The specific two disjoint fresh clauses expose the stronger triangle obstruction, with the self-complementary lift proved here. No first CIS theorem, underlying SAT gadget or independent priority claim.

Verification: independent cold reconstruction of the complete 17,575-byte mathematical draft by the prior, discovery and root reviewers, all HARD with no gap. Live WRS 14,045 / AIRR 5,295 broad triangle condition/property/CIS/Kloks–Lee aliases returned only an unrelated Turán abstract; current targeted primary searches found the stated historical conjecture and exact [TYZ] antecedent, not this triangle padding consequence. Own main d707036 broad TriangleCondition/KloksLeeLiuMuller aliases zero. Scoped checks are not a priority guarantee or external peer review.


Additional equistable/strongly equistable §6 verification: prior and root independently reconstructed the 26,106-byte integrated mathematical draft, and discovery independently reconstructed the current 26,924-byte mathematical/citation draft; all HARD with no gap. Fresh live WRS 14,045 / AIRR 5,298 equistable aliases zero. Current exact primary gate gives only Zverovich's earlier geometric LP criterion and Milanič–Orlin–Rudolf's 2011 coNP-completeness of verification of a supplied weighting, not recognition; both distinguished here. Fresh own aed21131 tree finds only the cited prior strong-equistability substitution counterexample; read its actual Section 2 and full theorem, no recognition-complexity overlap. Final frozen.
