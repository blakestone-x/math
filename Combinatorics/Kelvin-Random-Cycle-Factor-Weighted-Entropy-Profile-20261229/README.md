# Time-weighted entropy bounds for random cycle-factor profiles

**Status:** complete analytic partial results, independently internally audited; not a complete resolution of the source conjectures.

[Standalone manuscript (PDF)](manuscript.pdf) · [LaTeX proof](manuscript.tex) · [Verification and prior-art receipt](VERIFICATION.md) · [Exact supplementary checks](verify.py)

## Results
For uniform random cycle-factors of directed d-regular graphs with n vertices (loops allowed), the time-weighted Gibbs entropy bound yields an expected total cycle count at most (2.1555352035…+o(1)) n ln d/d. For any fixed L≥1 the expected count of cycles of length at most L is at most (1/2+o(1)) n ln d/(d ln ln d). The logarithmic-scale limiting mean profile obeys an entropy-excess budget, with Chernoff upper constraints. There is also an exact finite Laplace inequality.

The source is Christoph et al., [arXiv:2507.19417v3](https://arxiv.org/html/2507.19417v3), Conjecture 4.1 and Problem 4.2. The leading-one conjecture and O(n/d) fixed-point conjecture remain unresolved in general. Gajjala's counterexamples to exact clique extremality are credited. This is not a general large-deviation principle or an exact extremal classification.

Run `python3 verify.py` (Python standard library). Compile `pdflatex manuscript.tex` twice with standard AMS packages.
