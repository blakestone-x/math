# Every even-order circulant TSP has superpolynomially many edge-length polytope vertices

**The theorem:** there are at least exp(c (log n)^2) actual tour-polytope vertices at every sufficiently large even order, for an explicit positive c. More precisely, the lower limit of log(vertex count) / (log n)^2 over even orders is at least 1 / log(12 + 8√2).

This includes every sufficiently large twice-prime order n = 2p. In that subfamily the lower-limit coefficient is at least 1 / log(3 + 2√2). Thus having only two prime factors does not ensure a polynomial number of vertices. This is a striking contrast to known prime and odd prime-square orders.

The result addresses the prime-factor structural direction raised in [Gutekunst's 2025 paper](https://arxiv.org/html/2506.10758v1), Section 6, rather than a formally named conjecture. We credit the original power-of-two lower bound and the classical greedy-path theorem. The complementary [arbitrary-order path count and tour lower bound](https://github.com/blakestone-x/math/tree/6b9093b6f48b538edf2617130152fa8ebe258a7a/Optimization/Gutekunst-Circulant-TSP-Arbitrary-Orders-Divisor-Chain-Vertex-Counts-0858) proves a polynomial criterion for the path count, which does **not** carry over to cycles.

The proof uses the face with the maximum number of internal coset edges, a parity obstruction on connectors, and a counting argument for endpoint-constrained Hamiltonian paths. It constructs uniquely exposed actual tour vectors, not just distinct feasible vectors or distinct tours. No matching upper bound or complexity-hardness claim is made.

[Proof PDF](paper.pdf) · [LaTeX](paper.tex) · [Internal cold audit](audit.md) · [Independent alternate proof](independent-proof.md) · [Targeted prior-art comparison](prior-art.md)

Independent mathematical internal reviews passed; external peer review and formal Lean certification are not claimed. The targeted priority check found no exact match, but priority is provisional.

Supplementary finite corroboration: [Python checker](check.py) and [replay result](replay.txt), 56 signed-relation tuples and 452 all-vertex coset lifts. The general theorem is proved analytically.
