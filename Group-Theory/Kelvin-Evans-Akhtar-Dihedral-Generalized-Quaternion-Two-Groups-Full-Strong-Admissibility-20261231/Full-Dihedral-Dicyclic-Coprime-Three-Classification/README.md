# Strong complete mappings of dihedral and dicyclic groups: all orders coprime to three

## Result

The residual mixed-order family of order 8u, with u>1 odd and coprime to 3, is strongly admissible both for dihedral and dicyclic groups. Writing their order as 4m, the new theorem covers m ≡ 2 (mod 4), m ≥ 10, gcd(m,3)=1 uniformly.

Combined with Evans's earlier results (2016, Lemma 1 and Theorems 10–12) and the audited pure two-group classification in PR #706:

- A dihedral group of order coprime to 3 is strongly admissible exactly when its order is divisible by 4, except order 8.
- A dicyclic group of order coprime to 3 is strongly admissible exactly when its order is divisible by 8, except order 8.

The construction reduces each output fiber to two low-coordinate occurrences, makes the rotation input/output constraints a forest, and solves reflection high-bit corrections by incidence on two cycles. It applies for all indicated m, not merely tested examples.

## Evidence and limitations

- Standalone manuscript: `manuscript.tex` (with PDF when compiled).
- Three independent checker implementations, including the author construction and two nonauthor audits.
- Author and each independent audit covered the same 340 parameters in the range 10 ≤ m ≤ 2048, 680 total groups, 2,790,720 inputs and 8,372,160 output values per implementation. The fresh checker also verified 116,280 rotation-constraint paths.
- No claim about orders divisible by three, arbitrary generalized dihedral groups, nilpotent groups, or externally confirmed originality. See VERIFICATION.md for prior-art limitations and exact audit receipts.

Source: [Evans 2016, pp. 395–400](https://combinatorialpress.com/article/jcmcc/Volume%20098/vol-098-paper%2026.pdf). Earlier pure two-group result: [PR #706](https://github.com/blakestone-x/math/pull/706).
