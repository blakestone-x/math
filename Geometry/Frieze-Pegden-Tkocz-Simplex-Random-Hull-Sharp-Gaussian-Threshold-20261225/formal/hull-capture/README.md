# Actual finite normalized-exponential simplex hull-capture bound (Lean)

**Exact four-module source replay PASS on pinned Lean 4.19.0 / Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b.** No new axioms, sorry or admit; replay used a pinned existing dependency cache, not a full fresh public checkout.

For every positive dimension m and sample size N, positive normalized barycentric x, and 0<q≤1 bounded by the actual pointwise normalized exponential depth, the finite iid normalized exponential sample hull miss probability at x is bounded by
$$\exp\big(m\log(131m/q^2)-Nq/2\big).$$
This is the actual convex hull event on the normalized iid exponential law, not a conditional sampling bound requiring unproved HLO/VC input. Four modules establish strip concentration/bounded margin, finite grid containment, product measure union bound, and parameter-free exponential bound. The mathematical proposition should be read in [FPTCaptureExponential.lean](FPTCaptureExponential.lean). The earlier 15-module [pointwise depth theorem](../pointwise-depth/README.md) is prerequisite. Intrinsic uniform simplex measure transport, typical log gamma concentration, asymptotic threshold and Gaussian-volume law are distinct and not checked here.

## Reproduction

From the folder alongside `../pointwise-depth`, first initialize the pinned dependencies there (`lake update`, `lake exe cache get`), verify Mathlib commit and Lean version, then run `bash build.sh`. It replays the predecessor modules, then these four, in source order. See [author manifest](author-manifest.md) and [independent replay](independent-replay.md); script is a reproducible recipe, not a claim that public clean checkout was actually re-run. 
