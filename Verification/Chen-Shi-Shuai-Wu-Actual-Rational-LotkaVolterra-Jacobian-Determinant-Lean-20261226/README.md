# Actual rational Lotka–Volterra counterexample certificate in Lean

Lean 4.30.0-rc1 / pinned Mathlib. The exact concrete three-patch equilibrium, all admissibility data, directed-cycle irreducibility, all entries of the scaled negative Jacobian, its exact integer determinant and the actual negative Jacobian determinant sign compile from the frozen source and standalone importer in a fresh independent object directory. Seven standard-only axiom reports in each run. No sorry, admit, or custom axioms. This checks the finite rational premise; the analytic connection from the determinant sign to unstable ODE equilibrium and the general parameter-family theorem remain in the prose paper.

[Proof module](LotkaVolterraCert.lean) · [Standalone importer](Check.lean) · [Build script](build.sh) · [Root replay](root-build.txt) · [Checksums](SHA256SUMS) · [Parent mathematical proof](../../Applied-Mathematics/Chen-Shi-Shuai-Wu-Lotka-Volterra-CycleBalance-Removal-Counterexamples-20261226/README.md).

Set LOTKA_VOLTERRA_CERT_DEPS to the pinned compiled Lean dependency directories (exact Git hashes in build.sh), and LEAN_BIN to the stated Lean version.
