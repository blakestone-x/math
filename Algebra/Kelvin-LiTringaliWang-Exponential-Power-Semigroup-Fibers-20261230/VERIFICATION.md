# Verification

Independent analytic checks reconstructed the power-set equivariant coordinate bijection, including zero membership; the intrinsic row/column incidence and block path; the local overlap components and marker orientation; padding; and the affine-family orbit classification and asymptotic. Checks were performed separately from authorship. No formal Lean claim.

Executed diagnostic checks:
- `python checker-full.py`: 7,200 deterministic product and inverse comparisons, marked/unmarked, padded, 1–4 blocks.
- `python checker-sparse.py`: 7,200 corresponding sparse-block comparisons, all passed.
- `node checker-affine.js`: exact Burnside counts, 5,910 permutations, 3,397,014 subgroup-image comparisons, and 130 direct small-subset orbit checks, all passed.

Finite diagnostics supplement the analytic proof; they are not a proof of the unbounded result. Fresh source, registry, live canonical main and recent/older literature overlap checks on December 30, 2026 found no matching quantitative result in the checked material. This is not an exhaustive priority certificate.

PDF SHA-256: 8ef2671c22ad0fece274861dfdad42b7c7b10fad0190c3cf7f9eba22e3873c84
TeX SHA-256: 6df04662ad17dcc32ce03059be1a423e9d60a27b2f198c01d2b40d966aa70cfc
