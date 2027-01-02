# Square-zero central fibers of nonnormal PI orders

**Result:** Complete single-trace-point, multiplicity-one radical-bimodule spectrum, over an algebraically closed field of arbitrary characteristic.

For a prime affine PI algebra finite over its center, fix one actual trace point over a central maximal ideal, with multiplicity vector `(1,…,1)` and simple dimensions `d_i` summing to the PI degree. Assume the central fiber radical is square-zero. For two or more simple factors the admissible arrays of radical multiplicities are precisely

- `r_ii >= 0`;
- `r_il >= 1` for every distinct pair;
- `r_ii > 0` implies `r_il >= 2` and `r_li >= 2` for every other `l`.

Every admissible array is realized by a prime split matrix order over a genuinely nonnormal center. With one simple factor, the fiber is a full matrix algebra and the localization is Azumaya. Multiple normalization points may fuse into one actual trace point. The proof uses cyclic faithful corners, scalar-module pinching, and synchronized square-zero radicals. It does not assert domain realization or arbitrary multirow classification.

- [Complete manuscript PDF](paper.pdf)
- [LaTeX source](paper.tex)
- [Verification and scope](VERIFICATION.md)
- [SHA-256 manifest](MANIFEST.sha256)

Internal independently audited proof; external peer review and priority remain provisional. Braun's 1985 trace additivity principle and Brown–Yakimov's trace relation are credited, as are the existing profile, sharp Peirce, normal-center spectrum results and classical conductor gluing techniques.

**Domain attainment:** The direct construction is a split prime matrix order. Applying the independently proved [universal exact transfer theorem](https://github.com/blakestone-x/math/commit/614338ebf4c72dc7dc3d98356f3ad5d5a9c6ffee) upgrades every array to a domain of the same PI degree, with genuinely nonnormal center and identical complete trace profile.
