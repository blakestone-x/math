# Build receipt

December 30, 2026. Lean 4.30.0-rc1 (714601baf118066cbf3f282361339c6d06665b2a), Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. The independent source and named importer reports agree for all 64 declarations (35 UniformCut and 29 OddCut), with standard axioms only. No sorry, added axioms, or native_decide. See replay.log.

The separate-module OddCut import required explicit `open Finset` and `open scoped BigOperators`; the mathematical source is unchanged from the concatenated author proof.
