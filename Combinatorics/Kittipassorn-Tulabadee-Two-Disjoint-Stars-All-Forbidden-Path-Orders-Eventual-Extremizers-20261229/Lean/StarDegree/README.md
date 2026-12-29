# Lean: sharp finite degree-moment inequality and exact leaf counts

10 actual declarations. For finite normalized degrees in [0,1], t≥2, p≥2, sum≤t, the ordered sum of distinct d_i^p d_j^p is at most t(t−1), equality iff exactly t coordinates are one and all others zero. Exact disjoint nested-pool leaf-choice counts and tagged exceptional leaf counts. Graph embedding, extremal copy-set difference and eventual stability remain audited prose; this is not a formalization of the whole theorem.

Fresh pinned Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a / Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Proof and importer exit0 with 20 standard-or-fewer axiom reports, no warnings/new axioms/admissions. Not clean public CI. [Source](Full.lean) · [Importer](Check.lean) · [Build](build.sh) · [Replay log](replay.log). Set LEAN_DEPS and LEAN_BIN to pinned directories, run bash build.sh.
