# Sharp heterogeneous hypercube fragmentation and logarithmic ball-envelope inflation

For a prescribed mass β of vertices in components of size at most ε, the manuscript determines the minimum normalized separator size up to universal constants:
- At discrete scales: Harper's exact external vertex-boundary profile at β rounded upward to the vertex lattice, plus β times √(log(1/ε)/n).
- When max(log(1/β),log(1/ε))=o(n): Θ(β √(max(log(1/β),log(1/ε))/n)), uniformly as both fractions vary.

The scope requires rounded β≤1/8 and 2^{-n}≤ε≤exp(-2 log 128). Other components may be arbitrarily large. The lower proof refines Kozik–Żak's random-subcube method by averaging by actual small-component mass; its linear dependence in β is new relative to our earlier fixed-mass obstruction. The upper combines Harper with the older Balogh–Mészáros–Wagner shell-peeling construction, explicitly credited.

A separate theorem forces the sum of the masses of actual small-ball envelopes containing individual components of any order-optimal fragmentation to be at least (1/16−o(1)) log n using the 2026 CCKK preprint as a stated input, or (1/40−o(1)) log n with the established older CCK theorem alone. No bound on total original component count, no upper envelope claim, no leading integrity constant.

Exact source version and prior links appear in the manuscript. Analytic proof, no simulations or Lean compilation claim. Compile with pdflatex profile-companion.tex twice.

