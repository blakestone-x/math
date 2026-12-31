# Verification

The general theorem is proved by exact conservation of the summed particle positions and the number of insertions across a promotion orbit. The elementary toggle-word conjugacy argument transfers insertion counts to rowmotion without assuming that individual histogram coefficients or empty ideals are preserved. Both nonauthor reviewers independently verified the analytical argument, including the positive final-cap count.

## Executable diagnostic

Run `node checker.js` (no third-party dependencies). Actual replay in a JavaScript runtime completed successfully:
```
{shapes:4928,states:8073436}
n=50   count=3522    pairs=23  unit=14 sep=8   unsep=1
n=100  count=28086   pairs=55  unit=31 sep=23  unsep=1
n=150  count=94525   pairs=103 unit=48 sep=54  unsep=1
n=200  count=223672  pairs=146 unit=64 sep=81  unsep=1
n=250  count=436361  pairs=198 unit=81 sep=116 unsep=1
unsep=[[[3,3,1],[3,2,2]]]
```
The checker uses the weaker nonnegative final-cap condition deliberately; therefore any rejection also follows from the stronger proved theorem. It groups exact integer-coefficient antichain polynomials, not floating approximations. All intermediate values are safely within exact JavaScript integer range.

One nonauthor independent test compared 1,286 diagrams, 429,428 ideal states per method, and 13,926 orbit pairs. A second nonauthor reproduced the entire 4,928-shape and 436,361-triple diagnostics, with identical counts and transpose outcome. These repeat or overlapping tests are not additive. The general theorem is analytic; finite diagnostics are not an infinite reconstruction proof. No claim of external acceptance, Lean formalization, or absolute novelty.

Integration root: independent source and overlap checks refreshed 31 December 2026. Exact manuscript compiled twice and every page rendered and inspected. Root reran exact checker, exit zero: 4,928 shapes, 8,073,436 states; 436,361 triples, 198 collisions, 81 prior units, 116 exclusions, only one remaining transpose.
