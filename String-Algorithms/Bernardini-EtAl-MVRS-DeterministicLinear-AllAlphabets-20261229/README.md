# Deterministic linear-time shortest forbidden-factor-avoiding string with prescribed prefix and suffix

Solves Questions 1 and 2 of [Bernardini et al., Data Mining and Knowledge Discovery (2024), arXiv:2612.39154v1 §8](https://arxiv.org/abs/2612.39154), removing the alphabet-size factor and achieving deterministic O(N) time and space in the source polynomial integer word-RAM model for arbitrary finite forbidden patterns and exact shortest witness or impossibility. Reversed marked generalized suffix trees compute failure links and context-prefix states, KMP marks suffix-compatible sink states, and reverse BFS enumerates compressed failure-tree predecessor intervals using classical Gabow–Tarjan static tree union. No dense transition table. Classical Aho–Corasick, generalized suffix-tree, Dori–Landau sparse matching and Gabow–Tarjan primitives explicitly credited. Two independent hard mathematical audits; focused rolling last-90-day and direct registry gate provisionally clear. Includes finite direct-string mechanics checks, not claimed as complete implementation or empirical runtime. Batch and regular-language extensions separate.

[PDF manuscript](manuscript.pdf) · [LaTeX source](manuscript.tex)

**Status:** internally audited mathematical proof, not external peer review or absolute priority determination.

[Offline many-query shared-type companion](../Bernardini-EtAl-MVRS-BatchedTargetSuffixTypes-20261229/README.md).

[Regular-language Q4 complexity and exponential witness companion](../Bernardini-EtAl-MVRS-RegularForbiddenLanguages-AlphabetDichotomy-20261229/README.md).

[Lean verification of finite MVRS interval-compression, exact reverse reachability and scan accounting](Lean-Finite-Interval-Compression/README.md). 34 actual declarations, 68 axiom reports in fresh module and standalone importer (six standard triplet, 42 propext/Quot.sound, 14 propext-only, six axiom-free), plus author stdin kernel pass. Formalizes half-open child-complement gaps, exact deepest-marked-target partition and linear interval count, safe/forbidden override and exact compressed vs dense reverse paths, scan/deletion-query accounting. Actual suffix-tree construction, Gabow–Tarjan word-RAM implementation/runtime and full MVRS algorithm remain prose. No whole algorithm formal claim.
