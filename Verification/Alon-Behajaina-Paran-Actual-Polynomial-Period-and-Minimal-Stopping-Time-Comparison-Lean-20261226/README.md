# Actual deterministic polynomial iteration period and minimal stopping times in Lean

Alon–Behajaina–Paran: exact actual finite-ring polynomial dynamics, including the characteristic period, accelerated degree-drop iteration, first-cycle time and exact original-versus-accelerated stopping-time comparison. The deterministic bounds are prior results; this is a machine-checked formalization. The paper's probabilistic concentration argument remains prose.

- [Reverse-state and residue-fiber map](ABPReverse.lean)
- [Characteristic period and accelerated polynomial bound](ABPPeriod.lean)
- [Actual minimal stopping times and exact original time comparison](ABPStopping.lean)
- [Standalone importer](Check.lean), [pinned clean build script](build.sh), [SHA256 checksums](SHA256SUMS)

The independent clean build exited zero on all three modules and importer, with 48 declaration/axiom reports using standard axioms only. See [replay receipt](root-build.txt). No new axioms, no sorry, and no claim of formal probabilistic concentration.
