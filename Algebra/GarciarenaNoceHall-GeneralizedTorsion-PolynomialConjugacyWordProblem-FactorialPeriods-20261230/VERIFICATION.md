# Verification record (30 December 2026)

## Exact scope

The theorem concerns a single fixed two-generator, recursively presented, torsion-free, residually finite solvable group of derived length exactly three. The algorithms decide ordinary equality, conjugacy and power membership for uncompressed words over the fixed generators. The generalized torsion problem is c.e.-complete, even for the nonidentity elements used in the reduction. There is no total computable bound on their generalized orders. The proof does not give an ordinary finite presentation, residual finiteness specifically by finite 2-groups, a polynomial-length explicit conjugator, or an algorithm for all solvable groups.

## Independent mathematical checks

Two fresh independent mathematical reconstructions of the frozen 20,111-byte proof both passed. The checks covered:

1. The explicit class-two group and shift, torsion-freeness, exactly three derived steps, and recursive presentation; bounded simulation and factorial bit length.
2. The exact generalized torsion subgroup, positive shift multiplicity, halting reduction and generalized order.
3. Finite cyclic rotation quotient at factorial L, inherited relations precisely for finite periods smaller than L, separation of circular distances and the opposite orientation, residual finite separation.
4. Conjugacy equations obtained by direct multiplication, normalization of conjugator shift modulo a nonzero input shift, Laurent finite-support division, and quotient by 1 minus a shift. A future unknown factorial period is divisible by every already-tested modulus.
5. Zero shift with nonzero base vector: extreme-distance wedge support bound, noncancellation of the at-most-two opposite extreme contributions since finite period exceeds distance, exact finite integer coefficient system, binary polynomial Smith/Hermite solvability.
6. Central-only conjugacy: finite small periods, bounded large-period representatives, factorial divisibility chain, small coset stabilizers, exact generalized CRT.
7. Ordinary power membership and the contrasting power-of-two-period group, whose conjugacy is also c.e.-complete.

Two editorial corrections were made in the final TeX: the inherited quotient relation rule is finite m<L (equivalently not divisible by L for factorial periods); and the commuting equation has wedge right side y minus the shifted z. The latter is used with its correct sign. Neither correction changes the stated theorem.

## Reproducible finite diagnostic

Run with Python 3 and SymPy 1.14:

```sh
python verify_cp.py
```

The fixed-seed synthetic factorial/infinite-period test suite independently checks:
- 500 constructed conjugacies,
- 500 normal-form comparisons,
- 1,500 extreme-distance support bounds,
- 1,500 central congruence comparisons against independent full-period calculations,
- 120 central conjugacy positive cases.

The exact output matches checker.log byte-for-byte on replay. This is a finite diagnostic, not a proof of halting undecidability or all-input correctness; those are proved in the manuscript. No full Lean formalization or external expert acceptance is asserted.

## Literature and priority

P. Hall's classical shifted free class-two construction (1954, p. 435) is explicitly credited. Arzhantseva–Lafont–Minasyan, arXiv:1109.2225v2, Proposition 3.2, pp. 7–8, uses delayed central quotients for undecidable *ordinary* torsion with decidable word problem. That is a crucial antecedent, not this torsion-free orbital generalized-torsion construction. Kannan–Bachem (1979) supplies the polynomial bit-complexity integer linear algebra. The actual Garciarena–Noce source arXiv:2612.45372v1, dated December 2026, and Dong's metabelian Group Problem theorem are separately credited. Targeted historical and current searches, the live 14,045-paper WRS index, and the existing research repository did not identify the exact factorial-conjugacy result; this is a provisional screening, not a certified absolute priority statement.

## Build

The final manuscript compiled twice with LaTeX and no errors or warning/overfull lines in the second log. All nine pages were rendered and visually checked.
