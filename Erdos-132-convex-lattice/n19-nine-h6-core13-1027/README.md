# A thirteen-core reduction in the h=6, n=19 nine-distance branch

## What closes, and what remains open

In a nineteen-point nine-distance counterexample with six strict hull vertices, its thirteen nonextreme sites must determine exactly seven distances. Moreover, their configuration is not similar to any of the 330 explicitly catalogued thirteen-point seven-distance sets listed by Alon Amit as of 11 December 2026.

In particular, the nonextreme core is inclusion-maximal as a seven-distance set: it cannot be extended by any fourteenth planar site while retaining at most seven distances. Every thirteen-site subset of a classified fourteen-point seven-distance set is among the families eliminated here.

This closes the complete six-distance nonextreme-core sector and all currently listed seven-distance cores. It **does not close h=6**: the thirteen-point seven-distance catalogue is explicitly incomplete. No cover-number-at-least-seven assertion is made.

A slightly more general scoped theorem is checked: none of the listed cores can occur as thirteen sites that are all diameter-inactive in a nineteen-point nine-distance counterexample. The h=6 application uses the established fact that all thirteen nonextreme sites are diameter-inactive, and pairs among them have neither of the two largest distances D,d, hence at most seven distances. Nonextreme includes points on hull sides that are not strict hull vertices.

## Classification audit and exact finite scope

Primary sources:

- Amit–Claude, *The largest planar seven-distance sets*, v3, Theorems 22 and 28 and the final paragraph of Section 9: https://hexagonmath.org/pdf/2610.00534v3
- Amit's live table: https://affinemess.com/fixed-distances.html
- Its full thirteen-point seven-distance list: https://affinemess.com/tools/fixed-distances/data/catalogs/d7/n13.txt.gz

The paper classifies thirteen-point sets with **at most six** distances: R13, R12 together with its center, and the triangular-lattice set H. Since g(5)=12, all three have exactly six distances. It does not classify every thirteen-point seven-distance set.

The table explicitly labels the thirteen-point seven-distance count as a lower bound: 330 known rigid configurations, not a complete list. Its exact coordinates give 321 triangular-lattice configurations and nine polygon configurations. The included `known321.json` is a compact integer-coordinate transcription of those 321 lattice configurations; squared length in these coordinates is a²+ab+b².

The exact canonical comparison in `catalogue.py` proves that 320 of these lattice shapes are precisely the seven-distance shapes obtained by deleting three sites from E1 or E2, or two from F. The 1,225 raw deletions give 320 such similarity classes, plus H. Canonicalization uses all six lattice rotations, reflection, and translation. Every set has minimum squared distance 1, so similarity scale is fixed; any isometry between the lattice sets must carry a unit pair to a lattice unit pair, and these twelve orientations are exhaustive.

The remaining lattice shape has catalogue index 301 (zero-based), with coordinates

    (0,0), (2,-2), (1,0), (0,2), (2,-1), (1,1), (2,0),
    (3,-1), (2,1), (4,-2), (3,0), (2,2), (4,0).

Its squared palette is {1,3,4,7,9,12,16}, unlike the normalized seven-distance palette {1,3,4,7,9,12,13} of the lattice fourteen-point classes. The nonlattice fourteen-point classes have irrational squared-distance ratios, so cannot extend this already-seven-distance rational palette either.

The nine polygon shapes are R14 minus a vertex; R15 minus two vertices at each of the seven possible cyclic separations; and R13 plus its center minus one vertex. All nine extend to a classified fourteen-point seven-distance set. Thus exactly 329 of the known 330 seven-distance shapes extend to the fourteen-point catalogue, and the one explicit palette-16 shape does not. This comparison says nothing about unlisted thirteen-point shapes.

## Exact extension argument

Let K be one of these thirteen-site cores and let k=6 or 7 be its number of old distances. Each old distance is non-D and has multiplicity at least 20 in a counterexample. Because every site of K is diameter-inactive, distances from an added site to K may use at most 8-k values outside the old palette. Among all pairs of the full nineteen-point set, at most 9-k new values are allowed.

For k=7, the checker selects five anchors with every triple noncollinear. An added point either has three assigned old radii, or three equal new radii; these give respectively a unique trilateration solution or a unique circumcenter. For the two circular k=6 cores, seven such anchors suffice: if at most two anchor distances are old, at least five use two new values, so three are equal.

H needs a carefully checked fallback. Nine anchors are used, with no five collinear. If neither of the two new values occurs three times, at least five anchor distances are old, and three of those anchors are noncollinear. If a new value occurs three times, the three equidistant distinct anchors are noncollinear. All noncollinear triples of H remain noncollinear after reduction: the circular-coordinate determinant is a fixed nonzero field factor times the ordinary integer lattice determinant, and that integer has absolute value less than 1009. The checker asserts this bound, and verifies the no-five-collinear anchor condition. Collinear triples are skipped, not divided by.

All assigned-old triples and circumcenters are generated exactly. Reduction is in circular coordinates (z, conjugate(z)), where squared distance is the product of coordinate differences. The lattice uses p=1009 with a primitive cube root; polygon cases use p=1009, 1021, or 1093 with the corresponding primitive roots of unity. The old values together with 0 are injective. Every inverse is of a nonzero determinant, so actual constructed points lie in the base number field with denominators invertible at the chosen specialization.

Six candidate residues are selected **with repetition**. Their combined base-distance new residues must number at most 8-k, and their total new residues including mutual pairs at most 9-k. Every old residue count must reach 20. Every outside-old residue appearing on a base-to-added pair must also have total count at least 20, because such a pair cannot be a diameter pair.

These are necessary tests even if D or other new lengths merge with old values, with 0, or with each other after reduction. Counts can only be increased by merging; no distinctness of unknown residues is assumed. Distinct actual added sites may share coordinates modulo the prime, so ordinary searches allow repetitions.

Existing-base residues are discarded only via the old-value-plus-zero injectivity and exact uniqueness of trilateration or the circumcenter. A candidate cannot be an actual distinct point hiding at an existing base residue. No global injectivity assumption is made for new points.

## Polygon repetitions: the explicit exception

For R14-minus-one and R15-minus-two, the candidate residues are exactly the center and the missing polygon vertices. The center squared radius 1 is not old. Every equal-new circle triple has the actual center as its circumcenter; an old-triple solution mapping to a missing vertex has precisely that vertex's actual old radii and hence lifts uniquely. The source verifies that the thirteen-site old palette equals the full polygon chord palette and that the candidate residues are exactly these sites.

Therefore there are at most two additional actual sites for R14-minus-one and three for R15-minus-two, far fewer than six. The five repeated-residue multisets surviving the raw R15-minus-two modular relaxation are **not** reported as contradictions: they are excluded only by this independently justified unique-lift cap. Other searches continue to permit repeated residues.

## Independent receipts

- All 321 lattice seven-distance shapes: zero survivors, at most 14 candidate residues.
- Independent Python: 961,828 six-element multisets with repetition, zero survivors.
- Ordered 321-case candidate-count SHA256 agrees between implementations:

      46491113b863e166baff580f7f1a2556b74faa701e49341e8f654853ce4bbb59

- All three classified six-distance cores: zero survivors; H has six candidate residues, R13 one, and R12-plus-center none.
- All nine listed polygon seven-distance cores are excluded, using the unique-lift caps where needed.

Replay:

    node check.js > receipt.json
    python audit.py > audit.out
    python catalogue.py > catalogue.out
    python compare.py > compare.out

The sources, explicit integer configurations, and compact receipts suffice; no large candidate ledger is needed.
