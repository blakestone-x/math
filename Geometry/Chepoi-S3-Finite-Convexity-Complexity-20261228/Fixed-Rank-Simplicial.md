# Chepoi Question 2: fixed-rank simplicial convexity recognition is polynomial

Independent internal mathematical audit passed; same-program companion. This is the exact explicit minimal-nonface encoding of the coNP-completeness companion, and not all fixed-arity Horn convexities or graph geodesic convexities.

Primary Victor Chepoi, *Separation axiom S3 for geodesic convexity in graphs*, arXiv:2405.07512v1, https://arxiv.org/html/2405.07512v1 §2.1 Definition2, Example1 and Theorem2 (all semispaces halfspaces iff S3); Q2 asks complexity in finite convexities, with arity2/geodesic convexities distinguished. These classical characterizations are prior. No broad complexity conjecture settlement for arity2 Horn or graphs; the fixed-rank simplicial decision mechanism below is elementary, not a claim of novel general algorithms. Same source program, no separate named result count.

## Theorem
Given a finite vertex set V and explicitly listed hypergraph H of forbidden subsets of size at least two, define the simplicial convexity C=I(H) ∪ {V}, where I(H) is the collection of all sets containing no member of H. Suppose maximum rank r=max_{E∈H}|E| is bounded (take r=0 when H empty). Then recognizing S3 has polynomial runtime in explicit input size for each fixed r. More explicitly, it can be decided with at most |V| |H|^{r+1} candidate tests, each polynomial in the input length (with a separate immediate yes when H empty). No enumeration of exponentially many facets/free faces is needed. This is XP in r, not claimed fixed parameter tractable.

## Exact algorithm
For every attaching point x∈V and every forbidden set E∈H, let Y=E∖{x}. For each y∈Y choose one forbidden edge H_y∈H containing y. Enumerate all such choices (if any y has no incident edge there are no choices). Set
    U = union_{y∈Y} (H_y∖{y}).
Reject S3 iff at least one choice satisfies both:
1. U is disjoint from E∪{x};
2. U is independent, i.e., contains no member of H.
If none does, accept S3. These conditions can be checked directly by scanning explicit subsets, and |Y|≤r ensures the stated bound.

## Proof of exactness
Any failed S3 has a non-halfspace semispace S at some x (source Theorem2), meaning S is inclusion-maximal among convex sets avoiding x and its complement is not convex. S must be independent, since V contains x and is excluded. The complement is not V (which is convex), and since it is nonconvex contains some forbidden E∈H. In particular S∩(E∪{x})=∅. For each y∈E∖{x}, y∉S and y≠x, maximality implies S∪{y} is not convex and hence not independent (it still avoids x). Thus there is a forbidden H_y⊆S∪{y}; because S independent this edge contains y. The enumerated choice gives U⊆S, hence independence and disjointness. Thus every non-S3 instance is rejected.

Conversely, given an enumerated valid U, extend U by greedy addition to a maximal independent S avoiding x. This extension is finite; never add x. For each y∈E∖{x}, the chosen H_y∖{y}⊆U⊆S remains present, so adding y would violate H_y; in fact S cannot contain y at all because it is independent. The attaching point x is excluded by construction. Therefore E⊆V∖S. S is a maximal convex set avoiding x, i.e. a semispace. Because E has size≥2, either Y nonempty and some H_y∖{y} nonempty, so U and S nonempty; or if Y empty then E⊆{x}, impossible. Thus complement is proper, and containing E means it is not independent hence not convex. This semispace is not a halfspace, so S3 fails. The proper-complement check matters because V itself is convex despite containing a forbidden edge.

If H empty, every subset convex and S3 holds. All cases are covered, including E containing x or not, E=V, and isolated vertices. H may list redundant nonminimal forbidden sets; proof does not require antichain.

## Relation to arity and the coNP lower bound
In a simplicial convexity with forbidden-set representation, minimal nonface size bounded by r ensures convex hull rule has arity at most r: any proper nonconvex A contains a forbidden subset E of size≤r, whose hull is V, so the arity test detects A. Thus the unbounded-rank hardness construction (one large edge C) does not extend to this bounded-rank subclass; this algorithm supplies the complementary polynomial regime. This does not address arbitrary implication closure with premises of bounded size or graph intervals, whose closure rules may create nonconvex sets without a single forbidden subset having hull V. No extension of the bound to general arity2 is asserted. Current direct source and conventional prior searches did not identify this exact bounded-rank algorithm; it is a simple consequence of the prior semispace characterization and should be credited accordingly, no essential novelty claim.
