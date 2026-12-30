# Verification record

Lean 4.30.0-rc1 (714601baf118066cbf3f282361339c6d06665b2a); Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Both standalone exact source runs returned exit zero, no warnings/errors: Arithmetic 26, Prediction 21 standard-or-fewer axiom reports. Allowed standard axioms: propext, Classical.choice, Quot.sound. The finite tables use ordinary kernel decide, no trusted-native bypass or admissions.

Frozen SHA256:
- Arithmetic.lean: f90784b5dea1daaa89419975ba43e98b4174a76c1cf1f62c328c1d2258d3608f
- CheckArithmetic.lean: 80ee8864fdd9aba92322062d343deeaaed6069e556de601f71b717ff82887633
- Prediction.lean: f144b417ab2732f457f3f64a1fa3aad6fae6e475315abc28ba321d9183e84882
- CheckPrediction.lean: 3f408d30fdf5eef66f7ba410c842b2679c13ec78a3fbb9fadf94c8151b0a895e
- build.sh: 3c021d9ae8665315aba73f1fdc2e3cecb987222514c2f4cd87412f254d8d2163

Portable build compiles both modules and both independent importers and compares all 47/94 reports. Arithmetic and finite prediction only; ideal theory, class fields, Chebotarev and prime-density interpretation remain prose.

Root independently recreated both exact frozen modules and ran the pinned portable build: EXIT 0, 47 source declarations and 47 independent importer reports matched. Log omits only the local temporary build directory. This is local reproducibility, not public CI.
