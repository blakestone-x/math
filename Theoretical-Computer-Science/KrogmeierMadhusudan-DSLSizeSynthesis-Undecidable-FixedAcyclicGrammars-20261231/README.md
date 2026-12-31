# Parse-tree-size DSL synthesis is undecidable

**A negative answer to Krogmeier–Madhusudan's 2025 open problem.** Their OOPSLA paper, [Synthesizing DSLs for Few-Shot Learning](https://doi.org/10.1145/3763073), proves decidability for parse-tree depth and leaves parse-tree size open at the end of Section 6.3.

Size-ordered synthesis is recursively enumerable complete, even with a fixed finite ranked alphabet, fixed nonterminals, fixed base language, fixed regular example semantics, and acyclic synthesized grammars generating only finite languages. Only the regular meta-grammar changes. There is also a fixed acyclic grammar schema whose solution language is nonregular.

The reduction encodes positive integer arithmetic in right-hand-side repetition counts. Regular learning examples distinguish cheap and expensive homogeneous expansions of a shared production, yielding multiplication by additive parse-size comparisons. It handles production count, terminal-only count, or total parse-tree node count.

- [Five-page proof](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Exact diagnostic](check.py) and [output](check.log)
- [Proof and source checks](VERIFICATION.md)
