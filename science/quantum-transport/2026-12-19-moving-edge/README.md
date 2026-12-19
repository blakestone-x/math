# When one edge of a transmission window escapes

**19 December 2026 · Proposed uniform degree and delay bounds**

[Brief](brief.pdf) · [Paper](paper.pdf) · [Fixed heat and normalized switch](direct-location.md) · [Moving heat cap](escape-location.md)

A one-mode elastic heat engine can optimize its voltage and use a passive rational inner scattering matrix. Fix the temperatures. Count its determinant poles with multiplicity, while limiting the number of distinct locations to $k$. Each location can be chosen freely. For absolute power shortfall $\epsilon$ from the [direct frontier](../2026-12-19-direct/direct.md), set $L=\log(1/\epsilon)$ and $k'=\min(k,\lceil L\rceil)$. Write $q_*$ for the heat at maximum power.

| Operating point | Required determinant degree up to constant factors |
|---|---|
| Fixed heat cap $0<q<q_*$ | $k'L(1/(L\sqrt\epsilon))^{1/k'}$ |
| Maximum power, $q\ge q_*$ | $k'L\exp(L/(4k'))$ |
| Moving cap where the best step misses ideal power by exactly $\epsilon$ | $k'L\exp(L/(4k'))(\log L)^{1/(2k')}$ |

At one location the first two rows give loss orders $d^{-2}$ and $d^{-4}(\log d)^4$ at degree $d$. The first row applies also to the normalized [causal four-port switch](../2026-12-19-delay/README.md) with loss measured in its power coefficient. The lower bounds for direct engines allow a heat cap. The upper bounds impose exact heat through $q_*$. Peak proper delay of order $1/\sqrt\epsilon$ is attained simultaneously in all three rows.

## Why a small improvement over a step can cost more

Just below maximum power, the best step from the crossing to infinity has a power penalty $\Delta$ smaller than every fixed power of $q_*-q$. Yet when $\Delta=\epsilon$ there is no room left to smooth that step. Reflecting in the remote upper tail recovers some power, but a passive filter must keep reflection tiny across a growing range of distances inside the window.

The [moving-cap argument](escape-location.md) covers all simultaneous limits $q\uparrow q_*$ and $\epsilon\downarrow0$. Near $\Delta=\epsilon$ the extra factor relative to maximum power is
$$
 \left[\max\{(\log L)^{-2},1-\Delta/\epsilon\}\right]^{-1/(4k')}.
$$
For some approaches from below, using the smallest degree order forces extra peak delay. Increasing degree permits the original delay order. The proof extends the [repeated resonance argument](../2026-12-19-locations/README.md) using vertical attenuation tests at moving scales, a disk estimate across the real axis, and a positive kernel with extra suppression on dyadic ranges of distances.

## Reproduction and scope

Run with assertions enabled under Python 3.11 or later.

~~~sh
python3 -B check-direct-location.py
python3 -B check-escape.py
python3 paper.py
pdflatex brief.tex
~~~

The [allocation check](check-direct-location.py) uses exact rational logarithms of the trial scales and tests [3,300 cases](check-direct-location.txt). The [moving-edge check](check-escape.py) uses mpmath 1.3.0 to compare the optimal support, step and upper-tail loss at [five prices](check-escape.txt). It is numerical. Neither script certifies the analytic bounds. The paper build requires Pandoc and pdfLaTeX.

These are order estimates. They give no finite manufacturing tolerance, stability under splitting a repeated resonance, or explicit sharp constant. The switch delay uses its normalized coordinate. Direct delay uses the fixed-temperature dimensionless energy. No time-varying drive or floating reservoirs enter the direct theorem. AI-assisted research for independent review.
