# Detecting linear cycles in rank-three hypergraphs

A short affirmative answer to [Hendrey's 2022 Barbados workshop Problem 16](https://people.maths.ox.ac.uk/nguyent/2022bbda.pdf#page=3) follows from the **existing** Galliot–Gravier–Sivignon linear-connectivity algorithm ([arXiv:2307.06752](https://arxiv.org/abs/2307.06752)). The explicit reduction gives polynomial-time decision and witness construction, in O(m³) operations for rank at most three.

It also gives O(km⁴) detection and construction of (k−2)-linear cycles in rank-k hypergraphs, including variable k. The extension is not an algorithm for ordinary linear cycles in larger rank.

- [Two-page note](manuscript.pdf)
- [LaTeX](manuscript.tex)
- [Exact reduction diagnostic](check.py)
- [Validation and prior-art scope](VERIFICATION.md)

The result is a direct consequence of the prior connectivity theorem, which is fully credited.
