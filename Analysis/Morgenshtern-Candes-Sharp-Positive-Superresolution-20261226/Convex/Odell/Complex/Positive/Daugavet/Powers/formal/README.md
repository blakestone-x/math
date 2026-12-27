# A uniform gap in the Daugavet equation

27 December 2026. These files give **partial formalization** of [the quantitative argument](../quantified.tex). The entry theorem [TensorGap.obstruction](Answer.lean) works in any real normed space. The built-in norm is the intermediate norm. The function M is the larger norm, bounded above by C times that norm. Its triangle inequality, scaling law and maximum decomposition are hypotheses. A pair b,f with f(b) = M(b) = 1 is supplied, with f contractive and M(Px−b)² ≤ L(1−f(x)) in the ball.

The theorem constructs the operator −bf, proves its norm is one and bounds the norm of its sum with the identity by 2−min(1/C,1/(2(L+1))). The proof never assumes contractivity of P for the intermediate norm. Each file reports its last theorem's axioms.

* [Gap](Gap.lean) proves the estimate given a closeness condition.
* [Exposure](Exposure.lean) verifies closeness from a squared estimate.
* [Operator](Operator.lean) constructs the rank-one operator and computes its norm.
* [Bridge](Bridge.lean) centers the inequality by choosing the sign.
* [Answer](Answer.lean) combines the argument.

The tensor norms, existence of the spaces and exposing pairs, verification of the hypotheses for those spaces, and complex case are outside this check. This is no formal verification of the whole paper.

Run with an already built mathlib checkout and the matching Lean toolchain.

~~~sh
bash check.sh /path/to/mathlib4 | diff -u receipt.txt -
~~~

[Script](check.sh) · [Exact sources, environment and five axiom reports](receipt.txt). The checkout is mathlib 58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf with Lean 4.37.1. The only reported axioms are propositional extensionality, classical choice and quotient soundness.
