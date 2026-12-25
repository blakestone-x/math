# Independent fresh public-source Lean replay — PASS, December 25, 2026

Immutable source: https://github.com/blakestone-x/math/tree/d979619aa66204e8d7d5904cee88d3d4b6984b74/Computer-Science/Aaronson-Separable-Mixed-States-Sharp-Distributional-Order-Gap-20261225/formal-joint-tv . All 14 files were independently downloaded from that exact public commit into an empty source directory; each Git blob hash matched, and all 13 entries in SHA256SUMS matched. Both published wrappers executed unmodified against the existing official Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a and pinned Mathlib dependency cache (all 9 git revision guards passed). Each wrapper constructed new fresh proof objects, using no author proof objects. This is exact independent public-source replay with a pinned dependency cache, not a full network dependency rebuild or hosted CI run.

Base build and separate importer EXIT0, 27 reports (23 source + 4 importer) standard [propext, Classical.choice, Quot.sound]. Two-module perturbation build and separate importer EXIT0, 34 reports (23+8 source + 3 importer) standard, including D_q−2d+d² theorem `AaronsonCap.perturbed_order_gap`, direct AB comparison and dominant probability cap. No sorry, admit or custom axiom declarations found. Compiler propositions explicitly verify the finite stochastic joint-law optimization with cyclic equality witnesses and the perturbed law lower bound under given local kernel, marginal and positivity assumptions. The quantum density-matrix-to-Born calculations remain prose and are not included in this formalization. No finite-e optimality claim. The earlier prose theorem's lower TV bound is strengthened; for any fixed 0<e<1 limiting lower is at least (1−e)².

Both independent source builds reproduced the author's exact object hashes:
- AaronsonCap.olean: c62504852ed1e3e51c363aaeff7e4974b0e6b8d0f33eb24e4a62bac0c4474914
- AaronsonCap.olean.private: 6d1720ef2320e1f70c16d9079a7bc69d407e53050842e43e2268bf571cdffe84
- AaronsonPerturbation.olean: d734eb4abfc92c559305ae4d8ea523c6ba70f708c6f1948fa21ded8778830d99
- AaronsonPerturbation.olean.private: 8e6653e80c9876539a23c133337fa3dcb13f3afd5b94bd8c82b70560cce849d4
- Complete base log SHA256: 5138b20f9c6f7a7a4611c9374f70df0dc323034452975fbfc8bf3b78ea3ea582
- Complete two-module log SHA256: 75e09f389f112a9450f479ab04cbb7fd761fcf40ede3c729a2677c1831bf5d1d

Status: both actual finite-law components independently reproduced from public source. Not a complete Lean formalization of the source quantum model or any external review claim.
