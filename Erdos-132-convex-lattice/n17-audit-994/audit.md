# Adversarial dependency/interface audit of batch 992

Audited immutable commit: `af0f4801f50373f4708790503132d84605aae240` in blakestone-x/math. This is a dependency, coverage and implementation-logic review, NOT an independent replay of every inherited certificate or a formal proof assistant check.

## Outcome

No substantive gap found in the inspected final assembly or new grouped-mask inference. The strongest justified conclusion is that the n=17 assembly is exhaustive **assuming the correctness of its explicitly pinned classifications and constituent certificates**. This review does not certify that every one of those large certificates has been independently regenerated. The unrestricted Erdős–Pach question is not resolved by n=17.

## Scope/coverage

* Exactly eight distance labels follows from the diameter bound, 136 pairs, and Amit–Claude v3 Theorem 1; a hypothetical counterexample has seven nondiameters of multiplicity at least18. Consequently m≤10. No-three-cover supplies m≥4. Both endpoints of these bounds are included.
* Strict hull size h ranges2–17. Hull-edge sites are nonextreme, not silently counted as strict vertices. For h≤8 the nine chosen nonextremes have neither of the largest two lengths by the strict-convex-disk argument; the nine-core theorem excludes them. Collinear17-point sets fall into h=2.
* h9, h10, h12, h13, h14 and old h15m8–10 have explicit whole-scope assembly statements already audited at989. I fetched the seven relevant h9/h12/h13/h14/h15m8–10 manuscripts at992 and989 and confirmed identical Git blob hashes, not just identical titles.
* h11 batch991 finishes m6 with forest component counts2–5; those are exactly possible from ≥8 active vertices, six forest edges, and at most11 hull vertices. Batch990 supplies the other multiplicities. h15m4–7 are now separately complete, not inferred from monotonicity in m.
* h16–17 use the odd/even convex equality classification in803. Its proof treats an extra hull-edge site and an extra center separately. No unjustified global eight-diameter bound is used.

## Frozen foundation interfaces

Read the actual Amit–Claude v3 PDF: Theorem1 supplies g(7)=16; Proposition18 supplies the finite nine-point patterns AND two flexible families; Theorem22 includes all three nonlattice14-point types and the corrected F-subset situation. The no-three-cover proof enumerates the lattice supersets plus all three nonlattice types, so it does not retain the superseded v2 omission.

Read frozen no-three-cover README at1fb9376: the modular necessary-condition argument allows collisions and repeated modular candidates, with explicitly justified injective exceptions. This is not a finite sample of real placements.

Read frozen nine-core README and flexible.md at1fb9376: both rigid and flexible patterns are covered; the supplied proof discusses collinear anchors, radical candidates, mixed fields, poles/determinants and exceptional parameter roots. The dependence on ten-core and upstream classification is explicit. These source claims were inspected, not their full computations rerun.

Read frozen forest and no-nine-circle summaries atb403d27: the cycle assembly includes5,7,9 and all listed four-deficit multiplicity partitions. Neither summary assumes the eventual whole17-point conclusion. The no-nine-circle classification remains a substantive inherited input, not something this audit proves from its summary.

## Grouped-mask soundness

Directly inspected pure.cjs. In a call carrying full masks B, intersection bits force rank7; bits absent from the union have upper bound6. Other bits remain optional. Thus every realization of every member of B is inside the interval enclosure. After necessary propagation, filtering removes only masks contradicting forced/forbidden bits. Splitting partitions B by a bit and copies both interval arrays. No realization is lost merely by aggregating masks. An empty enclosure rejects every represented mask. Budget exhaustion is unresolved in terminal code; the new h15 passes never invoke it.

The actual17-point set can have eight labels absent from some hull pairs; interval variables permit missing ranks. There is no assumption that all eight ranks occur on the hull. n15 gives105 pair variables, below Uint8 index capacity; profile bitsets use15 sites; candidate d sets assert fewer than30 bits. Native dimensions were explicitly resized and pure dimensions computed from n.

The ten top-four gap chambers represent strict sum-order chambers. Boundary sum equalities do not create an omitted case: all required diagonal inequalities are strict, so a sufficiently small perturbation of the increasing length palette preserves every required inequality and enters an open chamber. Other pruning used here depends on rank equalities/orders, not on the chosen gap sample. This is a combinatorial necessary-condition perturbation, not a claim of a nearby geometric realization.

## Geometric inheritance

Checked strict disk, deleted-run ear, ray aperture, circle-intersection profile bound, quadrilateral diagonal-sum, equal-diagonal/equal-leg trapezoid, ordered-product, SSS-isometry and circle-block merging interfaces. In particular nonextreme d-neighbors must be diameter-active; two nonextremes cannot form a d-pair. The profile capacity2 is recomputed per diameter type, not inherited as an h11 constant. The h15m4 forced inactive chord is existential per full mask. It is not imposed on m5–7.

Supplemental code sanity check: ran the unchanged pure interval/trapezoid/product/SSS propagation on153 actual strict15-vertex regular-polygon subsets (orders15,16,17), with every pair rank fixed to its exact circular-step rank. Every genuine rank word survives at least one chamber. No-nine-circle pruning was intentionally omitted because these test sets are cocircular. This detects gross propagation/chamber/dimension failures, but is not a proof of soundness on arbitrary geometry.

Files: regular-propagation.cjs and regular-propagation.txt in this directory. No large inherited search was rerun, and no external records or repository files were changed.
