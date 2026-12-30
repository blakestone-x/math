# Verification

## Analytic proof review

Two independent nonauthor internal mathematical reviews gave full analytic PASS on the theorem: arbitrary-union biregularity, averaging equality, positive block projection, extraction of closed relation set from the last threshold, exact all-class boundary formula, primitive and homogeneous intersection-number consequences, degree bounds and unrounded equality. Both also independently verified the stronger Mader rounded bound via atom size divisibility. The primary source arXiv:2612.46606v1 (29 December 2026) was inspected directly, particularly Section 2 and the averaging proof in Section 3. Classical vertex-transitive precedents and the recent Bašić–Potočnik survey of connectivity bounds are explicitly credited. No external certification or exhaustive novelty guarantee.

## Thin-scheme exact finite corroboration

Run `node thin-checker.js` from this directory. The checker uses only integer bit masks and enumerates all connected noncomplete undirected Cayley graphs over cyclic groups Z4 through Z10, F2^3, and Z3^2, their candidate cut sides, and all closed subgroup masks. It checks the exact boundary minimization formula, atom cosets, neighborhoods as whole classes, partition, both degree bounds and the saturation condition at unrounded equality. Executed by the author and independently replayed by the research lead on the original checker; the extended standalone checker was then executed with identical counts.

| Group | Graphs | Candidate cut sides | Atoms | Non-singleton atoms | Unrounded equality graphs |
|---|---:|---:|---:|---:|---:|
| Z4 | 1 | 4 | 4 | 0 | 1 |
| Z5 | 2 | 20 | 10 | 0 | 2 |
| Z6 | 4 | 54 | 24 | 0 | 1 |
| Z7 | 6 | 210 | 42 | 0 | 3 |
| Z8 | 11 | 544 | 84 | 4 | 3 |
| Z9 | 13 | 1368 | 117 | 0 | 3 |
| Z10 | 26 | 4180 | 250 | 10 | 4 |
| F2^3 | 91 | 3304 | 644 | 84 | 21 |
| Z3^2 | 10 | 612 | 90 | 0 | 0 |
| Total | 164 | 10296 | 1265 | 98 | 38 |

These are classical Schurian examples and not evidence of priority for the non-Schurian extension. No numerical test replaces the analytic proof.

## Third independent analytic audit and non-Schurian fixture

A third nonauthor independently reconstructed the analytic theorem and the classical stronger rounding, and gave full PASS. This reviewer also constructed a non-Schurian example from a Seidel switch of T(8) and the four-layer cyclic wreath scheme, and executed the independent exact checker. Research lead separately replayed it with the same exact JSON.

Run `node nonschurian-checker.js`. Actual output:

```json
{"vertices":112,"pairChecks":378,"cliqueChecks":6160,"intersectionChecks":12544,"closedChecks":4,"Jeligible":[{"J":[0],"boundary":68},{"J":[0,1,2],"boundary":56}],"min":56,"valencies":[1,12,15,28,28,28]}
```

The switched graph has local four-clique counts 32 and 36, proving nonvertex-transitivity. All intersection-count vectors of its wreath scheme are checked. The two eligible closed sets give boundaries 68 and 56, and the selected union graph's connectivity 56 and atom size 28 also follow directly from the four-layer construction. See manuscript for the elementary graph proof.

Root independently reran both dependency-free Node.js checkers; exact counts match the author and independent reviewer. Actual outputs are retained in thin-checker.log and nonschurian-checker.log. TeX compiled twice, four pages; no overfull or undefined warnings.
