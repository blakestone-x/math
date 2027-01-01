# Verification

## Independent mathematical review

The frozen two-part proof received independent full mathematical PASS reviews. In A, the reviewers reconstructed simple 4-regular dual Pasch graph, local J_i=C4, selected-square wedge coverage, square-overlap bound, triangle exclusion by unique Pasch closure, the graph classification (including shortest-odd-cycle arc argument and type sizes), and the contradictions in both graph cases. In B, they reconstructed aligned missing perfect matchings, the off-diagonal-only intercalate rule, commutativity, relative row permutation and Steiner identity, commuting left translations and associative elementary abelian group. Source Table 4 and Theorem 1.5/Proposition 7.7 imply all-parameter exclusion of n₋₁=2; source parity handles d=2,4,8 and source d=0 Latin family handles d=0. The manuscript preserves the distinction between numerical and geometric classification.

## Exact finite diagnostic

The checker constructs both candidate dual graphs, enumerates all simple squares, and independently searches for selected squares covering every wedge exactly once and sharing at most one edge. It returns:
- K₅,₅ minus matching: 30 squares, 60 wedges, 15 required squares, 60 conflicting pairs, 3 search nodes, zero solutions.
- Pentagonal pair blow-up: 25 squares, 60 wedges, 15 required squares, 60 conflicting pairs, 2 search nodes, zero solutions.

For the tripartite proof it enumerates all idempotent Latin squares for m=3,4,5: counts 1,2,48, with 1,0,0 passing the restricted off-diagonal intercalate rule. It also verifies the punctured binary group tables at m=3,7,15. This is not an exhaustive test of arbitrary PSTS or Latin orders; the two graph types and all-order Latin conclusions follow analytically.

## Primary sources and novelty screening

- Direct [Fox–Tkachev arXiv:2612.47001v1 HTML](https://arxiv.org/html/2612.47001v1), Theorem 1.3 (regular parameters), Theorem 1.4 (incidence characterization), Proposition 3.3 and Lemma 7.10 (unique local Pasch), Corollaries 5.7–5.8, Theorem 7.5 and Proposition 7.7 (full binary Latin), Remark 7.8, Proposition 8.7/Corollary 8.9, Example 9.2 and Table 4/Concluding Remarks. The source marks d=1,n₋₁=2 as unresolved, not as known possible. Grid and H₂₁ constructions and their gauge/embedding properties are prior.
- Recent rolling 90-day search and older primary literature search on Pasch-closed Hsiang systems, dual graphs of double-Pasch blocks, partially filled idempotent Latin squares, restricted intercalates and regular triangle-free graphs found no exact result covering the new scopes. Classical triangle-free extremal graph bounds and binary Latin group arguments are not claimed novel.
- Canonical repository overlap check at immutable `7c734df300efa63a54f7e5a7a31b4af20c1cbb73`: untruncated relevant recursive directory entries included Algebra 3476, Algebraic Geometry 472, Combinatorics 3303, Group Theory 576, Number Theory 2813, Archive 20. No Fox–Tkachev/Hsiang/Pasch-closed family match; Fox universal localization papers concern a different source.
- Direct World Research State full-text index 14,457 versions: exact queries 2612+47001, Fox+Tkachev, Pasch+dual+graph, regular+Hsiang, Pasch+tripartite all zero. Single Hsiang match WRS-P006508-v1 on the harmonic ternary Chebyshev optimum, and single Pasch+closed match WRS-P013538-v1 on a Pasch trade changing incidence domination in STS21; direct text inspection confirmed different targets.

These gates are provisional novelty evidence, not exhaustive certification. No external peer review or acceptance is claimed.

Root compiled twice cleanly and inspected all five rendered pages, replayed Node checker byte-for-byte. TeX SHA-256 `7e9fb32e7bf482ff931402d138818bc0be6ac279a5437bb20b184213a604f0b9`; PDF `8858e83ec29de0ef957ffbe623e8255162e773a7802bc673b84e76408aa5a3a6`. Dual mathematical audits of the full A/B proof passed, not merely the finite graph diagnostic. No external review claim.
