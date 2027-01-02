# Exact first collision order for connected regular cographs

Blake Stone — January 2, 2027.

## Statement

Among connected regular cographs, the least order at which two nonisomorphic graphs share their adjacency spectrum is 48. At order 48, precisely six spectral equivalence classes contain more than one such graph, and each contains exactly two. Their respective degrees are 26,27,28,31,32,33. This is an exact finite determination, with a reproducible exhaustive enumeration and an independent complement-based enumeration. It applies among connected regular cographs, not among all possible adjacency-cospectral graphs. The earlier explicit 48-vertex pair of degree33 appeared in [P]. The present calculation determines its minimal order within the stated class, and all collisions at that order.

## Exact enumeration recurrence

A nonempty cograph has a unique reduced cotree up to permutations of siblings: the leaves are single vertices, union nodes and join nodes alternate, and each internal node has at least two children. Equivalently, every disconnected cograph decomposes uniquely into the multiset of its connected components, and every connected nonsingleton cograph decomposes uniquely as a complete join of at least two disconnected cographs or singleton vertices. The second decomposition follows by taking the connected components of its complement. These two recursions establish uniqueness and completeness without naming vertices.

Let C(n) and D(n) list the connected and disconnected unlabelled regular cographs, respectively. Retain **one individual entry for each cotree**, not one for each distinct spectrum. An entry stores its order, integer degree and entire sorted adjacency eigenvalue multiset, together with a canonical recursive tree descriptor. The base is C(1)={v}, with degree0 and spectrum {0}. D(1) is empty.

For D(n), enumerate multisets of at least two children from the earlier connected lists, all of a common degree d, whose orders add to n. Every such union is regular of degree d and its spectrum is the multiset union of the child spectra. Conversely a regular disconnected cograph has regular connected components of the same degree. Each child order is at least d+1, hence d satisfies 2(d+1)≤n, and no child order exceeds n−d−1. The reduced cotree is unique, so a nondecreasing list of child indices enumerates every graph exactly once.

For C(n), n≥2, enumerate multisets of at least two children from the earlier disconnected lists together with the singleton v. If the child i has order n_i and degree d_i, every vertex in it has degree d_i+n−n_i in the full join. Thus precisely the regular joins are obtained when the positive integers c=n_i−d_i (the codegrees) are all identical. The resulting degree is n−c. Each child order is at least c, so 2c≤n and every child order is at most n−c. Conversely if a regular connected nonsingleton cograph has its canonical join decomposition, each child must be internally regular and must have that common codegree. Hence the described generation is exhaustive and duplicate-free.

The adjacency matrix of the join preserves the subspace of vectors of sum zero within any one child and acts there by that child's adjacency matrix. On the normalized child-constant vectors its matrix has diagonal d_i=n_i−c and off-diagonal entries √(n_i n_j), that is, vv^T−cI for v_i=√n_i. Its spectrum is n−c once and −c with multiplicity equal to the number of children minus one. Remove exactly one copy of d_i from each child spectrum and take the multiset union of the residual lists and these child-constant eigenvalues. This rule is valid also for a disconnected child, whose regular degree can appear with multiplicity larger than one. Iterating from the singleton yields integer spectra exactly; no numerical spectral computations are used.

At stage n all children are strictly smaller, so the recurrence is well-founded and can be evaluated in increasing n. Group each C(n) by the full sorted spectrum, retaining every distinct descriptor in every bucket. Since degree d is the largest adjacency eigenvalue of a d-regular graph (the constant vector realizes it, and the row-sum bound is d), no bucket combines distinct degrees.

## Finite result and independent checks

The attached executable JavaScript `RegularCographMinimumCospectralOrder-DirectCotreeCheck-20270102.js` directly implements this recurrence with integer arithmetic on eigenvalues and recursive multisets of canonical child indices. Its full output gives the counts by order, all six spectra at order48, and both reduced tree descriptors in each collision. It asserts the three aggregate quantities and verifies that all nontrivial buckets have precisely order48 and size2. The largest integer used for counts or indices is far below the exact integer range of JavaScript; all numeric arithmetic is exact.

Connected regular counts for orders 1 through 48:
```
1, 1, 1, 2, 1, 3, 2, 4, 2, 5, 3, 9, 4, 8, 6, 13, 6, 16, 10, 21, 13, 26, 16, 40, 21, 42, 28, 57, 33, 69, 45, 92, 60, 116, 81, 166, 102, 195, 131, 256, 158, 315, 209, 408, 277, 512, 360, 691
```
The total through order47 is 3946, with no nontrivial spectral buckets. At order48 there are 691 classes. The following table records each colliding spectrum as eigenvalue:multiplicity.

| Degree | Spectrum | Bucket size |
|---:|---|---:|
| 33 | -15:1, -3:10, -1:12, 0:16, 1:6, 9:2, 33:1 | 2 |
| 32 | -16:1, -4:6, -1:16, 0:18, 2:4, 8:2, 32:1 | 2 |
| 31 | -17:1, -5:4, -2:2, -1:16, 0:12, 1:8, 2:2, 7:2, 31:1 | 2 |
| 28 | -20:1, -3:2, -2:8, -1:12, 0:16, 1:2, 4:6, 28:1 | 2 |
| 27 | -21:1, -3:4, -1:18, 0:16, 3:8, 27:1 | 2 |
| 26 | -22:1, -2:6, -1:16, 0:12, 2:12, 26:1 | 2 |

As an independent enumeration, one can generate only connected regular cographs (plus the singleton), using complements. For order n, enumerate multisets of at least two earlier connected regular graphs of equal degree d summing to n, with 2(d+1)≤n. The current disconnected union has spectrum given by concatenation. Remove one copy of d, replace all remaining eigenvalues x by −1−x, and insert n−1−d. This is the complement adjacency spectrum: the all-ones line has the new degree and its orthogonal complement transforms by −I−A. Complementing these disconnected regular cographs gives every connected regular cograph exactly once. This is a different recurrence from the alternating union/join codegree rule and independently checks completeness and spectral computations without using the join formula. Its exact implementation independently reproduced all 3946 pre-48 classes, all 691 order48 classes, and exactly the six collision buckets. No output is inferred from rounded eigenvalues. The independent complement recurrence and the direct cotree recurrence both pass.

For connected regular cographs, degree is also determined by the Laplacian and signless Laplacian trace; these two matrices equal dI−A and dI+A, respectively. Thus the same minimum and six buckets apply to either of those spectra, and to their simultaneous adjacency/Laplacian/signless-Laplacian spectra. At order48 each of the adjacency-cospectral pairs is also simultaneously cospectral for the remaining standard matrices: connected cographs have diameter at most two, and these degrees are below 47, so there are no universal vertices. Each matrix is an affine combination of I,A,J (distance-type transmission is constant). The identical regular degree and adjacency spectrum determine the entire spectrum of every such combination by separating the constant line. In particular the computed minimum is also the exact minimum for simultaneous eight-matrix cospectrality among connected regular cographs.

This proof is a finite exact enumeration, not an analytic exclusion theorem for arbitrary n or a Lean-formalized enumeration. Its correctness rests on the canonical cotree recurrence and integer spectral identities; the program independently executes them for the specified bounded range.

[P] Stone, *Regular cograph spectral determination: simultaneous eight-matrix exponential mate fibers*, immutable manuscript 127e0efc45e0e7a0c034e787cded5ea4f8631090, Graph-Theory/AllemChenTura-WangHuang-MannaMandalTura-RegularCographSpectralDetermination-Negative-SimultaneousEightMatrixExponentialMateFibers-20270102. This is the antecedent 48-vertex example, not a new first counterexample claim.

## Complement pairs and exact audit receipt

The complement involution bijects connected nonsingleton regular cographs with disconnected regular cographs and preserves spectral equivalence inside each degree, by the displayed complement formula. Thus the disconnected class has the same first collision order, with six size-two buckets at respective degrees (47-d), namely 14,15,16,19,20,21. A connected regular graph has its degree as an adjacency eigenvalue with multiplicity one; for a disconnected regular graph that multiplicity is its number of components, as follows from the Laplacian kernel. Hence no connected/disconnected regular pair is adjacency-cospectral. This also excludes cross-connectivity regular collisions for L and Q because their spectra determine degree and hence adjacency spectrum. These statements do not claim any additional exclusion among irregular graphs.

The independent complement enumeration was first proposed by an internal research follow-up and replayed as `RegularCographMinimumCospectralOrder-ComplementCheck-20270102.js` (945 bytes): PASS 3946,691 and exact buckets [48,14,33,2],[48,15,32,2],[48,16,31,2],[48,19,28,2],[48,20,27,2],[48,21,26,2]. The separately implemented direct cotree checker (1606 bytes) passed all counts and the six explicit spectra above. The director independently implemented and reran the complement algorithm in Python (1509 bytes, immutable Git blob hash 64c827fc63d284dc7cf5aa7ea44fdc1e0750584c) with matching counts and bucket sizes, and cold reconstructed the complete 8413-byte mathematical appendix covering canonical recurrence, spectral restriction and the scope of the minimum. No mathematical gap was found. The finite classification and checker are independently reproducible; no external priority or Lean lower-bound claim is made.
