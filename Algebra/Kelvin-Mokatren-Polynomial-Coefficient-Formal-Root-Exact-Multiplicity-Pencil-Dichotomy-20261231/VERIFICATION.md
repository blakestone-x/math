# Verification

Two independent cold mathematical reviews passed the global factor criterion, exact squarefree grouping, low-degree dichotomy and homogeneous pencil application. Independent review of the invertible-exponent arbitrary-characteristic and Krull-domain extensions also passed, including inseparable root multiplicities, integer-integral translation and finite height-one support.

The exact Q[x] checker compares the squarefree criterion to constructed irreducible factors, the low-degree coefficient criterion, and the independent formal derivative recurrence kFG'=F'G.

    python checker.py > replay.out
    diff -u checker.out replay.out

It uses Python with SymPy. Expected output records 448 constructed polynomials (120 positive, 328 negative) and 114 homogeneous binary pencils (31 positive, 83 negative). In total 562 exact cases, including 175 degree-bounded coefficient checks. Every negative has an explicit first nonpolynomial coefficient, at index at most 13; every positive passes the attempted 32 coefficients. The analytic proof, not the finite corroboration, establishes all orders. These results do not imply a universal truncation bound.

No Lean formalization, external peer-review or absolute first-priority status is claimed.
