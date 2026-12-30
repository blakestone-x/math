# Verification record

## Prior work and scope

Primary source: [Beisegel, Köhler, Scheffler and Strehler, IPEC 2026.18](https://doi.org/10.4230/LIPIcs.IPEC.2026.18), [arXiv:2609.29451v1](https://arxiv.org/abs/2609.29451v1), Table 1 and §5. The Max-Internal and Max-Leaf last-in BFS tree entries are marked open. The latter is solved here on bipartite graphs only.

The matching characterization is classical (Golumbic–Hirst–Lewenstein, 2001). [Chaudhary–Zehavi](https://arxiv.org/abs/2307.05446v1), Theorem 1, establishes general-graph W[1]-hardness and constant-factor FPT-inapproximability of uniquely restricted matching. Their general-graph double-copy construction is distinct from the ordered group bipartite reduction in this manuscript. The later [Chaudhary–Sau–Zehavi](https://doi.org/10.1016/j.procs.2025.10.339), Table 1, lists bipartite classical hardness and general W[1]-hardness. Focused historical and current searches found no matching bipartite parameterized hardness result or last-in BFS classification. Exact source/DOI searches in the existing research repository and live research index returned no direct overlap.

Each main mathematical construction was independently reconstructed twice: triangular matching ordering, cross-block bound, source-label agreement, exact rooted optimum, arbitrary-root exceptional-copy bound, layer antichain, and FIFO permutation dynamic programming. The manuscript does not claim W[1]-membership or settle the general Max-Leaf entry.

## Reproduce finite diagnostics

```
python verify.py
```

The checker exhaustively compares the uniquely restricted matching optimum by unique perfect-matching submatrix enumeration with distinct latest-neighbor counts over first-layer permutations on 324 small bipartite graphs. It further checks 2,197 rooted BFS layer optima and width bounds, 1,305 complement-equality blocks, four lower-sublevel blocks, and seven two-copy graphs with 63 possible roots. The exact logged results are in `verification.log`. These checks supplement the proofs.

The four-page PDF was compiled from the included LaTeX and all pages visually inspected.
