# All finite abelian 3-sunlet group-based model dimensions

**Status:** independently internally audited; priority provisional. [Gross–Krone–Martin Conjecture 7.1 (2024)](https://arxiv.org/abs/2307.15166), [Cox–Gross–Martin (2025)](https://arxiv.org/abs/2409.17894): general group-based model with trivial automorphism subgroup, all finite abelian groups of order M≥5 have affine 3-sunlet dimension 5M−4. Odd-order theorem and small even tests prior credited. Exact ordinary Jacobian uses complementary generating partitions and simultaneous translation-orbit constraints. The standard prior cut-edge formula transfers to whole level-1 networks in the same model. No nontrivial automorphism-subgroup or all-topology identifiability claim.

[Proof](Proof.md) · [audit A](Audit-A.md) · [audit B](Audit-B.md) · [exact modular checker](check.js).

## Automorphism subgroup extension

[All cyclic groups / all automorphism subgroups](All-Cyclic-Orbit-Models.md) · [orbit checker](Orbit-Checker.js) · [audit A](Orbit-Audit-A.md) · [audit B](Orbit-Audit-B.md). Expected dimension for every cyclic group of size at least five and every automorphism subgroup, except the prime full-automorphism generalized JC model of exact affine dimension 5. More generally two orbit unions generating the group suffice, and every transitive-nonzero model has dimension 5. This includes irreducible automorphism actions on elementary abelian groups by the invariant-span observation; no arbitrary B classification beyond these scopes.

## Complete three-orbit model classification

[Proof](Three-Orbit-Models.md) · [checker](Three-Orbit-Checker.js) · [audit A](Three-Orbit-Audit-A.md) · [audit B](Three-Orbit-Audit-B.md). Affine dimension 10 exactly for an index-two subgroup formed by one nonzero orbit plus zero, otherwise 11. In subgroup-type models, the entire image closure is a linear orbit-pattern subspace or an irreducible determinant hypersurface, yielding exact algebraic reticulate-leaf distinguishability criterion. Standard K2P prior credited; not actual stochastic-image equivalence or all-topology inference.

## Actual finite Lean proof

[Formal-SunletOrbit](Formal-SunletOrbit/) proves the polynomial Jacobian's rank at the explicit pure generating partition, with 39 independently replayed declarations. The generic dimension transfer and exceptional models remain prose results. Public clean-checkout CI not yet checked.

[Formal-SunletJC](Formal-SunletJC/) independently replays the actual generalized two-orbit rank-five Jacobian and nonlinear five-pattern identity (22 new declarations).
