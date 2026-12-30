# The nonsquarefree power-word gap construction in Lean 4

For every positive nonsquarefree integer n and every positive rational ε, there is a finite p-group G of derived length at most three for which

`0 < |{g ∈ G : gⁿ ≠ 1}| / |G| < ε.`

The construction is explicit. For a prime p and nonnegative s,r, the group `ActualG` has third derived subgroup trivial and the exact probability of a nontrivial p^(s+2)-power is

`p^(-r) ((p−1)/p)^2.`

The theorem `YankovskiyFinal.nonsquarefree_construction` transfers this to every nonsquarefree n by factoring out its prime-power part. It proves the upper construction in the [derived-length-three paper](../README.md). The separate lower bound excluding derived length two is not part of this Lean development.

| Module | Mathematical content |
|---|---|
| YankBase | Polynomial block identities, norm and finite counting |
| YankGroup | Concrete finite group and action |
| YankCentral | Central product and its exact properties |
| YankLift | Higher-power semidirect group construction |
| YankNorm | Literal power failure criterion and exact probability |
| YankFinal | Arbitrarily small positive failure fraction for every nonsquarefree exponent |

[Build and proof-check records](VERIFICATION.md) · [Reproduce](build.sh)
