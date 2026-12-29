# Lean: exact finite rooted genealogy split accounting

12 actual declarations on arbitrary finite rooted forests with selected terminal leaves. Total local split excess equals the number of selected terminals minus the represented crossing-root count, with deterministic local excess bounds by descendants and distinct-child selected pairs. Empty, unary and unrepresented cases included. Stochastic sampling, compensator, regular variation, and total variation limits remain audited prose.

Fresh pinned Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a / Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Proof and importer exit0, 24 standard-or-fewer axiom reports, no warnings/new axioms/admissions. Not a public clean CI proof. [Source](Full.lean) · [Importer](Check.lean) · [Build](build.sh) · [Replay log](replay.log). Set LEAN_DEPS and LEAN_BIN to the exact pinned directories; run bash build.sh.
