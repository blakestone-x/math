# Circulant TSP: arbitrary-order vertex growth

A constructive counting theorem for the Hamiltonian path edge-length polytope and a lower bound for the **actual Hamiltonian tour** polytope at every order.

- Exact divisor-chain recurrence for the number of path-polytope vertices.
- Uniform estimate on its logarithm in terms of the ordered prime factors.
- At least `4^(-(k-1)) n^((k-1)/2)` tour-polytope vertices, where `k` is the number of prime factors of `n`, counted with multiplicity. In particular, whenever this count tends to infinity, the number of tour vertices grows faster than every fixed polynomial in `n`.
- Tour-polytope vertex count is at least the path-polytope count divided by `2k floor(n/2)`.

The source is [Gutekunst, 2025](https://arxiv.org/html/2506.10758v1), Proposition 2.4 and Sections 4–6. We credit the classical Bach–Luby–Goldwasser greedy path construction and Gutekunst's original power-of-two bounds. A polynomial upper bound for the actual tour polytope at bounded prime-factor multiplicity remains unproved here; this is not a solution of integer path realization or the complexity of circulant TSP.

[Proof PDF](paper.pdf) · [LaTeX](paper.tex) · [Internal audit](audit.md) · [Targeted prior-art comparison](prior-art.md) · [Supplementary exact Python checks](check.py)

The manuscript passed an independent internal mathematical audit, not external peer review or Lean formalization. Priority remains provisional. The optional checker uses Python 3 standard library only and gives finite corroboration, not the general proof.
