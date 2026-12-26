# Actual finite-ring polynomial reversal and candidate fiber law in Lean

Actual polynomial dynamics over arbitrary finite commutative rings, even with zero divisors: accelerated map, fixed-degree leading-coefficient preservation, reverse-state formula and exact residue-word bijection, and cardinality of every fixed candidate residue fiber `q^(n-d)`.

- [Mathematical proof of all finite-ring average stopping-time concentration](../../Algebra/Alon-Behajaina-Paran-Polynomial-Collatz-All-Finite-Rings-Sharp-Average-Stopping-Time-Concentration-20261226/README.md). Probabilistic concentration, characteristic-period bound and original stopping-time phase comparison remain prose.
- [Actual Lean source](ABPReverse.lean), [standalone importer](Check.lean), [pinned build](build.sh), [fresh independent root build and importer](root-build.txt) EXIT0, 12 + 12 standard-only axiom reports, [source SHA256](SHA256SUMS).
- Lean 4.30.0-rc1 and matching Mathlib package commits; set ABP_REVERSE_DEPS and LEAN_BIN. Prior finite-field reversal and deterministic period mechanisms explicitly credited in mathematical proof. No integer Collatz claim.
