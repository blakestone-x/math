# Complete Lean replay: original binary equality residual

Build the [29-module all-row exponent-pair source DAG](all-row-exponent-pair.md) in this directory, then append the following modules. Lean 4.24.0, commit 797c613eb9b6d4ec95db23e3e00af9ac6657f24b; no Mathlib.

```sh
export LEAN_PATH=.
for m in TieAveraging TieTrace TieOrdinaryUnit TieFiniteArithmetic TieFiniteCertificate TieExponentStability BinaryEqualityTie; do
  lean -j1 -o "$m.olean" "$m.lean" || exit 1
done
```

Public endpoints are in `BinaryEqualityTie.lean`:

- `WiesnerTie.tie_unit`: for every q ≥ 3 and m = 2^q − 3q + 2, the actual normalized increment `(F_q(2^m+1) − F_q(1)) / 2^(3q+m−3)` has residue 3 modulo 8. Here division is exact in the completed dyadic residue ring.
- `WiesnerTie.equality_tie_order`: the exact dyadic order of the natural Franel sum at those exponents is 2^q + 1.
- `WiesnerTie.original_binary_order`: for every q ≥ 2, m ≥ 1, on the actual Pascal row of length 2^q, the exact dyadic order is min(2^q−1, 3q+m−3) when those two quantities differ and 2^q+1 when they coincide.
- `WiesnerTie.original_row_one`: the q = 1 order is 1.

The only Lean axioms on the main endpoints are propext, Classical.choice and Quot.sound. There is no external algebra package, admitted lemma, native oracle, conditional base assertion, or assumed arithmetic residue. This is the binary d = 1 family; a separate odd-multiplier Hensel classification and arbitrary non-dyadic row lengths are outside scope.

## Proof architecture

1. `TieAveraging` (imports AllRowExponentPair): for an arbitrary odd completed test, consecutive iterates of the normalized averaging differ by an odd W(k) remainder after k steps. The known weighted rank-one theorem is used on the actual completed series, not just its values modulo 2.
2. `TieTrace` (imports TieAveraging): the actual normalized pair trace C reduces to the previous row and plain averaging mod 8 once q ≥ 7. The stronger first-exponent trace estimate is proved by exact evenness on row q = 4, its vanishing on the line 1+2t, and the rank-one/weighted correction at q = 5. It propagates with the actual normalized kernel.
3. `TieOrdinaryUnit` (imports TieTrace): G's ordinary trace gives the normalized Franel unit. For q ≥ 10 and m ≥ 3, it is the residue of C on q = 6 against the third average of the reciprocal line.
4. `TieFiniteArithmetic` (imports TieOrdinaryUnit): exact linear-step row generation is proved equivalent to Pascal recursion; the capped modular doubling evaluator is proved equal to the exact quotient at the desired modulus.
5. `TieFiniteCertificate` (imports TieFiniteArithmetic): the eight finite anchor residues q = 3…10 are computed by ordinary stock `decide`, using bounded modular integers rather than full exponent powers.
6. `TieExponentStability` (imports TieFiniteArithmetic): the level-six functional is unchanged modulo 8 for every m ≥ 11, uniformly in its odd completed test. This improves the m ≥ 15 bound used in the original exposition.
7. `BinaryEqualityTie` (imports TieFiniteCertificate and TieExponentStability): the transferred large rows equal the verified q = 10 residue; the exact first-power binomial theorem and midpoint conversion yield the final natural valuation and its off-tie corollary.
