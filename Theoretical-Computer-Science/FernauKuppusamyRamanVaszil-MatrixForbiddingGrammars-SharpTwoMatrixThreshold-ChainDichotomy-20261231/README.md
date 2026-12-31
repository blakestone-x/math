# The two-matrix threshold for degree-one matrix forbidding grammars

[Paper (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex)

An exact answer to a degree-one part of the Pareto-frontier problem in [Fernau–Kuppusamy–Raman–Vaszil (2026), Section 6](https://arxiv.org/abs/2612.48904v1).

- **Two conditional matrices and two conditional rules are necessary and sufficient** for computational completeness when all forbidden contexts have length at most one. Matrix length two already suffices; the number of nonterminals is unrestricted.
- **A full structural dichotomy:** when per-matrix sets of tested nonterminals form an inclusion chain, membership is decidable. An incomparable pair among allowed tested sets permits all recursively enumerable languages, with unrestricted fresh untested nonterminals.

The proof converts every complete matrix's nonterminal absence tests to simultaneous prescribed initial counts. This gives a hierarchical inhibitor Petri-net decision procedure for nested tested sets. In the other direction, two shared zero tests simulate an output two-counter machine.
