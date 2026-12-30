# Complete classification of sums of three distinct powers of a Lucas number

No Lucas number equals a sum of three distinct nonnegative powers of a Lucas number at least three. This completes the smallest-positive-exponent case left open in [Ibrahimov–Mahmudov, Remark 2.1](https://arxiv.org/abs/2612.42963v1) and additionally excludes smallest exponent zero.

The new step is an elementary trace-polynomial congruence restoring a missing bound on the base index, plus a different constant-term congruence for the zero-exponent case. The remaining reductions use the source's bounds for logarithmic forms and certified continued-fraction method.

For Lucas base two, the five solutions are already classified by [Bugeaud–Cipu–Mignotte, Theorem 2.2](https://irma.math.unistra.fr/~bugeaud/travaux/Ribfinal1.pdf). Base one is trivial. Thus the classification covers every Lucas base.

Run `python check.py` for the smallest positive exponent and `python check_zero.py` for exponent zero (which reruns the first certificate automatically). Both use Python's standard library and exact integer/Fraction arithmetic. The logs give the certified bounds and zero-solution counts.

- [Lean formalization of the exponent-one arithmetic exclusion](Lean/LucasPowers/README.md)
