# Exact prime-dimensional solvable matrix tuples and sub-p² valuations

For an odd prime p, q=p^f, and an arbitrary ordered tuple length m≥2, we count simultaneous conjugacy classes of absolutely irreducible p×p matrix tuples over F_q that generate a solvable Lie algebra:
```
A_{p,m}(q) = q^(2m) (q^m−1)/(q²−1) × [(q+1)q^((p−1)(m−1))−q^m−1].
```
(The displayed formula is ordinary exact integer arithmetic.)

Using a finite generating polynomial P(x)=A_{p,m}(x)/(x−1), with its exponents repeated according to multiplicity and sorted as w_i, write T_s=Σ_{i=1}^s w_i. Then for n=sp+r<p², 0≤r<p, the valuation of the number of all ordered solvable m-tuples in gl_n(F_q) is f[binom(n,2)+mr+T_s]. For pgl_n it is that value minus mf.

The work independently reconstructs the prime-dimensional marking classification developed in [Gutiérrez–Newton–Towers, arXiv:2612.33011v1](https://arxiv.org/html/2612.33011v1), and extends its proposed conditional pair formula and subcritical valuation to arbitrary tuple arity. Their pair formula, marking mechanism, submodule-lattice recurrence, Frobenius orbit and q-binomial techniques are credited; Block's classical dimension theorem is an essential prior. **No count at dimension p² or larger is asserted.**

A short appendix records the characteristic-two cases n<4 as direct consequences of Block's classical dimension theorem and Markus Reineke's explicit prior unrestricted dimension-two and dimension-three irreducible counts ([arXiv:2510.06959v1, Example 4.6](https://arxiv.org/html/2510.06959v1#S4)). This is a contextual synthesis, not a new irreducible enumeration result.

## Files and checks
- manuscript.tex: complete proof.
- VERIFICATION.md: exact independent review outcomes, checker descriptions, source and scope.
- check_prior.js: Node.js independent modular arithmetic diagnostic.
- check_cold.py: Python 3 independent exact Fraction/polynomial arithmetic diagnostic.
- check_exponents.js: author finite integer recurrence exponent inequality diagnostic.
- check_binary.js: independent exhaustive 262,144 ordered gl₃(F₂) pair checks, exact Lie closure and derived series.

The computations corroborate finite algebraic and valuation identities; they are not exhaustive matrix-tuple enumeration or a formal proof-assistant verification. The proof supplies the unrestricted arithmetic completeness in the stated dimensions. No external peer review or absolute priority is claimed.

