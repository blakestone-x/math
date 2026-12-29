# Universal half-ball chromatic comparison, sharp factor three, and all fixed-rational-radius complexity transition

**Status:** complete scoped theorems answering source §3.3 comparison/approximation/complexity questions, dual hard mathematical audits of each. [Actual grid and subdivision arithmetic Lean-verified](Lean/RadiusGrid/README.md). No external review, priority provisional.

[PDF](manuscript.pdf) · [Source](manuscript.tex) · [Audit](AUDIT.md)

For every nontrivial connected unit-edge simple graph, ordinary χ and half-ball chromatic χ_half obey χ/3≤χ_half≤χ; every finite cover gives a proper graph coloring with at most three times its colors. Factor3 is sharp in supremum via a constructed palette gadget and matroid-union core. Variable-c decision is NP-complete with polynomial-bit rational certificates for exact continuum coverage and strict disjointness, and inherits n^{1−ε} approximation hardness in original vertex count. Exact Zuckerman fractional yes gap converted by logarithmic set-cover rounding, absorbed in exponent slack. For every fixed real radius r<1/2, the chromatic number is exactly2 for connected edge-bearing graphs; for fixed rational r≥1/2 the decision is NP-complete, with n^{1−ε} inapproximability when .5≤r<1 and n^{1/2−ε} after polynomial subdivision for larger radii. No optimal larger-radius exponent, fixed-c complexity, or variable-radius claim. Grigoriev–Faulkner arXiv2501.14554v2 §3.3 explicitly asks comparison and approximation. Source ordinary coloring upper, Edmonds matroid union and Zuckerman hardness are prior; Faulkner 2018 MSc thesis cited by source not accessible in full.

Six pages visually checked. SHA-256 source 4bc4e095e1551ed96f53ef7bf80332080e82a445b9bff358d8c8200977e59dd7; PDF 17c8590cac36c84b07edf86b233c8e5547133b80360de9f0d9149e750cdfc9da.

**Sharper explicit example family:** [χ_half=c and χ=3c−2](../Exact-Comparison-Sharp-Family/README.md) via source paired core and Hall construction, exact finite palette theorem in Lean.
