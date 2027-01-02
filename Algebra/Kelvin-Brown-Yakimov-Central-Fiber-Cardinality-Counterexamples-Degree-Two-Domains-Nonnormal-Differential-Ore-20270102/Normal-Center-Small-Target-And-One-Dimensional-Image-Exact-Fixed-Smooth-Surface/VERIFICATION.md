# Verification

## Mathematical review

The exact 17,081-byte core proof received independent full PASS verdicts from Jordan and Matroid, in addition to the coordinating review. The core covers completed normal rank-one modules, the surjective-slice determinant trick, polynomial fiber cones and rank-one dual matrices, exact small-target characterization including arbitrarily many middle labels, the fixed surface construction with coprime binary-form factors, generator independence, common scalar weighting, trace closure and domain transfer.

The separate 7,423-byte geometric-obstruction and common-image extension uses the same fiber-cone argument for all analytic spreads, and the shared-index monomial construction independently proposed by Matroid. It proves the common rank-at-most-one locus dimension obstruction, as well as arbitrary target dimension and scalar ranks when all components have their image on one fixed line. Jordan and Binary independently gave full PASS verdicts on the exact 7,423-byte extension. Matroid gave full PASS on the exact 32,331-byte integrated manuscript. The final 33,030-byte source adds a citation, clarifies one explanatory sentence, and records the actual diagnostic without changing any mathematical claims. Jordan gave an independent final full fidelity PASS on the exact 33,030-byte source.

## Exact computation

Executed `python3 check.py`, obtaining PASS:

- 4,850 single-component fixtures across target dimensions 3–12, source dimensions 1–10, and every feasible scalar rank;
- 97,975 generator-antichain entries;
- 200,420 products, with 12,100 surviving matched pairs and 188,320 killed off-diagonal pairs;
- 42 simultaneous shared-target fixtures, with 2,766 additional products.

The checker uses only exact monomial exponent arithmetic and directly tests minimal-generator antichains, target ideal membership, and membership in the maximal ideal times the target. It checks the stated construction, not the general theorem, external novelty or a formal proof.

## Attribution and source verification

The canonical main tree was pinned at 870af77b931975a589479826d17ce8644d5b7a3e. Complete untruncated relevant category trees (Algebra, Algebraic Geometry, Representation Theory, notes, Papers, papers, and Combinatorics), index and both historical archives, README archives, release/catalog/ledger and backlog were reviewed. The exact adjacent higher-array manuscript and universal all-table feasibility theorem are cited at immutable revisions rather than presented as new results.

The rolling 90-day and older primary search found no exact small-target normality classification or one-joint-image rank prescription in this scope. Classical analytic spread/reduction theory (Northcott–Rees 1954), rank-one matrix spaces (Flanders 1962), and adjacent primary work on numbers of ideal generators, tiny squares, and monomial fiber cones (Herzog and coauthors) are explicitly credited. The program's trace-closure correction, normal-center and scheme-transfer predecessors are cited precisely. External priority is provisional.

## Artifact check

The final LaTeX source compiled twice with pdfTeX/LaTeX. All nine pages rendered successfully and were visually inspected; no build warnings. No formal proof-assistant verification or external referee acceptance asserted.
