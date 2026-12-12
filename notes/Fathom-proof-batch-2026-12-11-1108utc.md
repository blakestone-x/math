# Fathom proof batch 1108: the A264946 recurrence

**The Kauers–Koutschan recurrence is proved as stated.** For Hardin's balanced three-row arrays, the order-nine, degree-thirteen recurrence recorded in [A264946](https://oeis.org/A264946) holds for every positive width. This is separate from the earlier asymptotic result in batch 1107. It is not a minimal-order assertion or a result about four rows.

- [Theorem, proof and replay directions](../A264946/order-nine-recurrence-1108/theorem.md)
- [Standalone exact Node certificate](../A264946/order-nine-recurrence-1108/verify.cjs) and [coefficient data](../A264946/order-nine-recurrence-1108/recurrence.json)
- [Independent exact SymPy replay](../A264946/order-nine-recurrence-1108/verify_sympy.py) and [structural and source audit](../A264946/order-nine-recurrence-1108/audit.py)

The third symmetric power of the row transfer yields two rational pullbacks of the central multinomial Gauss series. The conjectured recurrence becomes five exact zero polynomial identities; the independently implemented polynomial replay gives the same answer. Finite agreement with the published terms is only a supplementary check.
