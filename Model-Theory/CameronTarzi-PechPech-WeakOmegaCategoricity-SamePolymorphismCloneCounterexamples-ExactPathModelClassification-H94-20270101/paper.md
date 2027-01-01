# Weak omega-categoricity is not a property of the endomorphism monoid, or even of the polymorphism clone

## Abstract

Cameron and Tarzi asked for a homomorphism analogue of the Engeler–Ryll-Nardzewski–Svenonius theorem: characterize theories whose countable models are mutually homomorphism-equivalent in terms of the endomorphism monoids of their models (Cameron's homepage Problem 94). Pech and Pech proved that weak oligomorphy suffices, and explicitly asked about the converse and a characterization of the theories with the model-equivalence property. We prove a stronger obstruction to a converse: **the entire concrete polymorphism clone on a countable underlying set does not determine whether the first-order theory is weakly omega-categorical**, even for a fixed finite relational signature consisting of a directed-edge relation and one unary relation, and even for structures whose directed graphs are identical forests of paths. We give the exact model classes by elementary axiom schemes and a direct Ehrenfeucht–Fraïssé argument. Moreover one of the resulting weakly omega-categorical theories has a common homomorphism-equivalence class containing no weakly oligomorphic structure whatsoever, and in particular no finite or omega-categorical representative. The other has an elementarily equivalent countable model to which no homomorphism from the given structure exists. This settles the possibility of a criterion depending only on the concrete endomorphism monoid in the negative; it does not provide a general classification of all weakly omega-categorical theories.

## 1. Actual historical questions and definitions

The direct source is P. J. Cameron, *Problems ex Cameron's homepage*, Problem 94, dated August 31, 2013:
https://cameroncounts.github.io/web/QM/oldprob.html

Problem 94 invokes the classical Engeler–Ryll-Nardzewski–Svenonius theorem, and asks whether there is an analogous result for homomorphisms and monoids. In particular, it asks what property the endomorphism monoids of the models of a theory have when all countable models of that theory are mutually homomorphism-equivalent, and whether that monoid property implies the model-equivalence condition. The example in the source is the theory of graphs in which each finite set of vertices has a common neighbor.

The related positive theorem is C. Pech and M. Pech, *Towards a Ryll-Nardzewski-type theorem for weakly oligomorphic structures*, Math. Logic Quart. 62 (2016), DOI 10.1002/malq.201400067; preprint arXiv:1303.7429v2, https://arxiv.org/pdf/1303.7429 . The actual PDF, Section 8, Corollary 8.6 and concluding remarks on PDF p.19, defines a theory to be weakly omega-categorical when all its countable models are mutually homomorphism-equivalent, proves that the first-order theory of a countable weakly oligomorphic structure has that property, and says that the reverse implication seems unlikely but that the authors have no counterexample. They explicitly ask which countable relational structures have a weakly omega-categorical theory. Their Theorem 7.2 also proves that a countable weakly oligomorphic relational structure is homomorphism-equivalent to a finite or omega-categorical structure. Related earlier work includes D. Mašulović and M. Pech, *Oligomorphic transformation monoids and homomorphism-homogeneous structures*, Fund. Math. 212 (2011), 17–34; DOI 10.4064/fm212-1-2. These positive structural and sufficient-condition theorems are prior.

We use ordinary relational homomorphisms, which preserve positive instances of each named relation, not necessarily negative instances or distinctness. Write A→B for existence of a homomorphism and A↔B for mutual homomorphism existence. The complete first-order theory Th(A) of a countably infinite structure A is called **weakly omega-categorical** if any two countable structures satisfying Th(A) are homomorphism-equivalent. End(A) is its concrete monoid of unary endomorphisms. Its concrete polymorphism clone Pol(A) is the family, for each k≥1, of all homomorphisms A^k→A, regarded as operations on the same domain, with all projections and operation compositions. Products are formed relationwise: a tuple of product vertices satisfies a relation precisely when the coordinates all do. A structure is weakly oligomorphic if its endomorphism monoid has only finitely many invariant relations of each arity, or equivalently only finitely many mutual-reachability classes on tuples of each arity. Only the first formulation is needed below.

## 2. Construction and the principal theorem

Let P_n, n≥1, denote the finite directed path with n vertices 0,1,...,n−1 and edges i→i+1 for 0≤i<n−1. Let Z be the doubly-infinite directed path with vertices the integers and edges i→i+1 for every integer i. They are relational structures with one binary relation E. Let D be the disjoint union of countably infinitely many copies of P_n for each n≥1, and one copy of Z. Write Z_0 for the domain of the distinguished doubly-infinite component and F for the subgraph consisting of all the finite components alone.

Use the fixed signature L={E,U}, with E binary and U unary. Define two structures on the exact same domain:
```
    B=(D,E,U^B=empty);
    C=(D,E,U^C=Z_0).
```
Here E is literally the same directed-edge relation in both. Both are countably infinite. Their automorphism groups are also equal as concrete permutation groups because every graph automorphism of D preserves its unique doubly-infinite component.

**Theorem 1.** The structures B and C satisfy all the following.

(a) Pol(B)=Pol(C) as concrete clones, and hence End(B)=End(C).

(b) Th(B) is not weakly omega-categorical.

(c) Th(C) is weakly omega-categorical.

(d) Neither B nor C is weakly oligomorphic. Indeed, their common endomorphism monoid preserves infinitely many distinct unary relations, and their common polymorphism clone preserves these as well.

(e) The homomorphism-equivalence class of C contains no weakly oligomorphic, finite, or omega-categorical structure.

Thus a property of the concrete endomorphism monoid, the concrete polymorphism clone, even together with the fixed finite signature and the stipulated class of such underlying directed graphs, cannot characterize whether Th(A) is weakly omega-categorical. Any weaker invariant obtained only from one of those concrete algebraic objects also fails.

### Proof of (a): exact equality at every arity

Every polymorphism of C preserves E, so it is also a polymorphism of B because U^B is empty. Conversely, let f:B^k→B be a polymorphism of any arity k≥1. For any product vertex z=(z_1,...,z_k) in (Z_0)^k, the vertices
```
     z(t)=(z_1+t,...,z_k+t),       t∈Z,
```
form a doubly-infinite directed path in D^k, using the integer labels within Z_0. The images f(z(t)) form a directed walk indexed in both directions by the integers in D. Each successive pair is a directed edge. Such a walk must lie entirely within one connected component, and it cannot lie in a finite directed path, since a finite consistently oriented path has no directed walk longer than its number of edges. Hence f(z(t)) belongs to Z_0 for every t. In particular f(z)∈Z_0. Thus f preserves U^C, as well as E, and is a polymorphism of C. This proves equality for every positive arity. If one includes nullary polymorphisms by the convention of common diagonal values, neither structure has any: preservation of E by a nullary operation would require a loop E(x,x), and the underlying directed graph is loopless. Therefore the same equality holds with that convention.

### Proof of (b): identical first-order theory after removal of Z_0

Let B_0=(F,E,U=empty). We prove B_0 and B elementarily equivalent by the explicit model-class lemma in Section 3. But no homomorphism B→B_0 exists: the image of the doubly-infinite directed path must be a doubly-infinite directed walk within one finite directed component of F, which is impossible. There is a homomorphism B_0→B, namely inclusion, but it is not mutual. Thus Th(B) has at least two countably infinite models which are not homomorphism-equivalent.

### Proof of (c): a common homomorphism type in every model

Let M be any model of Th(C), of any nonzero cardinality. Its E graph has at most one incoming and at most one outgoing edge at every vertex because these are universal first-order sentences true in C. For each integer n≥1 the sentence forbidding a directed cycle of length n is true in C and therefore true in M. The underlying weakly connected components of such an acyclic directed graph are consistently oriented paths, either finite, forward-infinite, backward-infinite, or doubly-infinite. Indeed a vertex has underlying degree at most two; if it has degree two, one edge enters and one leaves; a weakly connected cycle would therefore be a directed cycle. For each vertex, repeatedly following its unique available successor or predecessor traces the entire component, and no repetitions are possible.

In C the following first-order sentences are true:
```
  ∃x U(x);
  ∀x∀y (E(x,y) ⇒ (U(x)↔U(y)));
  ∀x (U(x) ⇒ ∃y (U(y)∧E(x,y)));
  ∀x (U(x) ⇒ ∃y (U(y)∧E(y,x))).
```
Thus M has a nonempty marked component. Every marked component is doubly infinite by unique predecessor/successor and acyclicity, and E never has an edge between marked and unmarked vertices. Choose one marked component and identify it with Z by assigning integer coordinates in the direction of E.

Let Z^+ denote the L-structure with domain Z, ordinary directed-successor E, and U its entire domain. The just-chosen component gives a homomorphism Z^+→M. In the reverse direction, choose a starting vertex independently in each weakly connected component of M. Assign that vertex coordinate 0 and assign every other vertex the signed number of steps along the unique undirected path from it, with signs increasing along E. This gives a homomorphism into Z^+ because every edge increments coordinates by one, and every image vertex is marked (required if its preimage was marked, allowed if not). Hence M↔Z^+. Applying this to any two countable models proves (c). In fact the same conclusion holds for all models of Th(C), regardless of cardinality, in ZFC.

### Proof of (d): failure of the classical finite-orbit candidate

For each integer n≥0 let S_n be the set of vertices from which a directed walk of length n starts. This is the interpretation of a positive primitive formula, hence invariant under every polymorphism of B and C. Explicitly, applying a k-ary polymorphism componentwise to k witnesses of directed walks supplies a witness of the same length from the image of their starting vertices.

These sets satisfy S_0 ⊋ S_1 ⊋ S_2 ⊋ ...: the initial vertex in a finite component P_{n+1} has a walk of length n but none of length n+1. In particular, there are infinitely many unary invariant relations. Thus neither structure is weakly oligomorphic. This directly gives a counterexample to the converse of Pech–Pech Corollary 8.6.

There is also an explicit orbit obstruction: if x is the initial vertex of P_n and y the initial vertex of P_m with n<m, no endomorphism can send y to x, because the length m−1 walk would have to map to a walk of that length starting at x. These vertices cannot belong to the same mutual-reachability class.

### Proof of (e): the whole homomorphism class is outside the known sufficient regime

Suppose an arbitrary L-structure H has H↔C, equivalently H↔Z^+ by (c). Let i:Z^+→H and r:H→Z^+ be homomorphisms. For each m≥1 consider the binary relation T_m on H defined by existence of a directed walk of exactly m edges from x to y. This is again positive primitive and invariant under all endomorphisms.

The pair (i(0),i(m)) belongs to T_m. It cannot belong to T_l for l≠m: applying r to a proposed length l walk would give a directed walk of length l from r(i(0)) to r(i(m)) in Z^+. But r∘i is an endomorphism of Z^+, hence an integer translation (the equation on each consecutive pair is h(t+1)=h(t)+1, forcing h(t)=h(0)+t for every t). The endpoint difference is precisely m, and all directed walks in Z^+ increase the integer by one at every step. So necessarily l=m.

Therefore T_1,T_2,... are pairwise distinct invariant binary relations in every H↔C. No such H is weakly oligomorphic. In particular no such H can be finite, because even the total number of binary relations on a finite set is finite. Nor can H be omega-categorical if it is countably infinite, since the classical Engeler–Ryll-Nardzewski–Svenonius theorem gives finitely many automorphism orbits at every arity, and every endomorphism-invariant relation is also invariant under its automorphism group. It is important that this last argument rules out **every** weakly oligomorphic representative of the common hom-equivalence class, not merely the displayed structures B and C.

This completes Theorem 1 except for the elementary-equivalence assertion, proved next.

## 3. Exact first-order model classes and elementary equivalence

The examples admit a direct structural classification of all their countably infinite first-order models, and even of arbitrary-cardinality first-order models. This avoids any reliance on an unproved assertion about the type of an infinite component. The classification uses elementary axiom schemes.

Define a common collection S of first-order L-sentences as follows.

1. Every vertex has at most one incoming and at most one outgoing E-edge.

2. For every n≥1, there is no directed cycle of length n, expressed as the negation of existence of a closed directed walk of length n. (The latter excludes all directed cycles and follows from their absence in any graph.)

3. For every m,n≥1 there exist m pairwise disjoint entire unmarked components isomorphic to P_n. This can be written by exhibiting mn distinct vertices, the required n−1 directed edges within each listed path, absence of any additional incident E-edge at its endpoints, and all listed vertices not satisfying U. The degree axioms then preclude external edges at internal vertices; for n=1 forbid all incident edges at that lone vertex. Thus each is literally a component, not just an induced path.

4. Along every E edge the truth value of U is the same at its two endpoints.

Let S_B consist of S and the sentence ∀x ¬U(x). Let S_C consist of S together with the three marked-component sentences used in Section 2 (existence, successor closure, predecessor closure). Both sets have infinite models.

**Lemma 2.** S_B axiomatizes Th(B), and S_C axiomatizes Th(C). More explicitly, their models have the indicated disjoint directed-path components, infinitely many unmarked copies of P_n of every finite n, arbitrarily many additional unmarked forward, backward, or doubly-infinite paths; the marked part is empty for S_B, and a nonempty union of doubly-infinite paths for S_C. These are all restrictions on the respective models (with component multiplicities allowed to be arbitrary cardinals).

**Proof.** Each sentence in S_B or S_C holds in the stated structure. Conversely, any structure satisfying the relevant collection is a disjoint forest of consistently oriented paths by the degree and cycle axioms, as proved above. The marker is constant along each connected component. For S_C it is nonempty and marked components can only be doubly infinite. Condition 3 supplies all the stipulated unmarked finite components. Conversely, every structure of the described kind satisfies those axioms immediately.

It remains to show that any two such models of S_B, respectively of S_C, satisfy exactly the same first-order sentences. We show directly that the duplicator wins the Ehrenfeucht–Fraïssé game of any finite length q. We give details to cover the infinite and arbitrary-cardinality cases without appealing to a finiteness theorem.

Equip the directed path forest with graph distance in the underlying undirected graph, with distance infinity between distinct components. A ball of integral radius r about a vertex is a finite directed segment, possibly truncated by an endpoint, with its root distinguished and with U uniformly true or uniformly false. A rooted radius-r neighborhood type means the isomorphism type of this finite marked directed segment with its root distinguished.

In two models of S_B the same rooted radius-r types occur, and every occurring type has infinitely many root occurrences in each model. Indeed an unmarked type is represented by a finite directed path: if its left and right lengths inside the ball are a,b≤r, use a copy of P_{a+b+1} with root at position a. This has exactly the desired rooted radius-r induced segment. If a=r or b=r, further hidden vertices outside the radius are immaterial. The infinitely many finite components demanded by S supply infinitely many such roots. In models of S_C the same assertion holds for the unmarked types. The sole marked rooted radius-r type is the full segment with r vertices on either side and marked at every position. It occurs at every vertex of each marked doubly-infinite component, hence infinitely often even if there is just one marked component.

Now put R_0=0 and R_{j+1}=3R_j+1. After t moves of a q-move game, maintain an isomorphism between the induced substructures on the unions of all radius-R_{q−t} balls around the already chosen vertices, mapping every chosen vertex to its mate. Initially these domains are empty and the invariant is trivial. Suppose one move is to be played, and write r=R_{q−t−1}, so the old radius is 3r+1. A new vertex x is selected in one model; the argument is symmetric in which model.

If x has distance at most 2r+1 from some previously chosen vertex a, the entire radius-r ball about x lies in the old radius-(3r+1) ball about a. In particular x has a well-defined mate y under the old isomorphism. This isomorphism sends the new radius-r ball onto the whole corresponding ball about y in the other model: a path of length at most 2r+1 from a to x lies inside the old union and maps to such a path from a' to y; every vertex at distance at most r from y therefore belongs to the old image union. All shortest paths of length at most r from x or y lie in the corresponding old union, so distance at most r is preserved in both directions. The same observation shows the old isomorphism sends the smaller radius-r balls of all previous centers onto their counterparts. Restricting it gives the next invariant.

Otherwise x has distance strictly greater than 2r+1 from every already chosen center. Its radius-r ball is disjoint from the radius-r previous balls and has no edge to them: an overlap would give distance ≤2r and an edge distance ≤2r+1. Choose in the other model a root y with the same radius-r type at distance strictly greater than 2r+1 from all previous mates. This is possible because the type occurs infinitely often, whereas the finite union of balls of radius 2r+1 around the finitely many previous mates is finite (each ball is a path segment). Choose a rooted isomorphism of the two new balls and combine it with the old isomorphism restricted to preceding radius-r balls. There are no cross edges and the unary marker is respected, so this is again an induced-substructure isomorphism.

Thus the invariant holds after all q moves. At termination the radius is R_0=0, so the map of chosen vertices is a partial isomorphism, exactly the duplicator's winning condition. The Ehrenfeucht–Fraïssé theorem implies agreement on all first-order sentences of quantifier rank at most q, and q was arbitrary. Hence all models of S_B are elementarily equivalent to B, and all models of S_C are elementarily equivalent to C. This proves Lemma 2.

In particular B_0 from Section 2 is a model of S_B, so B_0 ≡ B. Lemma 2 also describes exactly why no amount of examination of finite directed paths can force the existence of a doubly-infinite unmarked component, whereas naming the invariant bi-infinite part in C forces such a component to appear in every model of its elementary theory.

## 4. Interpretation, scope, and limitations

The classical Ryll-Nardzewski setting concerns oligomorphy of the automorphism group of a given countable model, a condition on its concrete permutation group that exactly determines omega-categoricity of its theory. The finite-signature examples here show that an analogous iff criterion based solely on the concrete endomorphism monoid is impossible for weak omega-categoricity. In fact the obstruction persists even if all concrete polymorphisms of all finite arities are supplied. The two structures have identical domains, the same underlying directed graph, the same automorphism group, and the same polymorphism clone; they differ only in the interpretation of a single unary relation already invariant under that clone.

The point is that adding such a relation need not alter endomorphisms or polymorphisms of the named countable model, but it can change which homomorphism-equivalence types occur in other models of its complete first-order theory. In this case the bi-infinite type is invisible to unmarked first-order quantifier-rank finite neighborhoods, and the marked version forces its witness globally by ordinary first-order predecessor and successor axioms.

Pech–Pech's result that weak oligomorphy suffices remains valid and is explicitly credited. The displayed example supplies an unconditional negative to the converse in that result and strengthens it to the absence of any weakly oligomorphic homomorphism-equivalent representative. It also rules out a property of the concrete clone of a single chosen countable model serving as an exact monoid-analogue of the classical characterization. This does not rule out a characterization using a collection of all models' monoids together with additional information, nor an invariant based on positive existential theory with compactness or saturation data beyond the concrete clone. It does not classify all weakly omega-categorical first-order theories. The scope is the precise impossibility and exact model classes above, not the informal assertion that nothing useful can be deduced from endomorphism monoids.

## Review and prior scope

Actual historical source Problem 94 and actual Pech–Pech arXiv v2 PDF p.19 Corollary 8.6/concluding question checked directly; their Theorem 7.2 also checked. The current exact searches for the weakly omega-categorical converse, concrete endomorphism monoid or polymorphism clone obstruction, finite relational path witness, and Pech–Pech counterexamples returned the named historical sources and unrelated variants of weak categoricity. The independent prior reviewer found no exact matching H94 or Pech–Pech weak-categoricity path/clone counterexample in the current WRS (14,045 records), AIRR (5,212 records) and own-tree 18:00 screens, and retrieved only the named positive antecedents and distinct monoid-reconstruction counterexamples between omega-categorical structures. Both prior and discovery reviewers independently cold-reconstructed the frozen 22,972-byte complete proof (HARD), including the exact finite-signature clone equality, elementary model classifications, and the no-weakly-oligomorphic-representative result. Classical Ehrenfeucht–Fraïssé and Engeler–Ryll-Nardzewski–Svenonius theorems are explicitly prior, as are the Pech–Pech positive results. No absolute firstness claim is made.
