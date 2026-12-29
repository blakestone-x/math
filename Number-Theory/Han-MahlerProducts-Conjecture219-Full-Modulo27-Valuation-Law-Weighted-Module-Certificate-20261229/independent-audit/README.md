# Independent verification of Han Conjecture 2.19

These three scripts are independent reproductions of the proof certificate for the valuation law in Han's Conjecture 2.19. They use Python 3, NumPy, SciPy and SymPy. They require no input files or network access.

Run:

```sh
python -m pip install numpy scipy sympy
python verify_independent.py
python check_cf.py
python check_finite.py
```

- `verify_independent.py` constructs tuple-exponent polynomial arithmetic and sparse exact integer Cartier/Mahler transition matrices. Its reachability-module closure keeps both unit and torsion pivot rows without replacement, reinsertion, or annihilator scheduling. It checks all accepting reachable rows, not a bounded sample of indices. Termination of the queue proves forward invariance of the span and validates the scalar and cross identities for all indices in the manuscript.
- `check_cf.py` independently calculates the mod-3 Laurent continued fraction directly from the quadratic radicand, using exact SymPy polynomial division.
- `check_finite.py` independently computes the first 149 applicable Hankel determinants modulo 27 by minimal-valuation elimination. This is solely a finite corroboration, not the all-index proof.

`verification.txt` records the exact successful run. The matrix arithmetic uses integer types, never floating point. The mathematical reduction to the scalar and cross identities is established in the manuscript; the code verifies the finite reachable modules.
