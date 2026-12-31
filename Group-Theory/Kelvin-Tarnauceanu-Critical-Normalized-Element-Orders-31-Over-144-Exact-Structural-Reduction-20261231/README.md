# Critical normalized element-order sum 31/144: exact structural reduction

For a finite **noncyclic** group G, put ψ''(G) = (sum of the orders of all elements)/|G|². The exact theorem proved here is:

> ψ''(G)=31/144 if and only if G is isomorphic to A₄ or to C₂ × C₂ × C_m for an odd m with ψ''(C_m)=31/63.

Thus any additional example must be abelian, and all supersolvable nonnilpotent groups are excluded. The remaining explicit odd-cyclic equation is **not solved** in full: the paper proves that any solution requires at least five distinct prime factors, is not squarefree, and has largest prime factor greater than 1000. We do not prove or disprove the full uniqueness claim in Marius Tărnăuceanu's [arXiv:2612.03420v1](https://arxiv.org/html/2612.03420v1), Theorem 1.1(d).

The proof uses parity of the element-order sum, the prior supersolvability threshold, the coset action for cyclic index at most four, and a complete enumeration of order-four actions on the normal odd Hall subgroup. The paper also records a separate modular 2-group element-order formula correction in source version 1; it does not claim the other critical-value classifications are false.

## Files
- `manuscript.tex`: complete mathematical proof.
- `verification.md`: independent review scope, source/prior checks, and diagnostic details.
- `check_arithmetic.py`: exact prime-cutoff certificate, directly run with `python3 check_arithmetic.py`. It excludes every largest prime factor at most 1000 with no bound on m itself.
- `check.js`: independent exact finite-action diagnostic; run with Node.js (`node check.js`). It checks all C₄ and V₄ actions on odd cyclic groups of order at most 151, not the unrestricted cyclic arithmetic equation.

The supersolvability threshold and the nonsupersolvable argument are credited to Tărnăuceanu. Classical cyclic sums, quotient monotonicity and group-theoretic structure are not claimed as new. Mathematical peer review and absolute priority remain unestablished.

