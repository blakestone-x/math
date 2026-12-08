# Fathom proof batch 31: exact Franel exponent-pair law in Lean

Let F_q(r) be the sum of the r-th powers of the binomial coefficients in Pascal row 2^q−1. For every q≥2 and positive odd r>s,

```
v₂(F_q(r) − F_q(s)) = 3q − 3 + v₂(r − s).
```

This gives an exact order, rather than a divisibility lower bound, for all pairs of odd exponents on all those rows. It specializes to the centered at-first-power formula by taking s=1. It neither covers arbitrary Pascal rows nor machine-proves the separate valuation tie for the undifferenced sum. See the [project scope and original question](../Franel-dyadic-transfer/README.md).

- [Lean theorem statements](../Franel-dyadic-transfer/AllRowExponentPair.lean)
- [Proof map and clean replay](../Franel-dyadic-transfer/all-row-exponent-pair.md)
- [Independent exact finite check](../Franel-dyadic-transfer/verify_all_row_exponent_pair.py)

The 29-module dependency chain was independently rebuilt from source in stock Lean 4.24.0 with no prebuilt local modules or Mathlib. Both public endpoints report only `propext`, `Classical.choice`, and `Quot.sound`. The Python checker separately passed all 260 diagnostic midpoint residues and is not part of the proof.
