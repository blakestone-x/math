# Reproduce the exact LP checker

Python 3.10+; no external libraries required for verification. From this directory:

```bash
python check.py --verify-suite certificates.json
````
Expected output: exact verified supplied cases: 25. The 25 regression tests include signed vs PSD paths, stars and odd/even branching examples. `python check.py --help` describes input explicit edge lists, LP export and optional solver mode. Optional SciPy/HiGHS proposes candidate primal or Farkas certificates; all reported decisions are then checked by exact rational Fraction arithmetic. Failed rational reconstruction is reported as unverified, not a proof. The mathematical theorem gives general decision correctness; the suite does not certify every tree pair.

Root replay on Dec22: exit code 0, exact verified supplied cases: 25, with no solver invocation.
