# Exact WL transfer for singleton clique-overlap graphs in every dimension

Source: Kunisky–Sawczuk [arXiv:2611.05366v1](https://arxiv.org/abs/2611.05366v1), Theorem 1.5 and its unresolved middle dimensions and triangle-graph operation.

We give a general path-sign sufficient criterion for exact transfer tau_{r,S}(k)=rk+r-1 for every k>=2. It yields all singleton overlap sets (including disjointness) and their complements for arbitrary clique size, the full source sign-condition family, and every nonempty proper S for r<=6. In dimension one and for empty/full overlap sets, the source's r-1 bound is exact. We do not claim all overlap sets for r>=7.

The test graph is a collection of paths between disjoint partition cliques. For every assignment realizing a complete graph, endpoint labels must occur monotonically in prefixes/suffixes, forcing the sum of matching sizes and thus the coefficient sign. This gives a nonzero complete-graph witness via the source's prior diagram expansion and homomorphism-distinguishing closedness theorem.

Replay the finite sign certificate for all 57 nonempty positive subsets with r<=6:
    python3 verify.py

Two independent mathematical reconstructions passed, including finite sign enumeration and source scope. No external peer review or Lean formalization claimed. AI-assisted research.
