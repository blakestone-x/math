# A corner in the thermoelectric power frontier

**19 December 2026 · Proposed computer-assisted theorem**

[Brief](brief.pdf) · [Combined paper](paper.pdf) · [Transition bounds](continuation.md) · [Corner and time sharing](corner.md)

**The maximum steady power is locally nonconcave in heat input.** At the first change of optimal voltage, the slope of power in heat jumps upward by more than 0.020. This strengthens the [earlier coexistence result](../2026-12-19-jeffreys/change.md) for temperatures 2 and 1.

The model has one channel per lead, reciprocal unitary scattering on the real line and arbitrarily many finite floating Fermi probes. Each balances particles and energy. Use $k_B=h=1$, $\mu_H=0$ and $\mu_C=V>0$. Let $R(q)$ be the supremum of steady power at heat input $q$. Let $q_c$ be the first onset of strict superiority over the high-voltage curve.

$$
 1.065979<q_c<1.065980,\qquad
 R'_-(q_c)<0.167<0.187<R'_+(q_c).
$$

At onset, the optimizing sequences can have $V\to\infty$ or a finite positive limiting voltage. Any such finite limit lies in $(3.106,3.114)$. The same corner holds with a heat cap. Strict improvement over the high-voltage curve persists through heat 1.11. The uniqueness of the finite limiting voltage is open.

## How switching can beat the steady limit

| Share | Heat | Power | Voltage |
|---:|---:|---:|---|
| 60% | 1.060 | 0.3717279263 | Sufficiently large, finite |
| 40% | 1.075 | 0.374423 | 3.11 |
| Average | 1.066 | 0.37280595578 | Variable |

At average heat 1.066 the efficiency is about 34.97%. This construction beats the steady supremum at the same heat cap by more than **0.000068** in power. It allows changing the entire network without switching losses. The narrow margin makes this a mathematical test case for numerical optimization. Equilibration rates, device size, switching energy and measurement tolerances are unconstrained. Compare the [direct engine with a variation constraint](../2026-12-19-direct/README.md), where the source of nonconcavity differs.

## Independent replay

Run from this directory with Python 3.11 or later and assertions enabled. The scripts use only the standard library and the [earlier integration functions](../2026-12-19-jeffreys/transition.py).

~~~sh
export PYTHONPATH=../2026-12-19-jeffreys
python3 -B continuation.py
python3 -B upper_heat.py
python3 -B corner_check.py
~~~

The [exclusion log](continuation.txt) covers 235 voltage cells and 2,293,135 direct-excess evaluations using [14 price vectors](quadrants.txt). The [upper witness](upper_heat.txt) has uncorrected reserve above $4.6\cdot10^{-9}$. The [two higher-heat trials](corner_check.txt) use interpolation and exact moment correction. Rebuild the paper with **python3 paper.py** using Pandoc and pdfLaTeX. The [brief](brief.tex) uses pdfLaTeX.

Review should focus on the interpolation across changes in direct routing, the analytic and rounding allowances and the proof of a right derivative despite possible nonuniqueness of the best voltage. A steady reciprocal design at heat 1.066 or less with power 0.37274 would contradict these bounds. The internal balance construction draws on [Blake Stone's completion argument](../2026-12-19-contacts/contact.md). No priority, formal verification or measured performance is claimed.
