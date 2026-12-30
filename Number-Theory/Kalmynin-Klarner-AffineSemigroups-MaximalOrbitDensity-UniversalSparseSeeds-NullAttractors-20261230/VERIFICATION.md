# Verification and scope

## Mathematical review

- Independent mathematical reconstruction of the balanced stationary/attractor equivalence, arbitrary zero-density seeds, rational-orbit length bound, prefix-antichain recurrence, and counting estimate passed in two separate review passes.
- Independent mathematical reconstruction of the exact maximal-density converse, integer inverse predecessor bounds, distinct predecessor list, McDiarmid concentration (including all-integer summability), countable simultaneous realization and constant-probability-scale case passed in two separate review passes.
- The text makes no assertion that the topological support of the stationary measure equals the invariant compact set in all cases. Only mass one on the set is used.
- The source hypotheses and six-system conjugacies were checked against the actual primary arXiv HTML, Theorems 2–4, Lemmas 3–6 and Remark 3.
- LaTeX compiled twice without errors or warnings. All six PDF pages were rendered and inspected.

## Priority and scope

- The current arXiv abstract page confirms version 1 only, dated 17 November 2026; the complete text is at https://arxiv.org/html/2611.22034v1 .
- Exact source and author/topic searches in the repository and current research index returned no matching prior packet.
- Focused recent and historical searches identified Kalmynin's original zero-density theorem, Shamazov–Talambutsa's single-seed free-semigroup lower growth bound, the Konyagin–Protasov–Talambutsa common-slope work, and Lagarias's historical framework. These are distinct from the exact general maximum over density-zero seeds, universal optimizing seed, and finite-stage quantitative transfer.
- The actual body of the related free 2–3–6 machines summary (https://mathdiscoveries.org/results/free-2-3-6-machines) was checked: it describes Kalmynin's arbitrary-seed conclusion as LOWER density zero and the full density conclusion under power sparsity, with a separate freeness result. A search snippet was broader than the body.
- The six original finite-start density-zero conclusions belong to Kalmynin. The quantitative bound is not claimed sharp; the universal optimizing seed is an existence construction; the attractor-measure characterization is not a general computation algorithm for that measure.

## Reproducibility

The argument is mathematical rather than a computer-dependent proof. The concentration inequalities are classical. For diagnostics only, direct exact residue recursion modulo (6^k) gives the sizes of the finite profinite approximants at depth 9 for the three representative triples:
- (2x,3x+2,6x+3): 4,601,754 of 10,077,696 classes.
- (2x,3x+3,6x+10): 3,017,679 of 10,077,696 classes.
- (2x+2,3x,6x+15): 2,143,226 of 10,077,696 classes.

These finite counts are not used in the proof or claimed to establish an asymptotic rate.

