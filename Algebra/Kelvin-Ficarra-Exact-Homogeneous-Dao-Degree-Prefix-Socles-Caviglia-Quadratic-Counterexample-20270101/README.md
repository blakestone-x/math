# Exact homogeneous Dao numbers and a quadratic counterexample to Ficarra's bound

A complete finite degree-prefix formula for all three Dao numbers of every homogeneous ideal in a positive-depth standard graded Noetherian algebra (infinite field for generic linear forms). The weak formula is characteristic- and field-independent.

**Negative answer to Ficarra Question 3.5:** the classical Caviglia family `C_d=(x^d,y^d,x z^{d-1}−y w^{d-1})`, d≥3, has all three Dao numbers exactly d²−d−1. The source's proposed bound is 2d−2. The ratio grows without bound.

The structural identity identifies every degree of the weak fullness defect with the socle of the corresponding fixed original degree-prefix quotient. Analogous generic linear-form kernels give both full and m-full numbers with the correct degree shifts. No asymptotic products or iterative stop test are needed beyond computing finitely many prefix socles/kernels. In the equigenerated case the third number is simply the positive part of the top zeroth local cohomology degree minus d−1. The proof of the Caviglia application uses a finite coefficient-module chain across each fixed x/y degree, not a regularity heuristic.

Source [Ficarra arXiv:2402.05555v4](https://arxiv.org/html/2402.05555v4), Question 3.5 in lines 450–456. The old monomial upper bound, ordering of the Dao numbers, Dao module, and the Caviglia ideal and its high regularity are explicitly credited. No novelty is claimed for those prior results. The counteranswer is for general homogeneous ideals, not a disproof of the source's established monomial estimate.

See `paper.tex`, `paper.pdf`, `VERIFICATION.md`. Run `node checker.js` to independently reproduce the literal exact binomial quotient witnesses (ten d fixtures, 163,854 nodes, 145,629 relations, 160 identities). The analytic proof establishes the formulas and all d; the finite checker is diagnostic only.

No claimed extension to arbitrary inhomogeneous local ideals; homogeneous localization remark is precise. No external referee acceptance or priority certification.


[Compiled paper](paper.pdf).

## Parameter-reduction companion

[Exact relative Dao and Ratliff–Rush stability](Miranda-Relative-Dao-Parameter-Reduction-Residue-Modules/README.md): all-variable monomial pure-power and equal-degree homogeneous parameter reductions, including nonmonomial ideals, with a finite residue-module criterion for Q3.3.
