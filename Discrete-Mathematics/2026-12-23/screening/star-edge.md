# Star edge-coloring of subcubic graphs

**FAILED** — screened only. No new result or Lean file.

[Open Problem Garden, Dvořák, Mohar and Šámal](https://www.openproblemgarden.org/op/star_chromatic_index_of_cubic_graphs) asks “Is it true that for every (sub)cubic graph $G$, we have $\chi_s'(G) \le 6$?” For finite simple graphs of maximum degree at most three, seek a proper edge-coloring with at most six colors in which no four-edge path or four-edge cycle is bicolored.

Seven colors suffice, and $K_{3,3}$ needs six. The conjecture would settle the exact worst case. An unsatisfiability certificate for one graph could refute it.

### Three independent references

- [Lužar, Mockovčiaková and Soták, Conjecture 1](https://arxiv.org/abs/1709.03293) discuss the list version.
- [Casselgren, Granholm and Raspaud, Conjecture 1.1](https://arxiv.org/abs/1912.02467) address cubic Halin graphs.
- [Hu and Tang, Conjecture 1.1](https://arxiv.org/abs/2511.13140) explicitly call the general case open in a [2026 publication](https://doi.org/10.3934/math.2026124).

### Resolution check · 2026-12-23 UTC

I searched arXiv for “star edge-coloring”, “star edge-colouring”, “star chromatic index”, “subcubic” with “star”, and “star chromatic index” with AI model terms. Crossref title searches included “star edge coloring subcubic graphs” and “star chromatic index cubic graphs”. [Deng, Liu and Feng](https://doi.org/10.1007/s40840-025-01875-9) construct an infinite family attaining six. I found no general resolution or AI counterexample in the records searched.

**First expert check.** Check paths of four edges, not four vertices. Include the four-cycle constraint separately. Compare any subclass with both ordinary and list-coloring results, especially [Cui and Han on claw-free subcubic multigraphs](https://doi.org/10.1016/j.dam.2021.12.014).
