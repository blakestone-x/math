# Lean: Cameron–Preece H83 complete affirmative witness

This package formalizes the actual multiplicative group of units of the prime field ZMod 118819 and the four-generator arithmetic progression 17314, 55926, 94538, 14331, with common difference 38612 modulo the prime.

The primality certificate, nonidentity of the units, three modular arithmetic-progression equations, and exact orders 41, 7, 9, 46 are proved with kernel evaluation. The factors are the actual subgroups `Subgroup.zpowers g1`, etc., not abstract groups assigned those orders.

`productMap` is the natural multiplication homomorphism from their direct product into the actual unit group. `product_order` proves the order factorization for every domain element (using the pairwise coprime divisor orders), `product_injective` proves trivial kernel, and `cardinality_factors` and `cardinality_units` prove equal cardinalities 118818. The bijection is made into the literal multiplicative equivalence `actual_direct_product`, with evaluation formula `direct_product_literal`. `H83_positive_answer` packages the historical existence question's affirmative answer.

The separate exhaustive least-prime result from the manuscript is not claimed as formally verified here. No unchecked native arithmetic or axioms.

Lean 4.30.0-rc1, Mathlib commit `a090f46da78e9af11fee348cd7ee47bf8dd219d2`. Set `MATHLIB_ROOT` and `LEAN_BIN`; run `bash build.sh` for a fresh source compilation and independent import report of all 27 named declarations.

Associated paper: [parent manuscript](../paper.md), in the same immutable Git checkout.
