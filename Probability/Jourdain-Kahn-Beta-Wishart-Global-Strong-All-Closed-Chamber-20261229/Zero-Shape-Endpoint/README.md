# Zero-shape endpoint: sharp global existence criterion δ≥0 for β-Wishart

**Status:** complete exact zero-shape endpoint theorem, two independent hard mathematical audits. Together with [positive-shape theorem](../README.md), establishes global admissible unique strong solution and strong Markov family for all deterministic closed-chamber starts precisely when δ≥0 (source α>0, β>0, n≥2; any γ). Source Remark 2.1 already gives necessity and earlier results cover β≥1. Priority provisional, not external peer review. [Actual absorbing-face and cutoff algebra Lean-verified](Lean/WishartZero/README.md).

[PDF](manuscript.pdf) · [Source](manuscript.tex) · [Audit](AUDIT.md)

At δ=0, bounded cutoff Girsanov on a positive-shape reference constructs compatible stopped solutions before the smallest coordinate reaches zero; CIR total and nonnegative top-cut estimates control singular drift to absorption. Once the smallest coordinate is zero, it is absorbed and remaining n−1 coordinates follow the positive shape δ'=2β system, including arbitrary remaining coincident/zero initial coordinates. This gives arbitrary closed-chamber initial strong solutions and a strong Markov family. Finite absorption for nonnegative γ and unique stationary face law when γ>0 are stated with their assumptions. No positive-time full chamber AC at zero shape or pathwise noncollision. The boundary cutoff uniqueness uses constrained/admissible conditional-copy YW.

Four pages visually checked. SHA-256 source fdadee190464026d812e7fa02fe7e96f7e5b26cd707cc1196406fb809055b317; PDF 2b69ea54f37c7f35f2b599f0c344cbacfe098ec8d377018799bd692652bb0560.
