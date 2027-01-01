# A Brownian obstruction for John–Strömberg under all regular integer root subdivisions

For each set J of integer root ratios, the information times are 1 for even q and 1−1/q for odd q. Let S_J be the energy of the polygonal interpolant through (0,0) and (t,√t) at the ordered distinct times. When S_J>1, the guaranteed smaller density is at most r^{Γ_J+o(1)}, Γ_J=S_J/(S_J−1). The examples satisfy strict mass ratio and every proper admissible cube misses one color. For all integers Γ≈10.86848411, compared with Nie's prior exponent 6+2√6≈10.89897949.

The family allows any subcube inside any regular root-subdivision cell, hence arbitrary finite mixed integer subdivision sequences. It **does not** contain every translated subcube. This is an upper obstruction and exact Gaussian rate, not an unrestricted John–Strömberg solution or matching all-integer lower bound. Nie's smaller-family lower bound applies when ratios 2 and 3 are available. The two-ratio case recovers his correlated-halfspace obstruction and is credited.

## Proof mechanism
Nested partial signs produce a signed empirical process converging uniformly in distribution to Brownian motion, including countably infinite root ratios. A polygonal Cameron–Martin path gives simultaneous high-threshold energy; the union threshold has rate 1/2. Conditional Brownian starting value yields atomless extrema, permitting strict mass-ratio transfer with dimension chosen at every fixed threshold.

## Primary sources
- [Xie 2612.49131v1](https://arxiv.org/html/2612.49131v1), Theorem 1 and Remark 7.
- [Nie, Dec 29 2026 immutable TeX](https://github.com/GhoulRabbit/john-stromberg-mixed-cube-exponent/blob/a7374c6bb9935a412d6d23dcb56c2de6df3700f1/paper.tex), exact mixed-family asymptotic.
- [Peng–Tang–Zheng Hexagon2612.05986v2](https://hexagonmath.org/pdf/2612.05986v2), adjacent dimension-free BMO theorem.

Three independent mathematical reviews confirmed the complete argument. No external acceptance or Lean verification claimed.

