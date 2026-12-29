# Mathematical audits

This project checks published statements against their actual hypotheses and records what survives when an argument fails. It includes proposed repairs, exact witnesses, executable tests and source references.

## Checkpoints

* [28 December 2026 · Prediction intervals, risk bounds, graph heat and lattice discrepancy](2026-12-28/README.md). Start with the [90% coverage counterexample and implementation replay](2026-12-28/ordinal/bisection.md).

## How to read a finding

A counterexample satisfies the stated hypotheses and contradicts the conclusion. A proof gap alone leaves the conclusion unresolved. A scope warning identifies assumptions that matter across readings or implementations. Proposed repairs require their own proofs. Computational evidence and proof-assistant verification are labeled separately.

For further audits, trace the exact statement through citations and source revisions, reconstruct the argument, search independently for counterexamples, check assumptions and prior corrections, reproduce the witness by another method, and test which dependent claims actually fail. Include surviving results and negative leads alongside changes. This is a research record for review.
