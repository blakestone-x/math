# A sharp minimal-separator bound for domination and packing in chordal graphs

Let `s(G)` be the largest size of an inclusion-minimal vertex separator of a connected chordal graph, or 1 for a complete graph. We prove

\[\gamma(G)\le s(G)\,\rho(G),\]

where `gamma` is the minimum size of a dominating set and `rho` the maximum number of pairwise disjoint closed neighborhoods. The inequality holds also when only an arbitrary prescribed set of vertices must be dominated and the packing is drawn from that set. The proof is a greedy clique-tree algorithm and produces both certificates. Split graphs attain equality for every parameter `s≥2`; the three-vertex path attains the `s=1` case.

The separator size can remain two while the clique number and treewidth become arbitrarily large. The known 2025 treewidth bound of Bonamy, Csikós, Gujgiczer and Yuditsky already settles Gómez–Gutiérrez's maximal outerplanar conjecture; our result strengthens the controlling parameter on chordal graphs rather than claiming their conjecture as newly solved.

- [Four-page manuscript](manuscript.pdf) · [LaTeX](manuscript.tex)
- [Exact finite diagnostic](check.py): exhaustive connected labelled chordal graphs through six vertices, all target subsets through five, every root of the constructed clique tree, and brute minimal-separator and packing/domination checks.
- [Source and reproducibility notes](VERIFICATION.md) · [BibTeX](references.bib)
