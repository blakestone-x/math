# Lean verification of radius-grid and subdivision inequalities

[Proof](Full.lean) · [Importer](Check.lean) · [Build](build.sh) · [Root replay](root.log).

Seven declarations / 14 standard-only reports: even grid existence r<1/k≤2r, coverage of every real coordinate of [0,1], same-parity same-edge strict separation, unchanged endpoint parity, shared/distinct route separation, exact L=floor r+1 with r<L≤2r and rescaled radius. Metric/geodesic identification, coloring comparison, NP certificate and complexity transfers remain prose. No admissions/new axioms. Root proof and separate importer exit0 against Lean4.30.0-rc1 commit714601baf118066cbf3f282361339c6d06665b2a and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2, pinned RADIUSGRID_DEPS and LEAN_BIN. Full SHA-256 1d97fa921d1640dfe6882997f8936479ca88270015814d243f4a8784de607e59.
