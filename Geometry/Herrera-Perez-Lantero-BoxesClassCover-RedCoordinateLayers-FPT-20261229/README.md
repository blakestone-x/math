# Exact Boxes Class Cover is fixed-parameter tractable in the number of red coordinate layers

[Standalone paper (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex)

**Status:** Complete finite mathematical algorithm and complexity proof for the stated structural parameter. Two cold internal audits and director review; external validation and novelty remain open.

Given disjoint rational red and blue point sets in the plane, choose the sweep axis so that c is the smaller number of distinct red horizontal or vertical coordinate levels. The exact minimum number of red-free axis-aligned boxes covering blue points is computable in 2^{O(c²)} poly(n) time, without parameterizing by the solution size k or the total number of red points. In arbitrary dimension the parameter is the product over the non-sweep axes of (c_i+1)(c_i+2)/2, with O(4^t poly(n,d)) time and O(2^t poly(n,d)) space. The proof constructs finite maximal slab-gap candidates, controls active IDs and uses an exact sweep DP with rational reconstruction.

This supplies one useful structural parameter for [Herrera–Pérez-Lantero](https://arxiv.org/abs/2612.32886v1) §4 question 2, rather than classifying every parameter or giving an unrestricted approximation. Prior red-count and full-grid algorithms are credited. Developed with substantial AI assistance.

PDF SHA-256: ca04f1ddd72938412f057c27d751fcbc1b3d89880e430ee88621da5199c13ea4.
