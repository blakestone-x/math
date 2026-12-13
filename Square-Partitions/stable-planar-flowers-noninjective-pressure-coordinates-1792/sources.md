# Question, precedents and verification

Literature check: 2026-12-13 UTC. No claim of priority or external peer review.

* F. Morgan, [*The Space of Planar Soap Bubble Clusters*](https://arxiv.org/pdf/1605.07423), arXiv:1605.07423 (2016), §1.1, Theorem 1.4 and the remark at the top of p. 3. The question concerns **the manifold with positive second variation** and local coordinates by pressures. Conjecture 1.5, about uniqueness at prescribed areas, is different. The equilibrium and fixed-topology conventions and the pressure question here refer to the publicly readable preprint. The [2018 chapter](https://doi.org/10.1007/978-3-319-93949-0_12) in *Imagine Math 6*, pp. 135–144, has the same title; its public abstract describes the positive-second-variation manifold. We have not relied on the text of the paywalled chapter.
* D. Weaire, S. J. Cox and F. Graner, [*Uniqueness, stability and Hessian eigenvalues for two-dimensional bubble clusters*](https://doi.org/10.1140/epje/i200101168), Eur. Phys. J. E 7 (2002), 123–127. See also S. J. Cox, M. F. Vaz and D. Weaire, [*Topological changes in a two-dimensional foam cluster*](https://users.aber.ac.uk/sxc/WORK/epje02152.pdf), Eur. Phys. J. E 11 (2003), 29–35, §§2–3. Rings of petals, stability tests and flexible necklaces all have prior history. Examples with nonrigid **zero** fixed-area modes cannot by themselves answer the stated positive-second-variation question.
* M. A. Fortes, M. Fátima Vaz, S. J. Cox and P. I. C. Teixeira, [*Instabilities in two-dimensional flower and chain clusters of bubbles*](https://users.aber.ac.uk/sxc/WORK/multipetal12b.pdf), [journal version](https://doi.org/10.1016/j.colsurfa.2007.02.039). See §§1–2 for the numerical Hessian work and Appendix A, in particular (A1), for the geometry of symmetric flowers. Six petals in a single shell give a straight-sided center. We do not claim discovery of this equilibrium geometry.

The calculation here concerns the full analytic fixed-area second variation on compatible edge fields, and its consequence for the pressure map on the strictly stable equilibrium manifold. The earlier literature located in this search does not establish to us that particular result. This is not proof that no earlier treatment exists.

## Reproduction

The [proof](stability.md) is analytic. For a redundant exact check of the finite algebra, run the following with Python 3 and SymPy (tested with 1.14), assertions enabled:

~~~sh
python3 -IB check.py
~~~

Compare [replay.txt](replay.txt). The calculation starts with the endpoint velocities and integrals, checks the mode identities and elimination coefficients, and computes the final determinant polynomials symbolically in $x,\gamma$. It does not sample the parameter interval. It is not a formalization of the variation argument.
