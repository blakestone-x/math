# An improved cardinality exponent for the Whitney-disk embedding of persistence diagrams

[Manuscript (PDF)](manuscript.pdf) | [LaTeX source](manuscript.tex) | [Verification and priority](VERIFICATION.md)

For the exact Whitney-disk embedding introduced by Bagchi, Majhi, Mitra, Shiu and Virk ([arXiv:2612.06154v1](https://arxiv.org/abs/2612.06154v1)), this manuscript proves a lower Lipschitz coefficient c n^-5 relative to OT1, uniformly in the diagram heights, scales and positions, with the explicit absolute c=√2/(32·10^9). It also gives the consequent polynomial distortion for all persistence Wasserstein exponents, including infinity. The proof handles both the literal nonnegative-birth center domain and the unrestricted open half-plane.

**Prior result and scope:** Zixuan He already proved the polynomial existence assertion of source Conjecture 5.9 with exponent 7 on the same birth-clipped model ([WRS-P003967-v1, Dec 6, 2026](https://worldresearchstate.com/research/papers/WRS-P003967/v/1/)). This is an exponent improvement from 7 to 5, not a first resolution of the conjecture. The sharper expected exponent 2 remains open. The author's earlier upper bound and the classical sliced-Wasserstein results are also credited.

The proof is independently mathematically audited within an AI-assisted research workflow, not externally peer reviewed or fully formalized in Lean. See verification for exact scope.


[Actual Lean near-ellipse transversality and bad-level budget](lean/README.md): 12 declarations and 24 standard-only reports. Measure sublevels and the full weighted signed-jump/transport lower bound remain prose.
