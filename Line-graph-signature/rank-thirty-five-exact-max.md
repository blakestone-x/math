# Exact line-graph adjacency signature maximum at cyclomatic number 35

**Theorem.** Among finite connected simple graphs of cyclomatic number 35, the maximum adjacency signature of the line graph is **18**. This proves the rank-35 case of [Paone–Paone Conjecture 5.4](https://aletheia-technologies.it/research/line-graph-signature-beyond-the-2-core/reader/), not the general conjecture.

The [upper bound](rank35-upper-bound.md) follows from the arbitrary-root cubic expansion, opposite-parity bridge separation, and the constructive rank-34 and rank-33 unit theorems. Every bridge-free compression supplies at least 16 acyclic matching edges, so its line-graph signature is at most 35−1−16=18.

The [exact lower witness](rank35-witness/README.md) has 158 vertices and 192 edges, so its cyclomatic number is 35. Exact rational congruence and independently constructed characteristic-polynomial root counting both give inertia `(105,0,87)`, hence signature 18. The characteristic-polynomial coefficient stream SHA-256 is `45f691ff0fd14a7371046fe25021a9228c799eb02aaa6e4d99ab68691d3a163f`.
