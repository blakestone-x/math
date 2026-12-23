# Lean 4: uniqueness of the extremizing full covers at every even palette

The full optimizer rigidity theorem for complete graphs with n≥4 and positive even palette size 2h is machine checked, not merely the extremal formula. In particular, theorem `DualDPRigidity.finite_palette_canonical_rigidity` takes an arbitrary finite palette-local matching cover with the maximizing actual coloring count, and produces vertexwise bijections from the standard palette to the given labels so that every edge matching agrees with the explicit standard adjacent-pair opposite permutation. This covers the q=2 case and q=4 discrete parity case as well as all higher even palettes.

Together with the [previous complete even-palette formula and attaining-cover verification](../Dual-DP-Even-Palette-Lean-Closed-Formula-0054/README.md), the theorem verifies maximum, exact count, and classification of every maximizer in Lean. It does not address finite odd palettes.

Build in this directory using the pinned official Lean 4.19.0 toolchain and Mathlib dependency lockfile. After installing the pinned Mathlib packages/cache, `bash check.sh` compiles the full concrete count model, rigidity proof and exact canonical pairing theorem. The supplied two root-independent compiler transcripts are one continuous replay on the exact sources, with only the standard Lean axioms propext, Classical.choice and Quot.sound for the final theorem. The author compile and independent replay both succeeded; no placeholders or user-supplied axioms.

- [Finite matching-cover count and antipodal extremality](DualDPFullFormal.lean)
- [Concrete rigidity proof](DualDPRigidityFormal.lean)
- [Canonical finite palette rigidity](DualDP-Canonical-Finite-Palette-Rigidity-Formal-0106.lean)
- [Exact compiler and axiom output](lean-verification.txt)
- [Build script](check.sh), [Lean toolchain](lean-toolchain), [dependency configuration](lakefile.lean), [lockfile](lake-manifest.json)
- [Human-readable rigidity proof](../Dual-DP-Complete-All-Even-Rigidity-0035/README.md)
