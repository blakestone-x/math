# Pure cubic Mahler: finite Farey count and density transfer

Supplement to the exact 14-declaration CubicFarey module and original pure cubic spectrum manuscript d1d852cd2398600ff52d85651346b4651db47391, Section 3. Four additional theorems establish the complete deterministic finite counting argument.

* `interval_fiber_count`: all coprime natural denominator/numerator pairs with denominator in [B,2B] within the cubed-rational interval for a fixed positive index pair have cardinality at most 1+216 BJ/(n√n). Reuses the exact QuarticStrip reduced-fraction spacing theorem.
* `witness_interval_count`: if every pair in any Finset of reduced fractions has a possible m,n witness with 1≤m≤2nJ/B, 0<n≤J² and the cubed interval bound from CubicFarey, then cardinality is at most 2J⁵/B+864J³. Actual nested Finset biUnion and floor indexing provide the finite union bound; the sum of 1/√n uses the prior exact telescoping theorem.
* `actual_bad_count`: for every eligible Finset of coprime natural pairs (b,h) in the near-balanced rectangle, if each pair admits a nonconstant integer triple of literal real/complex height H<BJ²/100000, the same bound holds. It directly invokes the actual CubicFarey witness construction.
* `positive_proportion`: if an eligible finite set has size≥κBJ, κ>0, and J²/B≤κ/2000, it contains a subset of size≥κBJ/2 in which every literal nonconstant integer triple has H≥BJ²/100000. Combined with CubicFarey.exists_upper this is the finite deterministic near-balanced mechanism; no unproved numerical lemma is embedded. Arithmetic constants are intentionally explicit and conservative.

The positive density of eligible squarefree/coprime pairs, number-field integral basis and primitivity bridge, discriminant formulas, asymptotic spectrum, and unbalanced regime remain paper arguments, not claims of Lean verification.

## Build
The exact CubicFarey.lean and CheckCubicFarey.lean of the previous 14-declaration package remain unchanged. Set QUARTIC_STRIP_LEAN to the published exact QuarticStrip.lean (SHA b1d6aa9335bf95e17fab1402aa27d9947d74fc8c916c3a0db90d7e7e0be0a3be, parent quartic paper b581776b8739b4c8f2909c526d86a14d66abab72). Set MATHLIB_ROOT and LEAN_BIN as in the previous package. Run the integrated build script alongside the two CubicFarey and two CubicCount files. It checks exact inputs, compiles the prior module and both new modules, compares source/importer reports for all 18 declarations and audits axiom names. Author used a combined in-memory source run for the additional four; independent named-module replay is a separate verification.
