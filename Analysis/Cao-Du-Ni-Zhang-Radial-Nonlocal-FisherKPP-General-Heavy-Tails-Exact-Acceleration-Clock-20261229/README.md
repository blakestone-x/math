# Pointwise acceleration and an exact spreading clock for radial nonlocal Fisher–KPP free boundaries

[Seven-page strengthened manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md).

For the spreading radial free-boundary model of [Cao–Du–Ni–Zhang arXiv:2612.44743v1](https://arxiv.org/abs/2612.44743), an infinite-mean kernel with a polynomial upper integrated-tail bound and eventual polynomial pointwise lower bound has both exact pointwise acceleration h′(t)/q(h(t))→1 and the exact integrated clock ∫^h(t) dR/q(R)∼t, where q(R) is fully occupied ball flux. For every fixed tolerance the solution fills to within a boundary strip of width O(q(h) log q(h)). No regular variation is required; the result yields exact leading spreading asymptotics for all regularly varying tails of index α≤1 with divergent first moment, including arbitrarily slowly divergent critical tails.

The source's pure-power pointwise rates, constants and filling method are prior; general tail envelopes and the tolerance-specific width are the strengthened scope. No finite-mean claim. Two independent mathematical hard audits for both the base result and pointwise extension; priority provisional. [Earlier integrated-only version](https://github.com/blakestone-x/math/tree/c7f8fd5e9e2c744768886421d2f963655b3a4c58/Analysis/Cao-Du-Ni-Zhang-Radial-Nonlocal-FisherKPP-General-Heavy-Tails-Exact-Acceleration-Clock-20261229).

[Lean-checked exponential ramp and clamped-boundary loss](lean/README.md): 12 actual analytic declarations with independent importer; the full moving-boundary PDE proof remains prose.
