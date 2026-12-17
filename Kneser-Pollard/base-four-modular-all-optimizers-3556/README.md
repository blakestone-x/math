# Every optimal base-four modular digit alphabet

This classifies all maximizing alphabets modulo 16 for **every positive number of addends**. In two residue classes, noninterval digits win and an exact integer sign decides the winning translations. Each of the two translation parities wins half the time in each of those classes, and the choice never becomes periodic.

The proof uses exact Fourier bounds for the infinite tail and exhaustive integer replay for the first 63 counts. It concerns the same input and output alphabet and zero **terminal modular** carry, not ordinary column addition or the absence of intermediate carries.

- [Full proof and exact winning rule](theorem.md)
- [Independent audit](independent-audit.md)
- Run `python3 verify.py` for the orbit census, exact finite replay, and the algebraic guards. The standard library is sufficient.
