# Verification

The exact analytic proofs consist of a coset separation criterion for rectangular shear families, a linear construction in every positive flag case, necessity for arbitrary nonlinear mappings in the negative flags, a reduction from every linear pairwise-annihilating family to its combined image/common kernel rectangle, a product count for full shear families, and a cyclic regular-module argument plus explicit linear witness for the additional d=4 commuting involutory subgroups. Regular-representation induction and tensor closure are direct block-triangular constructions.

## Actual exact supplementary executions (V8)

- `rectangular-shear-common-scm-exact-small-nonlinear-census-and-full-count-checker.js`: enumerated all 403,234 permutations on the small spaces F2^d (d=0..3) and F3^d (d=0..2), making 7,778 exact comparisons of the direct shear tests against the nonlinear partition criterion. All predicted positive/negative cases agreed. On F2^4 with a two-dimensional full shear flag, constructed all 32,768 maps predicted by the product formula and verified 8,388,608 shear output values.
- `pairwise-annihilating-linear-families-exhaustive-small-nonlinear-compatibility-checker.js`: generated all pairwise-annihilating linear subspaces for F2^1, F2^2, F2^3, F3^1 and F3^2 (respectively 1, 4, 36, 1 and 5 families), then tested all additive SCM permutations as needed. Positive family counts 0, 1, 22, 0 and 1; negative counts 1, 3, 14, 1 and 4. 8,082 exact SCM/family trial comparisons passed.
- `binary-all-commuting-involution-subgroups-dim-at-most-four-exhaustive-linear-checker.js`: exhaustive enumeration of all labeled commuting involutory subgroups in GL_d(F2) for d=1..4; counts 1, 4, 36, 2,656. Exact simultaneous linear compatibility by bitset intersection of all invertible B satisfying B+α invertible for each group member; positive counts 0, 1, 22, 2,521 and negatives 1, 3, 14, 135. In d=4 the non-pairwise-annihilating cases are 420 positive order-four subgroups and 105 negative order-eight subgroups; all other cases obey the shear criterion. 80 direct checks of the explicit regular base outputs also passed.

The enumeration of linear maps is a diagnostic only; nonlinear negative cases are established by the exact analytic coset/orbit arguments. Counts of subgroups are actual labeled subgroups, not isomorphism or conjugacy classes. No proof assistant certification is asserted. Counts are reported separately and not inflated by adding overlapping diagnostics.
## Independent review and exact Python replay

Two nonauthors independently reviewed the complete analytic proof, including all-rectangular finite-field cases, nonlinear partition/count, pairwise-annihilating subspace reduction (one-dimensional image/quotient necessarily full rectangle), the d≤4 orbit and regular-module classification, explicit regular base and tensor closure. Both passed.

A separate reviewer independently implemented and executed two Python checkers, both exit 0:

- `rectangular-shear-independent-python-nonlinear-count-and-annihilating-subspace-checker.py`: 403,234 small permutation cases and 7,778 flag comparisons; all 32,768 full-shear maps and 8,388,608 output values; additionally 451 pairwise-annihilating subspaces (8 bad full rectangles and 443 positive cases), 3,311 exact linear tests. All agreed.
- `binary-commuting-involutory-subgroups-dim4-regular-tensor-independent-python-checker.py`: all 2,656 d4 labeled subgroups independently classified, 2,521 positive and 135 negative; an independent exact nonlinear DFS checked all 105 non-pairwise-annihilating negative order-eight subgroups, finding no permutation (45 cases with 112 nodes, 60 with 92 nodes). Regular representations r=2..8 yielded 508 exact rank tests; tensor closure 640 tests. All passed.

These independent executions supplement the complete proofs and are not added to earlier counts as unique evidence.
