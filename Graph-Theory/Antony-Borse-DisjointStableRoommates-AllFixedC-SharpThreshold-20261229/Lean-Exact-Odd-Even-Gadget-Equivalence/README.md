# Exact odd/even stable roommate gadget equivalences in Lean

**Status:** Actual complete gadget mathematical correctness under the explicit source incidence hypotheses is Lean kernel verified. 66 new declarations, 132 direct-plus-importer axiom reports (58 standard-three, 66 propext+Quot.sound, 6 Quot.sound, 2 none), clean author and independent director replay with all five predecessor modules rebuilt. Cumulative two packages: 125 declarations / 250 axiom reports. No warnings, errors, admissions or new axioms.

The first package established the literal ranked graph, stable family and blocking criterion. This package proves actual simple strict ranked graph constructors `oddInstance` and `evenInstance`; actual connector equalities, prime clone orbit soundness, constructive sorted-color converse, proper shared colors, and full stability. The integrated theorems [Reduction.lean](Reduction.lean) are:

- `Roommates.odd_exact_reduction`: c=2s+1 – exact iff between full disjoint stable family on literal odd instance and source Kneser coloring.
- `Roommates.even_exact_reduction`: c=2s+2 – exact iff with literal two-middle-edge prime-clone construction.
- `Roommates.cubic_exact_reduction`: stable pair on cubic odd gadget iff source 3-coloring in the same incidence model.

The source incidence structure and cyclic ordering, orbit/representative, positive indegree and prime size assumptions are explicit. They are not yet formalized as produced from every ordinary finite simple graph. Classical Kneser homomorphism hardness, source compiler and complexity inference remain prose. Do not read the equivalence as a fully formalized NP-completeness statement.

To replay, use pinned Lean 4.30.0-rc1 and built dependencies from build-gadget.sh. Set `ROOMMATES_CORE_SRC` to the previous package if specified by script, or copy the predecessor five modules from [the earlier package](../Lean-Actual-Rank-Transfer-and-Cubic-Completion/README.md) alongside the new sources (the script's default is this directory). Then run `CLONECHAIN_DEPS=/path/to/pinned/packages LEAN_BIN=/path/to/lean bash build-gadget.sh`. The script rebuilds in a fresh temporary directory. See the script for exact pinned paths.

Root replay SHA-256 accf388caa2958fc4cd0d6289a89c630ec7415f139c8a5cbbca851b747e5360f; author log SHA aa3d2ea5b9cef76253137d317947739b4dffa9b6c63d8e9992a304d66313440a. All local proof sources, logs and pins included; no precompiled local proof objects. AI-assisted formal proof; external review pending.
