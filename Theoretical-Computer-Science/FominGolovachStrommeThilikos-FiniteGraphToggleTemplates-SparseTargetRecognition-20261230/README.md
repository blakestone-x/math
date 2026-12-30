# Sparse-target recognition by finite graph toggle templates

Theorem A improves the original Fomin–Golovach–Strømme–Thilikos Algorithmica 2020 sparse-target exponent to `n^{O(d+1)}` recognition calls, including complete solution enumeration, exact minimum cost and count, for recognizable target classes of maximum average degree at most `2d`.

Theorem B gives XP recognition with a witness for at most r subgraph flips to d-degenerate graphs. The finite-template theorem more generally handles every symmetric binary q-type toggle template and arbitrary vertexwise permitted-type lists in `f(d,q)n^{O((d+1)^2 q)}` time. Its mixed-operation consequence covers prescribed or at-most-k words of subgraph complements, Seidel switches and local complementations (including repeated pivots) in `f(d,k)n^{O((d+1)^2 2^k)}` time.

The finite partition-flip representation itself is prior art (ICALP2025); the novelty sought is the recognition and witness algorithm. We make no FPT, arbitrary-target, exact-degeneracy or mixed-operation weighted optimization claim. The repeated-subgraph-flip edgeless target has separate minimum-rank antecedents.

See `manuscript.pdf`, `VERIFICATION.md`, and `python verify.py` for exact finite diagnostics.
