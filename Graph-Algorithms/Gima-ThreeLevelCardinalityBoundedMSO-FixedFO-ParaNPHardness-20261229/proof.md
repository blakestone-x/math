# Three-level cardinality-bounded MSO is para-NP-hard even on shallow uncolored trees

Candidate proof, frozen 2026-12-29. Author-side argument only until separate cold audits and direct novelty gate. No publication, no externally accepted or formal verification claim.

## Exact question and primary source

Tatsuya Gima, *Extending Courcelle’s Theorem with Optimality Predicates*, arXiv:2608.20175v2, revised September 14, 2026, https://arxiv.org/abs/2608.20175 ; https://arxiv.org/html/2608.20175v2 §6 Conclusion, final paragraph (lines 665–667 at retrieval 2026-12-29). The earlier v1 title was *Quantifying over Optimal MSO-Definable Sets on Graphs of Bounded Clique-Width*. The latest v2 explicitly leaves the XP status of
   
  EXISTS X (|X| <= k_x AND FORALL Y (|Y| <= k_y IMPLIES EXISTS Z (|Z| <= k_z AND phi(X,Y,Z))))

open, parameterized jointly by clique-width and the MSO_1 matrix phi. It also asks whether NP-hardness can already occur with both parameters fixed. These are the exact source questions, not general AmCMSO model checking. The source distinguishes the already-known two-level <=-bounded XP result. The three-level comparison below uses the two distinct budgets to discriminate equality in a unary number encoding.

Repository exact arXiv ID search yielded zero before proof. Conventional indexed searches for the source ID, author + min-max-min MSO cardinality hardness and exact problem yielded only the source, its open-problem catalog, and unrelated robust combinatorial optimization. Direct WRS, Hexagon, Cinna, AFTD, aiXiv checks assigned independently and pending. Novelty remains provisional. Standard 3-SAT NP-completeness and trees clique-width at most 3 are classical inputs; a direct fixed-width expression is also given below.

## Theorem

There exists one fixed first-order formula phi(X,Y,Z), with free unary predicate symbols X,Y,Z and adjacency as the only nonlogical symbol, such that deciding the displayed sentence with input graph and nonnegative integer bounds is NP-complete, even when the graph is an uncolored connected tree that has a root of eccentricity at most 5 (hence tree-depth at most 6, treewidth at most 1 and clique-width at most 3). The hardness uses k_z = k_y - 1 and an outer bound k_x which is redundant for admissible X. No numeric weights or input colors are used. Thus the source question has a negative answer unless P=NP, with fixed formula and fixed clique-width.

## 1. The numeric equality device

Take a 3-CNF formula over variables indexed i=1,...,q, with q>=1 and at least one clause, and M=q+1. Occurrences are distinguishable even if a variable repeats in a clause. Let O be the set of all literal occurrences and c the number of clauses. Make a rooted tree with a single root; the children of the root are clause vertices; children of each clause vertex are its literal occurrence vertices; each occurrence a of variable i has two distinct bundle vertices P_a and Q_a as children. Attach i ordinary data leaves to P_a and M-i ordinary data leaves to Q_a. In particular every bundle has a positive number of data leaves. All these vertices are private to their indicated occurrence or clause.

Initially give core vertices one of six fixed types: root, clause, positive occurrence, negative occurrence, P-bundle, Q-bundle. No actual input color predicates will be needed after section 3. For an occurrence a, |D(P_a)|=i(a) and |D(Q_a)|=M-i(a), where D(b) denotes the ordinary data leaves attached to b. Data leaf sets of different bundle vertices are disjoint.

We will use X to record the underlying variable truth at each occurrence: a belongs to X exactly when its variable is assigned true. This is not the literal truth: a negative occurrence is satisfied if a is absent from X. Define Good(X) by the conjunction of:

* X is a subset of the occurrence vertices.
* Every clause has a positive occurrence neighbor in X or a negative occurrence neighbor outside X.

This fixed FO condition checks local satisfaction but not yet consistency across occurrences.

An ordered test comprises two distinct occurrences a,b, the P-bundle p of a, the Q-bundle q' of b, and the set Y exactly equal to D(p) union D(q'). It is a fixed FO condition Test(a,b,p,q',Y): occurrence types, a!=b, typed adjacent P/Q bundle vertices, and a universal vertex quantifier requiring membership in Y equivalent to adjacency to either of those bundles AND ordinary data leaf status. Given the types, these predicates have no dependence on M, q or c.

Set Conflict(X,Y) iff some ordered test (a,b,p,q',Y) has exactly one of a,b in X. This too is FO using four vertex quantifiers plus the test condition. Let Same(Y,Z) be forall v (Y(v) iff Z(v)). Define the fixed FO matrix

  phi(X,Y,Z) := Good(X) AND (NOT Conflict(X,Y) OR Same(Y,Z)).

Use k_x=|O|, k_y=M, k_z=M-1. Thus if Good(X) holds, the inner witness Z may be empty whenever Conflict(X,Y) fails. If Conflict(X,Y) holds, then it is forced to be exactly Y, and exists within its budget precisely when |Y|<=M-1. Because |Y|<=M is tested by the outer universal antecedent, the only obstructing tests are those with |Y|=M and differing truth. For an actual ordered test,

 |Y|=i(a)+M-i(b)=M+i(a)-i(b).

Hence a test is in the universal budget exactly when i(a)<=i(b), and its size is exactly M precisely when i(a)=i(b). This is the key equality comparison without numerical predicates, weights, or large formula. Unequal ordered pairs with i(a)<i(b) have enough room for Z=Y, irrespective of their truth values. Unequal ordered pairs with i(a)>i(b) are outside the universal budget. All malformed sets Y (not exact test unions) have no conflict, so an empty Z suffices. The formula also handles any possible ambiguity of a Y in multiple tests: only conflicting exact tests matter; on constructed instances the two nonempty pairwise disjoint bundle leaf sets identify each test uniquely.

## 2. Correctness

Suppose the CNF formula has a satisfying truth assignment. Put in X precisely the occurrences of variables assigned true. Then Good(X) holds, and |X|<=|O|. For each Y of size <=M, if no conflict use empty Z. Otherwise choose a witnessing ordered test. The two occurrences disagree under X, so their variable indices differ (true assignment is consistent). The budget identity forces i(a)<i(b), hence |Y|<=M-1. Taking Z=Y satisfies phi and its bound. Thus the quantified sentence holds.

Conversely, suppose the quantified sentence holds. The universal set Y=empty is within budget, so the matrix forces Good(X) for the outer witness X. If distinct occurrences a,b of the same variable had different X membership, select the leaves of P_a and Q_b as Y. This is a legitimate ordered test of size exactly M. Conflict holds, and every Z satisfying the matrix equals Y, in contradiction with k_z=M-1. Thus membership in X is consistent among all occurrences of each variable. Define the corresponding assignment, setting unused variables arbitrarily. Good(X) guarantees every clause is satisfied. This establishes equivalence to 3-SAT.

## 3. Exact removal of colors

The source problem is on plain graphs, so the preceding types must be eliminated. For each core vertex of the constructed tree, attach a fixed number of pendant two-edge paths (twigs) C-t-l, with fresh degree-two middle vertex t and fresh degree-one terminal leaf l. Use respectively 3,4,5,6,7,8 twigs for the six core types in the listed order. These constant tags are independent of all numerical data. All core vertices have degree at least 3 and all noncore vertices degree at most 2. A twig-middle is definable as a degree-two vertex with a degree-one neighbor. A core vertex has exactly its own designated number of twig-middle neighbors; original adjacency to other core vertices contributes none, and data leaves have degree one. The property “degree at least 3 and exactly j neighbors of degree two that have a degree-one neighbor” is FO for each fixed j=3,...,8 (a constant number of quantified vertex variables). It identifies the intended type on the constructed tree, with no accidental extra core vertices.

Define ordinary data leaves for a bundle p simply by E(p,v) AND degree(v)=1. The tag terminal leaves are not adjacent to p: they are distance two from their own core. Therefore this definition picks exactly the original data leaves. No tag vertices are counted in a legitimate Y. Good(X) excludes all tag vertices from X. Forcing Z=Y likewise excludes tags in conflict cases, and empty Z works in every other case. Thus the budgets and algebra are unchanged.

Replace every typed predicate in Good and Conflict with the corresponding FO degree/twig-count definition. Adjacency and the three free unary predicates are the entire vocabulary. This yields a single fixed formula phi(X,Y,Z), not a formula family. For clarity the explicit syntactic definitions are:

  Deg1(v) := exists a [E(v,a) and forall b (E(v,b) -> b=a)].
  Deg2(v) := exists a,b [a!=b and E(v,a) and E(v,b) and forall c (E(v,c)->(c=a or c=b))].
  Core(v) := exists a,b,c [a,b,c pairwise distinct and E(v,a) and E(v,b) and E(v,c)].
  Twig(t) := Deg2(t) and exists l (E(t,l) and Deg1(l)).
  Type_j(v) := Core(v) and exactly j vertices t satisfy E(v,t) and Twig(t).

“Exactly j” abbreviates existentially quantifying j distinct witnesses and universally asserting that every witness is one of them. Occ(v):=Type_5(v) or Type_6(v); Pos:=Type_5; Neg:=Type_6; Clause:=Type_4; PB:=Type_7; QB:=Type_8. Root type 3 need not appear in the formula. Then

 Good(X) := [forall v (X(v)->Occ(v))] and
   [forall c (Clause(c)->exists a (E(c,a) and ((Pos(a) and X(a)) or (Neg(a) and not X(a))))].
 Test(a,b,p,q',Y) := Occ(a) and Occ(b) and a!=b and PB(p) and QB(q') and E(a,p) and E(b,q') and
   forall v [Y(v) iff (Deg1(v) and (E(p,v) or E(q',v)))].
 Conflict(X,Y) := exists a,b,p,q' [Test(a,b,p,q',Y) and ((X(a) and not X(b)) or (not X(a) and X(b)))].
 phi := Good(X) and (not Conflict(X,Y) or forall v (Y(v) iff Z(v))).

Each attachment is a private pendant path, so the plain graph is still a tree. The original root-to-clause-to-occurrence-to-bundle distance is 3 edges; tag terminal leaves at bundle vertices are at distance 5 and ordinary data leaves at distance 4. All other vertices are nearer. Rooted height in vertices is at most 6, yielding tree-depth <=6. For clique-width <=3 one can recursively build any rooted tree using three labels: maintain the current root label 1 and all other vertices label 3 in the finished subtree. Introduce a new root label 2, connect to child root labels 1 one subtree at a time, relabel each attached child root 1->3 before adjoining the next subtree (whose own finished root has label 1); at completion relabel root 2->1. Each finished child expression is evaluated independently, so no interference. All joins are between labels 1 and 2 only, and exactly the intended root/child edge is added. Leaf is one label-1 vertex. This provides a polynomial size fixed-width expression even if supplied input is required.

## 4. Size, NP membership and scope

With 3c literal occurrences there are 3cM ordinary data leaves and O(c) core vertices and tags (at most 8 twigs per core); construction size O(cq+c) is polynomial in the 3-CNF input length even with unary encoding of budgets. The bound k_z=M-1 and k_y=M are positive, k_x is at most the number of vertices, and no parameter depends on input variable count except budgets/graph size.

NP membership for this one fixed matrix holds even on arbitrary uncolored finite simple graphs. Guess X of permissible size; check Good(X) by its fixed first-order formula in polynomial time. For every ordered tuple a,b,p,q' satisfying the type/adjacency and unequal-membership part of Conflict, compute the uniquely determined Y consisting exactly of degree-one vertices adjacent to p or q'. Reject if k_z<|Y|<=k_y. There are at most N^4 tuples in an N-vertex graph, and each set computed in polynomial time. Completeness of this verification follows because Conflict means precisely that one such tuple witnesses Y; if no obstruction, every allowed Y with conflict has |Y|<=k_z so Z=Y is valid, and those without conflict use empty Z. Good(X) is necessary since Y=empty is always an allowed universal choice. Therefore the fixed-formula decision problem is NP-complete, in particular on the promises above.

An XP algorithm parameterized by clique-width and formula would run in polynomial time on this fixed formula and clique-width <=3. Hence such an algorithm implies P=NP. This resolves the exact three-level open question conditionally in the usual complexity-theoretic sense. It does not contradict the source’s two-level <=-bounded XP result: the inner Z bound is essential for excluding precisely the upper budget layer |Y|=M. It is not a claim about the entire arbitrary-phi class belonging to NP (arbitrary formulas may induce higher polynomial-hierarchy complexity), nor a claim against Gima’s positive AmCMSO theorem.

Conceptual mechanism: two one-sided cardinality tests of neighboring sizes isolate exact unary equality, allowing nonlocal consistency of SAT assignments across a graph whose geometry has no corresponding long-range edges. This provides a sharp contrast between the known two-level XP fragment and the three-level fragment in the source.

No proof search or numerical step is involved. Independently audit exact quantifier semantics, all malformed Y, strict cutoff and plain graph type reconstruction. Direct prior gate remains separate.
