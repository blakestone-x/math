# Sharp GNS stability in the entire noncompact-support exponent range

This companion to the [compact-support theorem, immutable parent](https://github.com/blakestone-x/math/blob/46bd821a7d2eb4a657fdeb6c4bb00afe11bd9c55/Analysis/Kelvin-Gao-Guo-Full-Compact-Support-GNS-Sharp-Stability-Variational-Nodal-Kernel-20270101/paper.tex) covers **all 1 < p < N and p ≤ r < q < p* = Np/(N−p)**. Combining the two proves sharp Gagliardo–Nirenberg–Sobolev stability throughout the subcritical region 1 < r < q < p*.

For mass-one functions, I = ‖∇u‖ₚᵖ/p + ‖u‖ᵣʳ/r and d is the sum-norm distance to the optimizer orbit. In the full region the global estimate is:

**I − I₀ ≥ c min(d^max(2,p,r), d^min(p,r)).**

Both powers are sharp, also for the powered GNS deficit under the actual source **balanced** normalization B=(1−θ)P/θ, where δ=I/I₀−1. No same global powered-deficit claim under independently fixed gradient.

**New mechanism:** the weighted Dirichlet space at infinity need not coincide with all finite weighted-energy functions. The proof shows that true normalized Bregman limits belong to the closed domain, by a Hölder cutoff for p≥2 and a finite-resistance radial Hardy argument for 1<p<2. This controls even fast/fundamental tails without choosing an asymptotic phase. The previously established variational nodal kernel argument then applies; the local whole-space proof keeps its mass-only scope with a corrected infinity pairing for r<2.

Classical double-power uniqueness is credited to [Serrin–Tang (2000), Theorem 1](http://www.iumj.indiana.edu/IUMJ/FTDLOAD/2000/49/1893/pdf). The explicit-profile noncompact stability families and critical Sobolev stability are prior, as is [Gao–Guo's compact-profile framework](https://arxiv.org/pdf/2612.49640v1). The result is the full arbitrary-triple stability extension, not a first claim in established special families.

See the complete manuscript and verification. No claim q=p*, p≥N, external acceptance, or explicit optimal stability constants.
