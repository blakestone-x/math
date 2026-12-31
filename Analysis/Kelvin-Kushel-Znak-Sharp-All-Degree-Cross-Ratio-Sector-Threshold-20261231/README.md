# Exact coefficient cross-ratio thresholds for polynomial zero-free sectors

For every integer step M≥3 and every positive-coefficient degree n>M polynomial, determine the least universal constant C that guarantees no zero in the open sector |arg z|<π/M from the coefficient inequalities b_i b_(i+M−1) ≥ C b_(i−1) b_(i+M).

There are three exact regimes:

- M<n≤2M−1: C=1.
- 2M≤n≤3M−2: C=A_M, the unique solution A_M>1 of A_M^(M−2)(A_M−1)=1.
- n≥3M−1: C=B_M, the unique solution B_M>1 of B_M^(M−1)(sqrt(B_M)−1)=1.

The last threshold also holds sharply for entire power series with all positive coefficients. Every constant is attained as an inclusive sufficient condition; any smaller constant has positive-coefficient counterexamples with roots strictly inside the forbidden sector. The proof directly interlaces the negative roots of residue polynomials and compares their phases. It addresses sector exclusion, not generalized Hurwitz matrix total nonnegativity.

The ordinary M=2 thresholds are exact existing work (Nie–Xie 1987, Xie–Xie 1988, Katkova–Vishnyakova 2008), included solely to confirm the known specialization. The new scope is M≥3. Earlier generalized Hurwitz/Veronese interlacing and negative-root location prior are credited.

The exact rational witness checker runs with `node checker.js`. It verifies 30 positive-coefficient polynomial witnesses for M=3,…,12, including their exact rational complex roots and sector constraints. The arbitrary-order proof is analytic, not a finite extrapolation. External originality and peer review remain provisional.


[Paper](paper.pdf) · [TeX](paper.tex) · [Verification](VERIFICATION.md) · [Checker](checker.js)
