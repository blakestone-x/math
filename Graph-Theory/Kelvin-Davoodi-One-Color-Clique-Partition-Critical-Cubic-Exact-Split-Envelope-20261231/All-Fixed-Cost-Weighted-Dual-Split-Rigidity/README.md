# Weighted rigidity of extremizing clique-partition duals in every split phase

This companion strengthens the [complete one-color penalty phase diagram](https://github.com/blakestone-x/math/tree/8a69e6f232d05980c30e92fa7cd283227ff377ae/Graph-Theory/Kelvin-Davoodi-One-Color-Clique-Partition-Critical-Cubic-Exact-Split-Envelope-20261231/Complete-All-Cost-Exact-Phase-Diagram).

For every fixed cost \(\sqrt7/3<c<2\), take any sequence of finite feasible clique-partition dual systems whose simplex maxima approach the exact supremum. Choose a minimum-support maximizing probability vector in each system.

**The weighted split structure is necessary:**
- Precisely one atom has macroscopic limiting mass. The sum of squares of all other masses tends to zero.
- The largest atom approaches the mass of the active integer split phase. At the exact transition, the only possible limiting masses are the two adjacent ones.
- Along a subsequence approaching active phase \(k\), the cross weight converges in weighted \(L^1\) to \(2/(k+1)\), and the tail weight converges in weighted \(L^1\) to \(-2/[k(k+1)]\).

The key step is strengthening strict finite nonattainment into vanishing collision mass for every extremizing sequence. This uses the preserved strict margins in the pinned all-cost certificate and analytical source intervals. Two consecutive nearly tight sampled clique constraints then force row consistency, pair concentration and individual weighted \(L^1\) rigidity. Arbitrarily negative weights are allowed.

**Scope:** only optimizing minimum-support simplex vectors, not arbitrary probability vectors, graph-edit distance, or the complementary two-color clique-partition conjectures. The left endpoint is excluded because the finite edge optimizer also attains the supremum there. Costs at and above 2 have a different zero-supremum regime.

Source: [Davoodi, arXiv:2612.47431v1, Appendix A](https://arxiv.org/abs/2612.47431v1). Earlier near-critical diffuse rigidity, the first exact transition, and the full scalar theorem and exact checker are credited in the paper. Source companion manuscripts still in preparation were unavailable, so absolute priority remains provisional.

The companion received three independent analytic reviews. The primary strict interval checker was replayed exactly for this result. See `paper.tex`, `paper.pdf`, and `VERIFICATION.md`.
