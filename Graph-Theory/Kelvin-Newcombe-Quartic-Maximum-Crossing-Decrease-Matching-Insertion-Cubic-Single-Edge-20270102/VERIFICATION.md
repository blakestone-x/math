# Verification record

**Scope:** asymptotic good-drawing maximum crossing count in finite simple graphs. No resolution of induced-subgraph monotonicity or efficient generator is claimed. The conditional universal-apex amplification and weighted equivalence have been added.

## Independent mathematical checks (January 2, 2027)

- Independent cold referee (Entropic lane): full PASS on exact 18,907-byte cubic proof, including direct inspection of Newcombe's v2 sections 3.2–3.4, Fox–Pach–Suk Theorem 1.1 and Lemma 2.4, removal of shared star centers, bad rectangle area, relative sparse discrepancy and the sparse-first comparison. Full PASS on the subsequent exact 22,886-byte proof containing the bounded-degree/matching refinement: Doob swap coupling and Azuma constants, Markov duplicate collapse, relative rectangle inequality, allocation by first matching, quartic loss by matching telescoping, cubic loss by individual-edge telescoping, and conditional induced-monotonicity comparison.
- Independent coordinator reconstruction (Kelvin root): full PASS on the weighted one-edge gap, sparse replacement algebra, two-star trimming and homogeneous partition, bad-cell discrepancy, all source drawing and repeated-part counts; independently checked the matching sampler (each permutation swap changes at most two rectangle summands, expected pairwise matching collision count is one, total duplicate count O(d²) in expectation) and the matching-batch telescoping.
- Author proof and source fidelity: all estimates reconstructed against source, including fixed old probabilities, explicit constants chosen in the order Δ, ε, η, d, k, and isolated padding. The final manuscript integrates the strongest matching theorem. The earlier purely entropy-based weaker Ω(n^(5/2)/log n) argument is not presented as a separate result.

Additional independent cold audit (Entropic lane) FULL PASS on the exact 9,655-byte continuation note, public first section only: deterministic complete-blow-up lower, representative restriction to original apex incidence, four-cycle repeated-part upper, O(k³) apex crossings, universal-apex padding, and weighted-to-unweighted dense extension. Independent coordinator reconstruction FULL PASS on the same conditional dichotomy. The source-drawing negative cone certificate remains private and is not included as a theorem.

These are independent internal mathematical audits, not formal Lean verification, numerical simulation, or external peer review.

## Sources and nonduplication

Source checked in publisher/arXiv primary records:
- Newcombe, arXiv:2612.41548v2, revised December 29, 2026, latest version as checked January 2, 2027. Weighted obstruction Lemma 2/Proposition 3 and Table 1; original single-edge exponent 2+1/50 in Theorem 1, dense drawing lower §3.2, conditional replacement Lemmas 5–7 and repeated-part upper §3.4. https://arxiv.org/html/2612.41548v2
- Fox–Pach–Suk, arXiv:2312.01028v1, Theorem 1.1 and proof of Lemma 2.4; homogeneous equipartition with final fixed partition size allowed arbitrarily large. Published JCTB 174 (2025), 99–132, DOI 10.1016/j.jctb.2025.04.007. https://arxiv.org/pdf/2312.01028
- Chimani–Felsner–Kobourov–Ueckerdt–Valtr–Wolff, JGAA 22 (2018), 67–87, DOI 10.7155/jgaa.00458, ordinary and induced subgraph problem; Schaefer DS21 v8 2024 survey credited.

Rolling 90-day and older searches on exact source title/identifier, maximum crossing number edge addition, Newcombe+cubic/pseudosegments/matching insertion, sparse blow-up improvements and induced vertex deletion returned the cited earlier source and adjacent literature, but no exact matching-quartic/cubic-edge theorem. Priority provisional. Follow-up rolling 90-day and older exact searches on maximum crossing number + universal vertex / induced / quartic / blow-up, and Newcombe + vertex deletion, returned source v2 and adjacent literature with no exact universal-apex amplification theorem found. The original matching result was already published in this repository at 46333a56; this consolidated update intentionally extends that same publication.

Repository screened at e959c5eba2f4885c2d358b7b4e8542a799e583b1 and rechecked at bc91010f808102e8eadc9362443273d80d451c93. Exact current index and both archived index files, current README and two README archives, release index, research catalog and ledger yielded no Newcombe or arXiv-source overlap. Complete recursive, untruncated category trees at the final pin included Graph-Theory (5,317 paths), Combinatorics (3,555), Discrete-Mathematics (894), Graph-Coloring (271), Graph-Algorithms (1,405), Geometry (7,534), Computational-Geometry (123), Discrete-Geometry (376), and Graphon-Theory (90). Only an unrelated dimension-five maximum-crossings result appeared. No duplicate lane was identified.

## Build

Compiled final LaTeX twice with pdfLaTeX (TeX Live); both passes successful, nine-page PDF, final build no warnings or overfull/underfull boxes. Rendered all nine pages to images and visually inspected contact sheet. The manuscript, PDF and this record are bound by SHA256SUMS.

