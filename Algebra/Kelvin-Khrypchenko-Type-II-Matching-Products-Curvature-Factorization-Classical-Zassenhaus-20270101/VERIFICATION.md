# Verification

Two independent mathematical cold audits (root and broad) passed A–E, including all sign, field, factorization, type-II, direct-root, and scalar-extension arguments. Full source checked: Khrypchenko Definitions 1.10, Remark 2.11, Lemmas 2.9/4.31, Problems 8.1/8.3. Explicitly distinguish type-I prior, Block central extension theorem exception, Avitabile–Mattarei additive-index realization, and elementary algebraic curvature identity.

Actual exact finite calculations:
- witt-pgt3.py: 127 homogeneous shifts across GF5,7,11,13,17,25,49, each kernel dim1. SHA256 4a5962a93e61f8dece07d3990c70be9d73fc42fc65ad662c73800295e2f61094.
- witt-p3.py: 39 homogeneous shifts across GF3,9,27, each kernel dim2. Total dimensions 6,18,54. SHA256 74d75a171db59791a53d90b1a8083305cad92e428a71e0988f2764937f087f20.
- psl3-p3.py: exact 245×49 type-II matrix over GF3, rank48, pivot columns 0..47, identity kernel. Independent reviewer separately reconstructed the rank in V8. SHA256 88cf7f76fbbb6680e46e375128d20032e9fc2f28d8a2038a6aa15f3cf25c5ff1.

Run each `python3 <checker>.py` and compare to the corresponding supplied output. First two checks are diagnostics of an analytic theorem, not a finite-bound proof. Third is an exact finite lemma over GF3, valid in any extension field by rank invariance. All use integer finite-field arithmetic, no floating point or solver.

Prior and canonical screening found no matching result, but no universal priority or external acceptance claim. Not a full solution of either general source problem and no Lean claim.
