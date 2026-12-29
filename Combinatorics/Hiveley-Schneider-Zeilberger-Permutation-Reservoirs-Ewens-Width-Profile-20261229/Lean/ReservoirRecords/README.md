# Lean: exact finite reservoir and record-block characterization

16 actual declarations. For arbitrary finite bar heights with a strict global maximum, wet columns and reservoir intervals coincide with gaps between inward record blocks, exact widths and side disjointness; max-first blocks reconstruct record boundaries. The colored-cycle global bijection and stochastic limit theorems remain audited prose, not Lean.

Fresh pinned Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a / Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Proof and importer exit0; 32 reports with 4 axiom-free, remainder standard-only; no admission, warning or new axioms. Not a full paper or clean public CI formalization. [Source](Full.lean) · [Importer](Check.lean) · [Build](build.sh) · [Replay log](replay.log). Set LEAN_DEPS and LEAN_BIN to the exact pinned dependency and toolchain directories and run bash build.sh.
