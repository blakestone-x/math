# Thirteen hull sites and a unique diameter: one exact second-distance template remains

## Precise reduction

For an n=19 exactly-nine-distance Erdős–Pach132 counterexample with thirteen strict hull vertices and a unique diameter, label the hull cyclically0,...,12 up to rotation/reflection. The only remaining possible exact hull D/d pattern is

    D: 06
    d: 05,07,08,16,18,28,29,39,3-10,4-10,4-11,5-11,5-12,6-12.

All other hull pairs have length strictly less than d. This is a necessary-template theorem, NOT exclusion of the template or of the h13 unique-diameter sector. No other diameter multiplicity is addressed.

The fourteen hull d-pairs force exactly six off-hull d-pairs, each from a different nonextreme site to exactly one of0,6, and total multiplicity m_d=20. Indeed every nonextreme has at most one d-neighbor in the unique-diameter branch, so the total is at most14+6=20; the counterexample requires at least20. This does not specify which endpoint supports each nonextreme.

## Dependencies and fresh dimensions

The unbalanced diameter span pairs(4,9),(5,8) were excluded in [batch1039](https://github.com/blakestone-x/math/blob/4430989c11f9d99e8f464ec8ffd6a05ee700bc6a/Erdos-132-convex-lattice/n19-nine-h13-m1-unbalanced-1039/theorem.md). Its population-independent cap descent leaves only spans(6,7), namely diameter06. Its midpoint-disk proof gives the fresh off-hull bound six and hence at least14 hull d-pairs. This packet uses n=13 and78 hull pair variables throughout, not an inherited higher-hull count.

The same pinned strict-convex cap/diagonal/ordered-SSS framework is used: commit bca87e43e3c0fd1560d83345fc525cd314965ecb, `n19-nine-h16-m1-1020/theorem.md` and `n19-nine-h16-direct2-7-1020/theorem.md`. It also uses the [n19 circle cap9](https://github.com/blakestone-x/math/blob/c0c62c26449a55f7cdfccd157c848d67cd617e17/Erdos-132-convex-lattice/n19-nine-circle10-1022/theorem.md). No n18 diameter-forest or uniqueness assertion is transferred.

The generators and rank propagators have the identical geometric rules documented in1039. Both fresh independent census implementations give1122 complete hull d-masks for diameter06, including all nonmaximal masks of size at least14. Exact rank8 masks are fixed in full; missing global lower ranks on the hull are allowed. Rank9 is06, rank8 is the d-mask, and every other hull pair has upper bound7.

## Complete coverage and explicit cutoffs

Grouped propagation across all ten highest-four-rank chambers processes1122 masks in5144 visits. It leaves900 chamber rows, representing219 distinct exact masks. All219 are regenerated from those rows in lexicographic edge-index order; the resulting numbered inputs are checked against the compact `terminal-inputs.json`.

Ordinary terminal search with2000 nodes per chamber closes190 of these219 masks in all chambers. Across all219 masks it uses460644 visits; the29 remaining masks have98 unresolved chambers. A budget exit or surviving full word is unresolved, never counted as an exclusion.

Only these29 fixed masks are rerun at20000 nodes per chamber. Forward and reverse value orders each use583733 visits and leave exactly the following computational residuals:

- mask127: chambers2,6,7,8,9;
- mask72: chamber2.

The other27 masks close completely. Both full receipts retain the cutoff rows. Thus exactly two full masks remain after the finite computation, not zero.

Mask127 is eliminated analytically in `c11-residual127.md`: delete hull vertex0 to remove the unique D-pair. The twelve remaining sites have at most eight distances and contain a diameter C11 at length d. The [population-free C11 regularity theorem](https://github.com/blakestone-x/math/blob/ae70a7db364a53a985926b17724ac79c82a9fc00/Erdos-132-convex-lattice/n18-eight-c11-1006/theorem.md) forces eleven cocircular sites, contradicting the pinned n19 circle cap9. The exact eleven-cycle is checked from the regenerated mask. This application uses neither the old n18 conclusion nor the C11 saturation theorem.

Mask72 is not eliminated. Its exact content, not merely its generator index, is stored in `remaining-template.json` and printed above. Combining this balanced result with1039 gives the stated single-template reduction.

## The remaining C9 structure and the actual gap

Deleting vertex6 from mask72 removes the unique diameter and leaves a twelve-point set with at most eight distances. Its length-d graph is the C9 in graph order

    0,5,11,4,10,3,9,2,8

with three leaves7 attached to0,12 attached to5, and1 attached to8. The cycle vertices are listed in graph order, not convex hull order.

The prior population-free C9 rank classification explicitly permits nonhomogeneous words, so regularity may not be assumed. The regular nonagon saturation theorem (batch1007) gives at most twelve sites with eight distances, which alone does not exclude this twelve-site subset. The later global family upper bounds likewise cannot simply be applied to all thirteen hull sites, because restoring vertex6 restores a ninth distance D. An exact contradiction for this leaf pattern remains unproved here. No further search escalation is part of the proof.

## Portable replay

Run `python3 verify.py`. It independently compares the census, generates every balanced d-mask, regenerates all219 terminal inputs, replays the bounded2000-node stage and both20000-node residual stages, checks every compact receipt and exact residual index, verifies the C11 cycle, and confirms the sole remaining template. Every Node process is limited to512MB. Temporary generated masks and terminal inputs are removed automatically; the published packet contains only reproducible source and compact records.

The verifier checks the finite arithmetic and cycle extraction; the supplied classical C11 and circle-cap theorems are explicit analytic dependencies, not re-proved by that script. This is not a Lean formalization and not a full h13 closure.
