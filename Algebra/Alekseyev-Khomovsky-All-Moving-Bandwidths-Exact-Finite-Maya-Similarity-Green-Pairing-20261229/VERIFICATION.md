# Verification

Frozen proof independently reconstructed twice, including source signature/cut conventions, local complement and parity factors, moving triangular tail reduction, full level/Gale support, diagonal block complementary-minor determinant, nondegenerate discrete Green pairing, independent polynomial early-block spanning, and specialization in arbitrary characteristic.

The author-side exact diagnostic `python check.py` passes 22 cases over F2 and F101 with widths (1,1),(1,4),(4,1),(2,4),(4,2),(3,3),(3,4),(4,3),(4,4),(4,5),(5,4), full state dimensions up to 126. The script independently constructs literal retained determinant minors, boundary-state Laplace matrices from row/column deletions, local matrices, and full matrix identities. Independent reviewers reconstructed the exact proof and separately checked 24 finite-field fixtures (F2/F101) and 36 additional cases (F2/F3/F7/F101; 34,844 equality entries). These are finite diagnostics, not a general computational certificate; the mathematical proof establishes all widths.

Primary source directly checked: [arXiv:2612.44018v1](https://arxiv.org/html/2612.44018v1#S8), first explicit open moving-coordinate question. Source Theorems 6.2, 6.4 and Corollary 6.6 cover p<=3; autonomous Theorems 4.2, 4.4, 4.6 and the companion arXiv:2609.13674 state/Laplace results are credited. Current WRS direct source search and own repository check showed no exact overlap; historical searches found related source and prior techniques. Provisional priority only.

No external expert review or Lean formalization claim. All-field scope follows by integer rational-function identity and genuine outer-diagonal specialization, not by finite testing alone.

Production check: two clean pdfLaTeX passes; all seven rendered pages visually inspected.
