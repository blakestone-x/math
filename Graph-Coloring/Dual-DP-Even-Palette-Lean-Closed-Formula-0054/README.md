# Complete Lean 4 verification of Mudrock–Sharbel Question 4, including the exact Stirling sum

The finite palette-local complete-graph matching cover theorem and exact extremal count are now machine checked. This source encompasses the preceding concrete extremality result and its explicit finite palette bridge. The attaining opposite-label cover has exactly
[
\sum_{j=0}^{\min(h,n)} 2^j (h)_j {n\brace j}
]
proper colorings for the even palette size (2h); every full cover has at most that count. Lean theorems `DualDPStirling.antipodal_closed_stirling` and `DualDPStirling.finite_palette_closed_stirling_upper` check the equality and the universal upper bound respectively. The separate optimizer-rigidity theorem and odd palettes are not claimed formally verified.

This is a complete machine-checked affirmative answer to the all-even maximum-equality question and the stated closed formula. The exact proof package compiled independently twice using Lean 4.19.0 and the pinned Mathlib commit c44e0c8ee63ca166450922a373c7409c5d26b00b. The checked final theorem axiom sets contain only the standard Lean axioms propext, Classical.choice and Quot.sound.

The two source modules are self-contained except for the pinned Lean/Mathlib dependencies. Install the specified Lean toolchain and obtain the Mathlib dependency/cache through Lake from the pinned manifest, then run `bash check.sh` from this directory. The script performs the same compilation as the exact independent replay, which includes target-proposition axiom reports.

- [Full finite-palette count model, matching and extremality proof](DualDPFullFormal.lean)
- [Exact closed Stirling formula](DualDP-Exact-Closed-Stirling-Formal-0054.lean)
- [Lean toolchain](lean-toolchain), [pinned dependency configuration](lakefile.lean), [lockfile](lake-manifest.json)
- [Build script](check.sh), [compiler and axiom reports](lean-verification.txt)
- [Independent proof/replay audit](dual-dp-finite-palette-and-stirling-formal-independent-replay-0050.md)
- [Human-readable complete all-even proof](../Dual-DP-Complete-All-Even-Palettes-0025/README.md)

External referee review and novelty/priority review remain outstanding; machine checking is not external peer review.
