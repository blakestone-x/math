# Exact line-graph adjacency signature maximum at cyclomatic number 37

**Theorem.** Among finite connected simple graphs of cyclomatic number 37, the maximum adjacency signature of the line graph is **19**. This proves the rank-37 instance of [Paone–Paone Conjecture 5.4](https://aletheia-technologies.it/research/line-graph-signature-beyond-the-2-core/reader/), not the full conjecture.

The [upper bound](rank37-upper-bound.md) uses the arbitrary-root cubic expansion, opposite-parity bridge separation, and the constructive rank-36 and rank-35 unit theorems. Every bridge-free compression admits at least 17 acyclic matching edges, so the line-graph signature is at most 37−1−17=19.

The [exact attainment certificate](rank37-witness/README.md) gives a simple connected graph with 167 vertices and 203 edges. Exact rational congruence and independently constructed characteristic-polynomial root counting both give line-graph inertia `(111,0,92)`, hence signature 19. The coefficient stream SHA-256 is `47dd63b232e8e2036b8caf1e5af3930fab0b98ab84a62f672ac161306a88dc78`.
