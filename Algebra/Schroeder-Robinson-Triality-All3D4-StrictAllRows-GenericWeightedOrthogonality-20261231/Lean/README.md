# Triality weighted-row positivity: formal proof core

The three Lean modules prove the weighted finite-sum argument and exact polynomial/finite arithmetic in the rank-one and triality `^3D_4(q)` companion to Schroeder–Robinson's local-conjugating-character problem. They also give an actual conditional transfer from the typed class counts and character values to strict filtered row positivity.

- **WeightedRows.lean**: general weighted Cauchy–Schwarz over finite sets, strict loss from the nonzero identity term in the normalized row norm, arbitrary exceptional sets, negative-subtotal lower bound, inversion-stable reality, exact finite fiber/cardinality grouping. The triality arithmetic includes all 58 high-row polynomial inequalities (27 even, 31 odd), two literal class-length/count/centralizer lists, exact class mass and class number, every length–centralizer product, both exact centralizer mass polynomials, low-row margins, and the q=2 exceptional row6 margin. The two odd tables share these polynomial data.
- **WeightedTransfer.lean**: applies those results to actual finite class sets with a typed class map, explicit centralizer/count and row-value hypotheses, or an explicit finite list of admissible degree/top-value pairs. Separate conditional theorems handle the two high-row families, even row6 with q≥3, low row2, even q=2 row6, and the trivial row.

- **RankOneRows.lean**: checks the explicit Suzuki centralizer sum and all nontrivial degree minima; the small Ree centralizer and all degree bounds; the large Ree cyclotomic factor identities/bounds and strict high/low degree domination. These feed actual arbitrary finite-row positivity theorems with the stated degree/mass hypotheses. The smallest Ree3 field-extension arithmetic checks the degree7 orthogonality system, complete outer sign branches and exact divisor-closure inequalities for linear, Steinberg and cuspidal rows. The finite group/table constructions, and the large Ree complete degree and centralizer bounds supplied by primary sources, remain in the companion papers.

Published companion mathematical proofs: Suzuki and small Ree, and [large Ree](https://github.com/blakestone-x/math/commit/caf82807); exact source note titles: *AllCharacterRows-IdentityDominance-WeightedCentralizerOrthogonality*, *SmallRee3-FullFieldExtension-AllOrderFilteredRows-ExactFiniteCertificate*, and *LargeRee-AllRows-ThreeLowDegreeExceptions-WeightedOrthogonality*. The triality arithmetic and rank-one formal components share the same generic finite weighted-row argument.

No character table classification, existence/representation theory, Schur orthogonality theorem, field parameter classification or Galois integrality is formalized here. Instead the exact normalized row norm and the relevant classical table data are explicit mathematical hypotheses; the manuscript supplies the source citations and coverage of those hypotheses. The strict result for inverse-stable class selections and the supernatural-filter consequence retain their manuscript scope.

## Reproduction

Lean 4.30.0-rc1 (commit `714601baf118066cbf3f282361339c6d06665b2a`) and Mathlib commit `a090f46da78e9af11fee348cd7ee47bf8dd219d2`; use a built checkout and its Lake dependencies.

`MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh`

Each source module includes exact axiom reports and has a distinct independently importing checker. The builder uses a temporary build directory and checks all six SHA256 digests, 126 matching source/import reports, and standard axioms only. It does not update dependencies or access the network. All 126 source declarations and 126 fresh-import reports independently replayed by root, with matching logs and standard axioms only.
