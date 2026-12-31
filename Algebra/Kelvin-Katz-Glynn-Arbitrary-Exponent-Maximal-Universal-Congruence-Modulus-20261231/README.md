# Exact maximal universal congruence modulus in Glynn's determinant formula

[Manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md) · [Exact checker](verify.js)

[Glynn's determinant identity](https://doi.org/10.1017/S0004972700031890), recently revisited by [Eric Katz](https://arxiv.org/abs/2612.48655v1), compares a central coefficient in a product of powers of linear forms with a power of the determinant. The classical modular result treats exponent p−1 in characteristic p, and Katz extends it to p^e−1.

We determine the **largest possible universal congruence modulus for every positive integer exponent s**, independently of matrix size m≥2. It is the squarefree product of precisely the primes p for which every base-p digit of s is zero or p−1.

Consequences:

- Every exponent works in characteristic two, not only exponents of the form 2^e−1.
- No characteristic divisible by a prime square satisfies the universal polynomial identity.
- The criterion is exact over arbitrary nonzero commutative unital rings, including composite characteristic.
- For each qualifying prime, the determinant-power coefficients that survive modulo p are exactly the digitwise carry-free contingency tables. In characteristic two, their number is (m!) raised to the number of set bits of s.

The proof uses an exact no-carry coefficient factorization across Frobenius digits, a two-dimensional specialization, and an elementary binomial valuation obstruction to prime squares.

This is a universal polynomial identity, not a classification of equality of polynomial functions on a particular finite field. The original fixed-prime Glynn theorem, the Katz prime-power extension, and classical Lucas and Kummer facts are expressly credited.

Two independent internal mathematical audits passed. Exact integer diagnostics checked 31,625 two-dimensional coefficient inputs and 18,752 multivariate exponent tables. External review and publication priority remain provisional.
