# Formal Minimum Sum Vertex Cover reduction core

The first 73 declarations check the endpoint-assignment formulation for arbitrary finite endpoint-indexed graphs, sorted load and threshold-histogram objective, strict/tie/reverse load transfers, canonical star-of-stars prefix and extreme choices under arbitrary background, exact translated X3C gadget histogram shifts, nonnegative star tuning multiplicities, orthogonality, and exact budget equivalence with exact cover.

Key endpoints include `MSVC.msvc_histogram_equiv`, `MSVC.canonical_prefix_le`, `MSVC.gadget_extremes`, `MSVC.gadget_histogram_delta`, `MSVC.tuned_pair`, and `MSVC.exact_cover_budget`. The companion MSVCGraph module checks 28 additional declarations: finite graph endpoint flips and pendant normalization, literal star-of-stars gadget budget equivalence, connected hub normalization and exact cost offset, and the private-pair unique vertex-cover criterion on actual finite graphs. These prove the individual graph gadget and hub reductions. The whole simultaneous forest-to-X3C assembly, topology/diameter, polynomial-size and complexity conclusions remain the separate mathematical proof at the parent level.

Run `MATHLIB_ROOT=/path/to/pinned/mathlib LEAN_BIN=/path/to/lean bash build.sh`.
