# Verification and scope

Both the normal-form/rank-one length theorem and residual splitting/strong-system theorem passed two independent internal analytic audits (root and independent worker). The independent worker additionally enumerated all binary operator subspaces by span closure, tested reflexivity pointwise, rank-one span reflexivity, exact rank-one lengths by shortest paths, and regular-domain sharp identities from their definitions.

| Output dimension | All subspaces | Reflexive | Strong regular systems | Reflexive nongenerated | Exact lengths checked |
|---:|---:|---:|---:|---:|---:|
|1|5|5|5|0|11|
|2|67|50|44|6|209|
|3|2825|1090|754|336|7789|
|Total|2897|1145|803|342|8009|

Run `node independent_binary_checker.js`. The exact census is corroboration, not the basis of unrestricted claims; finite-field threshold q+3 is proved analytically. No Lean formalization asserted.

Independent checks: all projective directions (including F2), direct sum modulo W, shear compatibility at each exceptional line, rank-one-free residual evaluation injectivity, strong regular-system identity and sharp constructions. The source's distinction between a regular-system property and classical strongly reflexive operator spaces is retained.

Prior source checked directly: arXiv:2612.48372v1, Lemma5.7/5.8, Theorem5.2/5.10/5.16, Corollary5.11/5.17, Example5.18. Canonical prior manuscript in Functional-Analysis/BracicGomesOliveira-StrongRegularSystems-BothSidesNotRankOneGeneration-20261231 checked directly. Rolling 90-day and older searches did not identify the exact low-input theorem; this is a provisional negative search, not a priority guarantee. External review pending.