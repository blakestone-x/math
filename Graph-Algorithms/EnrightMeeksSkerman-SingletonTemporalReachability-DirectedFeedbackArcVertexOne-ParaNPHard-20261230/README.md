# Singleton temporal reachability ordering at directed feedback number one

**Sharp complexity boundary: NP-complete at one, polynomial at zero.**

[Read the four-page paper](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Exact diagnostic and verification](VERIFICATION.md)

Singleton Min-Max Reachability Temporal Ordering is NP-complete even on weakly connected oriented simple graphs whose directed feedback arc and vertex numbers are both exactly one, including when a one-arc feedback set and a one-vertex feedback set are supplied.

The reduction gives an additive-one gap: distinguishing optimum equal to the trivial lower bound (maximum outdegree + 1) from optimum equal to that lower bound + 1 is NP-hard.

This answers the directed structural parameter question raised immediately after Theorem 3 and in §4 of Enright–Meeks–Skerman, [arXiv:1802.05905v4](https://arxiv.org/html/1802.05905v4), [JCSS 2021](https://doi.org/10.1016/j.jcss.2020.08.001). Their DAG algorithm is the zero-feedback-number side of the dichotomy. This is a directed singleton-label result with the reachability bound part of the input, not a fixed-bound or undirected-tree hardness assertion.


[Lean: actual padded graph and necessity direction](Lean/Necessity/README.md).


[Lean: complete finite reduction and exact optimum](Lean/Complete/README.md) (both directions, 67 checked declarations).
