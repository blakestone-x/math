# Multicycles over fusion idylls

Source: Jun–Tolliver, arXiv:2612.49528v1, §6.4 (multicycles and premodule fusion), in the source's finite-ground-set setting.

The manuscript proves four related results. The cocircuit-null multiset construction is a module for arbitrary commutative fusion idylls and recovers the ordinary vectors in its simple part; existing submonomial morphism formalism extends to this construction. On a single full circuit over a hyperfield the generated multicycles are characterized exactly by a common hyper-sum value, and the cocircuit-null condition is characterized by pairwise intersections. The phase hyperfield has a sharp triple-intersection obstruction, with a rank-two three-element example; the triangle hyperfield has pairwise intersection sufficiency for the same restricted single-circuit geometry. Finally, we specialize the established joining-fusion grammar and Parikh framework to finite alphabets with involution and effectively semilinear seeds, and apply it to matroid multicycles. This gives decidability and polynomial-time membership in the binary multiplicities after fixed Presburger compilation for finite hyperfield multicycles.

The proofs distinguish ordinary fusion from strong fusion, respect binary fusion rather than arbitrary cancellation within a multiset, and treat zero separately. There is no arbitrary overlapping-circuit Helly claim, no uniform compilation complexity claim, and no claim that general fusion-grammar semilinearity, Parikh's theorem or classical hyperfield geometry is new. Direct prior: Lye's 2021 thesis §4.6 Construction 3/Theorem 4, Pshenitsyn arXiv:2309.00954v2 Theorem 7, and the related Bozga–Iosif–Zuleger arXiv:2510.06019v2 structure-fusion framework.

The exact checker is a bounded-output grammar diagnostic, not the general proof. Run with Node.js:
```
node checker.js
```
Expected output is supplied separately. It checks four fixtures and 960 multiplicity vectors, with 618 valid vectors and zero disagreement. The manuscript itself proves the unbounded theorem.

Source and classical prior: the paper's bibliography identifies the exact Jun–Tolliver version, Baker–Bowler, Baker–Zhang, matroid morphism and band theory, Viro, Jarra–Lorscheid, Parikh and effective Parikh-image constructions. Source-relative novelty was screened; absolute priority and external acceptance are not claimed.


[Read manuscript PDF](paper.pdf).
