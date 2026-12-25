# Jaffke–de Lima–Nadara–Sam Conjecture 2: DualMinHLT W[1]-hardness by exact biclique equivalence

**Status:** candidate full proof of the explicit W[1]-hardness conjecture, two fresh cold mathematical audits passed, and two independent exhaustive small-instance checks (689 bipartite graphs each, including the director checker replay). Not externally peer-reviewed or Lean-verified. Priority provisional.

On connected co-bipartite graphs with two universal vertices, the maximum depth-first-search spanning-tree height deficit exactly equals the maximum balanced-biclique size of the corresponding bipartite complement. The parameter-preserving reduction proves W[1]-hardness on general graphs and W[1]-completeness on the restricted class. The randomized ETH lower bound transfers from Lin's balanced biclique result.

- [Paper PDF](paper.pdf) · [Exact audited manuscript](manuscript.md) · [Exact Python checker](check.py), run with `python check.py` · [PDF renderer](render_pdf.py)
- [Cold audit 1](audit-geometry.md) · [Cold audit 2](audit-taranenko.md)
- [Original source, Conjecture 2](https://arxiv.org/abs/2502.16723v1)

Unrestricted XP membership, W[1] membership and fixed k=2 (their Conjecture 1) are not solved. Lin's hardness and source DFS characterization are credited; priority provisional.
