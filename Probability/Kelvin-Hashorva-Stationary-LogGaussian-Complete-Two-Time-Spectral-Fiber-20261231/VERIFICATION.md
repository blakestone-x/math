# Verification

## Result and scope

Theorem 1 and its corollary characterize the complete family of stationary continuous real-time log-Gaussian particle intensities compatible with all two-time laws, normalized at time zero and retaining a common scalar intensity mass. The nonzero-frequency rank criterion treats singular, interior and saturated constraints. The result does not assert identification of stationarity outside the stationary class or from finitely many observed lags.

## Mathematical audits

Two independent internal auditors reconstructed the stationary-increment spectral representation via first-chaos unitary cocycle and Gaussian averaging; finite-measure Fourier uniqueness and row-sum extraction; exact Hashorva stationary and two-time observation conditions; measurable spectral existence, continuity, and local exponential integrability; pointwise kernel reduction, Schur complement, rank/saturation and global nonuniqueness. The root audit and a fresh flagship cold audit both passed.

## Exact finite check

Run:

```sh
node verify.js
```

Expected output:

```
{ checked: 4228, nonUnique: 1032, saturated: 49 }
```

The author and independent flagship both executed the same stored raw checker in V8 and obtained these exact counts. It exhausts integer lower-block entries from −5 through 5 for ranks up to four and sparse single-entry cases at rank five for scaled u equal to 0, 3/5 or 1. It compares integer-scaled principal-minor positive-semidefiniteness of I+K² (equivalent to positivity of I+iK for real skew K) with the normalized Schur criterion. In saturation it also verifies that the lower block kills the forced null direction. The reported nonUnique counter counts valid nonzero lower-block examples; it is not a count of distinct systems. All integer arithmetic lies in exact JS-number range for this small diagnostic. No stochastic simulation or numerical inference of the theorem.

## Attribution

Primary source E. Hashorva, arXiv:2612.47448v1, December 29, 2026, Lemma 4.1, Eqs. (20)–(21), and Corollary 4.3(iv). The source already proves the skew zero-row-sum ambiguity, the q≤2 identification statement and provides stationary/nonstationary examples. The matrix stationary-increment spectral principle is classical; see Didier–Pipiras arXiv:1102.1822 for matrix context. The proof includes its own derivation for the full covariance class. Matrix positivity/Schur complement are also standard.

Recent 90-day and older searches on exact source, spectral identifiability, matrix stationary-increment imaginary skew covariance and multihomogeneous particle-observation fibers did not return the exact pointwise rank and saturation criterion in this model. Search coverage is not exhaustive and publication priority remains provisional. Internal analytic and exact checks are not external peer review or formal Lean certification.
