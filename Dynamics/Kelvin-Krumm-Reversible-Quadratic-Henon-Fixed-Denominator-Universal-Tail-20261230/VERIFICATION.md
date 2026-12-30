# Verification

**Status:** two independent nonauthor analytical reviews passed the universal fixed-denominator theorem, finite reduction and explicit periodic-point count. No external peer review or machine formalization is claimed. A related separate integral-parameter classification shares the universal tail method; this packet does not duplicate its small-parameter results.

## Exact finite certificate

The author JavaScript checker enumerates 432 ordered triples across the two signs, 56 coefficient/sign groups, and ten rotation classes containing a zero deficit. It asserts exact equality with the complete table. Both reviewers independently replayed this same checker successfully; the counts are not added across replays.

The independent Python checker uses a different enumeration: each sign, normalized coefficient $c\in\{-2,0,2\}$, remainder $d\in[-4,8]$, and 36 initial ordered pair states are tested by the exact successor formula. Actual output: 2,808 state walks, 22 start-anchored cyclic walks, ten rotation classes, with the printed exact table matching the manuscript. The script asserts the class count; the row-by-row comparison was also independently made.

Original checker SHA-256 (with terminal newline as replayed): `db9029d4e493432bc5d5a37d5d26f1efb1a6ae70ad200c2b9c676b4d8c824465`.
Independent checker SHA-256 as recorded in the audit: `2473901e63d43683ddfe555b6480ebe94276126ed65ca99cb421a14451a3c08a`.

## Analytical review

Both reviewers independently checked the exact p-adic coordinate denominators (including prime two), real escape bound, integer deficit collapse and common coefficient argument, functional graph completeness, converse and exact periods, finite exception box, and global-maximum square-root-residue count. The latter uses a maximum over all periodic points rather than a single orbit. The finite enumeration is the universal six-symbol tail certificate, not a bounded-parameter extrapolation. No complexity guarantee is claimed.

The source question and original Ingram prior were checked directly. The qualitative bad-prime-dependent boundedness is explicitly credited to Pezda 1994 as cited by Ingram; the old article was not independently fully reviewed and no claim is made that the numerical bound is optimal or first. Existing short-cycle constructions are credited, and no full unrestricted-denominator conjecture or algebraic-cycle result is claimed.
