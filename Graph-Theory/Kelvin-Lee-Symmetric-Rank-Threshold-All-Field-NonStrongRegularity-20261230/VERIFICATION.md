# Verification
Three independent nonauthor mathematical reviews passed. Each checked the nonsingular symmetric-matrix recurrence, the real-restricted character eigenvalue via adjacent-rank cancellation, characteristic-two validity, the uniform eigenvalue bound, the trace-form clique (including even-dimensional restriction), and the strongly regular graph contradiction. These are internal independent reviews, not external journal or expert certification.

The exact author checker was independently replayed by one reviewer, with matching results:
```
PASS 17 field/dimension cases 114113 literal matrices 57 rank bins 816 exact large-parameter bounds
```
Run `python3 check.py` (standard library only). SHA256 of the replayed checker: `fd566454eeaa93f08b549cec01fe2a766afe14d4566e794acefa6b9a93e5e28d`. Literal finite field arithmetic for q=2,3,4,5,8 includes polynomial-basis GF(4) and GF(8). For each rank bin the checker compares literal matrix counts, coordinate character-sum coefficients, and the cumulative alternating-rank identity. Exact integer inequalities are tested for listed prime powers through 125 and k=2,...,25. The finite tests corroborate, but do not replace, the all-parameter analytic proof. No floating-point spectral tests, general graph enumeration, or independent Lean compilation of the cited Omega result are claimed.

Source attribution is explicit: Lee's small cases and source question; Omega's existing single binary counterexample; Schmidt's prior association scheme spectra and code constructions. No first negative claim or comprehensive priority guarantee.
