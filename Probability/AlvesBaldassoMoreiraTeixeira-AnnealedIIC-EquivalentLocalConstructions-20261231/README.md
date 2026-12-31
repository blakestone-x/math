# The incipient infinite cluster on hierarchical percolation lattices

This establishes **both equivalent annealed constructions** of the incipient infinite cluster asked in [Alves–Baldasso–Moreira–Teixeira, Open Problem 1](https://arxiv.org/abs/2606.11503), for every seed satisfying their hypothesis (H).

1. A uniform marked edge in the finite hierarchical graph, conditioned on reaching its boundary, has a limiting rooted law at criticality. In fact the same limit holds for every sequence of probabilities approaching the critical point, at any rate.
2. Supercritical percolation on the random infinite locally finite marked graph, conditioned on the root reaching infinity, approaches exactly the same law as the density decreases to criticality.

The proof gives convergence of the whole rooted ambient graph with hierarchical addresses, percolation statuses, and cluster membership marks. The limiting configuration has a **unique infinite open component**, and the limiting marks identify it exactly. The root edge may be closed under the source's endpoint convention.

The key mechanism is a finite ancestral-record law and Perron–Frobenius attraction, combined with a size-biased spine that guarantees escape from remote ancestor tips. The source's six-type branching model, classical incipient-cluster equivalence (Kesten), and multitype spine construction (Kurtz–Lyons–Pemantle–Peres) are credited. This is an annealed result on the source's random rooted graph, not a quenched limit at a fixed address or a claim about metric-radius conditioning.

- [Manuscript (PDF)](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Technical audit and literature record](VERIFICATION.md)
