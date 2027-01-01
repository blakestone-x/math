# Exact-quota soft Max-CSP approximation on sparse graph classes

A deterministic additive FPT approximation scheme for explicit nonnegative soft-factor tables with **arbitrary variable lists and exact disjoint group-label quotas**. Given a bounded-primal-treewidth decomposition, the runtime depends on treewidth, number of labels and groups, factor arity and inverse error outside a fixed polynomial. The output respects all quotas and lists exactly.

The core is a weighted separator, an exact product of junction-tree marginal polytopes, and a residual integral transportation flow that repairs the few fractional components. For balanced positive quotas with unrestricted lists, a uniformly random quota-respecting assignment gives a lower bound on optimum, yielding a relative approximation scheme. Both results extend to fixed excluded-minor primal classes by weighted edge deletion without deleting variables.

No hard local relations, arbitrary skew-quota relative guarantee, arbitrary general graphs or absolute novelty claim. Classical marginal/LP/flow/decomposition tools and earlier cardinality-CSP, Max Bisection and MaxSAT results are credited.

- paper.pdf / paper.tex: complete proof.
- check.py / check-output.json: exact rational product-slice/repair diagnostic, not the full approximation algorithm.
- VERIFICATION.md: scope of independent reviews, actual diagnostic and prior-art screen.
