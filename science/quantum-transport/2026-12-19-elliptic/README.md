# Optimal rational energy windows at every order

**19 December 2026 · Proposed analytic solution, with integer checks**

[One-page explanation](brief.pdf) · [Paper](paper.pdf) · [Pole calculator](budget.py) · [Thresholds](series.txt) · [Sources](references.md)

How much power can a reciprocal switch recover with a limited number of resonances? A single rapidly converging series gives the proposed **exact answer for every order**. For a relative loss of at most one part per million in the ideal leading coefficient, 42 determinant poles suffice and 41 cannot. Getting to one part in a trillion requires 120.

## A sharp inequality independent of transport

Let $W$ be a real rational function with numerator and denominator degrees at most $2n$, $n\ge2$, satisfying $0\le W\le1$ on the real line. Require positive mass $M=\int W$ and finite second moment. Write $\sigma$ for the standard deviation under $W/M$. Put
$$
 X=\pi\sqrt{2n},\qquad q=e^{-X},\qquad
 H(q)=1+24\sum_{d=1,3,5,\dots}\frac{d q^d}{1-q^d}.
$$
Then the claimed sharp bound is
$$
 \frac{M}{2\sqrt3\,\sigma}\le R_n=\frac{H(q)-XqH'(q)}{H(q)^2}.
$$
Equality occurs for one profile up to translation and scale. For instance $4/((x^3-x)^2+4)$ gives $R_3=\pi/(2\sqrt3)$. At order two $R_2=2\pi/9$. The limit is the rectangular window's fraction of one. Each added order improves the optimum by strictly less than the previous one. The loss is $24(1+X)e^{-X}+O((1+X)e^{-2X})$.

## Which device?

In the [switch class](../2026-12-19-resonances/exact-switch.md), two external leads and two floating Fermi reservoirs have one mode each. Each probe balances particle and energy currents. At fixed temperatures and determinant pole count $d=2n$ or $2n+1$, power divided by $2K_*\delta^2$ tends at optimum to $R_n$ as the relative efficiency deficit $\delta$ from Carnot tends to zero. See the [physical upper bound](../2026-12-19-resonances/sharp-order.md) and [ideal comparator and units](../2026-12-19-six-bands/comparator.md). Pole multiplicities count. Absolute power tends to zero. More general reciprocal routing reaches [three times the direct coefficient](../2026-12-19-mode-law/README.md) with unconstrained spectra. The series describes the switch alone.

| Allowed loss of switch coefficient | Minimum determinant poles |
|---:|---:|
| 10% | 6 |
| 1% | 12 |
| 0.1% | 18 |
| One part per million | 42 |
| One part per trillion | 120 |
| $10^{-20}$ | 288 |
| $10^{-100}$ | 5,784 |

## How to challenge it

1. Start with the [polynomial structure](../2026-12-19-cubic/structure.md), [spectral identity](../2026-12-19-cubic/identity.md) and [uniqueness argument](../2026-12-19-cubic/symmetry.md). The [earlier conjecture](../2026-12-19-cubic/elliptic-guess.md) concerns only the common height of the oscillations.
2. The [first contour](height.md) fixes that height. A [second contour](optimum.md) evaluates power. The key risk is continuation of the integral as its endpoint moves between sheets. Check the sign at the inner turning point and the cancellation at a zero of the endpoint coordinate. The [residue derivation](alternative.md) replaces the second contour but shares the first.
3. See [period checks](audit.md), [independent path continuation and a short proof of concavity](continuation.md), [profile reconstruction](consequences.md), and the [two-candidate estimate and integer algorithm](inverse.md). The latter pins the continuous estimate at each threshold to within 0.08 of the scalar order. The height calculation uses the square root of the final series nome.
4. A next test is whether high orders can retain the predicted improvement under a minimum linewidth or finite energy resolution. These integer counts impose neither restriction.

## Replay

Run from here with Python 3.11+ and assertions enabled. The first three commands use only the standard library. Keep this folder beside the earlier cubic study. The last command rebuilds the paper with Pandoc and pdfLaTeX.

~~~sh
python3 -B budget.py 1/1000000 1e-12
python3 -B budget.py
python3 -B series.py
python3 -B stress.py budget.py
python3 -B elliptic_check.py
python3 -B audit_height.py
python3 -B algebra.py
python3 -B boundary.py
python3 -B duplication.py
python3 -B paper.py
~~~

The diagnostics use mpmath, SymPy, NumPy and SciPy. Two integer implementations reproduce all 19 earlier polynomial enclosures. The adaptive one accepts rational cutoffs. The fixed-scale one checks 15 cutoffs and both adjacent orders. High-precision comparisons sample 17 orders up to 13,200. Inverting the profile at 171 points gives a [numerical cross-check](elliptic_check.txt). These computations test consequences. The general proof rests on the analytic argument. This is an AI-assisted research draft for independent review.
