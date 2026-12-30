# Exact parity of the special periplectic conical nilpotent closure

For the odd geometric nilpotent cone N of spe(n) over the complex numbers, n≥3, this paper proves:

- N is irreducible of dimension n²−floor(n/2)−1.
- The closure of the conical nilpotent subset equals N exactly for even n.
- For odd n the conical closure has codimension precisely one in N.
- The generic Jordan type is (2n−2,2) for odd n, and (2n−2,1,1) for even n.

The final conjecture in [Entova-Aizenbud–Serganova, Section 6, p. 24](https://arxiv.org/pdf/2612.46171) asserts strict **closure** inclusion for every n≥5. The result confirms it for odd n and refutes it for even n≥6. Their separate pointwise strict inclusion for n≥5 remains true: a proper subset can be dense.

The proof excludes every lower-rank and nonregular stratum by dimension, establishes irreducibility of the remaining determinant fibers, and determines the generic Jordan forms. The source's Table 1 equations, n=3 strict closure/dimension and n=4 pointwise equality, and conical Jordan criteria are prior.

- manuscript.tex / manuscript.pdf: self-contained proof using cited standard symplectic nilcone and source criteria.
- VERIFICATION.md: independent review and scope.
- independent_checker.py: exact SymPy examples for n=3,…,12 (`python3 independent_checker.py`).

No claim of scheme-theoretic reducedness, normality, unrestricted orbit classification or external acceptance.

- `author_checker.py`: additional exact rational matrix witness construction, 24 cases n=3,…,26 and 720 rank-of-power checks.
