# N19 nine-distance three-marked-core obstruction

**Theorem.** A nineteen-point nine-distance counterexample has no fourteen-point subset K that avoids both largest distances D,d internally and has at most three sites incident to any diameter pair of the full set.

This strengthens the preceding two-marked-core obstruction. It does not prove the whole h6 case.

## Candidate construction

Choose three distinguished base sites a,b,c, conservatively allowing diameter pairs to touch any of the three. The remaining eleven ordinary sites have no incident diameter pairs. As g(6)=13, K determines exactly seven old lengths, the seven lengths other than D,d. Every old length and d has multiplicity at least20.

Apply the complete fourteen-point seven-distance classification in Amit–Claude, *The largest planar seven-distance sets*, v3, Theorem22 and the end of Section9, https://hexagonmath.org/pdf/2610.00534v3 . The lattice cases are all255 fourteen-point subsets of the explicit parents E1,E2,F, with all364 triples of marked sites:92820 cases. The R13-plus-center type gives364 more marked cases. The other two polygon types, R14 and R15-minus-one, are excluded independently by the included exact global saturation checkers: they extend under at most nine distances to at most15 or16 sites respectively, regardless of marking.

Five anchors are chosen among the eleven ordinary sites, with all triple determinants checked nonzero. Every added site's distances to these anchors are old or d. Thus three are assigned old values or three equal the sole new value, giving respectively a unique old-triple solution or the anchor circumcenter. Exact circular-coordinate reduction enumerates all possibilities.

Each candidate has a separate outside-old residue set for its distances to the eleven ordinary sites (size at most1) and for its distances to all fourteen sites (size at most2). Distances to any marked site are allowed to be D; they are not incorrectly constrained to old or d.

Five candidate residues are selected with repetition. The ordinary-base outside-old residues must have a common value if present. Full-base and mutual added-site distances may have at most two outside-old residues total. Each of the seven old reduced counts must reach20. If an outside-old ordinary-base residue is present, it necessarily represents d and its total reduced count must reach20. If no such residue is present, no separate d-count is imposed.

These remain safe necessary tests if D,d merge with each other, with old residues, or with zero: counts can only overestimate actual old/d counts. In particular D may merge with d on a pair touching a marked site without causing a false exclusion. Distinct actual added points may share a residue, so all general searches allow repeated residue coordinates.

Existing-base residue candidates are discarded only using the exact lift: old∪{0} is injective modulo the chosen prime, so the assigned old radii agree with the actual base site's radii; or equal residue radii imply equal actual radii for a circumcenter construction. Nonsingular trilateration/unique circumcenters then identify the existing point. The source asserts the corresponding residue identities explicitly.

For the independent R14/R15-minus-one saturation checkers, seven circle anchors and at most two new lengths force an old triple or the center. The only retained residues lift to existing polygon vertices, the missing vertex when applicable, or the unique center. Hence these polygon cases cannot supply nineteen distinct points; no general residue injectivity assumption is used.

## Exact replays

The complete three-marked JavaScript and independent Python replays both finished with zero survivors:92,820 lattice markings and364 marked R13-plus-center cases. The independent Python replay accounts for157,215,684 five-element multisets, with exact reuse of repeated test states, and its ordered92,820 candidate-count vector SHA256 agrees with JavaScript. The largest lattice candidate set has16 residues. The independent Python implementation may reuse enumeration outcomes only for identical complete candidate/test data within the same base. Coordinates, ordinary-base new residues, and full-base new residues determine all tests, and this exact tuple is the cache key.

## h6 expansion consequence

Write I for the thirteen nonextreme sites and H for the six strict hull sites. Every subset T of H with |T|<=3 that contains no D- or d-pair must satisfy

    |N_d(T) intersect I| >= |T|.

Otherwise remove |T|-1 nonextreme sites containing all these neighbors and adjoin T to the remaining nonextremes. The result is a fourteen-site core avoiding D,d internally with at most three diameter-active sites, forbidden by the theorem.

In particular a five-vertex cover of the D-union-d graph cannot contain at least three hull vertices. If the diameter graph itself has minimum vertex cover at least three, no five-vertex cover of D-union-d can exist, since nonextreme sites cannot cover diameter edges. This does not exclude all h6 configurations.

See [batch 1022’s spoke bound](../n19-nine-h6-spokes-1022/theorem.md) for the separately proved and independently audited incidence theorem e_d(H)>=1+t, with t the number of unsupported nonextreme sites. It does not rely on completion of the three-marked search.

Run `node check.js >receipt.json`, `python audit.py >audit.out`, `python r14.py >r14.out`, `python r15minus.py >r15minus.out`, and `python compare.py`. Only compact receipts are included; no large candidate or multiset ledgers are needed.
