# A finite counterexample at order ten

[Counter.lean](Counter.lean) verifies a strict reversal of the numerical inequality in Lemma 1, equation (2.3), of [Chatterjee, Maguluri and Mukherjee, arXiv:2601.12197v1](https://arxiv.org/abs/2601.12197v1). The theorem addresses the general line comparison in that equation. It leaves queueing consequences, the multidimensional theorem and the optimal line constant outside its scope.

## Statements

All sites and weights are exact real numerals or ratios of integers. They define two probabilities carried by the common list \(0,\ldots,9,N\), where \(N=10^{12}\). A motivation for the signed integers on sites \(i=0,\ldots,9\) is
\[
 (-1)^{10-i}\binom{N}{i}\binom{N-i-1}{9-i}.
\]
The endpoint at \(N\) has unnormalized coefficient one. This is extrapolation at \(N\) from the first ten integers. The file directly checks the moment cancellations, without relying on the interpolation formula or external arithmetic. The positive and negative parts are divided by the same explicit mass.

The main outputs are LineTen.counterexample and LineTen.failed_bound. Write \(\mu,\nu\) for the two normalized arrays. Define \(W^{10}\) as the real infimum of
\(\sum_{i,j}\pi_{ij}|x_i-x_j|^{10}\)
over all nonnegative real matrices with row sums \(\mu\) and column sums \(\nu\). Define \(Z\) as the real supremum of
\(\left|\sum_i(\mu_i-\nu_i)f(x_i)\right|\)
over real \(C^9\) functions on the line whose ninth derivative is differentiable and whose classical tenth derivative satisfies \(|f^{(10)}|\le1\) everywhere. This class includes every classical ten-times differentiable test with the displayed derivative bound, since differentiability at order ten implies continuity at order nine. Continuity of the tenth derivative is unnecessary.

The source proves normalization, nonnegativity, matching moments of degrees zero through nine, nonemptiness of the two optimization sets and
\[
     10\cdot 2^{18} Z < W^{10}.
\]
It also proves the rooted strict inequality \(2(2^8\cdot 10 Z)^{1/10}< W\).

## Main proof steps

* LineTen.error instantiates Mathlib's Lagrange-form Taylor theorem on each segment \([0,y]\). It transports the derivative within the segment to the classical derivative and uses the global ninth Taylor polynomial at zero. This gives the remainder \(y^{10}/10!\).
* LineTen.cancel and LineTen.test_bound remove the polynomial and bound every admissible test. LineTen.Z_bound takes the supremum.
* LineTen.costs_nonempty gives the independent coupling. LineTen.endpoint_empty uses the zero target mass at \(N\). LineTen.plan_bound shows the endpoint row must travel by at least \(N-9\). LineTen.Wpow_bound takes the infimum.
* LineTen.strict_gap compares the explicit upper and lower witnesses by exact arithmetic. The large site is chosen so the elementary Taylor bound has ample slack. The smaller numerical example from the paper uses a sharper interpolation remainder.

The transport and integral definitions use finite sums on the displayed sites. The ordinary identification with Borel atomic laws is outside the formal file. Every coupling of those laws is concentrated on their product support by its two marginals, and conversely any such matrix gives a coupling by summing point masses. The numerical comparison is for the classical tenth-derivative tests specified above. Extension to the Lipschitz ninth-derivative convention by mollification is a separate mathematical step.

## Reproduction

Use Lean 4.37.1 with the Mathlib Git revision reported in [receipt.txt](receipt.txt). The exact imports appear at the start of Counter.lean. From that checkout, acquire compiled dependencies if needed.

~~~sh
lake exe cache get Mathlib.Analysis.Calculus.Taylor Mathlib.Tactic.FinCases Mathlib.Tactic.IntervalCases Mathlib.Tactic.NormNum Mathlib.Tactic.Linarith Mathlib.Tactic.Ring Mathlib.Tactic.Positivity Mathlib.Algebra.BigOperators.Fin
~~~

From this directory run the following with the path to the checkout.

~~~sh
bash check.sh /path/to/mathlib4 | diff -u receipt.txt -
~~~

The script checks the pinned revision, compiles into a fresh temporary directory with warnings treated as errors, verifies all 18 axiom reports and checks for unfinished proof markers. The declarations depend only on propositional extensionality, classical choice, and the soundness of quotients. The verifier needs Lean, the imported Mathlib modules, Bash and standard command line utilities.
