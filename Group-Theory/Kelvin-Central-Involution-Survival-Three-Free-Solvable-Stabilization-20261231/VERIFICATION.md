# Verification

## Analytic review
Two nonauthors independently checked the surviving-central-involution lemma and all-three-free-solvable stabilization proof in full. The independent checks covered the free quotient involution, equivariant section, unique input representation, output pairing, cancellation of both central involutions in both strong products, arbitrary section carries, twisted normal abelian (P_2) lift, elementary (p\ge5) column induction, the binary rank (\ge3) prior, and exclusion of irreducible binary rank two chief factors in the three-free solvable setting. The weak two-sheet factor criterion was checked by independent reconstruction of the selector partition and right-translation outputs. The root reviewer supplied two editorial corrections: credit Akhtar–Charboneau–Gagola 2025 Theorem 3.5 for the entire two-group product subcase; and clarify that odd abelian index-two extensions split even if a chosen section has a nonzero carry. Both are incorporated.

## Actual exact supplementary checks

All author scripts ran in V8 JavaScript with exact integers and finite sets.

- `central-two-extension-nonsplit-exact-checker.js`: 32 central-lift fixtures, 10,008 quotient permutation outputs and 20,016 lifted permutation outputs; all passed. Includes nonsplit cyclic, dihedral and quaternion central covers, and mixed dicyclic cases with surviving central involution. Also checks section equivariance and unique input representation.
- `central-involution-weak-two-sheet-raw-exact-checker.js`: 65 weak factors and three base SCMs, 195 direct products; 20,250 weak checks and 2,997,000 lifted output checks passed. Factors include (D_8,Q_8), and 63 cases with odd abelian index-two subgroups, diagonal/swap involutions and fixed section carries. These odd-order kernel extensions are split; carries test section dependence rather than nonsplit group structure.
- `central-involution-cyclic-factor-direct-permutation-checker.js`: 360 direct-product cases with base elementary abelian binary groups (rank 2 through 8) and nonabelian dihedral groups of orders 36 and 108, and even cyclic factor orders at most 120 prime to three; 4,694,400 exact permutation output checks passed.

The finite baseline SCM arrays used in two scripts were taken from previously verified ordinary-dihedral certificates and are tested by the given product formulas. Counts are reported separately; no aggregate distinct-test count is asserted. These checks are reproducible diagnostics, not a proof assistant certification.

The manuscript is restricted to the stated hypotheses. The all-prime finite-abelian simultaneous mapping classification and the previously established direct product of two nontrivial finite 2-groups are credited prior results, not part of the novelty claim.

The second independent reviewer also executed three genuine nonsplit central-cover examples, checking 144 outputs exactly, and independently reconstructed and checked weak-factor examples. Author script replay agreed. These are supplementary independent diagnostics; their proof receipt does not rely on the author tests.

Root compiled twice and visually inspected all six pages; SHA-256 `bcd02f9d7a415c2d1b4d09ba9a9940c5c427cb7177ca8a7fd42c20f7ec1e15a4`. Root actually reran all three supplied exact checkers, terminal counts agree. Two nonauthor independent reviews and prior attributions confirmed.
