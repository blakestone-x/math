# Exact replay

Run with Python 3, standard library only:

    python certificate.py

Observed stdout:

    PASS 234 15 min lower numerator 395719217797671739882133470 scale 1000000000000000000000000000000

The computation covers [9/10, 9999/10000] by 234 accepted closed intervals with disjoint interiors. Max bisection depth is 15. Every accepted interval has certified strictly positive scalar lower bound, and the code asserts both endpoint coverage inequalities. It uses only integers, exact rational fractions, integer square root, and outward rounding.

SHA256 of exact certificate: af37063a95a2b8deb4f47d975e648a2b7574cb7fed4e2fd8ef15e05d1affc5b1.
