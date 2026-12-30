# Exact optimization of graph-local and component-decomposable objectives

Two complementary results extending the objective classes considered by Hanaka–Ono–Yamada (IPEC2026.23):

- **Bounded degree:** deterministic `2^{O(k)} (Δ+1)^k n^{O(1)}` exact max/min for arbitrary symmetric monotone aggregation of actual connected-component values and positive integer cost k. No sub/supermodularity or global super-aggregation inequality. Smallest-component-cost conflict branching is the key. This includes all graph-local functions, but extends beyond them.
- **Planar graphs:** deterministic `2^{~O(√k)} n^{2.49}` arithmetic work for arbitrary graph-local objectives, including signed higher-clique coefficients, disconnected solutions and positive integer costs. An exact clique Möbius expansion needs only O(n) original value queries, followed by an explicit instantiation of the prior Bentert–Fomin–Golovach request framework.

Prior Cai–Chan–Chan random separation already covers generic separated-additive FPT, and Komusiewicz–Sorge already has Δ^k-type algorithms for objectives with a global super-χ premise. Both are credited; the results extend objective scope and runtime, not invent the prior frameworks. No arbitrary apex-minor-free disconnected theorem or bit-subcubic guarantee for long rational encodings.

See `manuscript.pdf`, `VERIFICATION.md`, and the three dependency-free diagnostics `verify_local.py`, `verify_aggregation.py`, `verify_generation.py`.
