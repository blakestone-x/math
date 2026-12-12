# Lean proof of the exact centered binomial block transfer

This formalizes Sections 2–3 of the binary Franel manuscript insofar as they consist of **finite rational identities**. The 2-adic coefficient filtration, powers of two dividing the kernel errors, averaging contraction and subsequent analytic propagation are not yet Lean theorems. In particular, this file does not by itself formalize the exponent-pair valuation for \(q\ge6\).

## Main declarations

- `choose_eq_pascal` identifies the recursively defined binomial coefficients at every row and index with the actual Pascal lists in `UniformSmallRows.lean`. The adjacent-coefficient identity and row reflection are both proved for arbitrary rows, not enumerated at fixed sizes.
- `even_entry` and `odd_entry` give the manuscript's two pointwise binomial formulas at any positive parent length \(M\), for \(0\le j<M\). They follow by separating the even and odd factors of \(\prod_{i=1}^{k}(1-N/i)\) over the rationals. This uses the exact adjacent binomial coefficient identity rather than any unproved product formula.
- `ordinary_transfer` and `raw_transfer` sum these formulas for an arbitrary \(M\) and odd exponent \(r=2h+1\). The alternating version applies to every rational-valued test function on natural indices.
- `centered_project` proves that replacing a function by its odd part under \(t\mapsto-1-t\) leaves the exact alternating trace unchanged, on every row of even length. This uses binomial reflection and the sign flip of the alternating trace, not any hypothesis on the input function.
- `dyadic_alternating_transfer` and `dyadic_franel_transfer` give, for every \(q\ge2\) and \(r=2h+1\), the exact identities
  \[
  A_q^r(g)=4A_{q-1}^r(L_q^r g),\qquad
  F_q(r)=2^q A_{q-1}^r(G_q^r).
  \]
  Here \(g\) is any function from integers to rationals, \(A_q^r\) is the signed binomial-power sum at the centered coordinate \(k-2^{q-1}\), and \(F_q(r)\) is literally `WiesnerSmallRows.franel`, coerced from naturals. The definitions of \(L_q^r\) and \(G_q^r\) include both odd projection and the final division by \(4\) and \(2^q\), respectively. Their odd-denominator products are defined only via finite rational operations. Lean's padded integer-to-natural conversion is proved equal to the intended index at every position in the summation.

The mathematical argument is independent of the four earlier residue tables; the sole project dependency is `UniformSmallRows.lean` so that the two modules share the same actual count definitions. The exponent parameter \(h\) ranges over all naturals.

## Replay

Use stock Lean 4.24.0, commit `797c613eb9b6d4ec95db23e3e00af9ac6657f24b`. Beside `UniformSmallRows.lean`, place `BinomialBlock.lean` and run:

```sh
LEAN_PATH=. lean -j1 -o UniformSmallRows.olean UniformSmallRows.lean
LEAN_PATH=. lean -j1 -o BinomialBlock.olean BinomialBlock.lean
python3 -B verify_binomial_block.py
```

All seven printed axiom reports for the new public declarations contain only `[propext, Classical.choice, Quot.sound]`. There is no Mathlib, native evaluation, or `sorry`. The independent Python diagnostic uses `math.comb` and exact fractions; it verifies nine finite rows, including lengths that are not powers of two, for exponents \(1,3,5,9\), four rational test functions and the exact pointwise binomial identities. This is a check separate from the universal Lean proof.
