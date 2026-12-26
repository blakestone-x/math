# Smith–Wang: exact elementary-abelian character-versus-permutation dichotomy

**Post-audit status (December 26, 2026):** Independent mathematical/source cold checks PASSED: [geometry-audit.md](geometry-audit.md), [formal-audit.md](formal-audit.md). Frozen pre-status SHA-256 526c6758bbee4d8ab5e22279acfccff3ced8d33e4e10fc5c9086c1d0a2d43cdf. Historical candidate wording describes pre-audit state. Research priority provisional; no external acceptance or full Lean proof claim. See [priority review](priority-screen.md). Corrected source title to Isomorphism Invariants for Linear Quasigroups.

Status: candidate theorem; independent mathematical and priority reviews required. Companion to the cyclic-group order-strata argument, not a separate claimed resolution of a named conjecture.

## Source and precise scope

J. D. H. Smith and S. G. Wang, "Isomorphism Invariants for Linear Quasigroups", arXiv:1910.09751v1; published article DOI 10.1007/s40863-019-00130-x, author-hosted final version https://jdhsmith.math.iastate.edu/math/IILQ.pdf. The article studies the permutation characters of the induced free-group representations of linear piques. Its cyclic comparison in published Theorem 3.11 is a motivating special family. See the companion cyclic theorem for exact historical preprint/published-version comparison. The following result determines exactly when permutation-character equality suffices for simultaneous permutational similarity on an elementary abelian additive group; not a result about additive-linear isomorphism classes, all finite abelian groups, or general tractability.

## Theorem

For a prime p and integer r >= 0 let V=F_p^r. The following are equivalent:

(a) For every group G, and every pair of homomorphisms rho,sigma:G -> GL(V), equality of ordinary permutation characters of the underlying actions implies existence of a pointed bijection f:V -> V satisfying f(rho(g)x)=sigma(g)f(x) for every g,x.

(b) The same assertion holds just for the free group on two generators.

(c) Either r<=1, or (p,r)=(2,2).

In the failure cases there are explicit pairs of two-generator linear piques with equal characters on all words but no simultaneous permutational similarity, even if the bijection need not preserve zero.

## Proof of positive cases

The implication (a) -> (b) is immediate. If r=0, the set is singleton. If r=1, the action is by scalars in F_p^*. The character value at g is p if g acts identically, and 1 otherwise. Equality therefore gives the same kernel K in G. Every nonzero vector has stabilizer K, and each nonzero orbit is isomorphic as a G-set to G/K, with precisely (p−1)/[G:K] such orbits. Pair the orbits arbitrarily, match representatives, and extend equivariantly. Match zero to zero. (This is the prime-dimensional special case of the cyclic-order-strata argument.)

For (p,r)=(2,2), GL(2,2) acts faithfully as the full permutation group S3 on the three nonzero vectors: the order of GL(2,2) is (4−1)(4−2)=6. The character value 4 distinguishes precisely the kernel, so equal characters give common kernel K. The quotient H=G/K embeds faithfully through each action into S3, with cardinality 1,2,3,or 6. The embeddings, viewed as a pair, are conjugate in S3: if |H|=1 there is nothing to show; if |H|=2 the unique nonidentity generator maps to a transposition in both, and every two transpositions are conjugate. If |H|=3, both images are A3, and the two possible automorphisms of C3 (identity and inversion) are both induced by conjugation in S3. If |H|=6, both images are S3 and the induced automorphism of S3 is inner: it permutes its three transpositions, conjugation gives every permutation of those transpositions, and the transpositions generate S3. Thus the two embeddings are related by one conjugating permutation on the nonzero vectors, extend it by f(0)=0. No assumption that equal kernels by themselves imply arbitrary faithful actions are equivalent was used.

## Proof of negative cases

For any invertible matrix A the matrix A^{-T} is the contragredient operator. The map A -> A^{-T} is a group homomorphism since (AB)^{-T}=A^{-T}B^{-T}. For arbitrary rho define sigma(g)=rho(g)^{-T}. For every g, rank(rho(g)−I)=rank(rho(g)^{-T}−I), by inversion, multiplication by an invertible matrix, and transposition. Therefore their numbers p^{r-rank} of fixed vectors agree, giving equality of characters for every group word, not just the generators. An equivariant bijection would preserve the number of simultaneous fixed vectors of any subgroup, in particular the full two-generator group.

For odd p in dimension 2 take generator matrices
T=[[1,1],[0,1]], D=[[1,0],[0,−1]].
The common fixed space of T,D is span(e1). The common fixed space of T^{-T},D^{-T} is zero: the first fixes x1=0 and the second fixes x2=0. Hence the two actions have p versus 1 simultaneous fixed vectors, although their entire ordinary permutation characters coincide. All dimensions r>2 follow by adjoining the identity on the complementary (r−2)-dimensional space to each generator in both representations. The common fixed dimensions are then r−1 and r−2, so the obstruction persists.

For p=2 in dimension 3 take
T=[[1,1,0],[0,1,0],[0,0,1]], D=diag(1,B), B=[[0,1],[1,1]].
Here B−I is invertible over F2. Both D and D^{-T} fix exactly span(e1); T fixes e1, but T^{-T} maps e1 to e1+e2. Thus the natural common fixed space is span(e1), while the contragredient common fixed space is zero. Their simultaneous fixed counts are 2 and 1. Identity padding extends to all r>=3, with respective common fixed dimensions r−2 and r−3.

These give counterexamples for the free group on two generators and, if desired, the finite image group generated by the two matrices. They are actual linear piques on V by defining x circ y=T x + D y and x star y=T^{-T} x + D^{-T} y (with inverse matrices for the free-generator convention if the two labels so require). Both coefficients invertible ensure quasigroup division and zero is idempotent. The right and left multiplication operators at zero are exactly the designated two matrices. A simultaneous permutation similarity would map their common fixed sets bijectively, which the displayed cardinalities rule out. ∎

## Literature and priority boundary

The natural/contragredient construction is classical; equality of fixed-space dimensions follows directly from elementary matrix rank. The prior 2009 Equatorial Mathematics exposition on permutation actions (https://equatorialmaths.wordpress.com/2009/03/) explicitly discusses inequivalent natural and contragredient actions; no first-discovery claim is made for this mechanism. The precise all-primes/all-ranks elementary-abelian dichotomy with explicit two-generator witnesses and the exceptional four-point positive case is the present source-related application. Conventional indexed searches for Smith–Wang elementary abelian pique permutations and the precise natural/dual classification yielded no exact statement beyond the original paper; negative search is not proof of priority. Live blakestone-x/math exact source ID 1910.09751 had zero hits immediately before this freeze. The previous source gate found a generic claimed solution in Left to Solve PR #58692 (statement), #58705 (proof) and review #182354; its generic hom-count proposal is not this explicit character criterion, and its tractability/source-fit issue must not be conflated with this theorem. Direct aiXiv was unavailable (HTTP 403), no alternate route used. Do not describe the result as a new resolution of the general quasigroup isomorphism problem, nor as first-priority settled. 

Mathematical scope is finite elementary abelian additive groups; the positive conclusion is pointed G-set equivalence, not linear conjugacy. Negative witnesses have unequal full-subgroup marks despite equal cyclic-subgroup marks. This suggests the exact information loss of character-based tests in this module family, and is not a claim that general Burnside marks are newly invented.
