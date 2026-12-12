# Strict convex diameter-C9 saturation: at most ten points

**Theorem.** A strictly convex planar set determining at most eight positive distances and containing a nine-cycle of diameter pairs has at most ten points.

“Strictly convex” means every site is a strict extreme vertex of the convex hull. Diameter means the diameter of the entire set, so the selected nine-cycle has the same diameter. This is a population-free saturation theorem, not a claim about arbitrary nonconvex extensions or a complete Erdős132 solution.

## Complete classified-core proof

Choose the nine sites on the diameter cycle. They remain in strict convex position and determine at most eight distances. The complete ordered C9 core classification1007, pinned at6fb1edd5fb879b4cff532349da3170b4e3c05abb, `Erdos-132-convex-lattice/n18-eight-c9-rank-1007/theorem.md`, leaves the regular core and canonical classes59,134,291,293,325,343,344,361. This classification allows missing ranks. Its conditional coordinate-model derivations are explicit dependencies, not assumed numerical fits.

Suppose at least two other sites exist. Selecting any two gives an eleven-point strict convex set of the same diameter and at most eight distances. Every possible core model contradicts this:

* Regular core: [regular strict-extension obstruction](../diameter-c9-regular-all-strict-1058/proof.md), same-batch sibling, proves no two strict hull additions preserving the core diameter and eight-distance budget. This is the indispensable new regular theorem, not just an assertion that two diameter-contact leaves are impossible.
* Finite59 or291a: [finite two-addition obstruction](../diameter-c9-finite-twoadd-1055/theorem.md), commit45471cb817f308aaff4b9c7a430ba0e8c677c3a8, rules out two additions with the required diameter and convexity. The291a branch is304q²−296q+1; both real embeddings are checked.
* Finite291b: [ordered branch exclusion](../diameter-c9-291b-order-1054/theorem.md), commit382a782bdf9eb1a055ade9b616bf94e28fc565f7, excludes the208q²−128q+1 branch itself by its impossible ordered rank5/rank6 lengths.
* Families134/293: [familyA saturation](../diameter-c9-family-a-twoadd-1058/theorem.md), same-batch sibling, gives an upper bound of ten even without strictness of the added sites.
* Families343/344: [familyB saturation](../diameter-c9-family-b-twoadd-1056/theorem.md), commitbd4bcf2821056628d7ba88ef5afb0513ee51f762, gives the same upper bound, including every exceptional real parameter and the circle center.
* Classes325/361: the population-free one-point saturation exclusions pinned in1048 at1c9340858527c3d15c9c8a2d1de58de63e747f33, [`../n19-nine-h13-m1-complete-1048/theorem.md`](../n19-nine-h13-m1-complete-1048/theorem.md), already forbid any added point while keeping at most eight distances. Class361's explicit source is1007 at6fb1edd5fb879b4cff532349da3170b4e3c05abb, `../n18-eight-c9-word361-1007/theorem.md`; finite-model1008 is pinned atad460f1d05a45f2a8ed204fb45d991509afc16b6, `../n18-eight-c9-finite-1008/finite-models.md`.

All alternatives are excluded, proving the theorem. No contact pattern of the added points is assumed. Every component is population-free within the stated classified-core/distance/diameter/convexity hypotheses. The parent n18/n19 theorem in a source packet is not being extrapolated.

## Verification scope

This file is a synthesis of the linked proofs, not a new classification program. The same-batch regular and familyA components must both be present and audited before using this theorem. Their exact proofs and checkers, together with the immutable earlier components, supply the mathematical certificate. The local `verify.py` checks only the explicit h12 witness application in `application.md`, not all source classification computations. Classical proof, not Lean formalization.
