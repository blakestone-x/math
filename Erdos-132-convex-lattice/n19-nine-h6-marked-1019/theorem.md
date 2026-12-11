# N19 nine-distance marked-core obstruction: every h6 hull site has an nonextreme d-spoke

**Marked-core theorem.** Let X be a nineteen-point nine-distance counterexample. There is no fourteen-site set K with a distinguished site a such that: K has no internal pair at either the largest distance D or second-largest distance d; and no diameter pair is incident to any of the thirteen ordinary sites K\{a}. Diameter pairs may touch a.

**Consequence.** In the remaining h=6 case, all six hull vertices are diameter-active by the prior unmarked fourteen-core theorem. Each must also have at least one distance-d neighbor among the thirteen nonextreme sites. This packet excludes the no-nonextreme-d-spoke sector; it does not close h6 generally.

## Reduction and classification

The diameter is rare, hence each of the other eight distances occurs at least20 times. K uses neither D nor d internally, so it has at most seven distances. Since g(6)=13, its fourteen points use exactly seven old lengths, all of which have multiplicity at least20 in X.

Theorem22 and the final paragraph of Section9 of Amit–Claude, *The largest planar seven-distance sets*, v3,6 December2026, https://hexagonmath.org/pdf/2610.00534v3 classify K: the three nonlattice possibilities are R14, R15 minus one vertex, and R13 plus the center; every lattice possibility is a fourteen-point subset of E1,E2,F. The checker explicitly constructs these three lattice parents using triangular coordinates and norm x^2+xy+y^2. All255 lattice subsets and all14 choices of distinguished point are examined, giving3570 lattice rows. All42 marked polygon rows are examined as well. Similarity duplicates are harmless.

No extremality condition on a is used by the finite check. Thus choices of a that could not be a global hull vertex are conservatively retained.

## Candidate construction with the correct marked exception

For any added point p, its distances to the thirteen ordinary base sites are old lengths or d: D cannot touch an ordinary site. Its distance to a may be old,d,or D. The checker therefore chooses five anchors among only the thirteen ordinary sites, with every triple determinant nonzero in the reduction field.

Among the five anchor distances, at least three are old or at least three equal the only possible new anchor distance d. Enumerate all assignments of old squared distances to each anchor triple and also its circumcenter. In circular coordinates(P,Q), with squared distance(P-b)(Q-c), subtracting two circle equations gives a nonsingular linear system. Every genuine added point belongs to the core's cyclotomic field and reduces to a generated candidate. The seven old residues are asserted distinct and nonzero, and all chosen determinants are asserted invertible.

Crucially, each candidate stores two separate sets:
- `extra`: residues outside the old spectrum in its distances to the thirteen ordinary sites only;
- `allExtra`: residues outside the old spectrum in its distances to all fourteen sites, including a.

The first is allowed size at most1, the second size at most2. Distances to a are NOT incorrectly required to use only the old palette and d.

## Joint extension test and collision safety

Select five candidate residues, allowing repetition in every general case. Their union of `extra` residues must have size at most1, corresponding to d on ordinary-base pairs. Their union of `allExtra` residues and non-old residues from all added-to-added pairs must have size at most2, corresponding to d and D globally.

Every old reduced length must occur on at least20 pairs in the full nineteen-site multiset. If d or D reduces to an old length, it can only increase these reduced counts relative to the true old counts, so this remains a necessary condition. No distinctness or nonzeroness is imposed on the unknown d,D residues; either may collide with old lengths, with each other, or with zero.

If an outside-old residue b occurs on an ordinary-base pair, it necessarily is the reduction of d. In that case the checker requires at least20 total reduced pairs of length b. This total includes pairs touching a and pairs between added sites. If some are true diameter pairs colliding with b, the count only overestimates true d multiplicity and cannot cause a false exclusion. If no outside-old ordinary-base residue occurs, the separate d-count condition is omitted entirely.

## Existing-base residues and the R15-minus-one exception

A candidate reducing to an existing base point cannot hide a distinct actual point. In an old-triple construction, the base point's three true anchor distances lie in old∪{0}. Injectivity of these residues forces the assigned actual values to agree (or rules out an anchor collision), and unique trilateration identifies the point. For a circumcenter construction, equal residue distances from the base point to the three anchors are equal actual distances by the same injectivity. The unique circumcenter is therefore that base point. Explicit old-label/equal-radius assertions are made before discarding such residues.

For every marking of R15 minus one vertex, the only retained candidates are the center and missing vertex. This is asserted. Radius1 is not old, so an old assignment cannot yield the center; every anchor circumcenter is the original center. The missing vertex has old distances to all anchors, and the checker asserts that no anchor triple gives it three equal distances. Hence it must arise through old assignment, whose injective labels and nonsingular system identify the actual missing vertex. Each of these two residues represents just one actual point, so repetition is forbidden only here.

The uncorrected multiset relaxation would admit five repeated copies of the missing vertex. The exact lift, not an assumption about distinct residue images in general, is what removes that false positive. Repetition remains allowed for all lattice and other polygon cases.

## Exact receipts and independent replay

The two exact row ledgers are pinned in a compact hash-checked archive. To generate the ledgers again and compare all counts, run:

    node check.js > result.json
    python audit.py > audit.out
    python compare.py

JavaScript exhausts3570 marked lattice cases and42 marked polygon cases with zero survivors; maximum lattice candidate count13. All final zero-survivor conditions are asserted.

The independent Python implementation regenerates every lattice candidate set and enumerates five-element multisets directly. It checks2,661,570 multisets, with zero survivors. Its3570 per-case candidate counts agree exactly with JavaScript; compare.py verifies this row-by-row and checks the polygon receipts. Both finite searches use exact small modular integers, not floating-point geometry or sampling.

## h6 consequence

Suppose h=6 and a hull vertex a has no distance-d neighbor among the thirteen nonextreme sites I. No point of I is incident to D. No pair within I has length d: otherwise a nonextreme endpoint would be a farthest point from a non-D-active site and would have to be strict hull. Thus K=I∪{a} avoids D,d internally and has only a possible diameter-active distinguished site a. It satisfies the marked-core hypotheses, contradiction.

Combining with the unmarked-core theorem, every h6 counterexample has all six hull vertices D-active and each has an nonextreme d-spoke. No unique-diameter or forest assumption is made.
