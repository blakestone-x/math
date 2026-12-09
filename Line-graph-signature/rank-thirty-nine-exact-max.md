# Exact line-graph adjacency signature maximum at cyclomatic number 39

**Theorem.** Among finite connected simple graphs of cyclomatic number 39, the maximum adjacency signature of the line graph is **20**. This proves the rank-39 instance of [Paone–Paone Conjecture 5.4](https://aletheia-technologies.it/research/line-graph-signature-beyond-the-2-core/reader/), not the full conjecture.

The [upper bound](rank39-upper-bound.md) uses the arbitrary-root cubic expansion, opposite-parity bridge separation, and the constructive rank-38 and rank-37 unit theorems. Each bridge-free compression has at least 18 acyclic matching edges. Thus the signature is at most $39-1-18=20$.

The [lower witness](rank39-witness/README.md) has 176 vertices and 214 edges. Two exact inertia methods give $(117,0,97)$ and signature 20. The characteristic polynomial SHA-256 is `4968b5198a5a9bca5c95b833535ef26af714d0cda231ea17acc0f6a7ec9be10d`.
