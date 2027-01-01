# Fault-tolerant two-additive spanners of the binary hypercube

Companion to the original optimal-order maximum-degree hypercube spanner, in the same research family (not a separate numbered result).

For every fixed integer f≥0 and sufficiently large n, there exists an explicit spanning subgraph of Q_n with maximum degree O(n/log n) such that every distinct pair x,y has f+1 internally vertex-disjoint and edge-disjoint paths of length at most d_Q(x,y)+2. Thus any set of at most f total vertex and edge failures leaves this distance guarantee for surviving endpoints, measured against the original cube distance.

The construction labels each of 2^r syndromes, including zero, by 2f+1 distinct control coordinates. The parity-path data catalog is inherited from the earlier companion. The proof joins disjoint control paths to data geodesics in distinct syndrome-selected slices. It retains the upper limit 2 log 6 for fixed f and gives maximum degree O(n/log(n/(f+1))) for f=o(n); the order Θ(n/log n) remains sharp uniformly for f≤n^(1−ε) with fixed ε>0.

The published 2020 Nenadov–Sawhney–Sudakov–Wagner paper, §4 p.11, explicitly proposes additive spanners after constantly many edge failures measured against the failed cube's distance. Our statement is stronger in metric and mixed-fault scope, but concerns the maximum-degree objective, not edge minimization. Earlier full-cube cyclic and parked-coordinate disjoint paths are due to classical hypercube routing, explicitly credited to Saad–Schultz, 1988, Props.3.2–3.3.

No exact leading constant, general Cartesian-factor fault tolerance, all-pair concurrent routing or optimal near-linear-fault tradeoff is claimed.

Compile the standalone TeX with pdflatex twice. Read the verification notes for the independent checks.


The companion includes [a machine-checked subset of the proof](Lean-VERIFICATION.md), including the clone-majority selection and cyclic prefix separation. This is not an end-to-end Lean proof of the fault-tolerant graph construction.
