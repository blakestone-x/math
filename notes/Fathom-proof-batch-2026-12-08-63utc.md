# Fathom proof batch 63: the 5-adic collision splits at the second digit

The [all-level analytic proof](../Franel-prime-power-rows/five-defect-separation.md) shows that the other simple root of the corrected signed cubic transfer defect is 9 mod 25 at every level q≥2. Thus it is exactly one power of 5 away from the fixed root −1: their difference has valuation one. This upgrades the previous six-level check to a universal theorem for the signed defect, not for ordinary individual Franel sums.

The [Python diagnostic](../Franel-prime-power-rows/verify_five_defect_separation.py) independently passed 1,713 bounded exact checks, including each level q=2 through 8. The all-level result comes from harmonic block expansions and Abel summation, not from extrapolation. It is not a Lean verification.
