# Independent Lean source replay: FPT barrier/centered tilt/block capture v2

Date: 2026-12-25 04:26 UTC. Reviewer: Taranenko2, not the source author.

**Exact input:** Frieze-Pegden-Tkocz-Simplex-Barrier-Centered-Tilt-Block-Capture-Partial-Lean-v2-20261225.lean, 16367 bytes, SHA256 aedb0254df97fb07d0eb1a0720120d0188989dc6a1650117a45ecac70b37cba2, verified against the locally recovered read-only file FPTBarrierV2.lean.

**Actual toolchain:** Lean version 4.19.0, x86_64-unknown-linux-gnu, commit 6caaee842e94, Release. Mathlib Git HEAD c44e0c8ee63ca166450922a373c7409c5d26b00b. Existing pinned toolchain and its compiled Mathlib dependencies reused; this is not a clean checkout or CI build.

**Replay command** (on the recovered toolchain, from the pinned Lake project directory):

    export PATH=/tmp/fathom-lean-check/lean-4.19.0-linux/bin:$PATH
    cd /tmp/fathom-lean-check/project
    git -C .lake/packages/mathlib rev-parse HEAD
    sha256sum /tmp/fpt-r4-lean-v2/FPTBarrierV2.lean
    lake env lean /tmp/fpt-r4-lean-v2/FPTBarrierV2.lean

Outcome: actual Lean execution exit code 0. All thirteen explicit axiom checks printed precisely [propext, Classical.choice, Quot.sound] and no other axioms:
- FPT.tilt_log_normalization
- FPT.reciprocal_rate_sum
- FPT.barrier_nonnegative
- FPT.tilted_variance_bound
- FPT.cramer_rate_scalar
- FPT.cramer_rate_reciprocal
- FPT.tilted_density_identity
- FPT.tilted_density_dominates
- FPT.tilted_integral_transfer
- FPT.exists_centered_tilt
- FPT.through_point_has_positive
- FPT.through_point_centered_tilt
- FPT.block_capture_amplification

No sorry/admit/axiom token found in source. Source has three further helper theorems; their dependencies are exercised by these checked conclusions. The replay elaborates the complete source, not a previously compiled artifact of the source. The current environment is explicitly read-only, so generating a new isolated OLean directory was blocked (mktemp returned read-only file system). No write was required for the successful direct source replay, and no existing build directory was modified. The first attempt outside the Lake project inherited relative dependency paths and appropriately failed; that was fixed by running from the project root with lake env as above.

**Statement/scope audit:** This is mathematically substantive partial formalization: (i) finite positive simplex coordinates and centered hyperplane vector yield the barrier upper bound on sum of log rates; (ii) reciprocal rates sum exactly to m at centered tilt and corresponding squared deviations are bounded by m²; (iii) scalar Cramér optimization, pointwise exponential density identity and domination, and generalized nonnegative integral transfer; (iv) actual IVT existence of positive centered tilt when the original mean is negative and a positive coefficient exists, with through-point positive-coordinate condition to obtain the latter; (v) actual finite-product measure bound on the all-block convex-hull miss event assuming each block miss probability ≤1/2. The last theorem does not establish the half-depth sampling premise. Neither the full simplex random convex-hull threshold/profile, nor the tilted-law anti-concentration/probabilistic depth lower bound or normalization of the exponential sampling law, is formalized in this source. Do not use a full theorem Lean-verified label. PASS for the exact source's declared statements, with standard axioms only and the limited environment scope noted.
