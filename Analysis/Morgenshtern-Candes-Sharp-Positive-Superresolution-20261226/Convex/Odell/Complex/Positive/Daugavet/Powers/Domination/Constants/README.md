# Sharp constants for the Little Grothendieck theorem

**27 December 2026 · proposed solutions for specialist scrutiny**

[Manuscript](paper.pdf) · [Editable source](paper.tex) · [Continuation](HANDOFF.md) · [Independent reviews](reviews) · [Partial Lean verification](formal/README.md) · [Exact checks](verify.py)

The problems are from [Kalenda, Peralta and Pfitzner, Studia Mathematica 264 (2022)](https://doi.org/10.4064/sm201125-23-8). We use the question numbers and wording of [arXiv:2002.12273v3](https://arxiv.org/abs/2002.12273v3), pp. 2–3, 28–34. The journal landing page was checked. The mathematical comparison uses the arXiv text.

| Problem | Proposed answer | Proof |
| --- | --- | --- |
| Questions 8.1 and 8.7 | Yes for all complex JB*-triples, and with a normal controlling functional on every JBW*-triple for weak-star to weak continuous maps | [Theorem 1](metric.tex), [independent argument](image.tex) |
| Question 1.2, universal infimum | √2. Every larger constant works. A two-dimensional Hilbert column already forces the lower bound | [Theorem 1](paper.pdf) |
| Questions 1.1 and 7.4, one state on an algebra | 2 is optimal, including the normal version. Matrix algebras alone force it | [Theorem 4](state.tex), [preserving normality](normal.tex) |
| Questions 1.2 and 7.1, exact √2 | Proved for all atomic JBW*-triples in the normal version and all JB*-triples with atomic bidual. The general endpoint remains open here | [Theorem 7](atomic.tex) |

**Correction on 27 December.** The last trace comparison in the exploratory [diffuse test](obstacle.tex) of b58d985c did not follow. The replacement uses a second commutator from a pair of consecutive automorphisms. The tail hypothesis fails for the explicit functional constructed in Proposition 8. No theorem in the table uses the test.

## A test of the diffuse endpoint

The original proposed counterexample fails. [Propositions 8 and 9](odometer.tex) give an exact functional using a measure-preserving involution on binary sequences, including [all nonincreasing summable absolute weights](odometer-ext.tex) of sum at most 1/2. [Theorem 10](necessity.tex) determines exactly when one can take the extended left density to commute with all the core diagonal generators. The criterion is square summability of the sequence of tail energies, each of which is the sum of the squares of the later weights. Sparse choices violate it. [Theorem 11](odometer-sparse.tex) achieves the exact endpoint for the entire family with no prefix recurrence and no tail hypothesis beyond the original absolute sum bound. In particular the sparse examples require moving outside the commuting class. A second construction in [Appendix A](odometer-all.tex) uses an inverse eigenvalue argument in the recurrent case. These examples do not decide the general diffuse endpoint. [Rotation review](reviews/sparse-cmb-audit.md) · [Appendix review](reviews/odometer-all-analysis.md). [Construction review](reviews/odo-analysis.md) · [Necessity review](reviews/necessity-cmb-audit.md) · [Exact checks](check-odometer.py).

## Why the distinction matters

The problem asks how cheaply one can control all the outputs of an operator into a Hilbert space using a single measurement of the input. The first measurement uses a functional together with a point where it attains its norm in the bidual. A second, more restrictive choice uses a positive state on an algebra applied to the average of the two products of an element and its adjoint. The two choices have different best universal constants.

[Hamhalter, Kalenda, Peralta and Pfitzner](https://arxiv.org/abs/1903.08931v4) obtained every constant above 2 in the general triple problem. The 2022 paper proved the infimum √2 for the algebra case and certain other classes. It describes the finite projection case as particularly difficult. The obstacle in trying to extend the same method is real. [Propositions 5 and 6](majorant.tex) give the exact worst cost of combining two seminorms on rectangular factors, and show a discontinuity on one fixed type II corner.

The main proof moves the perturbation into the Hilbert space of outputs. This makes the error in the curvature calculation a multiple of the term being estimated. The second proof changes the Hilbert norm slightly until the operator attains its norm. For the one-state lower bound we use the Haagerup–Itoh matrices, placing them in an off-diagonal block. Their two matrix square sums now occupy disjoint subspaces. This explains the full factor missed by using the original square matrices.

## Evidence and limits

[Three](reviews/kpp-analysis-audit.md) [internal](reviews/kpp-cmb-audit.md) [reviews](reviews/kpp-prob-review.md) address the central theorem. Additional reviews check [the atomic endpoint](reviews/atomic-cmb-audit.md) and [normality and the two-seminorm examples](reviews/nets-cmb-audit.md). [The formal project](formal/README.md) verifies the Baire support inequality in real Hilbert spaces. The Jordan arguments are paper proofs. [The exact script](verify.py) tests exterior multiplication and small diagonal majorization grids, with [recorded output](checks.txt).

The reports identify the sources checked, including later citation and title searches. The farthest point principle and exterior constructions are classical. We claim no priority for them. The proposed application, constants and obstructions still require outside evaluation.
