# Exact chromatic partition maxima under a bounded independence number

For every graph of order n and independence number at most r, the balanced disjoint union of r cliques simultaneously maximizes:

- the number of partitions into k nonempty independent sets, for every k;
- the number of proper colorings from a palette of q colors, for every q.

The balanced union is the unique maximizer for every feasible nontrivial partition coefficient (ceil(n/r) ≤ k < n) and every feasible integer palette. The result answers Phillip Marmorino's Conjectures 2.1 and 2.2 in his [2024 GRWC proposal](https://drive.google.com/file/d/1R5X7stVALd2jYODIsH7jmN1g_VccJI_v/view), with a stronger equality statement for Conjecture 2.2. Below the feasibility threshold all counts vanish; the singleton partition is always unique as a partition but not as an extremal graph.

The mechanism: remove a maximum independent set. Each remaining color class forbids its color on at least its own cardinality of removed vertices. This yields a sharp elementary symmetric bound on all extension counts.

- [Manuscript (PDF)](manuscript.pdf)
- [LaTeX](manuscript.tex)
- [Reproducible exact check](check.py), run with `python3 check.py`
- [References](references.bib)
- [Research record](VERIFICATION.md)
