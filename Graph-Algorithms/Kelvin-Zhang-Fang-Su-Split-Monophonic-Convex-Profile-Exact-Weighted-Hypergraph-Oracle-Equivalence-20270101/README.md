# Count-constrained monophonic convexity on split graphs

The manuscript strengthens the split-graph hardness scope of [Zhang–Fang–Su, arXiv:2612.22162v1](https://arxiv.org/html/2612.22162v1), especially Proposition 2.1 and Appendix D.

* For arbitrary designated subsets and nonnegative weights, fixed-count monophonic convex optimization and weighted Densest k-Subhypergraph are polynomial-time approximation-equivalent under oracle reductions.
* The reverse maps preserve the optimum with clique-only or total-cardinality designation, using binary vertex weights for unweighted hypergraph inputs.
* The current Almost-ETH hypothesis implies the stated deterministic approximation lower bound even for total cardinality. The exact-decision lower bound in the clique designation has the specifically stated finite-power exponential prefactor.
* A separate exact-only token completion extends the forward oracle to signed rational weights; no signed multiplicative approximation transfer is asserted.

The classical split-graph convexity decomposition of Cardinal–Doignon–Merckx and Manurangsi's updated hardness theorem are credited, not new results of this paper. No general chordal-graph approximation or unconditional hardness claim is made.

Files: `paper.tex`, `checker.py`, `checker-output.txt`, `VERIFICATION.md`. The diagnostic uses only the Python standard library. Run `python3 checker.py`.

[PDF](paper.pdf) | [Editable manuscript](paper.tex) | [Exact checker](checker.py)
