# Large-tree even-path domination: review packet

- [Four-page review manuscript](large-trees-even-paths.pdf)
- [Standalone LaTeX source](large-trees-even-paths.tex), for a standard XeLaTeX installation
- [Canonical proof and references](theorem.md)
- [Exact optional checks](check.cjs): run `node check.cjs`. The mathematical proof does not depend on the checks.

The manuscript proves the eventual comparison formulated as Conjecture 8.1 of Behague, Crudele, Noel and Simbaqueba. The PDF is an internally audited review draft, not a submission or a claim of external review. The PDF was typeset from the proof text and visually inspected page by page. The TeX is an alternative editable manuscript source.

**Subsequent bounds.** The [quadratic refinement](../quadratic-even-path-threshold-4105/theorem.md) gives a sufficient threshold of \(8m^2-18m\) edges, and the [two-end dual obstruction](../even-path-threshold-lower-bound-4110/theorem.md) proves an asymptotic lower bound of √2 times the target edge count. The original review PDF remains a valid proof with its earlier, larger threshold.

[Method obstruction](../stationary-entropy-obstruction-4116/theorem.md): optimizing a single stationary edge law cannot establish a universal threshold, even on finite simple hosts. This does not change the proved domination bounds.
