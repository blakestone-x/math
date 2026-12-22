# Common-length thresholds for cyclic binary-pattern races are sublinear

Riis's Section 14 Question 4 asks whether a positive linear lower bound N_m≥c m holds for the least common length of m distinct binary patterns admitting a directed m-cycle of independent races under a common biased coin. This manuscript answers **no**: for all sufficiently large m, N_m=O(m/log m).

The construction uses equal-composition words with nested exact border profiles, a fourth-order asymptotic comparison, uniform analytic error estimates, and a Hamiltonian path concatenation among cyclic clusters. It is a common-length result, distinct from the earlier free-length upper bound or shortest-five-cycle solution.

[Full proof (PDF)](Riis-Common-Length-Sublinear-Thresholds-Review-2121.pdf) · [Independent cold audit](riis-common-length-superlinear-cycles-cold-audit-boyer-2127.md) · [Exact symbolic verifier](riis-fourth-order-equal-weight-symbolic-verifier-thin-2120.py) · [Symbolic replay](symbolic-replay.txt) · [Independent modular coefficient check](riis-common-length-fourth-order-independent-modular-check-boyer-2127.js) · [Modular replay](modular-replay.txt)

The coefficient verifier requires SymPy; the supplementary modular checker uses Node.js. Both passed local replay. Prior work in [Riis's paper and technical companion](https://arxiv.org/abs/2612.33153), including Appendix P's linear-size two-border construction, is explicitly credited. The bound does not determine exact N_m, resolve N7, or establish arbitrary tournament realizability. Internal audit is not external peer review.

