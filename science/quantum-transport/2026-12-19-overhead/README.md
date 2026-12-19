# How many extra poles remove the delay penalty?

**19 December 2026 · Proposed analytic law with computer-assisted constants**

[One page](brief.pdf) · [Main theorem](uniform.md) ([PDF](uniform.pdf)) · [Necessity](overhead.md) ([PDF](overhead.pdf))

For a normalized reciprocal two-pair switch let $\varepsilon$ be the allowed loss in the leading power coefficient and $L=\log(1/\varepsilon)$. The [minimum determinant pole count](../2026-12-19-elliptic/README.md) for power alone is $d_0\sim L^2/\pi^2$. Allow $p\ge0$ extra poles counted with multiplicity. The least possible peak proper delay satisfies
$$
 D_*(\varepsilon,p)\asymp
 \frac1{\sqrt\varepsilon}\max\left\{1,\sqrt{\frac{L}{p+1}}\right\}.
$$
The comparison is uniform in the extra count as $\varepsilon\to0$. **A positive multiple of $L$ extra poles suffices for the optimal delay order. Any sublinear allowance in $L$ leaves a growing penalty.** This settles the order of the gap in the [first joint construction](../2026-12-19-delay/joint.md).

For every $p\to\infty$, however slowly, write
$$
 U=\varepsilon D_*^2\left(1-e^{-\pi^2 p/(2L)}\right).
$$
Then $1.226\le\liminf U\le\limsup U<2.24267$. Finding the exact constant remains open.

The two-pair model has one mode at each of two external leads and each of two floating probes. Transmission has mean zero and standard deviation $1/\sqrt3$ after dividing by its mass. Multiply the normalized delay by $\hbar$ divided by the energy unit for physical time. The loss concerns the near-Carnot power coefficient at fixed order, with vanishing output in the efficiency limit. This is an asymptotic design comparison. Use the [finite local minimum](../2026-12-19-lag-minimum/README.md) for an example at one part per million.

## Route through the proofs

1. [Boundary entropy](lower.md) ([PDF](lower.pdf)) strengthens the free-order delay obstruction. It uses an analytic boundary inequality in addition to the speed limit on a column of a unitary matrix.
2. [Necessary extra poles](overhead.md) ([PDF](overhead.pdf)) sharpens a transition with one rational factor. The power lost at a slow edge must fit within the difference between neighboring fixed-order optima. The final section transfers the stronger entropy constant to this comparison.
3. [Reflected quantiles](mirror.md) ([PDF](mirror.pdf)) give a constructive tradeoff for a fixed positive ratio $p/L$. The [modified grid](grid.md) ([PDF](grid.pdf)) changes twelve positions and certifies the upper constant.
4. [Uniform tradeoff](uniform.md) ([PDF](uniform.pdf)) controls the interior and edge errors even when $p/L$ tends to zero. This step matters because the available power margin then tends to zero relative to the tolerance.
5. Two independent alternatives use [alternating channels](staggered.md) ([PDF](staggered.pdf)) and [a logarithmic grid](joint.md) ([PDF](joint.pdf)). The former reaches an upper constant 2.2466. The latter preserves that bound with a squared-logarithmic order estimate.

## Replay

Use Python 3.11+ with assertions enabled in this folder. The first four scripts use integer, rational or directed arithmetic from the standard library. Their [lower](edge_check.txt), [reflected](constants.txt), [modified](check_grid.txt) and [alternating](check_lag.txt) outputs certify finite inequalities conditional on the analytic reductions. The three numerical diagnostics require NumPy and SciPy. They reproduce [finite examples](trial.txt), [two-scale comparisons](uniform_check.txt) and [grid optimization](tune_grid.txt). Convergence to a minimizing grid is not assumed. The document builds use Pandoc and pdfLaTeX.

~~~sh
export OPENBLAS_NUM_THREADS=1
python3 -B edge_check.py
python3 -B constants.py
python3 -B check_grid.py
python3 -B check_lag.py
python3 -B trial.py
python3 -B uniform_check.py
python3 -B tune_grid.py
python3 -B build.py
pdflatex brief.tex
~~~

The strongest challenges are the transfer of the entropy estimate under rescaling and the remainder uniformity when the additional pole count diverges very slowly. The results assume no fabrication error or bound on the precision of pole locations. AI-assisted mathematical proposals for independent review.
