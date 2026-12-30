# Verification

## Source and predecessor scope

- Gaikwad, Kumar, Maity, Saurabh and Sharma, STACS 2025 Article 36, [official text](https://drops.dagstuhl.de/storage/00lipics/lipics-vol327-stacs2025/html/LIPIcs.STACS.2025.36/LIPIcs.STACS.2025.36.html), Theorems 5 and 6 give unweighted FPT by lower cardinality target; conclusion explicitly asks weighted variants and already notes unweighted edge-OCT FPT. Lemmas 1, 2, 4 and Observation 3 supply the NP-complete participation problems. The new negative weight-domain statements are reductions from this prior hardness, not new induced-path/cycle hardness proofs.
- Marx, O'Sullivan and Razgon, [treewidth reduction](https://arxiv.org/abs/1110.4765), Lemmas 2.8, 2.11, 4.1 and Theorem 4.2 provide candidate coverage and torso bounds, including the coloring compatibility mechanism. The parity completion preserves all deletion subsets and is used to optimize exact weights. Hanaka et al. [TCS 796 (2019), 294–308](https://doi.org/10.1016/j.tcs.2019.09.025) is a weighted separator predecessor with bounded treewidth.
- The lower-target parameter is different from a supplied upper cardinality bound. The latter is not asserted FPT when supplied only as an unknown optimal cardinality. Edge-OCT hardness at target one with zeros is not asserted.

## Proof checks

Independent mathematical audits reconstructed the twin bijection, candidate coverage, torso union, parity completion for all candidate deletions, exact weighted finite-state optimization, and the edge/vertex conflict-witness transfer and subdivision. No claim of machine formalization is made.

## Reproducible finite diagnostic

Run `node verify.js`; the reference output is `verification.log`. The script exhaustively checks all labeled graphs up to order five for parity-completion equivalence, all labeled graphs up to order four for the weighted edge/vertex optimum transfer and the twin bijections with fixed small nontrivial integer weights. This checks representative finite instances, rather than replacing the proofs.
