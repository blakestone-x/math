# N19 nine-distance two-marked-core obstruction

**Theorem.** A nineteen-point nine-distance counterexample has no fourteen-point subset K that avoids both largest distances D,d internally and has at most two sites incident to any diameter pair of the full set.

This strengthens the preceding one-marked-core obstruction. It does not prove the whole h6 case.

## Candidate construction

Choose two distinguished base sites a,b, conservatively allowing diameter pairs to touch either. The remaining twelve ordinary sites have no incident diameter pairs. As g(6)=13, K determines exactly seven old lengths, the seven lengths other than D,d. Every old length and d has multiplicity at least20.

Apply the complete fourteen-point seven-distance classification in Amit–Claude, *The largest planar seven-distance sets*, v3, Theorem22 and the end of Section9, https://hexagonmath.org/pdf/2610.00534v3 . The lattice cases are all255 fourteen-point subsets of the explicit parents E1,E2,F, with all91 pairs of marked sites:23205 cases. The R13-plus-center type gives91 more marked cases. The other two polygon types, R14 and R15-minus-one, are excluded independently by the included exact global saturation checkers: they extend under at most nine distances to at most15 or16 sites respectively, regardless of marking.

Five anchors are chosen among the twelve ordinary sites, with all triple determinants checked nonzero. Every added site's distances to these anchors are old or d. Thus three are assigned old values or three equal the sole new value, giving respectively a unique old-triple solution or the anchor circumcenter. Exact circular-coordinate reduction enumerates all possibilities.

Each candidate has a separate outside-old residue set for its distances to the twelve ordinary sites (size at most1) and for its distances to all fourteen sites (size at most2). Distances to either marked site are allowed to be D; they are not incorrectly constrained to old or d.

Five candidate residues are selected with repetition. The ordinary-base outside-old residues must have a common value if present. Full-base and mutual added-site distances may have at most two outside-old residues total. Each of the seven old reduced counts must reach20. If an outside-old ordinary-base residue is present, it necessarily represents d and its total reduced count must reach20. If no such residue is present, no separate d-count is imposed.

These remain safe necessary tests if D,d merge with each other, with old residues, or with zero: counts can only overestimate actual old/d counts. In particular D may merge with d on a pair touching a marked site without causing a false exclusion. Distinct actual added points may share a residue, so all general searches allow repeated residue coordinates.

Existing-base residue candidates are discarded only using the exact lift: old∪{0} is injective modulo the chosen prime, so the assigned old radii agree with the actual base site's radii; or equal residue radii imply equal actual radii for a circumcenter construction. Nonsingular trilateration/unique circumcenters then identify the existing point. The source asserts the corresponding residue identities explicitly.

For the independent R14/R15-minus-one saturation checkers, seven circle anchors and at most two new lengths force an old triple or the center. The only retained residues lift to existing polygon vertices, the missing vertex when applicable, or the unique center. Hence these polygon cases cannot supply nineteen distinct points; no general residue injectivity assumption is used.

## Exact replays and compact receipts

`check.js` exhausts23205 marked lattice cases and91 R13-plus-center cases, with no survivor and at most16 candidates in any lattice case. `audit.py` independently regenerates each lattice candidate set and directly enumerates the five-element multisets. It checks26,927,267 multisets with zero survivors. The compact receipts record zero survivors and SHA256 of the ordered per-row candidate-count vector. Matching hashes compare all23205 row counts without publishing a large ledger. `compare.py` checks both receipts and the separate polygon saturation outputs.

Run:

    node check.js > receipt.json
    python audit.py > audit.out
    python r14.py > r14.out
    python r15minus.py > r15minus.out
    python compare.py

All arithmetic in the finite-core searches is exact modular integer arithmetic. No sampling, numerical tolerance, distinctness of unknown D/d residues, or diameter-forest assumption is used.

## Concrete h6 consequence

Let u,v be two hull vertices in an h6 counterexample. Suppose each has precisely the same single nonextreme distance-d neighbor p. If |u-v|<d, remove p from the thirteen nonextreme sites and adjoin u,v. The resulting fourteen-point core consists of twelve ordinary nonextreme sites and the two marked hull sites. It has no internal D or d: nonextreme pairs have neither, neither marked vertex has a d-neighbor among the remaining nonextremes, and the marked pair is below d. Only the marked sites can be diameter-active. This contradicts the theorem.

Therefore two hull vertices sharing the same sole nonextreme d-neighbor must be at distance d or D. The word nonextreme includes points on hull sides that are not strict vertices; no strict-interior assumption is intended.

Equivalently, the D∪d graph cannot have a five-vertex cover consisting of four hull vertices and one nonextreme site. The earlier one-marked theorem likewise excludes a cover consisting of five hull vertices. Covers omitting at least three hull vertices, and the general h6 case, remain open.
