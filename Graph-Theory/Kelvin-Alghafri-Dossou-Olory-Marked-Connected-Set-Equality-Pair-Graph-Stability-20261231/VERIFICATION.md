# Verification

Two nonauthor analytical reviews independently passed the interval contraction, exact equality criterion, deficit and two-edit smoothing argument, XP counting and zero-surplus exact counts, and arbitrary finite hitting-constraint extension.

The author integer-mask checker executed on all labeled 2-connected graphs with 3–6 vertices, testing the unconstrained marked case.

| n | Graphs | Marked sets | Nonempty removable sets tested | Equality cases |
|---|---:|---:|---:|---:|
| 3 | 1 | 7 | 6 | 7 |
| 4 | 10 | 150 | 128 | 86 |
| 5 | 238 | 7,378 | 5,960 | 2,228 |
| 6 | 11,368 | 716,184 | 547,276 | 104,716 |
| Total | 11,617 | 723,719 | 553,370 | 107,037 |

Every equality iff balanced forest, pair-edge deficit and Hamiltonian-path assertion tested passed. The root reviewer separately replayed the diagnostic. The proof of edit stability and hitting generalization is analytical, not claimed to be checked by this particular program.

Direct source-version and recent prior checks found the original Conjecture 51 already proved in the TruReturing/AFTD records and the pair-hitting bound in AIxiv:2612.03516. A separate prior proof claim for the global chain conjecture is also identified. These are not counted as new. The present contribution is the equality characterization and auxiliary pair-graph structural consequences; worldwide priority of this scoped contribution is provisional. No Lean proof, journal review, or external certification is claimed.


Root compiled twice and visually inspected 5 PDF pages. SHA-256 `c9814d507ed998d74281da6f7ba6e51a593e50b5afe0f28794152e9a9b289d1d`.
Root independently replayed the unchanged exact diagnostic in V8 and Node with matching counts.
