# Global smooth convex minorants in Hilbert space

Independent analysis, 26 December 2026. The initial proof and literature search were made before seeing any proposed proof. The report includes the extension to an order-\(p\) Peano hypothesis.

## Independent result

Let \(1<p<\infty\), \(f(x)=\|x^+\|_p\) on real \(\ell_p\), and \(g\) be continuous convex on \(\ell_p\), with \(g\le f+C\) for some finite \(C\). Suppose at each point \(g\) has an expansion by a continuous polynomial with remainder \(o(\|h\|^p)\). For any \(R>0\),
\[
       \inf\{g(x): x\ge0,\ \|x\|_p=R\}=g(0).
\]
The result includes \(C^{\lceil p\rceil}\) functions. The proof requires only coordinate monotonicity, convexity, continuity and the stated expansions.

Indeed \(f\) is the support function of the positive dual unit ball, hence convex and 1-Lipschitz. For every \(x\) and \(v\ge0\), the function \(t\mapsto g(x-tv)\) is convex and bounded above on \([0,\infty)\) by \(f(x)+C\), hence nonincreasing. Thus \(g\) is coordinatewise nondecreasing and \(g(x)\ge g(0)\) on the positive cone. The same argument applies if \(f\) is any continuous convex function with nonpositive recession values along all negative coordinate axes, by taking finite sums of coordinate increments and then norm limits. Indeed the forward secant slope on each negative axis is bounded above by its limiting recession slope.

Fix \(a>0\), let \(D\) be the closed positive ball of radius \(R\), and let \(F(x)=g(x)-a\|x\|_p^p\). From \(x_0=0\), choose \(x_{j+1}\in D\), \(x_{j+1}\ge x_j\), satisfying
\[
 F(x_{j+1})\le\min\left(F(x_j),\
         2^{-j}+\inf\{F(y):y\in D,\ y\ge x_j\}\right).
\]
The infimum is finite since \(g\ge g(0)\) there. The choice is possible by either keeping \(x_j\) or improving. Coordinatewise increase and boundedness imply convergence in \(\ell_p\) by monotone convergence applied to the \(p\)-powers, followed by dominated convergence. At the limit \(x\), \(F(x)\le F(0)\) and \(F(x)\le F(y)\) for any \(y\in D\) with \(y\ge x\), since such \(y\) was eligible at every step.

For \(p=2\) the argument now fits in one estimate. If \(\|x\|_2<R\), every sufficiently small \(t>0\) and every coordinate \(i\) satisfy
\[
 a t^2\le g(x+t e_i)-g(x)
 \le g(x+t e_i)-g(x-t e_i)
 =2t Dg(x)[e_i]+o(t^2).
\]
The last error is uniform in \(i\) by the Fréchet second expansion. The linear coefficient tends to zero since \(e_i\rightharpoonup0\). First let \(i\to\infty\), then \(t\downarrow0\), a contradiction. Only coordinate monotonicity is needed beyond the local expansion at the limiting point and continuity on the positive ball in this case.

For general \(p\), put \(m=\lfloor p\rfloor\) and discard degrees larger than \(m\) in the expansion. Convexity and monotonicity give
\[
  -tDg(x)[e_i]\le g(x-t e_i)-g(x)\le0 .
\]
The coefficients \(c_{i,j}\) in the polynomial \(\sum_{j=1}^m c_{i,j} t^j\) along \(e_i\) are bounded in \(i\) by the continuous polynomial bounds. On a subsequence all coefficients converge. The preceding inequality and the Peano remainder imply that the limiting polynomial evaluated at \(-t\) is \(o(t^p)\) as \(t\downarrow0\). Every coefficient vanishes. Thus along this subsequence
\[
       \limsup_i (g(x+t e_i)-g(x))\le o(t^p) .
\]
At an interior point relative to the norm constraint, upper minimality forces \(g(x+t e_i)-g(x)\ge a((x_i+t)^p-x_i^p)\ge a t^p\). This is impossible. The uniformity of the small remainder with respect to the direction is essential. Pointwise Taylor expansion along each fixed line would be weaker.

Consequently \(\|x\|_p=R\) and \(g(x)\le g(0)+aR^p\). Let \(a\downarrow0\). The same proof applies to every finite sum of monotone convex functions with the required expansions. All their increments are nonnegative, hence each is bounded by the sum. For any countable list take \(x_n\) making the sum of the first \(n\) increments at most \(1/n\). Each fixed function then converges to its value at zero along this sequence. A common vector meeting arbitrary individual tolerances for all functions is impossible, as seen from the coordinate functionals with positive tolerances of \(\ell_p\) norm below \(R\).

For a global minorant \(g\le f\), the supremal deficit on the ball of radius \(R\) is at least \(R-g(0)\ge R\), sharp as \(g=0\) attains it. The open ball gives the same bound by taking smaller radii. If both sides of a uniform approximation with finite error held on all space, then \(g\le f+C\), and the same sphere conclusion would contradict the lower bound as \(R\to\infty\). More generally a lower bound \(f(x)\ge b(R)\) on the positive sphere gives deficit at least \(b(R)-g(0)\) there under the negative-axis recession hypothesis.

A restriction argument gives counterexamples on any Banach space \(X\) containing an isomorphic copy \(J(\ell_p)\), without requiring a bounded linear projection. Extend \(f\circ J^{-1}\) from the copy by infimal convolution with \(L\|x-\cdot\|_X\), for a Lipschitz constant \(L\) of the function there. The extension is finite convex, agrees on the copy by the Lipschitz bound, and restrictions of smooth approximants would give the forbidden ones. The image of the positive unit ball under the embedding is bounded and convex.

## Scope, exact problems and prior literature

* D. Azagra and C. Mudarra, [arXiv:1411.0471v1](https://arxiv.org/abs/1411.0471), p. 3, [J. Convex Anal. 22 (2015), DOI 10.68381/jca22062](https://doi.org/10.68381/jca22062), Open Problems 1.4 and 1.5. I read both formulations. The first asks for two-sided uniform approximation on all of a Hilbert space by \(C^\infty\) convex functions. The second asks for approximation on a bounded convex set by a globally defined \(C^\infty\) convex minorant. Both have equivalent-smooth-norm Banach variants. A single example on real \(\ell_2\) answers both general questions negatively. The Banach-space clause for individual spaces and every prescribed smoothness order is a further classification question.
* The paper's Theorem 1.1 gives a positive \(C^1\) result under an equivalent locally uniformly rotund dual norm. For Lipschitz data on Hilbert space, standard Moreau envelopes \(f_\lambda\) are already convex \(C^{1,1}\) minorants with uniform error at most \(\lambda\operatorname{Lip}(f)^2/2\). This separates \(C^{1,1}\) and pointwise second-order Fréchet expansions. One may even replace the example by a Moreau envelope as input. A globally accurate approximant to it would approximate the original example with finite error, and a global minorant would be a global minorant of the original as well.
* Azagra [arXiv:1201.4760](https://arxiv.org/abs/1201.4760) treats real-analytic global approximation in finite dimension. Azagra and Mudarra discuss earlier body-approximation results of Deville, Fonf, Hájek and Talponen on p. 2. Convex approximation defined only on a bounded set does not force monotonicity along full negative rays. Global domination is critical to the proof.
* S. Shang, [JMAA 2019, DOI 10.1016/j.jmaa.2019.05.041](https://doi.org/10.1016/j.jmaa.2019.05.041), gives Gâteaux differentiable convex approximations according to the article abstract. The 2021 continuation [DOI 10.1007/s10474-021-01146-6](https://doi.org/10.1007/s10474-021-01146-6) concerns Gâteaux differentiability in its title. The 2025 paper [DOI 10.1007/s11401-025-0015-2](https://doi.org/10.1007/s11401-025-0015-2) is indexed by zbMATH under Gâteaux differentiability, uniform monotone approximation, weak local uniform convexity and weak-star lower semicontinuity. Its full text was unavailable here. The earlier Cheng–Chen work [DOI 10.1016/j.jmaa.2005.04.030](https://doi.org/10.1016/j.jmaa.2005.04.030) gives approximants locally affine on a dense open subset. That regularity leaves exceptional points where the argument above could stop.
* I checked arXiv title and abstract queries for smooth or global convex approximation, smooth convex bodies, approximation on Banach and Hilbert spaces, order-preserving smoothness on lattices, compact Hessians, and relevant authors and recent preprints. I also queried Crossref, DataCite, Semantic Scholar's citations of the journal DOI, and zbMATH. Semantic Scholar returned seven citation records, including the Shang papers, a thesis and an unrelated paper. I did not find an earlier answer to these problems. OpenAlex was rate-limited, and the citation searches need not be exhaustive. Priority remains unconfirmed.
