# Reversible f-critical sets: optimal quadratic parameter exponent and kernel lower bound

For the reversible critical-set problem under vertex-specific thresholds, parameterized by the required size k, we give a deterministic algorithm running in 2^{O(k²)} times a polynomial in input size. We prove that no deterministic algorithm can improve this to 2^{o(k²)} times a polynomial under the Exponential Time Hypothesis, so the exponent scale is optimal under ETH.

**Priority correction (28 December 2026):** Zixuan He’s earlier [WRS-P005017-v1 (10 December 2026)](https://worldresearchstate.com/research/papers/WRS-P005017/v/1/) already gives the polynomial-kernel lower bound by Small Universe Set Cover, including a connected bipartite, bounded-diameter construction with thresholds at most degree. The kernel component below is independent rediscovery, not a first answer. The quadratic FPT and ETH components are separate; their priority remains provisional. [Detailed source comparison](Priority-Editorial-20261228.md).

We also give an independent proof of the negative kernel answer: no polynomial compression in k unless NP is contained in coNP/poly, by a polynomial parameter transformation from Small Universe Set Cover. The lower bound holds on connected bipartite graphs with thresholds no greater than vertex degree, including the stated combined structural parameter restrictions. The paper distinguishes the structural parameters of the kernel reduction from those of the ETH reduction.

[Integrated full proof (PDF)](Reversible-Critical-Set-Optimal-Quadratic-Parameter-Complexity-Review-2121.pdf) · [Compression cold audit](reversible-f-critical-set-no-polynomial-compression-cold-audit-move-2122.md) · [FPT + ETH cold audit](reversible-f-critical-set-quadratic-fpt-eth-cold-audit-move-2123.md)

The reversible threshold formulation, prior FPT theorem and source kernel question are credited to [Marcilon–da Costa Silva, arXiv:2511.11546](https://arxiv.org/abs/2511.11546). The ETH and compression conclusions are conditional on their standard complexity assumptions, not unconditional lower bounds. Internal audit is not external peer review.

