# Verification

Independent nonauthor analytical reviews by two workers passed both stated scopes. Both independently executed the exact frozen Python wrappers, with all terminal counts/margins matching the author run. The root and fresh reviewer reconstructions verified probability restoration, covariance loss coefficients, aggregate constraints, McCormick directions, exact dual arithmetic, finite domain coverage, and terminal checks. This is internal independent verification, not journal peer review.

## Reproduce
Python 3 with NumPy and SciPy (tested with SciPy 1.17 and bundled HiGHS). The programs use SciPy's internal HiGHS binding to propose rational multipliers. No network or input data required.
```sh
OPENBLAS_NUM_THREADS=1 python verify-broad.py
OPENBLAS_NUM_THREADS=1 python verify-sixth.py
```
Check both exit status and terminal outputs below. The files' SHA-256 digests including final newline:
- verify-broad.py (30,373 bytes): `3694d098683e837872ec165230a06b5487f979bf89d2ef1c227e892693957a01`
- verify-sixth.py (33,101 bytes): `c751695c0938603c178ea4fe1d7f0dac9c083aac6f8607cdef9d3b8295a242c6`

## Broad interval
```
PAIR CATEGORY PASS 0   # lower bound 12.3237166958367
PAIR CATEGORY PASS 1   # lower bound 12.32898399634745
PAIR CATEGORY PASS 2   # lower bound 12.322838189119729
PAIR CATEGORY PASS 3   # lower bound 12.32676658940031
PAIR CATEGORY PASS 4   # lower bound 12.492299118760126
PAIR CATEGORY PASS 5   # exact baseline cap contradiction
```
Each category is asserted. Unsafe lists empty for the first five. Exact probability upper bounds displayed .02805247880950029, .02812971531723338, .028289350095682887, .028781024990539857, .013746613503088822; empty lower .34256055363321797. The sixth category passes before pair-law construction. The displayed decimals are rounded; all comparisons use exact `Fraction` arithmetic. The code contains unused earlier exploratory routines; only the terminal wrapper establishes this theorem.

## Full sixth-row case
Terminal line, excluding elapsed seconds:
```
HARD DONE 5 35 14 4 0 0 0 0 0 13
```
35 visited nodes; 14 exact LP exclusions, 4 geometric exclusions, zero range-only exclusions, zero pair-law enhancements and attempts, zero unresolved and zero pending nodes, max depth 13. Binary identity 35=2*(14+4)-1. Minimum displayed strict LP lower bound 12.011576556858099. The exact cap checks and end-of-tree assertions passed. Do not interpret the unused optional enhancement routines as verified additional theorems.

No aggregate node total multiplies overlapping author and reviewer replays. No claims outside the two stated theorem scopes.
