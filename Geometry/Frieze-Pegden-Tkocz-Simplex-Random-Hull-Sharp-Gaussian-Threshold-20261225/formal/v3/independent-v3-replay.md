# Independent exact kernel replay — FPT simplex barrier partial Lean v3

Date December 25, 2026. Exact source `/agent_notes/Frieze-Pegden-Tkocz-Simplex-Barrier-Centered-Tilt-Block-Capture-Partial-Lean-v3-20261225.lean`: 20,803 UTF-8 bytes, SHA256 391ca719bbc85278ea66ebe38bb21c21a0ddc732a17fcd4f6ac17011623119da.

Independent environment attached and checked. Lean version 4.19.0 x86_64 unknown linux GNU, commit 6caaee842e94 Release. Mathlib repository HEAD and manifest pin both c44e0c8ee63ca166450922a373c7409c5d26b00b. In existing pinned project directory, passed exact source bytes to `lake env lean --stdin` using `printf '%s' <literal exact source> | tee >(sha256sum >&2)` (source-only replay, no workspace edits or object generation). Independent shell SHA output matched exact source hash above. Exit code 0. All 16 reports, no warnings/errors:
```
'FPT.tilt_log_normalization' depends on axioms: [propext, Classical.choice, Quot.sound]
'FPT.reciprocal_rate_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'FPT.barrier_nonnegative' depends on axioms: [propext, Classical.choice, Quot.sound]
'FPT.tilted_variance_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'FPT.cramer_rate_scalar' depends on axioms: [propext, Classical.choice, Quot.sound]
'FPT.cramer_rate_reciprocal' depends on axioms: [propext, Classical.choice, Quot.sound]
'FPT.tilted_density_identity' depends on axioms: [propext, Classical.choice, Quot.sound]
'FPT.tilted_density_dominates' depends on axioms: [propext, Classical.choice, Quot.sound]
'FPT.tilted_integral_transfer' depends on axioms: [propext, Classical.choice, Quot.sound]
'FPT.exists_centered_tilt' depends on axioms: [propext, Classical.choice, Quot.sound]
'FPT.through_point_has_positive' depends on axioms: [propext, Classical.choice, Quot.sound]
'FPT.through_point_centered_tilt' depends on axioms: [propext, Classical.choice, Quot.sound]
'FPT.block_capture_amplification' depends on axioms: [propext, Classical.choice, Quot.sound]
'FPT.tilted_laplace_lower' depends on axioms: [propext, Classical.choice, Quot.sound]
'FPT.barrier_normalized_identity' depends on axioms: [propext, Classical.choice, Quot.sound]
'FPT.barrier_normalized_upper' depends on axioms: [propext, Classical.choice, Quot.sound]
```

Scope inspection: the exact source formally proves algebraic/log normalization for positive simplex coordinates and positive tilted rates with orthogonal through-point coefficients, centered-rate reciprocal sum and variance bound, scalar rate identities, product exponential density identity and pointwise domination, transfer of the nonnegative density expressions via lower integral with arbitrary base measure, positive centered tilt existence by IVT when negative sum and some positive coefficient, and their combined through-point centered statement. For hull capture it proves all-block-miss subset relation and finite product amplification conditional on a common probability block law with miss bound ≤1/2. The Laplace integral lower bound is conditional on the hypothesized local real density inequality c/s≤f(z) on [0,s/9] (s>0,c≥0). The two final results are exact normalization identity for barrier of any normalized positive vector and its deterministic bound by sum(e−1−log e). The theorem does NOT prove the actual local density inequality or the relevant log-concavity, identify all product density expressions with normalized laws/measure pushforwards, establish the single-block depth-to-capture probability, or formalize the full simplex threshold theorem. It proves exactly the listed partial components and conditional transfer steps. Actual source has no new axioms in these checked theorem dependencies; standard axioms only. This is a separate actual Lean process replay of the source, not a clean public checkout build, and no full theorem claim.

PASS exact source partial formalization.
