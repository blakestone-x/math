# Complete actual EJM orthonormal measurement and continuous radius interval

**Status:** exact thirteen-module Lean 4.30.0-rc1 pinned fresh-object build and standalone importer passed, 422 standard axiom reports. Independent statement audit and independent fresh importer both passed.

For every n≥4, the actual fixed CNOT-chain/Hadamard flat-phase fiducial ansatz has a continuous one-parameter family of orthonormal physical Pauli-generator measurements; the common absolute local Pauli expectation attains exactly the full interval [0, C(2⌊n/2⌋,⌊n/2⌋)/4^⌊n/2⌋]. The actual tetrahedral radius within the specified ansatz is √3 times this component. The independent all-n sharp upper bound gives the reverse inclusion. The n=4 class159 prior source line is explicitly credited and checked at all exact frequencies; odd and larger even paths are constructive.

The theorem concerns the stated flat-phase circuit ansatz, not arbitrary quantum measurements, minimum physical resources, n=3, experimental hardware, or full Clifford hierarchy. The machine-checked proposition uses the actual finite physical generator-word orthonormal orbit and continuous fiducial map (see exact declarations).

[Source](https://arxiv.org/abs/2607.16020v2) · [Integrated theorem](EJMFullInterval.lean) · [Fresh compiler receipt](build-receipt.txt) · [Reproduce](build.sh) · [Importer](Check.lean) · [Independent importer](independent-importer.md) · [Scope audit](scope-audit.md)

Use a pinned Lean executable via LEAN_BIN and exact Mathlib dependency checkout directories with built library objects via EJM_FULL_INTERVAL_DEPS. The script checks each dependency git pin and compiles all proof modules into a fresh local object directory. It does not claim a fully clean public dependency bootstrap.
