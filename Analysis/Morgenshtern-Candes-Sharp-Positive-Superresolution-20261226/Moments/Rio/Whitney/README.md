# A second-order Whitney extension theorem on Hilbert spaces

**Research checkpoint and handoff · updated 27 December 2026**

[Manuscript](paper.pdf) · [Editable source](paper.tex) · [Lean theorem and scope](formal/README.md) · [Exact tests](verify.py) · [Parent study](../README.md) · [Project index](../../../README.md)

## 27 December · all orders

**Theorem 38 and Corollary 39.** For every fixed real \(p>2\), set \(m=\lceil p\rceil-1\). The full scalar interpolation cost in the Hölder seminorm of the \(m\)-th derivative of exponent \(p-m\) on \(N\) points is at most
\[
 C_p T^{(p-2)/2+b}\ell(T)^{(p-2)(1-b)/2},\quad
 T=1+\log N,\qquad \ell(T)=1+\log T,\qquad b=\frac{p(p-2)}{p^2+2p-4}.
\]
The lower exponent is \((p-2)/2\) by the flat example. The gap \(b<1\) in the power of \(T\) remains open. For compact data prescribed through integer order \(m\ge3\), use \(p=m\) in this display, \(N=N(t)\) and instead take the unique \(b\in(0,1)\) satisfying
\[
 b+\frac{2b}{m}\left(1+\frac m{m-1}+\frac m{(m-1)(m-2+2b)}\right)=1.
\]
If this cost times \(\delta(t)\) tends to zero, a \(C^m\) extension exists.

The [higher-order proof](tangent-all.tex) controls successive derivatives of the maximizing list in decreasing weighted \(L^s\) spaces. The Hessian of the outer optimization defines a norm for the higher derivatives at the base point. This avoids an extra logarithmic loss at each differentiation. The [independent review](reviews/tangent-all-review.md) of Theorem 38 identified an implicit cutoff estimate. The text now assigns terms with two or more derivatives on the cutoff to the first group as recommended. Two separate derivations agreed on the compact exponent. The [exact checks](checks.txt) include 1,920 rational exponent balances and brackets for the improvement using two nets in orders 3 to 128. They test the calculations and do not establish the analytic inequalities.

## 27 December · arbitrary Hessians

**Theorem 34.** For arbitrary scalar quadratic jets at \(N\) points in a real Hilbert space satisfying the normalized Whitney conditions at \(p=3\), write \(T=1+\log N\) and \(\ell(T)=1+\log T\). The proposed uniform Lipschitz cost of the Hessian is at most

\[
       C T^{17/22}\ell(T)^{4/11}.
\]

This improves the earlier general \(CT^{3/2}\) bound here. The lower bound is \(c\sqrt T\). The [conditional Gaussian argument](tangent-smoothed.tex) also gives the full range \(2<p\le3\). The key step optimizes the slopes in a Gaussian average of a smooth minimum of affine functions. Conditional covariances control their response to translations, and an outer supremum controls negative curvature. The [previous gradient penalty](reviews/tangent-variance.tex) and [earlier Moreau argument](reviews/tangent-moreau.tex) remain as historical supplements, each to be read separately after the entropy section. [Adversarial review](reviews/variance-audit.md) · [Scale and exponent audit](reviews/scale-audit.md)

**Theorem 37.** For unrestricted compact scalar cubic data the [two-scale construction](tangent-coarse.tex) gives extension under \(\delta(t)T_t^\beta\ell(T_t)^{3/4-\beta/2}\to0\), where \(T_t=1+\log N(t)\) and \(\beta=(11+\sqrt{217})/32\). The definition of \(\delta\) is below. The proof chooses fewer origins for averaging where the variation of the jets grows rapidly. It requires no doubling condition.

**Theorem 30 and Propositions 32–33.** The sharp finite rate \(T^{(p-2)/2}\) holds up to constants when the Hessians lie on an affine line of symmetric forms. There is no restriction on their ranks. More generally [a quadratic lifting](tangent-lift.tex) allows a controlled Hilbert–Schmidt bound on partial maps and [additional residual tensors](tangent-upgrade.tex) of low rank. [Review](reviews/tangent-audit.md) · [A simultaneous obstruction to that strategy](reviews/tangent-barrier.md).

**Next operation.** At unit distance the chart in Lemma 36 uses a common quadratic subtraction on a radius \(R\), with curvature cost \(A\) comparable to \(R\) for Lipschitz Hessians. Test whether the chart can instead use the nearby jet at each conditional mean. To preserve the Gaussian translation identity any Hessian corrections must be differentiated before imposing the stationarity equations. A second target is better agreement between charts, whose current value discrepancy \(O(1/A)\) costs \(O((\sqrt T/R)^3/A)\) on gluing. No Lean verification of the new estimates is asserted.

## 27 December · width, entropy and normal derivatives

The new sections ask how much of a high-dimensional space the data actually use. For affine jets on \(N\) sites in dimension \(d\), Theorem 2 below now holds with the **sharp joint parameter** \(\min(d,\log(2N))\). The estimates concern prescribed jets. They do not solve the selection problem for arbitrary function values.

* [Theorems 21 and 24, Corollary 22](cubic-width.tex) use a seminorm \(M\le|\cdot|\) preserving all secant lengths. Require the normalized bound on a difference of order \(j\) in directions \(v_i\) with \(\prod M(v_i)\) on the right. Let \(w\) be the supremum of \(\mathbb E M(G)\) over standard Gaussians in finite-dimensional subspaces. The Hölder cost is at most \(C^p(p+\sqrt p\,w)^{p-2}/\Gamma(p+1)\), even in [arbitrary Hilbert density](cubic-infinite.tex). For higher tensor differences each supported in at most \(r\) dimensions, use \(\min(d,r+\log(2N))\) in Theorem 2. The wave equation for the Ornstein–Uhlenbeck operator supplies signed, polynomial-reproducing kernels of bounded support in the seminorm.
* [Theorem 25 and Proposition 27](cubic-entropy.tex) address compact sets. Write \(N(t)\) for the covering number at radius \(t\) with centers on the set. At order \(m\), divide the norm of the difference at order \(j\) at \(a\) by \(|a-b|^{m-j}\), multiply by \(\min(1,t/|a-b|)\), and take the supremum over distinct pairs and \(0\le j\le m\) to get \(\delta(t)\). For scalar cubic jets with bounded supporting dimensions as above, \(\delta(t)\sqrt{\log(2N(t))}\to0\) suffices for \(C^3\) extension. For finite upper box dimension it suffices that the normalized differences are uniformly little-oh of \(1/\sqrt{\log(1/|a-b|)}\). Big-oh fails even with all positive derivatives zero, a single accumulation point and arbitrarily small upper box dimension. The obstruction uses two product laws agreeing on moments through order three.
* [Theorems 28 and 29](normal.tex) allow arbitrary Banach targets and tensor ranks. For a compact set in a closed subspace \(F\), suppose each term of each polynomial contains at least \(l\) factors normal to \(F\). Then \(\delta(t)(\log(2N(t)))^{(m-l)/2}\to0\) suffices for extension of order \(m\), including the unrestricted case \(l=0\). Purely normal tensors need only be continuous. At \(N\) sites of order \(p=m+\alpha\), \(0<\alpha\le1\), the Hölder cost is at most \(C_m(\log(2N))^{(p-l)/2}\). A nearest-site Gaussian average uses a smaller scale in the normal variables. Each normal factor pays for one derivative on the averaging weights. For the compact endpoint \(l=m\) a uniformly convergent series with shrinking supports suffices.
* [Adversarial review of width and entropy](reviews/cubic-audit.md) · [Review of normal estimates](reviews/normal-entropy-review.md) · [A limitation of random compression](reviews/cubic-strategy.md). The exact tests now include the product-law moments and dyadic inequalities. An intermediate estimate in the previous [smoothing section](smooth.tex) omitted the common prefactor in a sentence about the highest power. This revision keeps the prefactor and uses the bounded support. The resulting derivative estimate and theorem statements are unchanged.


## Main finding

Suppose at every point of a closed set we prescribe a height, a slope and a quadratic approximation. The Taylor predictions from two nearby points must agree to the accuracy expected of a twice continuously differentiable function. In a space of infinitely many coordinates, is that local test enough? The proposed answer for a real-valued function on a Hilbert space is **yes**, even for an arbitrary number of coordinates. The construction gives a single function with all the specified derivatives.

This would resolve [Michal Johanis, Problem 18, p. 7](https://arxiv.org/abs/2507.09384v1), asked for \(\ell_2\) in 2025. The technical challenge is to control two derivatives at once without paying for dimension. The negative results in the same paper and in Wells show why requiring more regularity can fail. This draft supplies a mathematical proof for evaluation. It has had multiple internal challenges, including independent derivations. External specialist review and a definitive priority assessment remain outstanding.

## Precise scope

* **Theorems 1 and 10.** On any real Hilbert space take a closed set \(E\) and continuous scalar polynomials \(P_a\) of degree at most two for \(a\in E\). For \(j=0,1,2\) require \(\|D^j(P_a-P_b)(a)\|=o(\|a-b\|^{2-j})\) for distinct \(a,b\in E\) tending to each \(x\in E\). This is necessary and sufficient for a Fréchet \(C^2\) function with these Taylor polynomials. Operator norms are used throughout. Continuity of the Hessian is pointwise. A uniform modulus on bounded sets is unavailable in general. This general closed-set theorem is scalar. The compact case with a quantitative hypothesis below allows arbitrary Banach targets.
* **Theorems 6, 8, 9 and 12.** On \(\ell_q(\Gamma)\) for arbitrary \(\Gamma\), and on \(L_q[0,1]\), the same \(C^2\) result holds for \(2\le q<\infty\). On spaces with a countable unconditional finite-dimensional Schauder decomposition, full extension, extension of the values of such fields, and existence of a nonzero \(C^2\) bump with bounded Hessian are equivalent. With such a decomposition and a separating polynomial there is also fine real-analytic approximation of arbitrary scalar \(C^2\) functions on open sets through order two, and the Whitney extension can be chosen analytic off \(E\). This includes the separable examples at even powers. Compare [Azagra, Fry and Keener, Question two](https://arxiv.org/abs/1005.1050v5) and [Wang's first-order theorem and polynomial coordinates](https://arxiv.org/abs/2611.12181v1). The general question for all Banach spaces with separating polynomials and all orders remains open here.
* **Theorem 13 and Corollary 16.** The fine approximation assertion and analyticity off \(E\) also hold in arbitrary real Hilbert spaces and arbitrary \(\ell_q(\Gamma)\) for even finite \(q>2\). The new [quadratic cutoff](analytic-all.tex) controls the aggregate contribution of small coordinates. It preserves a quadratic term because simply removing those coordinates could discard an entire noncompact Hessian. At [even powers above two](analytic-even.tex) a vanishing power of the cutoff suffices. See the [separate audit](reviews/analytic-all-check.md).
* **Proposition 17.** For a space with a separating polynomial and any Banach target, [a class of local polynomial expressions](coordinates.tex) has the same fine closure as analytic maps at every finite order. Its local lists can vary without a common countable family. The argument extends the first consequence in the audit to include polynomial factors taking values in the target, and gives the reverse approximation by Taylor polynomials.

* **Theorem 2.** In Euclidean dimension \(d\), put \(p>2\), \(m=\lceil p\rceil-1\) and \(\alpha=p-m\). Prescribe polynomials of degree at most \(m\) satisfying \(\|D^j(P_a-P_b)(a)\|\le |a-b|^{p-j}/\Gamma(p-j+1)\) through order \(m\). Let \(L\) denote the worst necessary Hölder constant of order \(\alpha\) for the \(m\)-th derivative. With absolute comparison constants,

\[
       L^{1/p}\asymp(1+d/p)^{1/2-1/p}.
\]

At fixed order the sharp power of dimension in \(L\) is \(p/2-1\). The extension may be nonlinear. This does not estimate the best linear operator or select jets from an arbitrary list of values. The [context](background.tex) compares results for other norms and distinguishes those problems.

## How the proof works

1. The [weighted lemma](iteration.tex) treats a whole field at one distance scale. A discounted iteration permits either stopping at an upper envelope or taking a symmetric step. A second envelope adds back the curvature lost by averaging the prescribed polynomials. The same step on both sides preserves an upper second-difference bound. In the limit, testing each step separately gives the lower bound. The [companion transport paper](../paper.pdf) motivated this construction.
2. [Smoothing](approximation.tex) uses a partition by the norm left after truncation. The approximation keeps extra coordinates until the gradient tail on the earlier projection is small too. Sums of derivatives of the weights are controlled for each fixed direction. [Scale selection and gluing](endpoint.tex) use a vanishing local weight, approximate only the errors after subtracting a prescribed polynomial, then restore its entire Hessian. Trying to approximate a general Hessian by finite-rank operators in norm would fail.
3. [Analytic approximation](analytic.tex) uses Gaussian convolutions in finite lists of rescaled polynomial coordinates, with a common excluded slab for all sufficiently late terms near each point. This controls the complex series. The step from uniform to variable tolerances uses the reciprocal construction. [Separable examples](lp.tex) use square functions. [Unconditional decompositions](decomposition.tex) give a second proof for those examples via Moulis truncation with delayed cutoffs.
4. [Arbitrary Hilbert density](cardinal.tex) requires a Hessian bound stable through transfinite induction. Logarithmic averaging and a Hardy estimate make all but one error small. The missing curvature of the projected function absorbs the remaining term with coefficient one. [Sequence spaces above power two](uncq.tex) admit a separate Hardy estimate at two exponents.
5. [Higher orders](scale.tex) use the same first lemma, [signed polynomial reproduction](smooth.tex) and [gluing](glue.tex). This leaves only derivatives beyond the second to pay for dimension. [A product packing](lower.tex) gives the reverse inequality already for a finite two-valued field with zero prescribed positive-order derivatives.

## Independent tests and limitations

The reviews are internal research records. They span several revisions. The current manuscript governs the claims, including the distinction between smooth and twice continuously differentiable off the set. Draft hashes, numbering and proposed improvements in the reports may refer to earlier files.

* Three adversarial reviews of the Hilbert theorem are [here](reviews/hilbert-audit1.md), [here](reviews/hilbert-audit2.md) and [here](reviews/hilbert-audit3.md). See also [a first-jet approach](reviews/hilbert-independent.md), [alternative proof fragment](reviews/independent.tex) and [weight analysis](reviews/hilbert-weights.md). The remarks about duplicate commands apply to a superseded preamble.
* [Separate decomposition audit](reviews/hilbert-decomposition.md) and [higher-order obstruction to independent coefficient smoothing](reviews/hilbert-high.md). For the sharp Hilbert smoothing constant see [the convex approximation paper](../../../Convex/README.md).
* [Analytic review](reviews/whitney-analytic.md) and [power-space review](reviews/whitney-lp.md) include further arguments. The latter supplied the unconditional decomposition proof. The [Hilbert induction](reviews/hilbert-cardinal.md) and [sequence-space extension](reviews/hilbert-lpq.md) have separate [Hilbert](reviews/hilbert-cardinal-audit.md) and [power-space](reviews/hilbert-lpq-audit.md) audits. Optional sharpenings and routes to larger function spaces in those records have varying review status. The manuscript makes no claim about general nonseparable \(L_q\).
* The finite-dimensional [review](reviews/whitney-audit.md), [independent derivation and literature](reviews/alternative.md), [tree argument](reviews/trees.md), [first review](reviews/first-audit.md) and [recursion audit](reviews/recursive-audit.md) explain why the initially more elaborate [recursive lemma](reviews/recursive.tex) could be replaced. Files in reviews ending in .tex are historical fragments.
* [Lean](formal/README.md) verifies the core discounted estimate under explicit hypotheses, with eleven axiom reports. Weight construction, regularity, approximation, extension, lower bounds and literature claims are outside it. The [rational experiments](checks.txt) exercise genuine changes of the minimizing branches with a large common quartic, tail variation and interpolation moments. They supply no proof for infinitely many sites, scales or directions.

~~~sh
latexmk -pdf -halt-on-error paper.tex
python3 -B verify.py | diff -u checks.txt -
bash formal/check.sh /path/to/mathlib4 | diff -u formal/receipt.txt -
~~~

## Open work

The most useful next test is whether a bounded-Hessian bump alone implies the local smoothing lemma without a decomposition. A positive answer with bounded Hessian cost and arbitrarily accurate lower jets would remove the decomposition from the extension theorem on separable spaces. Check subspaces lacking a bounded approximation property first. For the analytic problem at orders three and above a projected Hessian need not have a small operator-norm tail. A Taylor correction depending on the finite-dimensional projection then requires higher regularity of the coefficients. The [analytic review](reviews/whitney-analytic.md) gives a route with extra input derivatives. Eliminate that loss or find an obstruction. For arbitrary density distinguish summable errors from an additive cost repeated without bound at limit stages.

The repository owner has authorized direct mathematical checkpoints to main. Follow the [repository instructions](../../../../../AGENTS.md), refresh before integrating and preserve other work. External submissions and correspondence require separate authorization.
