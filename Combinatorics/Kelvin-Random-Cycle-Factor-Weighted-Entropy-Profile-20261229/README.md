# Time-weighted entropy bounds for random cycle-factor profiles

**Status:** complete analytic partial results, independently internally audited; not a complete resolution of the source conjectures.

[Standalone manuscript (PDF)](manuscript.pdf) · [LaTeX proof](manuscript.tex) · [Verification and prior-art receipt](VERIFICATION.md) · [Exact supplementary checks](verify.py)

## Results
For uniform random cycle-factors of directed d-regular graphs with n vertices (loops allowed), the time-weighted Gibbs entropy bound yields an expected total cycle count at most (2.1555352035…+o(1)) n ln d/d. For any fixed L≥1 the expected count of cycles of length at most L is at most (1/2+o(1)) n ln d/(d ln ln d). The logarithmic-scale limiting mean profile obeys an entropy-excess budget, with Chernoff upper constraints. There is also an exact finite Laplace inequality.

The source is Christoph et al., [arXiv:2507.19417v3](https://arxiv.org/html/2507.19417v3), Conjecture 4.1 and Problem 4.2. The leading-one conjecture and O(n/d) fixed-point conjecture remain unresolved in general. Gajjala's counterexamples to exact clique extremality are credited. This is not a general large-deviation principle or an exact extremal classification.

Run `python3 verify.py` (Python standard library). Compile `pdflatex manuscript.tex` twice with standard AMS packages.

## Structural-regime companion

[Compiled companion proof](structural-regimes.pdf) · [LaTeX](structural-regimes.tex) · [Verification](STRUCTURAL-REGIMES-VERIFICATION.md). The conjectured leading-one upper bound holds when the bipartite incidence components are predominantly of minimum size, stably under a specified nearly full regular spanning subgraph, and in the high-girth regime with logarithmic directed-girth exponent at least a₀≈0.698291. A closure-specific relative entropy condition is sufficient but not yet proved universally. These are consequences of the main profile bound and classical permanent bounds, not a solution of the global conjecture. The deterministic n/g estimate already covers g≥d/ln d; the profile constraint applies to a wider range.


**Further reviewed companion:** [Fixed-type weighted cycle laws](Fixed-Type-Weighted-Cycle-Law/README.md), including exact anchor returns, all fixed microscopic Poisson counts, macroscopic PD and joint independence for arbitrary fixed feasible weighted blocks. Resolves the specified fixed-base blowup regime only.
