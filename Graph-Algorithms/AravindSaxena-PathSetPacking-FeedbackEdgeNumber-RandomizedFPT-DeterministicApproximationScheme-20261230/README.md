# Path Set Packing at bounded feedback edge number

**Randomized exact FPT, deterministic combined-parameter decision, and a deterministic parameterized approximation scheme.**

[Read the six-page paper](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification and diagnostic](VERIFICATION.md)

For an undirected graph and an explicit family of simple paths, maximize the number of pairwise edge-disjoint supplied paths. Let `lambda` denote the feedback edge number, and `k` the requested packing size.

- One-sided randomized exact optimization in time (2^{O((lambda+1)log(lambda+2))}) times a polynomial in the input, with feasible witness and success probability at least 3/4.
- Deterministic FPT decision by `lambda+k`.
- Deterministic ((1-epsilon))-approximation in time (2^{O((lambda+1)log(lambda+2)+(lambda+1)/epsilon)}) times a polynomial in the input.

The open question is explicit in Aravind–Saxena, [arXiv:2209.08757v3, §6](https://arxiv.org/html/2209.08757v3); their [Algorithmica article](https://doi.org/10.1007/s00453-025-01329-5) and preprint give a parameterized factor-four approximation. The core-chain reduction compresses selected special-path groups to two-resource matching options and handles unbounded hanging branches. Deterministic exact FPT by feedback edge number alone remains open here. Unit path cardinality is essential to the stated normal form.
