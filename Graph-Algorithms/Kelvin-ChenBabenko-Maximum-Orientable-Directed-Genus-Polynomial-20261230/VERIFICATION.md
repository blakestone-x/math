# Verification and limitations

Two independent nonauthor analytic audits passed the complete reduction, including the exact source complexity question, same-parity generator blocks and their idle settings, bounded word length, suffix parity correction, degree-one suppression, explicit graph size, preservation in both directions of a single Eulerian circuit, minimization identity, projection of an optimal pair, and constructive maximum genus rotation system using Chen's Lemmas 2.1–2.2 and Theorem 3. Both directly checked Babenko's Theorem 1.1 hypotheses (weak connectivity, loops and parallel arcs allowed).

## Exact supplemental diagnostics

Two separately authored and executed checkers independently corroborated finite routing cases for d=2,...,6.

| d | Same-parity pair states | Generator graph diameter | Ordered suffix pair tests |
|---|---:|---:|---:|
| 2 | 2 | 1 | 4 |
| 3 | 18 | 3 | 36 |
| 4 | 288 | 7 | 576 |
| 5 | 7,200 | 9 | 14,400 |
| 6 | 259,200 | 13 | 518,400 |
| Total | 266,708 | — | 533,416 |

- Author `verify.py`: 70 explicit block-outcome assertions, exact reachability BFS, all 533,416 suffix target-pair checks. PASS. SHA256 of executed source: `27a86724955c063300ed022d296dcc73e641b2af4d958dfde9e9d5acde35efb5`.
- Independent `verify-independent.js`: 1,280 complementary six-switch block assignments, exact independently generated reachability BFS, and all 533,416 suffix cases. PASS. Its executable wrapper prints the same diagnostic as the original run.

The counts are separate corroboration, not additive distinct cases. These finite diagnostics are not a proof for all degrees and do not test Babenko's algorithm on graphs. The all-degree theorem is analytical.

## Source and scope review

Ellingham–Ellis-Monaghan Section 8 explicitly asks whether the corresponding directed orientable-genus computational problems are polynomial-time solvable or NP-hard. Chen's Theorem 3 and Babenko's Theorem 1.1 are credited primary ingredients, not our discoveries. Anari's 2026 switching network for single-tour sampling and Chen–Gross–Hu's 2014 splitting theorem are also acknowledged. Recent and older literature checks, exact canonical searches and the source-version checks surfaced no identical joint parity cost reducer; no absolute priority or external acceptance is claimed.

The standalone TeX compiled twice locally to five pages without reported warnings. The claims are confined to fixed-orientation, finite Eulerian directed multigraphs and maximum orientable directed genus. No undirected orientation-choice, minimum-genus, nonorientable, or direct-cut formula on the original graph is asserted.
