# Five double cosets: generic collision criterion and integral witness

This Lean module verifies the actual generic finite-group collision criterion and the characteristic-at-least-five integral matrix witness used in the resolution of Elsholtz Question 9.8 (arXiv:2611.12776v1, §9). It also verifies the core rank-one corner-product algebra used in the rational-function proof for Suzuki and small characteristic. It does not formalize finite simple group classification, the subgroup theorem, Laurent-degree analysis, field specialization or the full simple-group theorem.

## Generic group theorem

For any group G (not necessarily finite), elements a,b with common finite order r, and five arbitrary representative elements R(i), `FiveCosets.word` is the literal product a^u R(i) b^v with u,v ranging over Fin r. The definition `ReducedChecks` requires every equality a^u R(i)b^v=R(j) with i≤j to have i=j and u=v=0. The following are proved from that precise condition:

* `residue_pow`, `residue_eq_zero`, `collision_reduce`: translate arbitrary word collisions into reduced representative-vs-word collisions by modular subtraction, with the exact group multiplication and cancellation.
* `wordsInjective`, `fullCosets`, `allWordsCard`: actual injection of the 5r² words, five disjoint finite double-coset sets (defined by explicit finite image), each cardinal r², and total cardinal 5r².
* `checkIndicesSufficient`: only the indexed checks i<j and i=j with at least one nonzero exponent are needed. The exact finite counts are 130 for r=3 and 370 for r=5; these match the source's reduced collision count.
* `embeddingPreserves`: any injective group homomorphism preserves the actual word injection. The identification of the word sets with subgroup double cosets follows from common order, and the finite-simple-subgroup classification and source GMR construction remain prose.
* `suzukiBound`: the root-count inequality 2960(2^(14+k)+1) < 2^(27+2k)-1, all natural k, i.e. every odd m≥27, is formally proved by induction.

## Actual characteristic ≥5 integral matrices

The source's integer matrices A=(0,-1;1,-1) and B=(-1,-1;1,0) are explicitly defined as four-entry blocks. The source's exact five representatives I, BA, BA², B²A, B²A² and all 45 words are computed from these, not substituted from a table. The six minor absolute-value gcd for each distinct pair divides 24 (the source's exact gcd list is stronger than necessary, but the divisibility version suffices). Ordinary kernel `decide` checks all pairs, without native evaluation or external oracle.

* `gcd_divides_of_prop` proves for arbitrary field F with characteristic p that proportional evaluated matrices force p to divide the six-minor gcd.
* `projectiveDistinct` establishes nonproportionality for arbitrary field characteristic p prime≥5, using exact prime divisibility arithmetic.
* `matrix_mul`, `matrix_word`, `matrix_cubes`, `word_matrix_det`, `actualWordsCertificate`, `nonScalarPowers` transport the four-entry computations to actual Mathlib 2×2 matrices. All 45 actual matrix words have determinant one and no pair is scalar-proportional over the arbitrary field. The two generator cubes are identity and each nonzero power modulo three is not scalar. Thus the matrix-level construction for characteristic≥5 is kernel checked. Passage to the projective quotient and embedding PSL2(F_p) in PSL2(F_q) are standard prose consequences, not formalized quotient definitions here.

## Generic corner-product algebra

`FiveCosetsLeading.sandwich_corner` proves E_ij M E_ij = M_ji E_ij for the actual matrix unit over arbitrary finite index types and fields. `coreProduct_eq` proves the arbitrary finite alternating product with those corner matrices equals the product of the intervening M_ji times E_ij. `coreProduct_nonzero` and `endpointProduct_nonzero` show the result is nonzero when all factors M_ji are nonzero, including multiplication by endpoints with explicit one-sided inverses. This is the exact algebra underlying the highest Laurent coefficient in the paper. The Laurent polynomial degree calculation, free-product normal-form theorem, field root bounds and remaining characteristic-2/3 and Suzuki finite certificates remain prose/computational evidence.

## Verification

43 actual theorem declarations compile with no errors or warnings using Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Standard or fewer axioms only, including one theorem with no axioms. No `sorry`, `admit`, `native_decide`, or project-specific axioms. Author verification via stdin. The included independent importer and portable build script require pinned dependencies and perform a fresh separate-module build before release. This is partial formal verification overall, even though the characteristic≥5 matrix certificate and generic group reduction are fully checked as stated.
