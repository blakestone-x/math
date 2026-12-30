# Gap algorithms for weighted linear matroid parity

The full represented matroid parity problem (which subsumes nonbipartite matching and linear matroid intersection) admits the following gap algorithms.

- Exact target or bounded gap above the ordinary optimum, in randomized time polynomial in the binary input and the numerical gap.
- Fixed bounded exact or modular label constraints.
- A randomized FPTAS for the gap even with signed binary weights, exact zero-gap feasibility, and polynomial approximate Pareto witness sets relative to each separate unconstrained optimum.
- All independent parity sets as well as parity bases, over effective finite fields or the rationals.

The key is an exact coefficient-bucket operation on Iwata–Kobayashi's tight auxiliary Pfaffian support graph. Terms that must cancel are reunited before nonvanishing is tested; an explicit rank-two example has opposite nonzero raw compressed coefficients at 4 and 5 that cancel in the same decoded gap. Approximation rounds original line weights first and reruns the exact gap algorithm; it does not approximate individual auxiliary terms. Simultaneous bounded gaps use a single sum objective with bounded residue labels.

[Manuscript PDF](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md)

The ordinary weighted polynomial algorithm and auxiliary construction of [Iwata–Kobayashi](https://arxiv.org/abs/1905.13371), earlier unary exact parity-base algorithms and ordinary weighted approximation are credited. The contributions are exact above-optimum complexity, cancellation-preserving compression, and the relative-gap FPTAS and Pareto consequences. The algorithm is randomized in general; no full deterministic exact binary-weight labeled parity claim is made.
