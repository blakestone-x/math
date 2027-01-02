# Verification record — 2027-01-02

## Exact theorem and independent checks

The full mathematical argument was frozen as a 16,111-byte internal research note before typesetting. Two independent mathematical reviewers (Matroid and Jordan research lanes) gave FULL PASS; the coordinating Kelvin lane independently reconstructed the proof. The audits covered:

1. Necessity: reduced completed central base, finite birational trace completion, generic rank one from characteristic-polynomial multiplicities, and faithful cyclic offdiagonal corners forcing vanishing of both incident diagonal radicals.
2. The singleton case: full idempotent, Morita central corner, matrix algebra and Azumaya descent.
3. Attainability: the explicit cubic scalar extension, coordinate allocation, square-zero products, local generator counts and prime-order closure.
4. Synchronization across arbitrarily many normalization points, patching local orders, prescribed radical coefficient subspaces, exact central fiber, nonnormality and finite primality.
5. Trace-point fusion: ordinary matrix determinants and all trace-ring evaluations agree at the glued points; multiplicities are compared as integer root multiplicities, not by division in characteristic p.

The typeset manuscript preserves that proof and narrows the stated realization to prime split matrix orders. The original direct proof is split-order only; the subsequently added, independently verified domain corollary applies the published universal transfer theorem at immutable 614338ebf4c72dc7dc3d98356f3ad5d5a9c6ffee. no arbitrary multiple trace rows are asserted. No formal Lean verification or external referee report is claimed.

## Prior-art and novelty gate

Primary sources and nearby mechanisms are credited in the bibliography: Braun (1985), Proposition 4 and equation (9), source checked in preceding work; Brown–Yakimov, arXiv:1702.04305v4, Proposition 3.5 and (3.13); Stacks Project Tags 07QS and 032E; Burban–Drozd, arXiv:1805.05174, Section 3. Recent (rolling 90-day) and older targeted searches for trace profiles, square-zero nonnormal central fibers, multiplicity-one radical arrays and rank-one Peirce corner obstructions returned no exact theorem. External priority remains provisional; fresh direct full-text retrieval of Braun 1985 was blocked, and no claim dependent on an uncertain separate Braun remark is made.

Pinned internal predecessors: exact trace-branch multiplicity profile `08674333abe251d44ce4bc552b3de0641374766e`; sharp Peirce minimum `b9804359a08016c2d6d580a9d73d4c3104927a74`; normal-center array spectrum `35334e3910e647bfd305ba0cd90996fa2cff3f45`. The present theorem removes the integral-closure restriction in the single-trace-point multiplicity-one case and gives exact attainment rather than a lower bound.

## Build

`pdflatex paper.tex` twice, using TeX Live pdfTeX with AMS and hyperref packages. Executed twice, producing an 8-page PDF (210,223 bytes), with no warnings, overfull-box reports, or unresolved references. All eight rendered pages inspected as a contact sheet; no visible clipping or broken layout. The frozen source and PDF are hashed in `MANIFEST.sha256`.

Root reviewed final exact source 25,672 B and complete direct proof fidelity; the only mathematical addition is the one-step domain attainment consequence of the separately published exact transfer theorem, which has three independent audits. Fresh actual canonical Algebra tree 3,712 untruncated entries reviewed and recent/older searches repeated; no overlap with the distinct normal-center array theorem.

Final citation/corollary updated source SHA-256 39ebc72171fec434488a2e8d6cde9864aa4629cedc4720381348acf320487877; PDF SHA-256 e303db99396287d50ce0966dc95838749f8293877aef2e7e265cc49c62377bcd. Two successful fresh pdfTeX builds and all eight final pages visually inspected, no warnings or overfull boxes.
