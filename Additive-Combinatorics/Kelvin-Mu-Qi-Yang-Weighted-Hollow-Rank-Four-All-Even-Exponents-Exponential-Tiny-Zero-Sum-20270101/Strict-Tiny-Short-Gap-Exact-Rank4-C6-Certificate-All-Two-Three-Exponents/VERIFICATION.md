# Verification

## Mathematical reduction and finite certificate
The proof starts from an arbitrary length-88 sequence in C₆⁴ avoiding a six-term zero sum. The known affine classification of 20-caps in F₃⁴ reduces the 40-position quotient remainder to a fixed explicit cap; the disjoint-secant replacement then forces every extracted quotient triple to be constant at a cap point. Varying any triple among its five available positions forces all parity labels over that row to agree. Thus the heavy/light profile is necessary for every hypothetical counterexample, not an assumption on support.

The dependency-free certificate exhaustively enumerates residual profiles, not random fixtures. It counts every possible four-light-row layout; necessary matched-pair conditions reduce the layouts from 4845 to 780 and then 60. Affine normalization of parity assignments is justified in the proof and preserves length-six zero sums. Every normalized heavy bijection avoiding known heavy-only patterns is enumerated, then every pair of labels for the first light row is tested against six-term quotient-zero patterns supported on that row and the heavy rows.

Actual unchanged exact replay in V8:
- cap size 20; exterior secants histogram 60 with 3 and one with 10;
- 4845 layouts, 780 first test survivors, 60 subset-test survivors, five flag subsets per remaining layout;
- 2160 quotient-zero six-index multisets before capacity filtering;
- 8640 normalized heavy bijections, 144 per layout;
- 181440 first-light pair choices; zero survivors.

This exact enumeration is part of the proof, not merely a diagnostic. No external solver or heuristic is needed. Run `node checker.js`; output must match the included output and all assertions must pass.

## Prior and scope
Direct primary Mu–Qi–Yang arXiv:2612.46654v1, 29 Dec 2026, §1 definitions and rank-three strict gaps, Proposition 7.1 product lower bound. Elsholtz arXiv:2610.35819v2 §10(2) gives the small-rank subgroup upper-bound interval and reports ordinary glued-support obstructions, explicitly credited. Original geometry size and affine uniqueness are credited to Pellegrino (1970) and Hill (1983); Follett et al arXiv:1302.4703v1 §1–2 and Awan et al arXiv:2106.14141v1 §1 confirm both. The new finite certificate applies to arbitrary sequences and feeds the independently audited rank-four weighted lower bound at immutable 35afde3c46386f70bf41dbfc2f1249b202a06e98. Standard padding and subgroup extraction inequalities are prior and are proved explicitly for clarity.

The conclusion is an improved upper bound and a strict gap for every exponent 2^a3^b, a,b≥1, in rank four. No first-Girard-counterexample priority claim, exact invariant value, or other exponent/rank assertion. Negative prior searches are screening rather than an exhaustive priority proof. Independent proof and exact-manuscript checks are recorded at release.

Three nonauthor analytic/computational cold passes (pure, stitching, formal); formal and stitching independently implemented different exhaustive enumerations, both 181,440 candidates zero survivors. Root replayed original and independent JS byte-for-byte. Pure and stitching final fidelity exact 18,695B source PASS; typography-only section text, bullets and immutable link substitutions. Current b912c7e actual category Additive97 Number2883 Comb3340 Algebra3511 Archive20 no overlap beyond weighted parent and distinct rank2. Exact prior gate direct WRS 14,457 versions, 14 conjunctions zero including both arXiv IDs, tiny+short+zero+sum, tiny+rank+four, EGZ+88+rank, C6+88+zero, η83, maximal cap parity. Direct latest Elsholtz v2 §10(2) 85≤s≤89 and restricted glued tests credited. Mu v1 rank3 prior refutation expressly credited.
Two compile passes completed, all pages rendered and visually inspected. Final TeX SHA256 9947e3ae15f2a9e7ad673eec49327e322f0d415c475a05393540dfdfdeb29560; PDF SHA256 1405c48d90101e0f58960c248ddfbe6abbc441e1c812570cd762b031f0bd6aa4.
