# Repeated resonances and the cost of a sharp switch

**Proposed sharp theorem.** Write $L=\log(1/\varepsilon)$, $c=3/\pi^2$. For the [two-probe directional maximum](../2026-12-19-directional-maximum/README.md), let $d_k$ be the minimum determinant degree with at most $k$ distinct lower pole locations and absolute power loss at most $\varepsilon$. For any $k/L\to\infty$,

$$
            d_k=\max\{cL^2,2cL^2-k\}+o(L^2).
$$

[One-page explanation](brief.pdf) · [Paper](paper.pdf) · [Earlier location estimates and definitions](../2026-12-19-directional-maximum/cost.md)

The unrestricted leading degree requires almost every pole to be simple. If $L\ll k\ll L^2$, the best leading degree **doubles**. The new filters attain the optimal order of peak proper delay $O(\varepsilon^{-1/2})$ at the same time.

Use one channel per terminal, two floating Fermi probes, lead temperatures 2 and 1 and the same heat cap $1.520925068455\ldots$ as the direct maximum-power engine. Take $k_B=h=1$. The ideal directional maximum is $0.37428424456118\ldots$. The lower bound allows arbitrary phase and state choices subject to exact probe balances and rational inner scattering. The construction attains equality in heat. Determinant degree counts poles with multiplicity. A location specifies both real center and width.

1. [The semicircle argument](semicircle.md) applies to general bounded real rational switches with power weights on the error. Clearing poles in a derivative costs one extra factor per location.
2. [The matching construction](splice.md) combines a repeated-pole rational integral with simple-pole steps and spectral factorization. It uses the earlier proof of twelve separated switches and five independent controls.
3. [Diagnostics](demo.md) include an exact rational example and a separate simple-pole simulation. With 348 simple poles the simulated power is 0.374284170500. No rounding enclosure or experiment is claimed for this value.

The next case is $k/L$ converging to a finite positive constant. The strict part of the lower proof already rules out the doubled coefficient there. A physical design would also have to meet independent restrictions on loss, delay, dephasing and the cost of directional routing.

## Reproduce

Keep the sibling directories in place. Run Python 3.11 or later with assertions enabled, SymPy, mpmath, NumPy and SciPy. Pandoc and pdfLaTeX with TikZ rebuild the papers.

~~~sh
python3 -B interpolate.py
OPENBLAS_NUM_THREADS=1 python3 -B gate_demo.py
python3 -B paper.py
pdflatex brief.tex
~~~

Compare the [exact identities and quadrature checks](interpolate.txt) and [numerical log](gate_demo.txt). Last digits can vary with numerical libraries. For the underlying global exclusion use the [root and replay commands](../2026-12-19-directional-maximum/README.md). Check in particular the Poisson estimate near the ends of the semicircle and compensation at the ends of the interpolation interval.

AI-assisted research proposal for independent review.
