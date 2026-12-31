# Both complement conjectures for volume-computable graphs are false

[Four-page manuscript](manuscript.pdf) · [Exact checker](check_counterexample.py) · [Replay output](check_output.txt) · [LaTeX](manuscript.tex)

Strinyi and Andai ask whether the graph classes that describe their volume-integration methods for constrained quantum state spaces are invariant under complementation ([arXiv:2612.48703v1](https://arxiv.org/abs/2612.48703), Section 5.1, Conjecture 1).

An eight-vertex graph with just eleven edges disproves both assertions. Its graph complement admits no permitted reduction under any of its 40,320 possible vertex orderings; both graphs are connected, so the complement also admits no recursive disjoint-union or complete-join decomposition. The construction extends to every number of vertices at least eight.

Run `python3 check_counterexample.py` to replay both exact decision algorithms using only Python's standard library. They agree on every ordering.

The disproof is of the paper's two graph-class assertions, not a claim that the corresponding quantum state-space volumes are inaccessible by other methods.
