# Independent audit and reproduction receipt

29 December 2026; internal mathematical audits only.

## Tree splitter and degree-four sharpness

- Referee A reconstructed the clique list, leaf-group and cut equations, affine inverse, color balance, connectivity and low-degree overlap classification independently. Checked 189 exact multiplicity-count comparisons over 63 sampled graphs plus 8,706 exact feasibility checks on all 2,902 balanced tripartite graphs with two vertices per part and maximum degree three.
- Referee B reconstructed the same theorem and checked 972 tree-instance feasibility cases, 1,006 expanded solutions, 12,339 layer equalities and 59,588 subtree cut equations. Exhaustively classified 12,912 labelled graphs of order at most six with maximum degree three, 64,560 tests. Clarified uncovered/empty conventions, labelled clone-count limitation and related diamond prior.
- Author tested 384 exact feasibility decisions in 128 sampled graphs including r=2 through 5; the maximum expanded order was 912.

## Higher clique sizes

- Referee A independently reconstructed equal-positive-support classes, complementary color-mask bipartite fractional matching and application of Hall, and exact weighted-clique substitution. Actual graph clique enumeration for r=3 through 11 verified 152 cliques in each inflated example, identical incidence rows, coloring, balance, degree and connectivity; direct r=4 maximum degree six; zero-only cycles checked.
- Referee B independently verified the same lower and upper bounds, covered/balanced/connected hypotheses, empty graph and zero-only cases. Exhausted 4,096 two-vertices-per-part tripartite bases (243 fully triangle-covered), 1,944 weighted constructions at r=3 through 10, 6,464 actual cliques. Checked 2,500 low-degree random r-partite graphs at r=3 through 7, 7,500 t decisions, 3,756 positive witnesses and 7,512 support classes without counterexample.
- Integrated standard-library verifier in this folder executed successfully, checking exactly the displayed output. No dependence on a floating-point solver. The finite checks corroborate the complete deductive proof rather than substitute for it.

## Scope and prior art

The 29 December second literature search checked Magyar–Martin arXiv:1605.06647, the canonical prior universality construction (blob 525b42baac91a1d0512bcd3063e85784d82fec1f), TrueTuring’s original conjecture refutation, the bounded-degree triangle-partition paper DOI:10.1007/s00224-012-9412-5 and targeted searches for exact bounded-degree clique-spectrum and positive-support/Hall threshold theorems. No identical theorem was found in the scoped search; this is not established priority. The local diamond example has precedent in the earlier bounded-degree partition study. Classical Hall matching and clique substitution are explicitly credited.

General r=3k+1 for k≥2 retains a one-degree gap. We do not publish a tentative method-specific obstruction as a general lower bound. No formal Lean proof, external review or claim of resolution of another Magyar–Martin conjecture.
