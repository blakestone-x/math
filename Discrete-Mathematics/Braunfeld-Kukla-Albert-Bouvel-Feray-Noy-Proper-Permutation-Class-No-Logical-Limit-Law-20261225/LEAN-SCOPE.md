# Verified finite marker-avoidance bound — Lean 4.19.0

The exact finite bound in the paper has been kernel-checked using Lean 4.19.0 with Std only. The independently replayed declarations include the explicit two-order embedding, forced marker occurrence, exact finite word count, and bound on distinct decoded representations. The final decoding bridge takes semantic preservation as a hypothesis. The Pantone–Vatter growth theorem, asymptotic good-encoding injectivity, and logical limit nonexistence argument are **not** formally verified here.

To reproduce in a clean directory using official Lean 4.19.0:

```sh
lean --version
lean -o MarkerAvoidance.olean MarkerAvoidance.lean
printf 'import MarkerAvoidance\n#print axioms MarkerAvoidance.decoded_avoider_bound\n#print axioms MarkerAvoidance.encoded_word_avoider_bound\n#print axioms MarkerAvoidance.contiguous_block_forces\n' | LEAN_PATH="$PWD" lean --stdin
```

Expected axioms: propext, Classical.choice, Quot.sound only. No Mathlib dependency. See [source](MarkerAvoidance.lean) and [verification receipt](LEAN-RECEIPT.md).
