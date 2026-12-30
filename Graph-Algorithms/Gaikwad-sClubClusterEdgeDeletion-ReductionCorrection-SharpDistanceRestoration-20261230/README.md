# Corrected diameter-bounded cluster-deletion reductions and sharp distance inflation

A correction to the literal constructions and arguments in Ajinkya Gaikwad, [On the Parameterized Complexity of s-Club Cluster Edge Deletion](https://arxiv.org/abs/2510.07065v5), JCSS 161 (2026), 103820.

- **Concrete counterexample:** the latest stated Theorem 3.1 reduction maps the unit-weight triangle (a YES instance of Minimum Maximum Outdegree with threshold 1) to a NO instance. The surviving long bypass midpoint violates the diameter bound.
- **Corrected hardness proofs:** two asymmetric protected tails give valid reductions for both the pathwidth-hardness theorem and its combined pathwidth-plus-component-count corollary. These are repairs of the source classifications, not first hardness claims.
- **Sharp structural inequality:** if every induced cycle in G has length below t and u,v remain connected after deleting F, their distance increases by at most `(t−3)(|F|−c(G−F)+c(G))`, where c counts components. A chain of cycles with deleted shortcuts attains equality. This repairs and strengthens the source's distance lemma and recovers its bicriteria approximation guarantee.

[Paper (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md) · [Exact finite checker](verify.js)
