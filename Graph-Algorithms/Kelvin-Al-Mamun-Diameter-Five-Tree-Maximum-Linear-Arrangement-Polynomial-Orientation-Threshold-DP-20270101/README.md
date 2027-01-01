# Exact polynomial-time maximum linear arrangement on trees of diameter at most five

**Result.** An exact unrestricted MaxLA value and optimal arrangement algorithm for every explicitly represented unweighted tree of diameter at most five, with arbitrary degrees and number of branching vertices. Time O(N^12) word operations, polynomial bit complexity; rolling value storage O(N^9), traceback O(N^10). The exponent is not claimed optimal.

This answers the first open question in §XI of [Al Mamun–Ameen–Sarkar–Islam, arXiv:2612.51032v1](https://arxiv.org/abs/2612.51032). Their Theorem 1 supplies the independent prior NP-completeness at diameter six. Together, the results locate the tractability boundary (unless P=NP). Their orientation and imbalance identities are credited, as are earlier arrangement-level/pendant structures and special-class algorithms of Alemany-Puig–Esteban–Ferrer-i-Cancho. Our contribution is the unrestricted polynomial threshold DP, using only a two-level queue of delayed branch-center contributions.

## Files

- paper.pdf and paper.tex: full proof, algorithm, complexity and citations.
- checker.js and checker-output.json: author full threshold DP, traceback and exhaustive orientation comparisons (913 structural inputs; 905,829 orientation evaluations).
- independent-checker.js and independent-output.json: separately reconstructed exact DP, 128 centered-edge representations and 20,046 exhaustive orientation comparisons; all passed.
- VERIFICATION.md: exact audit scope and reproduction instructions.

No weighted/compressed-input, diameter-six algorithm or separate EPTAS claim. Finite diagnostics are not proof; independent analytical reviews also passed. No absolute priority assertion.

