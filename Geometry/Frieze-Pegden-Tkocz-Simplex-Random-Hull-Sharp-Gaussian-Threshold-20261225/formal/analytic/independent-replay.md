# Independent Lean source replay: FPT unimodal density lower bound

25 December 2026. Exact source /agent_notes/Frieze-Pegden-Tkocz-Uniform-Unimodal-Moment-Anticoncentration-Partial-Lean-20261225.lean. 10,781 UTF-8 bytes, SHA256 6e185573e7aa121a91c1948a2f2ca67de4e5c8573b2a2b73d2283dbbcf2a4aa4. Hash independently computed both in note reader and inside cloud shell on actual source bytes streamed into Lean.

Environment: existing pinned local Lean 4.19.0 release (commit 6caaee842e94), Mathlib Git revision c44e0c8ee63ca166450922a373c7409c5d26b00b from existing /tmp/fathom-lean-check/project checkout. Source-only replay with LEAN_PATH set to existing installed package build libraries, command lean --stdin; no source or output-object overwrite and no package changes. Exit code 0, no compiler error, no warnings. Actual compiler output:

    'FPT.moment_abs_lower' depends on axioms: [propext, Classical.choice, Quot.sound]
    'FPT.centered_right_mass' depends on axioms: [propext, Classical.choice, Quot.sound]
    'FPT.centered_left_mass' depends on axioms: [propext, Classical.choice, Quot.sound]
    'FPT.density_point_of_interval_mass' depends on axioms: [propext, Classical.choice, Quot.sound]
    'FPT.centered_unimodal_density_lower' depends on axioms: [propext, Classical.choice, Quot.sound]

## Actual statements and scope

The final formalized theorem is a conditional analytic inequality. Assume μ is a probability measure on ℝ; identity variable integrable, absolute first moment, second and fourth moment integrable; centered mean 0, variance 1, fourth moment ≤K with K≥1. Assume f:ℝ→ℝ integrable against Lebesgue measure, μ.real(Icc(a,b)) equals the integral of f on every closed interval, and pointwise interval quasiconcavity: for a≤z≤b, min(f(a),f(b))≤f(z). Then every z in [−1/(32K),1/(32K)] has f(z)≥1/(32768K³). The pointwise density version and integral identities are explicit hypotheses, not derived automatically from an arbitrary a.e.-defined density. 

Supporting theorem moment_abs_lower gives E|Z|≥1/(4K) from the second and fourth moments and integrability; centered_right_mass and centered_left_mass give probability at least 1/(512K²) on the two intervals [1/(32K),32K] and its negative; density_point_of_interval_mass extracts a witness point from interval mass; the final theorem uses quasiconcavity to connect the two witness points. All five source theorem declarations were elaborated by pinned Lean and report only standard axioms. 

**PASS source replay.** This is actual independent computation of the exact source, not an assertion based solely on another worker's receipt. It formalizes the conditional central-density/anti-concentration lemma, not all of the random convex hull/Dirichlet threshold proof, assumptions of the intended distribution model, or entire paper. This replay uses the existing pinned dependency checkout and is not a claim of a fresh public repository clone. No user outreach.
