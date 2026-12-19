# The sharp cost of repeating one resonance

**19 December 2026 · Proposed leading constants and a strict delay penalty**

[Brief](brief.pdf) · [Paper](paper.pdf) · [Constants and proofs](constant.md) · [Choosing phases](phases.md) · [Finite formulas](replay.md)

In a rational passive filter, allow a single freely chosen resonance location and unlimited repetitions there. Write $d$ for the determinant degree including multiplicity. For a [normalized two-pair switch](../2026-12-19-delay/README.md), let $R_d$ be the best fraction of its ideal power coefficient. We propose the sharp law
$$
                    1-R_d\sim4\pi^2/d^2.
$$
The optimal common pole approaches $-i$ in the normalized coordinate. In an ordinary two-terminal engine with a fixed interior heat budget we obtain a different constant. In both cases we construct filters delivering the leading constant. The result refines the [order estimates for repeated locations](../2026-12-19-moving-edge/README.md).

## Why the number of locations matters even without a degree limit

Let $D$ be the cap on the switch's normalized peak proper delay. Compare the best asymptotic loss $1-R$ under this cap alone.

| Allowed determinant pole locations | Bound on $D^2(1-R)$ as $D$ becomes large |
|---|---|
| One | Limit inferior above 4.07360, limit superior at most $\pi^2$ |
| Unlimited | [Limit superior below 2.24267](../2026-12-19-overhead/grid.md) |

Even unlimited repetition at one location cannot eliminate the strict performance gap in this model. The one-location delay constant remains open. The upper construction chooses phases by alternating the assignments of roots with similar radial distances from the unit circle.

## The two-terminal engine

At a fixed heat cap strictly between zero and maximum-power heat, the [ideal direct engine](../2026-12-19-direct/direct.md) transmits one finite interval. Let $B$ be its width in dimensionless energy and let $\lambda_0,\lambda_B$ be the absolute slopes of the priced power density at its endpoints. The minimum loss at one common pole satisfies
$$
 \ell_d\sim \frac{\pi^2 B^2}{6d^2}\sqrt{\lambda_0\lambda_B}.
$$
The construction restores heat exactly. The proof chooses the common pole to map the two edges to opposite points of a circle. For both results a classical Beurling approximation to the sign function attains the sharp weighted cost of a transition.

## Reproduction and scope

Use Python 3.11 or later with assertions enabled. The numerical window calculation uses mpmath 1.3.0. The separate rational check needs only standard Python. The paper requires Pandoc and pdfLaTeX.

~~~sh
python3 -B check.py
python3 -B phase-lower.py
python3 paper.py
pdflatex brief.tex
~~~

The [finite-window replay](check.py) checks the interpolation conditions and computes the coefficient at eight orders. The [output](check.txt) gives $d^2(1-R)\approx39.5307$ at $d=524544$, approaching $4\pi^2\approx39.4784$. This is a high-precision numerical check. The [rational check](phase-lower.py) proves the [decimal lower comparison](phase-lower.txt) for the delay argument. Neither checks the full analytic proof.

The switch result concerns a normalized coefficient. It makes no prediction of absolute power at finite Carnot deficit. The direct constant holds at fixed temperatures and a fixed interior heat cap. No robustness to splitting a repeated resonance or tolerance to fabrication error is assumed. AI-assisted research for independent review.
