# Verification

## Scope and proof checks

The paper proves all-field exact homogeneous membership via the double induction on irreducible degree and pole exponent. The critical bound m−ke≥jd≥d>e ensures every auxiliary smaller-degree irreducible pole is strictly below its largest allowed order, so can be subtracted by induction without an unknown residue restriction. Ordinary partial fractions need no separability. Independent analytical checking covers all edge cases (weight zero, linear irreducibles, repeated powers, finite characteristic, homogeneous numerator pieces, y factors), Hilbert-function formula, source normalization translation and both finite/infinite conductor proofs. The normalization theorem itself and the infinite-field inverse-linear residue span are explicit source prior.

## Diagnostics

The literal JavaScript checker compares direct denominator reciprocals and the predicted partial-fraction space over four finite fields, with exact arithmetic and exact Gaussian elimination. It checks direct rank, predicted rank and union rank (not merely matching dimensions), across 24 gradings: F2 m=0..7, F3 m=0..5, F4/F5 m=0..4. At the largest weights the direct/predicted ranks are respectively 120,172,155,321. F4 uses the polynomial field X²+X+1. Actual V8 replay passed, and a separate nonauthor Node replay matched all outputs. The finite data corroborate the proof; they do not replace the universal argument.

## Source and priority scope

Exact primary Epstein–Guerrieri arXiv:2612.09878v1, submitted 6 December 2026 (latest v1), opens Section 6 with the finite-field homogeneous-ring membership question. Their Lemma 6.1, infinite-field Section 5, normalization Theorem 4.5/Corollaries 4.6–4.7 and the 2512.20801v2 survey are credited. The forthcoming 2026 paper announced as EG26a (algebra and geometry of homogeneous and linear reciprocal complements) was not accessible; this limits priority certainty. A December 2026 Epstein conference abstract confirms prior algebraically-closed iff normal but states no exact finite-field description or conductor criterion.

Preflight at immutable canonical main f98e37e8e9ab5e9466f1c8b8f2fe7546b18f232b: direct untruncated Algebra (3504 entries), Algebraic-Geometry (472), Archive (20), Number-Theory (2883) trees showed no related exact Epstein–Guerrieri or reciprocal-complement path (only unrelated Epstein-zeta topics). Direct WRS full-text corpus of 14,457 versions and 13 posting shards yielded zero source ID and authors matches; distinctive reciprocal+finite+field terms zero, narrower homogeneous/reciprocal/complement, partial fraction, residue and conductor intersections returned unrelated papers. Latest 90-day and older targeted searches found no exact matching theorem. Negative searches do not establish exhaustive priority.

Mathematical status: two independent nonauthor analytical reviews passed the exact all-field theorem, Hilbert function and conductor; external journal acceptance not claimed. The manuscript makes no unrestricted R(D) or higher-variable claim.

Root independent mathematical PASS and formal second PASS; exact final TeX fidelity PASS. Root replayed all 24 exact fixtures byte-for-byte. Three compile passes to stabilize references and all seven PDF pages visually inspected. Final TeX SHA256 39dea8514f85d49dee39fb70b4132fe6203a867eb10a3847ab11d70cd6db382d; PDF SHA256 231810f413405a5acc159b0e1cf570274182f5f3e6279ccc749b660e2a750fe6.
