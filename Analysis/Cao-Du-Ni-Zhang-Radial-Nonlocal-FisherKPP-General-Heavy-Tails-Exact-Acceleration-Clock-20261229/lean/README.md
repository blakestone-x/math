# Lean 4: analytic exponential ramp and clamped boundary loss

Actual exponential ramp used in the manuscript, with Mathlib depth derivative, exact upper bound, nonnegativity, height bound, depth monotonicity, antitonicity in the flux q, exact width and plateau height. The local clamped-loss inequality is proved for arbitrary nonnegative depth and displacement, including the case of depth smaller than displacement. This is the explicit analytic inequality used in the convolution estimate rather than a generic wrapper.

12 local declarations, 24 standard-only axiom reports across proof module and separate importer, pinned author and coordinator replays. No sorry/admit, warnings or nonstandard axioms. The convolution/remote seed, geometry and strip estimates, moving PDE comparison and exact asymptotics remain prose. Replay uses independently staged source/object with installed pinned dependencies, not public CI checkout. Run bash build.sh with the dependencies and Lean pins listed.
