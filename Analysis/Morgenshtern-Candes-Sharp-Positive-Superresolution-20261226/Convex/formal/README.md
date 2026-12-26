# Convex approximation on real \(\ell_2\)

[Convex.lean](Convex.lean) formally verifies negative answers to both Hilbert-space questions in Azagra and Mudarra, [Open Problems 1.4 and 1.5, arXiv:1411.0471v1, p. 3](https://arxiv.org/abs/1411.0471). The proof includes the construction of the Lipschitz convex function, the bounded convex test set, the passage from classical Fréchet differentiability to the estimate used in the proof, and the infinite-dimensional maximality argument. It does not assume the existence of a maximal point or of a Taylor remainder estimate for \(C^2\) functions.

## Conclusions

The ambient type is Mathlib's real Hilbert space of square-summable scalar sequences. For \(x=(x_i)\) write \(x_i^+=\max(x_i,0)\). The counterexample is
\[
 f(x)=\sup_{\substack{y\ge0\\ \|y\|_2\le1}}\langle x,y\rangle
     =\|x^+\|_2 .
\]
Quadrant.supportFormula proves the equality. Quadrant.lipschitz and Quadrant.convex establish Lipschitz constant at most one and convexity on the entire space.

* Quadrant.problem14 rules out a globally convex \(C^\infty\) approximant with any finite uniform error. Quadrant.noUniform already rules out class \(C^2\).
* Quadrant.problem15 uses the closed unit ball and accuracy \(1/4\), explicitly verifying boundedness and convexity of the set. It rules out a globally convex \(C^\infty\) minorant meeting the accuracy there. Quadrant.noMinorant gives the stronger assertion for every error less than one and class \(C^2\).
* Quadrant.peanoBarrier covers a convex function \(g\) admitting a pointwise second-order Fréchet expansion at every point, with no required continuity of its second jet. If \(g\le f+b\) globally and \(g\ge f-a\) just on nonnegative vectors of norm \(R>0\), then \(R\le a+b\). Quadrant.barrier has the same conclusion under a weaker hypothesis on the odd part of the increment.

The example on one concrete Hilbert space suffices to refute both universal questions. Results about other Banach spaces or additional generalizations in the mathematical manuscript are outside this Lean file.

## Main steps

1. Quadrant.increments proves \(g(x+h)-g(x)\le f(h)\) from convexity and the global upper bound by \(f+b\). Consequently the function is 1-Lipschitz and monotone in each positive direction.
2. Quadrant.oddDiff proves the estimate
   \[
    g(x+h)-g(x-h)-2Dg(x)h=o(\|h\|^2)
   \]
   from differentiability of \(g\) and its Fréchet derivative. It integrates the derivative estimate by the norm mean-value theorem on a closed ball. Quadrant.oddC2 applies this to Mathlib's ContDiff class, while Quadrant.oddPeano obtains the estimate by cancellation of the even quadratic term.
3. Quadrant.maximal proves that a closed subset of the nonnegative radius-\(R\) ball containing zero has a point whose squared norm cannot be increased by moving upward coordinatewise inside the set. It recursively chooses points within \(1/(n+1)\) of the squared-norm supremum available above the current point. The norm differences control distances along the chain, making it Cauchy. The proof uses completeness of \(\ell_2\), with no compactness of its ball assumed.
4. Quadrant.flat applies this to the set with \(g(x)\le g(0)+\alpha\|x\|^2\). If a maximal point had norm below \(R\), the odd estimate and monotonicity would permit growth by \(t e_i\) at cost at most \(\alpha t^2\) for small \(t\) and a suitable coordinate \(i\). Quadrant.smallAxis proves availability of the coordinate by Hilbert duality and summability. The enlarged point contradicts maximality. Hence for each \(\alpha>0\) there is a nonnegative point of norm \(R\) meeting the bound. The two approximation requirements then force \(R\le a+b\).

## Replay

The exact version used was Lean 4.37.1 with mathlib4 Git revision recorded in [receipt.txt](receipt.txt). The imports are listed at the top of Convex.lean. From a checkout at that revision obtain the compiled dependencies if needed.

~~~sh
lake exe cache get Mathlib.Analysis.InnerProductSpace.l2Space Mathlib.Analysis.InnerProductSpace.Dual Mathlib.Analysis.Calculus.Taylor Mathlib.Tactic.Linarith Mathlib.Tactic.Positivity Mathlib.Tactic.Abel Mathlib.Tactic.Ring
~~~

Then from this directory run the following with the path to the Mathlib checkout.

~~~sh
set -o pipefail
bash check.sh /path/to/mathlib4 | diff -u receipt.txt -
~~~

The script checks the pinned revision, compiles the Lean file in a fresh temporary directory with warnings as errors, checks all 34 axiom reports and searches for unfinished proof markers. The only reported axioms are propositional extensionality, classical choice and quotient soundness. The script requires Bash, Git, Lean, the imported Mathlib modules and standard command line utilities.
