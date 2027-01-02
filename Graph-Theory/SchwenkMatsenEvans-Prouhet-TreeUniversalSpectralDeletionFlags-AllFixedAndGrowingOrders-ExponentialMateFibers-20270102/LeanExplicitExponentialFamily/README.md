# Constructive exponential rooted spectral deletion mate family

This is a deterministic finite consequence of the verified [universal tree deletion flags manuscript](https://github.com/blakestone-x/math/blob/23bafb20961688f39731663e67e01f8f958cfde3/Graph-Theory/SchwenkMatsenEvans-Prouhet-TreeUniversalSpectralDeletionFlags-AllFixedAndGrowingOrders-ExponentialMateFibers-20270102/proof.md) rooted exchange limb, using the exact actual graph context and ordinary deleted-set histogram packages.

`explicit_rooted_exponential_family` asserts, for every k,n≥0, an explicit family indexed by all 2^n binary strings, each a finite rooted tree on the same vertex domain of cardinality
[
(n+1)(2+2^k(1+33(k+1))).
]
All distinct strings yield rooted-nonisomorphic graphs; all graphs have identical ordinary degree-diagonal determinant polynomial deletion histograms at every j≤k. The graph construction is a spine of n two-child attachments, each selecting one of the two verified exchangeable limbs. The initial spine is a new root over a limb, so its order is already larger than a limb. The new root's child of spine size is distinguishable from the bit limb. The count of component types at the root recovers the bit, and inductively identifies the entire spine. Actual graph-isomorphism invariance of literal profile counts, exact vertex cardinality, and actual tree structure are proven. Finite-label histogram equality passes to the ordinary subset and determinant marginals through the previously verified factorial quotient.

This constructs at least 2^n distinct rooted mate types at the stated sizes. It is not an almost-all/typical-tree exponential-fiber theorem, not an assertion that every rooted type stays distinct under forgetting the root, and not a new priority claim about the existence of exponentially large rooted cospectral families.

Pinned Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Reproduce with `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh`; exact dependency manifests and 461 dependency source reports, then 20 matching source/fresh-import reports.
