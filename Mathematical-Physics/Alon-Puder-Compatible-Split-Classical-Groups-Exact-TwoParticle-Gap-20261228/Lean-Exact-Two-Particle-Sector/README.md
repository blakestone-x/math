# Exact finite two-particle Dirichlet–multinomial sector (Lean)

Six proof modules and standalone importer, fresh independently replayed against pinned Lean 4.30.0-rc1 and exact Mathlib/dependency commits. 76 declarations, 152 standard-or-fewer axiom reports, zero warnings/admissions. Root replay SHA-256 `ea202b0a7400453eaeaf53c7d6de9f7c35b4928f591c9764b97b07a4afd98c6e`.

This is the actual finite matrix over positive rational site parameters on any nonempty finite vertex set, arbitrary indexed blocks (including empty and overlapping) and arbitrary nonnegative rational rates. It proves the exact all-occupation-sum-two space, explicit zero/one/two-inside transition probabilities, reversible collision and split masses, detailed balance, row sums, symmetry and well-defined unlabeled lumping, and conditional projection idempotence. Uniform site parameters one give uniform occupation weights. Main statements `exact_two_particle_sector`, `configuration_iff`.

No spectral comparison, classical-group representation theory, group-to-Markov equivalence or gap statement is claimed formalized; these remain in the prose manuscripts. The stochastic model gap theorem is prior (CQS), not a new KMP result. Lean verification is not external review and does not establish novelty.

Build with `bash build.sh` and `LEAN_BIN`, `CLONECHAIN_DEPS` (exact pins in script). Logs: [author](author-build.log), [root replay](root-build.log).
