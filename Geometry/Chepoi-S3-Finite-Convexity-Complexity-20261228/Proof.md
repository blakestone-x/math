# Recognition of S3 in succinctly represented finite convexity spaces is coNP-complete

Independent internal mathematical and source audits passed; external priority provisional. General finite convexity question, not the graph-geodesic or fixed-arity cases.

## Source and scope

Victor Chepoi, Separation axiom S3 for geodesic convexity in graphs, arXiv:2405.07512v1, 13 May 2024, direct https://arxiv.org/pdf/2405.07512. §2.1, PDF physical p7–9: Definition 2 semispace is an inclusion-maximal convex set omitting a specified attaching point, Example 1 describes semispaces of simplicial convexity as facets and free faces, Theorem 2 characterizes S3 by every semispace having convex complement. Question 2 asks the complexity of recognizing S3 in finite convexity spaces, with arity-two and graph geodesic convexities specified as narrower cases. Remark 4 proposes NP-completeness and claims NP membership via Proposition 1, which is instead a universal convex-shadow criterion; membership in coNP follows directly. We prove coNP-completeness for explicit minimal-nonface hypergraph input defining a simplicial convexity, or general explicitly presented Horn implication convexity with no arity cap. This resolves the general succinct-representation version of Question 2; it does not claim complexity without specifying representation, does not resolve fixed arity two or graph Question 2/5, and does not assert a published erratum. Unless NP=coNP, the source conjecture of NP-completeness is false for this encoding; NP membership of this coNP-complete problem would imply NP=coNP.

Author public slides https://pageperso.lis-lab.fr/~victor.chepoi/slides-S3-separation.pdf p18 still list Q2. Conventional exact-title/ID, S3 recognition coNP, simplicial convexity separation complexity, WRS/Hexagon/AIProofWatch exact source searches found original and slides but no matching result. Author lab publication list https://acro.lis-lab.fr/publications lists original CoRR. Full specialty catalog search not established. Current live mathematical repository exact ID zero at initial scout; repeat before release. Source Example1 and Theorem2 are prior, and elementary SAT and coNP certificate methods are standard. Priority provisional.

## 1. Model and upper bound

Input: a ground set V=[N] and a hypergraph H explicitly listing forbidden subsets of size at least two. Let I(H) be the simplicial complex of all sets containing no forbidden subset, and let convex sets C=I(H)∪{V}. This is intersection closed, contains the empty set and singletons, and has finite character. Given A, its convex hull is A if independent, and V otherwise. Thus polynomial-time closure and convexity tests in the explicit hypergraph size. This is a succinct model: there may be exponentially many convex sets. General Horn implication input is also succinct, with closure found by repeatedly applying a rule B→w when B is in the current set until stabilization (at most N additions). Our hypergraph construction is encoded as implications E→w for every E∈H, w∈V, a polynomial blowup; convex sets precisely the same.

For any explicit polynomial-time closure representation, failure of S3 has a polynomial certificate (x,S) where x∉S, S convex, S inclusion-maximal avoiding x, and V\S not convex. Verify maximality by testing x∈cl(S∪{y}) for every y∉S∪{x}; adding x itself vacuous. By monotonicity and extensivity these tests are equivalent to maximality. Theorem 2 of source is also immediate: if S3 holds every such S has complementary separating halfspace, necessarily S itself by maximality; conversely extend arbitrary convex A avoiding x to such S using finite maximal extension. Hence recognition in coNP for these models, also for graphs (closure by repeated geodesic interval addition). The source Proposition1 instead also directly proves coNP membership via a nonconvex-shadow witness, not NP membership. No claim graphs coNP-hard here.

## 2. SAT reduction

From a CNF satisfiability instance with n≥1 Boolean variables and m≥2 clauses, create:

* two distinct anchor elements a,b;
* two literal elements x_i, neg x_i per variable;
* two clause-marker twins c_{j,0},c_{j,1} per clause j. Write C for the set of all 2m markers, so |C|≥4.

Use the hypergraph with forbidden edges:

1. the single large edge C;
2. for each variable i, {a,b,x_i,neg x_i};
3. for each clause j, twin e=0,1, and every literal ℓ occurring in that clause, {a,b,c_{j,e},ℓ}.

The hypergraph is an antichain after duplicate removal; the large edge contains no anchor or literal, and all other edges have size four. It is polynomial size in the formula. SAT remains NP-complete under n≥1,m≥2 (pad with repeated clauses or a tautological clause; repeated clauses still use distinct markers). Empty clauses and tautological clauses do not affect correctness.

Every proper convex set is an independent set. A facet is a maximal independent set. Recall source Example1: a semispace is either a facet or a free face, meaning an independent F that has a unique strictly larger independent set F∪{x}, which is necessarily a facet. For completeness, if an independent S is maximal avoiding x and is not a facet, then any strict independent superset contains x. Downward closure implies no such superset contains other y∉S∪{x} (deleting x would contradict maximality). Thus its unique strict independent superset is S∪{x}. Conversely such an F is maximal avoiding x; every facet is maximal avoiding each outside point. The whole V never omits x.

### 2.1 Facets with fewer than both anchors

A facet lacking at least one anchor necessarily has exactly one: if neither is present, add one, because constraints involving anchors always require both. With exactly one anchor, all literal elements can be added independently, and all but one marker can be added, since the sole possible obstruction is C. Therefore these facets have precisely the form

    {a} ∪ L ∪ (C\{c})  or  {b} ∪ L ∪ (C\{c}),

where L is the full literal collection, c arbitrary marker. These are indeed maximal: adding last marker violates C; adding other anchor violates any variable's four-element edge (n≥1). Each complement has two elements, hence is independent.

Their free subfaces can only arise by deleting a single element. If deleting sole anchor, the resulting F extends to both one-anchor facets, so is not a free face. Deleting another element leaves complement consisting of the absent anchor and two other elements, at most three points. Every forbidden edge has size≥4, so such complement is independent, regardless of whether F is free.

### 2.2 Facets with both anchors

If a both-anchor facet S is disjoint from C, its selected literals contain at most one from each complementary pair by rule 2. Maximality implies at least one from each pair: adding either literal for an unrepresented variable cannot violate a rule 3 since no marker present, or rule 2. Hence the selected literals encode a full Boolean assignment.

Each clause marker must be individually blocked from addition. The edge C cannot block a single marker added to a marker-free set because |C|≥4. The only possible blocker is a selected literal satisfying the clause, via rule 3. Thus S is a facet disjoint from C if and only if its assignment satisfies all clauses. Conversely, if the assignment satisfies every clause, the set of both anchors plus its true literals is independent; adding an unchosen literal violates rule 2 and adding any marker violates rule 3, so it is maximal. Its complement contains the forbidden edge C and is proper, hence is not convex. This proves satisfiable ⇒ failure of S3.

Suppose now the formula is unsatisfiable. Each both-anchor facet must meet C by previous characterization. In fact each meets C at least twice: if it contains just one marker, the other twin has exactly the same literal incompatibilities, so adding it respects every rule 3 since the existing twin respects them. No rule 2 changes, and two markers do not fill C of size≥4. This contradicts maximality. Therefore the complement of every both-anchor facet is independent: no anchors in complement, so no rule 2 or 3 edge, and at least two markers missing prevents rule 1.

Check all potential free faces F from a both-anchor facet S by deleting one element. If deleting a nonanchor, F retains both anchors and at least one marker. Its complement has neither anchor and cannot contain all C, so is independent. If deleting anchor a, F contains b and a proper subset of C (S cannot contain full C). Choose any c∈C\S. Then F lies in the one-anchor facet {b}∪L∪(C\{c}), which is different from S because it omits a. Hence F has at least two distinct facet extensions, so cannot be free. The same holds deleting b.

Every semispace in the unsatisfiable case has independent, hence convex, complement. This proves S3 via Theorem 2.

Combining both directions yields SAT iff non-S3, an exact many-one polynomial reduction. With the upper bound, non-S3 is NP-complete and S3 coNP-complete in minimal-nonface and general Horn-implication representations. The reduction even restricts all forbidden edges but one to size exactly four. No fixed maximum arity is asserted because |C| grows with formula length.

## 3. Representation and source implications

For an input explicitly listing *all* convex sets, recognition is polynomial in that list size: enumerate the semispaces using direct maximality among listed sets and test membership of complements. This explains why Question 2 requires specifying a succinct encoding. Our representation offers polynomial convex hull evaluation and a short explicit description, meeting the computational regime discussed around source Remark 3 and §4.3.1 concerning implication bases. The source's literal graph class is still open here: graph closure is arity two, and neither the hypergraph input nor its generic graph embedding preserves S3 without additional structure. No such preservation or graph-hardness is claimed.
