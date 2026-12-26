# Actual two-prisoner adaptive counterexample and exact normalized limit in Lean

This proves the actual opposite-order immediate-switch strategy in the Lodato–Shekatkar–Wong source setting: defined list paths, no repeats, bounded number of searches, last-own completion, ordered placements, exact joint-success count for every budget, both individual marginal counts, all three winner-count probabilities, and the exact source normalized discrepancy tending to 1/9.

- [Mathematical proof and all-budget optimality](../../Combinatorics/Lodato-Shekatkar-Wong-Prisoner-Conjecture-Exact-Sparse-Counterexample-and-AllBudgets-Optimum-20261226/README.md). The universal adaptive-strategy optimal upper bound remains prose, although the matching actual strategy and exact source counterexample are formalized.
- [Actual strategy and counts](PrisonerSwitch.lean), [individual marginals](PrisonerMarginals.lean), [actual source limit](PrisonerLimit.lean).
- [Pinned full build](build.sh) and [standalone checks](Check.lean) with Lean 4.30.0-rc1 and exact Mathlib pins, set PRISONER_SWITCH_DEPS and LEAN_BIN.
- [Fresh independent root clean object and importer checks](root-build.txt), EXIT0; 21 source plus 21 standalone importer reports, all standard Lean axioms or axiom-free. [Exact source SHA-256 manifest](SHA256SUMS).

Actual final proposition: `Filter.Tendsto Prisoner.sourceEpsilon Filter.atTop (nhds (1 / 9))`, with the source denominator 3N, exact Binomial(2,a/N) benchmark and actual win distribution. Internal verification does not establish external peer review or novelty.
