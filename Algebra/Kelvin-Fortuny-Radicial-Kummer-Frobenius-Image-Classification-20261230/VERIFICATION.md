# Verification

## Analytic checks
Two independent internal reviewers separately verified:
1. Monic free presentations, equality of actual Frobenius-image subrings, residue-root normalization, and the local cotangent-space argument. In particular, the exact Frobenius image of mB+J² is m_S C+N², enabling genuine zero-power lifts of kernel vectors. Fiber invertibility lifts without a Noetherian assumption.
2. The coefficient field, square-zero Gaussian count and abstract cotangent-dimension invariant.
3. The characteristic-two cube-zero quotient, alternating multiplication, and exact q² complements per nonzero-product three-dimensional generated subalgebra.

## Exact author diagnostics
Run `python3 check_radicial.py` (standard library only). The checker enumerates possible root powers grouped by linear residue vector, tests independent vector choices, and compares this directly with equality of separately computed Frobenius-image sets. No floating arithmetic.

| p,d,k,Q,n for truncated polynomial base F_p[t_1,…,t_d]/(t_1,…,t_d)^k | Ring size | Ordered parameter comparisons | Classes |
|---|---:|---:|---:|
| 2,1,2,2,3 | 4 | 64 | 2 |
| 2,1,3,2,3 | 8 | 4,096 | 2 |
| 2,1,4,2,2 | 16 | 4,096 | 3 |
| 2,1,4,4,2 | 16 | 4,096 | 6 |
| 3,1,2,3,2 | 9 | 81 | 2 |
| 3,1,3,3,2 | 27 | 6,561 | 3 |
| 2,2,2,2,2 | 8 | 256 | 5 |
| 2,2,3,2,2 | 64 | 1,048,576 | 12 |

Total **1,067,826 exact ordered comparisons**, no discrepancies.

## Independent finite count checks
A separate JavaScript checker enumerates distinct generated subspaces and compares against the exact plane count. Run `node check_alternating.js`. It checked 4,672 ordered generator pairs across four finite-vector-space fixtures: alternating 3-dimensional quotients over F_2 and F_4 gave 12 and 28 classes; square-zero dimensions 4 over F_2 and 2 over F_4 gave 51 and 7 classes. A second reviewer independently reproduced the 4,096-pair F_4 count (28 classes, 21 lines, 21 planes, five zero-product planes); this is overlapping evidence, not an additional distinct-instance count.

Numerical diagnostics are finite and are not a substitute for the analytic proof. No formal proof-assistant certification or external referee acceptance is asserted.