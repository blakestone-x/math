# Nine equal areas in a square: minimum and uniqueness

[The theorem and reference network](../Square-Partitions/nine-equal-area-square-minimum-and-uniqueness-2522/theorem.md). The computer-assisted proof treats all measurable partitions into nine equal areas, using relative perimeter. It proves that the adjacent-fork configuration is globally optimal. The exact interior length satisfies
(3.900960118029777144210855<L_*<3.900960118029777144210856).
There are exactly four unlabelled minimizers in the fixed unit square, one per fork side, constituting one class modulo square symmetries and equality almost everywhere. The numerical candidate is credited to Cox and Flikkema.

This release includes the exact five prerequisite proof packets and the final synthesis. Independent internal review reconstructed the analytic arguments as well as replaying the certificates. In particular:

- **2495 and 2498:** Verified all six embedded construction cubes with a separate chord enclosure, all signed curvature extrema and the rational dual exclusions of the competing incidences, and an independently bounded Jacobian contraction on the entire retained adjacent-fork box.
- **2504 and 2509:** Reconstructed the connected-network enumeration, convex supports, signed pressure systems and their exact corner checks.
- **2514:** Checked reflection, the arbitrary-label concentration and repair inequalities, simultaneous no-double-credit accounting, the finite graph chart, and the BV approximation and first-variation arguments.
- **2522:** Checked all five pinned prerequisites and the comparison for every BV minimizer. A separate cold replay verified 104 input entries and all five transcripts byte for byte.

This is internal independent verification, not external peer review, a formal proof assistant certification, or a claim of priority for the numerical geometry.
