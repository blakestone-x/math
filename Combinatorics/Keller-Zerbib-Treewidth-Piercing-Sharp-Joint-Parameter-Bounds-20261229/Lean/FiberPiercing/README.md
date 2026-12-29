# Lean: exact clique-fiber piercing amplification

Eight actual declarations for arbitrary finite base set/family and literal independent fiber choices of size b−c. A hitting set hits every augmented family member iff its heavy base indices pierce the original family; exact attained minimum τ_aug=(c+1)τ_base. Shared intersection follows for r choices when rc<b. Graph realization and treewidth, weighted fractional sampling, rounding and asymptotic theorem remain audited prose.

Fresh pinned replay using Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Proof and importer exit0, 16 standard-or-fewer reports, no warnings/new axioms/admissions. Not a clean public CI or full graph-theorem formalization. [Source](Full.lean) · [Importer](Check.lean) · [Build](build.sh) · [Replay log](replay.log). Set LEAN_DEPS and LEAN_BIN to exact pinned directories, run bash build.sh.
