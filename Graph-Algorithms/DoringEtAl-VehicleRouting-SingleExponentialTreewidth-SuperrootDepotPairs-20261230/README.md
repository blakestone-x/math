# Single-exponential treewidth for edge-capacitated vehicle routing

[Paper (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification](VERIFICATION.md)

Döring et al., [Parameterized Complexity of Vehicle Routing](https://doi.org/10.4230/LIPIcs.IPEC.2025.10) (IPEC 2025), explicitly leave the improvement from `2^{O(w log w)}` to `2^{O(w)}` dependence on treewidth open. We prove the stronger bound for the full edge-capacitated version, allowing arbitrary depots, vehicles and binary capacities.

The reduction attaches a permanent artificial vertex to one chosen depot in each original Eulerian component using an **indivisible pair of edges**. It preserves parity and converts several depot-containing components to one connected solution with a polynomially bounded counter. Standard weighted connectivity rank compression yields a constructive deterministic `2^{O(w)} poly(N)` algorithm.

The paper also distinguishes binary from unary numeric input for per-vehicle load/gas constraints: fixed two-vehicle NP-hardness on a star in the binary setting, and XP by treewidth plus vehicle count in the unary setting. Finally it gives `O(3^c poly(N))` exact optimization for all four variants without global edge capacities, with `c` the client count.

The rank machinery, even-subgraph formulation, unary bin packing reduction, and Held–Karp algorithm are credited to their original sources.

[Lean formalization of the exact depot-superroot reduction and parity arithmetic](Lean/Superroot/README.md).
