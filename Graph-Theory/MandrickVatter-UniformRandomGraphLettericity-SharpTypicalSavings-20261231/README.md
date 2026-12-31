# Sharp typical lettericity of a uniform random graph

The random-graph question of Mandrick and Vatter's [Bounds on the Lettericity of Graphs](https://doi.org/10.37236/12411) (Electronic Journal of Combinatorics, 2024) has a sharp leading answer: for a uniform random graph on n vertices, the typical and expected number of saved letters is 2 log₂ n + O(log₂ log₂ n).

A nested-pair second-moment argument gives the matching lower bound despite arbitrary overlap between witnesses. The source's structural reduction and first-moment bound supply the upper side. The proof gives an explicit logarithmic window and controls the exceptional-event contribution to the expectation.

- [Manuscript](manuscript.pdf)
- [Full proof](freeze.md)
- [Exact diagnostic](check.py) and [receipt](check.txt)

The deterministic extremal lettericity question and the exact second-order term remain open.
