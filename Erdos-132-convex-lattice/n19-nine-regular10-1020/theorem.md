# A regular decagon has no 16-point nine-distance extension

**Theorem.** A finite planar set containing all ten vertices of a regular decagon and determining at most nine positive distances has at most fifteen points. This is an upper bound, not a realizability assertion for fifteen.

Normalize the decagon to radius one. Let C be its five squared chord lengths and O its center. The number 1 is not in C. A noncentral extra point Q has at most two incidences of each fixed distance to the circle. Its ten distances to the vertices use at most nine values, so some pair is equal. The perpendicular bisector of any decagon vertex pair is one of the ten radial symmetry lines. Thus Q lies on one of these ten lines. At most four distance values not in C are permitted; these account for at most eight incidences. Consequently Q has at least one old incidence (in fact at least two).

Use circular coordinates (z,zbar), squared distance (z-w)(zbar-wbar), and let a=ζ20^k, 0≤k<10, give the radial line. Its real points have coordinates (ra,r/a). For a vertex (b,1/b), an old squared distance L imposes

    r² − (a/b+b/a)r + 1 − L = 0.

There are 10 axes, 10 anchors and 5 old lengths: 500 monic quadratic equations. They cover every noncentral extra point. Their roots need not be in the base cyclotomic field.

## Exact reduction and nonsplit roots

The checker uses p=1021 and independently repeats with p=2081, both prime and 1 modulo 20. It verifies an exact-order-20 root w and five distinct nonzero old values, with 1 not old. Reduction at the corresponding prime sends ζ20 to w. Each radial parameter is integral at this prime, by its monic equation, and its reduction belongs to F_(p²), since the equation's coefficients reduce to F_p. In a common algebraic closure all these roots belong to the same F_(p²), so mutual-distance tests are valid simultaneously. Write F_(p²)=F_p[v]/(v²−ν), with ν a verified nonsquare. For every quadratic, the checker retains both roots, using a base-field root of the discriminant when split and an extension-field root when nonsplit. It never discards nonsplit roots.

The routine constructs every radial candidate, tests its full decagon distance spectrum against the four-new-value budget, and appends O separately.

### Lifting the familiar residues

A radial candidate cannot reduce to O: that would make its nonzero old squared length reduce to 1, contrary to the checked spectrum.

A radial candidate reducing to a decagon vertex V must actually equal V. Indeed its axis reduces to V's radial axis; exact order twenty implies that it is that same geometric axis. Write V's radial parameter r0=±1. Its old-anchor distance reduces to the V-anchor chord. Old-spectrum injectivity and nonzero old values imply the anchor differs from V and the actual assigned length is precisely that chord. The quadratic therefore has the actual root r0. Its other root cannot reduce to r0, for this would force its linear coefficient to reduce to 2r0 and hence its constant-distance value to reduce to zero. Thus the selected root is r0. Removing the ten existing-vertex residues is justified, not an assumption of arbitrary residue injectivity.

## Collision-safe compatibility certificate

At either prime, exactly 291 residue candidates remain: O and 29 groups of ten points. Every point in each unfamiliar group forces exactly four distinct new squared-distance residues, all nonzero and outside the old spectrum. Groups are indexed by these four-element spectra, which are pairwise different. Therefore:

1. Two actual extra points cannot share an unfamiliar residue. Their positive mutual distance would reduce to zero, whereas the five old and four already forced new values all have nonzero residues; it would be a tenth length.
2. Actual extra points from different groups cannot coexist. Their forced new spectra have a union of at least five residues.
3. O is unique. It can coexist with a given group only if that group's new spectrum contains 1.

For each group, the checker forms a graph on its ten residues, plus O when permitted. Two vertices are adjacent exactly when their mutual squared residue is old or in the group's forced new spectrum. Every actual extension maps injectively to a clique in one such graph; no other residue-injectivity assertion is used. Exhaustive subset enumeration gives clique-bound distribution

    maximum 1: 23 groups; maximum 2: 2 groups;
    maximum 3: 2 groups;  maximum 5: 2 groups.

Thus at most five points can be added to the ten decagon vertices. Both independent-prime receipts agree. This finite-field bound is only an upper bound on actual configurations.

## Replay

    python verify.py 1021
    python verify.py 2081

Files: theorem.md, verify.py, replay1021.txt, replay2081.txt.
