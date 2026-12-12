# A264947 audit and replay

The claim is the determinantal recurrence in equation (7), not a short expanded recurrence. The proof specifies the polynomial coefficients exactly without any input sequence terms. We used the finite geometry and determinant checks below; the much larger full coefficient extraction was not run.

- `python3 audit.py` independently checks the geometric rank hypotheses over the rationals (including the additional line G₈), the spectral Jacobian, and the exact one-row transfer factorization.
- `python3 geometry.py` gives another check of the binary restrictions.
- `python3 minor.py` directly evaluates the three 861-by-861 minors modulo 1,000,003 at the specified deformation point. Their nonzero residues certify that the inverses used in the proof exist. This needs SymPy and python-flint.
- `python3 extract.py` checks the dimensions and performs algebraic smoke tests. `python3 extract.py --full` is the literal, potentially expensive coefficient extraction; the supplied results do not claim to have executed it.

For practical exact term computation (separate from the recurrence):

```sh
g++ -O3 -std=c++17 balanced.cpp -lgmpxx -lgmp -o balanced
g++ -O3 -std=c++17 lag.cpp -lgmpxx -lgmp -o lag
./balanced 128 > balanced-replay.txt
./lag 128 > lag-replay.txt
python3 check_terms.py balanced-replay.txt lag-replay.txt
```

For the source comparison, pass a local copy of [Koutschan's official b-file](https://oeis.org/A264947/b264947.txt) as the last argument. Both engines matched all 80 b-file terms and each other through 128. On one cloud-computer run, with compiler and dependency startup excluded, the ordered-last-symbol algorithm took 5.66 seconds at width 128 with peak RSS 139,520 KiB. This is an observed run, not a controlled performance comparison to the computation described in the 2023 paper.
