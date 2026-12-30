# Exact minimum derived length three for nonsquarefree power equations

The complete theorem from the [derived-length-three paper](../README.md) is formalized in Lean 4.

For every positive nonsquarefree integer n, the least derived-length bound allowing finite groups with arbitrarily small **positive** power-word failure probability is exactly three. More precisely, the predicate `NoGapAtDerivedBound n d` is equivalent to `3 ≤ d`. It quantifies over every positive rational ε and finite groups G with derived series trivial at step d and

`0 < |{g ∈ G : gⁿ ≠ 1}| / |G| < ε.`

The upper construction uses explicit finite p-groups. For prime p and nonnegative s,r, `ActualG` has third derived subgroup trivial and its exact probability of a nontrivial p^(s+2)-power is

`p^(-r) ((p−1)/p)^2.`

The lower bound proves that every finite metabelian group with a positive failure probability has failure fraction at least `1/2^(2n−1)`. Thus the examples can be taken to have derived length **exactly** three.

The main theorem is `YankovskiyMinimum.exact_minimum_derived_length`; `YankovskiyMinimum.exact_three_pgroup_examples` gives the explicit examples. The lower theorem `YankovskiyGap.metabelian_power_gap` holds for every positive integer exponent.

| Module | Mathematical content |
|---|---|
| YankBase | Polynomial block identities, norm and finite counting |
| YankGroup | Concrete finite group and action |
| YankCentral | Central product and its exact properties |
| YankLift | Higher-power semidirect group construction |
| YankNorm | Literal power failure criterion and exact probability |
| YankFinal | Arbitrarily small positive failure fraction for every nonsquarefree exponent |
| YankGap | Metabelian power-word lower bound |
| YankMinimum | Both directions of the exact minimum and the explicit examples |

[Build and proof-check records](VERIFICATION.md) · [Reproduce](build.sh)
