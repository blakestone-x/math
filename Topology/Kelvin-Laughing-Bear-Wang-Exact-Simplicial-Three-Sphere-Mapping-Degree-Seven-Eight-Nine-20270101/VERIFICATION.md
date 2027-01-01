# Verification

## Exact certificates

Run `python checker.py` using Python 3; there are no external dependencies.

Author run, exit 0:
```
degree 8: 13 vertices; 48 facets; [10, 8, 8, 10, 8] [2, 0, 0, 2, 0]
degree 9: 14 vertices; 51 facets; ([10, 9, 9, 11, 9], [1, 0, 0, 2, 0])
PASS 37 Pachner moves, independent oriented target-facet degrees.
13 vertex exact integer hull: 48 facets; 6435 determinants; minimum supporting absolute determinant 200984412210300000
14 vertex exact integer hull: 51 facets; 10010 determinants; minimum supporting absolute determinant 18051562459750815498434880000000
PASS both exact integral simplicial 4-polytope realizations.
```

Every orientation determinant is nonzero; the supporting sign tests enumerate all candidate tetrahedra. Every move checks the absent new face and exact incident-star equality. Orientation is propagated over all facet adjacencies, with two incidences per triangle checked and the degree computed separately for all five missing target colours.

## Prior and scope

Direct source Laughing Bear–Wang arXiv:2612.47738v1 (Dec 30, 2026), Corollary 3(4), Remark 7(b), Appendix A. The degree-seven upper construction and K6 start are theirs. Read older primary Ryabichev arXiv:2512.01137v3, Basak–Gupta–Trivedi arXiv:2409.00907v2, Apolonskaya–Musin arXiv:2511.10870v1; they provide earlier bounds/constructions, not these exact three-dimensional minima for d=7,8,9 within material inspected. Wang October 2026 DOI 10.5281/zenodo.23430458 is directly cited by the source for relevant upper bounds, but full text was not directly accessible in this check. The related fewnomial result uses arbitrary vertex maps instead of simplicial maps to the fixed boundary triangulation, so is not the same degree problem.

A rolling 90-day and older source-specific search and exact canonical project category/index/archive scan returned no matching result for the new proofs. This is not an assertion of global priority. No external peer-review acceptance is claimed. Independent reviewer status is to be recorded before release.

## Independent nonauthor checks

- Reviewer 1 independently reconstructed both lower-bound proofs, the exact Pachner and hull certificates using a separately written Bareiss determinant routine, and the integrated manuscript (21,911 bytes). All mathematical scopes and final fidelity: PASS.
- Reviewer 2 independently reconstructed the same lower-bound cases and cube parity contradiction, evaluated exact hull determinants by recursive Laplace expansion and computed oriented degrees using outward-first geometric orientation, not the author's orientation propagation. Exact upper counts, all theorem scopes, and the integrated manuscript: PASS.

Both reviews included the delicate local edge-link orientation and the colour-coverage parity step. Neither reviewer is an author of this theorem. These are internal independent mathematical reviews, not external peer-review acceptance.



## Degree 10–13 companion

See [separate verification](degree10-13-VERIFICATION.md). Both nonauthor cold and final fidelity audits passed; both exact Python 3 checkers were replayed by root with exit 0 (40,040 determinant evaluations and 329 legal moves); seven-page PDF rendered and visually inspected.
