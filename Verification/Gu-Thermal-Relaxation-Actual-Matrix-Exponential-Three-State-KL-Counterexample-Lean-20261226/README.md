# Actual three-state positive-rate matrix-exponential counterexample to Gu Eq. (11) in Lean

The explicit finite Markov chain, uniform stationary probability, normalized probability ODE and uniqueness, all-time strictly positive probabilities, and the literal matrix exponential (e^{tW}) satisfy the exact original relative-entropy expressions. The proposed inequality is strictly reversed at the specified time for every 0<ε<1.

- [Mathematical iff detailed-balance proof](../../Mathematical-Physics/Gu-Thermal-Relaxation-Eq11-Entropy-Divergence-Exact-Detailed-Balance-Classification-20261226/README.md). General all-finite spectral classification remains prose.
- [Actual three-state probability flow](GuCycle.lean), [literal matrix exponential and all-time positivity](GuExp.lean), [standalone importer](Check.lean), [clean pinned build](build.sh), [checksums](SHA256SUMS).
- Lean 4.30.0-rc1 with pinned dependency commits. Set GU_CYCLE_DEPS and LEAN_BIN as in build script. Root independent source replay and importer in [root-build.txt]. No external review or settled priority.

Independent clean replay completed successfully (exit 0): 44 declaration/axiom reports across the two source modules and importers, all standard axioms only.
