# Tangential Minty surjectivity fails on proper CAT(0) spaces and smooth Hadamard manifolds

A negative answer to Chaipunya's unrestricted tangential Approach C and to the full-domain-omission clause of Pischke Question 4.2.

Three monotone pairs on a tripod times a line exclude every possible resolvent pair at one fixed target. A maximal monotone extension exists by Zorn's lemma. An explicit scaled version works on the standard smooth Hadamard manifold H² × ℝ, so neither properness, geodesic completeness nor flat tangent spaces alone repairs the implication. The classical theorem for full-domain fields on Hadamard manifolds is **not** contradicted.

- [Proof PDF](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Verification and priority record](VERIFICATION.md)
- [Exact arithmetic diagnostic](verify.py), [output](checker.log)

Primary sources: [Chaipunya, arXiv:2610.25080v1](https://arxiv.org/abs/2610.25080v1), Question 1, and [Pischke, arXiv:2609.16439v3](https://arxiv.org/abs/2609.16439v3), Question 4.2. The paper explicitly credits Li et al.'s earlier full-domain positive results. Internal independent mathematical checks passed; no external peer review or full Lean formalization is claimed.

[Tripod × line formalization](Lean/TripodMinty/README.md): concrete proper complete metric space, CAT(0) midpoint inequality, extended geodesics, tangent germs and maximal monotone graph without the target resolvent.
