# A strict tiny–short zero-sum gap in rank four

We establish the ordinary Erdős–Ginzburg–Ziv upper bound **s(C₆⁴) ≤ 88**, improving the standard subgroup upper bound 89. The proof reduces every hypothetical 88-term counterexample to a doubled maximal ternary cap and then forces sixteen heavy rows of multiplicity five and four light rows of multiplicity two. A complete finite parity certificate excludes every such configuration.

Combining this new upper bound with the predecessor's weighted-hollow rank-four lower bound for the tiny zero-sum constant yields **η(C₆⁴) ≤ 83 < 84 ≤ t(C₆⁴)**. The standard subgroup extraction inequality further gives
**t(Cₙ⁴) − η(Cₙ⁴) ≥ 3^(b−1), where n=2^a·3^b,**
for every integer a,b≥1. Thus rank-four gaps are strict uniformly in a and grow without bound with b.

The proof uses the established maximal-cap size (Pellegrino) and affine uniqueness (Hill), and credits Elsholtz's prior glued ordinary configurations and the existing rank-three gap of Mu–Qi–Yang. This is not a first counterexample to Girard's conjecture, not an exact determination of any of the three constants, and not a strict-gap claim beyond rank four and the displayed exponents.

Prior rank-four weighted lower bound: [immutable paper](https://github.com/blakestone-x/math/tree/35afde3c46386f70bf41dbfc2f1249b202a06e98/Additive-Combinatorics/Kelvin-Mu-Qi-Yang-Weighted-Hollow-Rank-Four-All-Even-Exponents-Exponential-Tiny-Zero-Sum-20270101). The predecessor makes no ordinary upper-bound claim; the finite cap reduction here is new relative to that work.

- `paper.tex`: complete mathematical and exact computational proof.
- `checker.js`: dependency-free finite proof certificate. Run `node checker.js`.
- `checker-output.txt`: exact output from 4845 light layouts, 8640 normalized heavy bijections and 181440 first-light label pairs; none survives.
- `VERIFICATION.md`: validation and scope.

No external referee acceptance or guaranteed priority is claimed.

[Compiled paper](paper.pdf).

Independent certificate: `independent-checker.js`, `independent-output.txt` (second implementation of the exhaustive search; root replayed both).
