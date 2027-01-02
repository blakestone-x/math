# Verification record — 2027-01-02

## Mathematical scope and independent checks

The complete 21,450-byte mathematical proof was frozen before the final manuscript. Independent cold reviewers (Odd-construction and Entropic research lanes) returned FULL PASS. The coordinating Kelvin lane also independently checked the core necessity and sufficiency mechanisms. The Odd-construction reviewer independently reconstructed a second proof of realization using pure split row orders followed by the already audited universal split-order-to-domain transfer; the manuscript instead includes the direct multi-divisor domain proof.

The reviews checked:

- completed generic rank comparison using integer root multiplicities, not division in the ground field;
- directed saturation via lifting a scalar action to a free module of minimal generator rank, effective simultaneously on all saturated generic components;
- scalar-corner compatibility, the component-boundary obstruction, and validity of necessity without the square-zero hypothesis;
- explicit modular Weyl and prime-to-characteristic quantum-torus domain, split reductions modulo the divisor and its square, and exact pure local row coefficient spaces;
- all mixed higher-rank/unit-maximal cases, singleton boundaries, tree elimination with separate copies of repeated outside rows, and generic dual-subspace intersection annihilator proof;
- closure of the tangent-glued algebra, central conductor and finiteness, equality of the central fiber rather than an embedding, radical square-zero multiplication, trace point fusion and actual multiplicities;
- singleton and degree-one cases, arbitrary characteristic, and distinction between the direct domain construction and the separate transfer.

No external mathematical referee report or Lean formalization is claimed. The classification is across affine PI centers, not over one fixed center, and applies to every admissible trace profile and square-zero central fiber. The necessary conditions remain true for total radical-bimodule dimensions in arbitrary finite central fibers given a split semisimple section; sufficiency for higher-Loewy multiplication types is not claimed.

## Reproducible exact diagnostic

Run:

    node repeated-anchor-diagnostic.js

Executed independently again during packaging. Recorded output matches the original exact diagnostic. It covered 1,565 connected profiles (1,532 mixed), 2,418 unit-maximal columns, 3,759 deleted-graph components including 2,241 singleton-boundary cases, 44,649 projection checks and 36,180 exact product-span rank checks (22,626 non-tight full-span cases, 13,554 all-tight cases of the predicted deficit), over F2, F3 and F5. All assertions passed. These are a finite diagnostic of the tree-elimination and absorption mechanisms, not a proof of the theorem, and they do not enumerate or construct entire PI domains.

## Primary sources and novelty gate

Braun (1985), Proposition 4 and equation (9), source checked in preceding work; Brown–Yakimov arXiv:1702.04305v4 Proposition 3.5 and (3.13); Stacks Project Tags 07QS and 032E. Related conductor gluing and nodal orders are credited: Burban–Drozd arXiv:1805.05174v3 Definition 3.1 and Section 3, arXiv:2406.02375v1 Definition 3.1 and Lemma 3.4, and the recent arXiv:2410.05792v2 revision of 16 November 2026, Definitions 2.5–2.6 and Section 5. These impose hereditary-cover/common-radical/length or dimension-one nodal assumptions rather than classifying arbitrary PI square-zero central reductions with fixed full trace profiles. Fresh direct retrieval of the complete Braun 1985 source was unavailable; no separate conjectural remark is claimed solved.

Rolling-90-day and older targeted searches for PI trace rings, radical-bimodule central fibers, arbitrary nonnormal centers, multiplicity profiles, saturated Peirce corners and nodal orders found no exact directed component-boundary classification. The exact canonical repository pin dc2fc5d7b5866b135df76c3fc2cfa8c38181499a was checked; its commit was unrelated and the actual Braun parent directory contained the listed profile, sharp Peirce, Loewy, normal-center, single-row and universal-domain-transfer work, but no all-profile square-zero component-boundary theorem. Prior work is credited, not reproduced as a separate novelty claim. External priority remains provisional.

Canonical predecessor pins:
- exact trace multiplicity profiles: 08674333abe251d44ce4bc552b3de0641374766e;
- sharp Peirce minimum: b9804359a08016c2d6d580a9d73d4c3104927a74;
- normal-center array spectrum: 35334e3910e647bfd305ba0cd90996fa2cff3f45;
- nonnormal single-row multiplicity-one spectrum: 8b91308a5b3274a53ac60e826f0a135d6377cb0b;
- universal split-to-domain transfer: 614338ebf4c72dc7dc3d98356f3ad5d5a9c6ffee.

## Build and integrity

The manuscript compiled twice using TeX Live pdfTeX with AMS and hyperref packages after removing an overfull display. Final build: 12 pages, no warnings, overfull-box messages, or unresolved references. All 12 rendered pages were visually inspected. The source, PDF, diagnostic, output and Markdown documentation are bound by SHA-256 in the manifest.
