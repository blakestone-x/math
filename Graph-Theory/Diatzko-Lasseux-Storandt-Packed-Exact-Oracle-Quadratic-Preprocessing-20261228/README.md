# Exact packed geometric distance oracles with quadratic parameter preprocessing

**Internally audited theorem candidate** for Diatzko–Lasseux–Storandt's IPEC 2026 explicit question of reducing cubic c dependence. In every fixed Euclidean dimension, a c-packed geometric graph with arbitrary nonnegative edge weights admits exact O_d(c) query time using O_d(cn log n) words and O_d(c² n log n) preprocessing. Bottom-up local and top-down global bag shortcuts, with per-vertex ancestor min-plus vectors, reduce a power of c while preserving query time.

[Proof and algorithm](Proof.md) · [Independent audit A](Audit-A.md) · [Independent audit B](Audit-B.md)

Prior IPEC planar O(c) query and double-separator tree decomposition are fully credited, as is earlier WADS source. No first constant-query claim, numerical benchmark or optimality claim; geometry/weights exactly scoped. Two independent audits, direct live Diderot/WRS searches negative, external priority provisional.
