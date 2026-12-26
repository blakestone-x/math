# Second independent check of the convex obstruction

I obtain negative answers to the two questions of Azagra and Mudarra and have verified the full counterexample in Lean, including the passage from classical smoothness to the estimate used. A stronger hypothesis reduction uses only a centered odd expansion at each point of the positive cone. No continuity of the second derivative is required in that variant.

## Target and scope

Azagra and Mudarra, [arXiv:1411.0471v1, p. 3](https://arxiv.org/abs/1411.0471), Open Problems 1.4 and 1.5, ask for convex \(C^\infty\) approximation of a Lipschitz convex function on a Hilbert space. The former asks for an absolute uniform error bound over the whole space. The latter asks that the approximant be below the original function globally and that its deficit be bounded by a prescribed tolerance on a bounded convex subset. A counterexample on real \(\ell_2\) suffices for both. The global condition matters to the ray argument.

Use \(H=\ell_2(\mathbb N;\mathbb R)\), \(C=\{x:x_i\ge0\}\), and
\[
      f(x)=\sup_{y\in C,\ \|y\|\le1}\langle x,y\rangle
                     =\|x^+\|.
\]
The upper bound in this formula is positivity followed by Cauchy–Schwarz. For equality use \(y=x^+/\|x^+\|\) when that is defined, otherwise zero. A supremum of these linear functionals is convex and 1-Lipschitz.

## Exact inequality

Let \(g\) be convex and satisfy \(g\le f+b\) globally, \(g\ge f-a\) just on the positive part of the radius \(R>0\) sphere. Assume that at every \(x\in C\) of norm below \(R\) there is a bounded linear functional \(A_x\) such that
\[
       g(x+h)-g(x-h)-2A_xh=o(\|h\|^2).
\]
Then \(a+b\ge R\). The coefficient one is exact, for instance \(g\equiv b\) attains equality for \(a=R-b\) on the sphere. The centered assumption follows by subtracting the two signs of a pointwise second-order Fréchet expansion. In particular, a \(C^2\) function satisfies it. Equivalently for the latter implication, the derivative in \(h\) of the centered expression with \(A_x=Dg(x)\) is \(Dg(x+h)+Dg(x-h)-2Dg(x)=o(\|h\|)\). Apply the norm mean-value estimate on the radius-\(\|h\|\) ball using the definition of little-oh. Uniformity over directions is essential.

For \(0<t<1\), convexity, domination and sublinearity give
\[
 g(x+h)-g(x)\le t(g(x+h/t)-g(x))
            \le f(h)+t(f(x)+b-g(x)).
\]
Sending \(t\downarrow0\) proves \(g(x+h)-g(x)\le f(h)\), so \(g\) is 1-Lipschitz and \(g(x-h)\le g(x)\) for \(h\in C\).

For any \(\alpha>0\) set
\[
 S=\{x\in C:\|x\|\le R,\quad g(x)\le g(0)+\alpha\|x\|^2\}.
\]
This is a closed set containing zero. If \(0\le x\le y\) coordinatewise, then \(\|y-x\|^2\le\|y\|^2-\|x\|^2\). Starting at \(x_0=0\), choose \(x_{n+1}\ge x_n\) in \(S\) with squared norm within \(1/(n+1)\) of the supremum of squared norms in \(S\) above \(x_n\). This requires neither compactness nor attainment. For \(m\ge n+1\), the distance from \(x_m\) to \(x_{n+1}\) is at most \(1/\sqrt{n+1}\), so the chain converges to \(x\in S\). Every \(y\ge x\) in \(S\) obeys \(\|y\|^2\le\|x\|^2\), hence equals \(x\).

If \(\|x\|<R\), choose \(0<t<R-\|x\|\) so small the centered error is at most \(\alpha t^2/2\) on every vector of norm \(t\). Choose the coordinate **after** \(t\), so that \(A_x(e_i)<\alpha t/4\). This is possible by Hilbert duality and square summability. The coordinate need not be unused, and a maximal point may have every coordinate positive. The centered estimate and monotonicity at \(x-te_i\) imply
\[
 g(x+te_i)\le g(x)+\alpha t^2
       \le g(0)+\alpha\|x+te_i\|^2.
\]
This gives a strictly larger point in \(S\), impossible. Hence \(\|x\|=R\), and the sphere assumption gives \(R-a\le g(x)\le g(0)+\alpha R^2\le b+\alpha R^2\). Let \(\alpha\downarrow0\).

In particular on the closed unit ball any global convex \(C^2\) minorant has deficit at least one in supremum, attained by the zero function. Global two-sided error \(a\) would imply \(R\le 2a\) for all \(R>0\), impossible. In both cases the same proof handles a pointwise second-order Taylor expansion without continuous Hessian. The theorem is consistent with approximation by convex \(C^{1,1}\) functions. Such functions need not admit the odd little-oh at every point.

## Formal verification

The directory convformal contains Convex.lean, README.md, check.sh and receipt.txt. Both complete script runs passed with byte-identical receipts, using Lean 4.37.1, Mathlib revision 58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf. The 34 audited declarations report only propositional extensionality, classical choice and quotient soundness. The formal statements include the exact support function and positive-part formula, 1-Lipschitz and convexity proofs, positivity and sphere maximality, smoothness implications, the \(R\le a+b\) obstruction and explicit negations of both questions on this space. For simplicity the formal odd estimate is assumed at all points in its abstract theorem; it is proved everywhere from \(C^2\), and also from pointwise second-order expansions everywhere. The restriction of the odd estimate to just positive points of norm below \(R\) in the preceding mathematical proof is stronger in scope and is outside that formal statement.
