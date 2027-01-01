# The inverse semigroups of compatible orders over the binary field: exact isomorphism classes

Blake Stone — January 1, 2027

## 1. Problem, prior classification and theorem

Peter J. Cameron's *Combinatorics of inverse semigroups*, [lecture notes, printed p. 5](https://webspace.maths.qmul.ac.uk/p.j.cameron/csgnotes/invsemi.pdf), Problem following Theorem 5 and preceding Theorem 6, asks both how many compatible total orders exist on V(n,q) and how many inequivalent inverse semigroups they give. The order question is additionally recorded on the author's [open-problem list H88](https://cameroncounts.github.io/web/QM/oldprob.html).

The binary order question is **already solved** by Carptopus, *Compatible orderings of binary vector spaces*, v0.1-beta, 31 August 2026, [DOI 10.5281/zenodo.22193534](https://doi.org/10.5281/zenodo.22193534); actual [repository and proof](https://github.com/Carptopus/MathExplore-Notes/tree/master/research/binary-compatible-orderings). Their Theorem classifies all binary orders, with exact four-dimensional exhaustive search and propagation through a complete flag. We use their result explicitly, make no new order-counting claim, and address Cameron's second enumeration question. The actual prior manuscript (353 lines of TeX) discusses inverse semigroups only as motivation and in its bibliography; it does not enumerate the semigroups. We do not treat q>2.

Let V=F₂ⁿ. A total order is compatible if the unique increasing bijection between any two equal-dimensional subspaces is linear. Its associated inverse semigroup M consists of all increasing linear partial isomorphisms between subspaces of V. Our result is:

**Theorem.** The number of abstract isomorphism classes of the inverse semigroups M associated with compatible orders on F₂ⁿ is 12 if n=3 and one in every other dimension n≥0. Moreover abstract isomorphism is exactly linear conjugacy of the associated semigroups.

We recall the specific prior order theorem needed. In dimension n>0 compatible orders place zero at one endpoint (as every line has just one nonzero point). For n≤3 every such order is compatible, since all permutations of the three nonzero elements of a 2-dimensional space are linear, and the only subspace of dimension 3 in dimension 3 is the whole space. For n≥4 Carptopus's theorem gives exactly eight GL-orbits, four with zero first. Representatives with zero first are the ordinary ascending binary numerical order A, the order A' obtained by reversing the elements within successive highest-set-bit blocks [2ʰ,2ʰ⁺¹), and the respective reversals of their nonzero portions. Moving zero to the other endpoint gives the remaining four orbits.

Moving zero and reversing the nonzero portion each preserves M because all linear maps fix zero. For A and A', their semigroups also coincide: a subspace of dimension k, with its reduced echelon basis using highest nonzero pivot coordinates, inherits successive nonzero-rank blocks of lengths 1,2,...,2^{k−1}. The highest coordinate of a combination is precisely its highest nonzero active pivot. So the permutation of inherited ordered nonzero ranks from A to A' reverses exactly those dyadic blocks, identically for every subspace of the same dimension. Consequently the unique increasing rank bijection from U to W is the same for A and for A' at every dimension. This is consistent with the explicit proof of Carptopus's order theorem, which already describes these rank bijections.

We now prove the assertion about abstract semigroup classes, independently of any computer calculation except the finite dimension-three count.

## 2. Recovering the geometric action from the inverse semigroup

An increasing linear partial isomorphism is a linear isomorphism between two subspaces. Its inverse and every restriction to a subspace are again increasing; the domain of a composition is a subspace. Thus these maps form an inverse semigroup. Its idempotents are precisely the identities 1_U of all subspaces U; their product is 1_{U∩W}. The abstract semigroup determines the subspace lattice, via the partial order on idempotents e≤f iff ef=e.

An abstract isomorphism between two such semigroups induces an automorphism of this lattice. Every lattice automorphism here is induced by a unique linear bijection g: V→V: for each nonzero x, the target line of ⟨x⟩ defines its unique nonzero point g(x); set g(0)=0. For distinct nonzero x,y their join has exactly three lines, and comparison of the third line gives g(x+y)=g(x)+g(y). Additivity for identical or zero x,y is automatic in characteristic two. This includes dimensions zero and one.

Conjugate the target semigroup back by g. The resulting isomorphism fixes each idempotent. Inverse semigroup operations recover the inverse f^{-1} algebraically, as the unique inverse in the usual two inverse identities, and hence recover the domain f^{-1}f and range ff^{-1}. For every nonzero x in the domain the element f1_{⟨x⟩}f^{-1} is the identity of ⟨f(x)⟩. It too is fixed. Thus the image of f under this idempotent-fixing isomorphism sends each nonzero x to f(x) and fixes zero. It equals f. This proves that every abstract semigroup isomorphism comes from GL conjugation; the converse is immediate.

For n≥4 all eight order classes have conjugate semigroups by Carptopus's classification and the rank permutations in Section 1. For n≤2 every order with zero first lies in one GL orbit, since all permutations of the nonzero points in dimension two are linear; the assertion for n≤1 is immediate. It remains to classify dimension 3 exactly.

## 3. Dimension three: exact semigroup classes

The full compatible orders with zero first have 7!/|GL(3,2)|=30 possible normalized forms (30 GL orbits, each of size |GL(3,2)|). For two compatible orders A,B on the same vector space, their semigroups agree iff at each dimension the rank permutation relating A and B restrictions to a subspace is identical for all subspaces of that dimension. This follows by comparing the unique map between each two subspaces: it must identify matching ranks in both orders. In dimension three only dimension 2 matters, because the nonzero rank on each 1-space is unique and there is just one 3-space.

Fix a nonzero order A. There are seven triples {x,y,x+y} (the Fano lines). Each pair of distinct nonzero points lies on exactly one triple. Try each of the six permutations τ of three ranks: change the rank order on every triple by τ. This prescribes exactly one comparison for each pair, thus a tournament. A tournament on seven vertices arises from a total order iff its indegrees are distinct and are exactly 0,...,6. The forward direction is direct; for the converse the vertex of indegree zero must precede every other vertex, and deleting it decreases all remaining indegrees by one; induction finishes. Normalize each successful order and collect its type. By Section 2, these types are exactly the semigroup isomorphism class of A: any other type with a conjugate semigroup can be pulled back by the conjugating linear map to an order with the same semigroup as A, and hence has one of the six uniform rank permutations.

The certificate enumerates all 7! nonzero orders and normalizes them to the 30 types. The exact twelve classes, classified by the six tests above, are

- 1234567, 1234576, 1247563, 1247653
- 1234657, 1234756, 1247365, 1247635
- 1234675, 1234765, 1247356, 1247536
- 1243567, 1246753
- 1243576, 1245763
- 1243657, 1246735
- 1243675, 1245736
- 1243756, 1243765
- 1245367, 1246573
- 1245376, 1245673
- 1245637, 1246375
- 1246357, 1246537

Each string is the list of coordinate integers in the greedy-normalized order, not a decimal integer encoding of a vector. The classes are 3 classes of size 4 and 9 of size 2, accounting for 30 types. For every listed class the certificate also verifies equality of the computed class sets starting at every member. This exhaustive count completes both binary enumeration problems.

## Source and verification scope

Carptopus's August 31, 2026 order classification is the explicit prior input, not a new theorem. The exact finite supplement Cameron-CompatibleBinaryInverseSemigroups-ExactDimensionThreeCertificate.js enumerates only the outstanding semigroup classes in dimension three and verifies all twelve. Current targeted searches for compatible ordering and inverse semigroup classification on finite binary vector spaces found this prior order theorem, not a semigroup isomorphism count; raw WRS14,045/AIRR5,212, and full own-tree gate at 40fa8ba145a44c09c0e30c437376248383bdb135 (87,088 paths) found no matching semigroup count. Scoped negative search, not an absolute novelty assertion. Two independent internal cold mathematical reviews completed successfully, including a separate exact replay of the dimension-three checker. No claim beyond the binary field.
