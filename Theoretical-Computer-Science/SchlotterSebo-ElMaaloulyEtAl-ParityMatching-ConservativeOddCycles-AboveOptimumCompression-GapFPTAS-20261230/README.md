# Above-optimum weight compression and gap approximation for parity matching and conservative odd cycles

A graph-preserving compression of arbitrary binary signed edge costs, relative to the unconstrained minimum perfect matching, using the nonnegative slack and odd-cut deficits of an optimal rational dual.

- All gaps ≤ K are encoded exactly by new nonnegative integer weights polynomial in graph size and K; larger gaps are separated. Edge labels and matching families stay unchanged.
- Exact above-gap matching and parity matching: randomized polynomial in input size and K, deterministic on planar or supplied Pfaffian-oriented graphs.
- A fully polynomial approximation scheme for **the gap above the unconstrained optimum**, with exact zero-gap handling; randomized in general, deterministic for planar or Pfaffian-oriented graphs.
- A planar, parsimonious parity gadget extends these guarantees to parity-constrained T-joins. For conservative signed shortest odd cycles, the unconstrained even-join optimum is zero, so these are ordinary multiplicative approximation schemes for the cycle cost.
- An explicit issue with the Bellman–Ford negative-weight extension proposed in Letchford–Pearson (2005), confined to that stated modification.

[Read the manuscript (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification](VERIFICATION.md)

Sources: [Schlotter–Sebő, Odd Paths, Cycles, and T-Joins](https://arxiv.org/abs/2211.12862), [El Maalouly–Steiner–Wulf, ISAAC 2023](https://doi.org/10.4230/LIPIcs.ISAAC.2023.28), [El Maalouly et al., ESA 2025](https://doi.org/10.4230/LIPIcs.ESA.2025.19), and [Letchford–Pearson, ORL 2005](https://doi.org/10.1016/j.orl.2004.12.001). The bounded-cost polynomial sieve, matching polytope, parity gadget and planar Pfaffian orientation are classical. The contribution is the dual-deficit gap compression and approximation and its consequences, not an exact polynomial algorithm for arbitrary binary-weight conservative odd cycles.

[Lean formalization](Lean/GapCompression/README.md): exact dual-deficit clipping, approximation arithmetic, finite cost identities, and Fisher-chain parity uniqueness.
