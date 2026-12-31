# Exact cycle-space persistence of finite graph Dowker complexes

[Read the four-page manuscript](manuscript.pdf) · [Proof development](freeze.md) · [Finite reproducible check](check.py)

An exact filtered quotient computes the first homology of the finite vertex Dowker complex of any connected positive-weight graph, using only graph cycles, differences of paths, and linear algebra. It yields an explicit formula for the total number of positive-length bars and a sharp result for unweighted graphs:

**There is a genus-preserving landmark set if and only if the graph contains no triangle or quadrilateral.** All landmark choices fail when either short cycle exists; in girth at least five, taking all vertices succeeds.

This addresses Problem 1.3(i) in [Frías, Segovia-Dominguez, Chen and Gel's Section 1 of Seven open problems in applied combinatorics](https://arxiv.org/abs/2303.11464). The general weighted existence question is negative; the exact per-landmark weighted criterion is not a classification by weighted girth alone.

Connected-cover nerve surjectivity and cycle lifts are classical (Dey–Wang 2022, Chapter 9). The contribution here is the explicit pair-path kernel, filtered quotient, birth-deficit identity and complete unweighted criterion. The vertex sample and witness sets of the source are finite; this is not the continuous metric-graph setting.
