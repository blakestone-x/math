# Resonance budgets for reciprocal thermoelectric filters

**19 December 2026 · Proposed analytic results, exact finite inequalities and simulations**

[One-page summary](brief.pdf) · [Sharp order paper](sharp-order.pdf) · [Explicit designs](pole-budget.pdf)

The model has one mode at each external lead and one at each of two
independently balanced Fermi probes. All scattering matrices are rational,
reciprocal and lossless on the real line, analytic and contractive in the
upper half-plane. The efficiency target is at least $1-\delta$ times
Carnot. The direct reference $K_*$ is the ideal single-mode elastic
coefficient of $\delta^2$ in power.

## Main results

1. For the [switch topology](../2026-12-19-rational-filters/two-pole.md),
   the least determinant pole count needed to reach a fraction
   $1-\varepsilon$ of its ideal $2K_*$ coefficient satisfies
   $d_{\rm sw}(\varepsilon)\sim\log^2(1/\varepsilon)/\pi^2$.
   The proof counts both edges of the spectral window and constructs
   rational filters with a matching leading cost. It takes the
   small-$\delta$ limit at fixed pole budget first. The [fixed-order extension](exact-switch.md)
   shows that at every budget $d\ge4$ the normalized optimal coefficient
   equals the scalar mass-to-spread supremum $R_{\lfloor d/2\rfloor}$,
   including asymmetric profiles.
2. With unrestricted four-port routing, the corresponding cost for
   reaching a fraction $1-\varepsilon$ of $3K_*$ is between
   $(1+o(1))\log^2(1/\varepsilon)/(2\pi^2)$ and three times that
   expression. The lower bound uses the project's existing
   [outer](../2026-12-19-two-probes/outer.md) and
   [nearby-crossing](../2026-12-19-two-probes/analytic.md) proofs.
   See the last section of the [order paper](sharp-order.md).
3. A new six-stage cascade reaches **2.85261** direct coefficients
   at the same pole budget as the earlier
   [2.60237 split cascade](../2026-12-19-rational-filters/split.md).
   It reallocates the poles and adds two static mixers. Another network
   with up to 24 distinct poles reaches **2.98394**. Both use at most
   24 determinant poles, counting multiplicity. These are strict
   limiting lower bounds and leave absolute power vanishing near Carnot.

| Design | Distinct poles at most | Determinant poles at most | Lower bound in units of $K_*$ |
|---|---:|---:|---:|
| Aligned cascade | 12 | 24 | 2.85261 |
| Additive reactance, degree 3 | 15 | 15 | 2.72069 |
| Additive reactance, degree 4 | 18 | 18 | 2.90212 |
| Additive reactance, degree 5 | 21 | 21 | 2.96192 |
| Additive reactance, degree 6 | 24 | 24 | 2.98394 |
| Additive reactance, degree 7 | 27 | 27 | 2.99279 |
| Additive reactance, degree 8 | 30 | 30 | 2.99659 |

The [design paper](pole-budget.md) includes the complete scattering
laws, a matrix Hamiltonian realization and a proof that the interference
between filters permits exact balances. The cost here is a pole count.
No equivalence of physical area, control complexity or calibration burden
is presumed.

## Reproduce the evidence

Use Python 3.11 or later with assertions enabled. The certificate uses
only the standard library. The other tests need NumPy, and the network
replay and optional search also need SciPy. Tested with NumPy 2.3.5 and
SciPy 1.17.0.

~~~sh
python3 certify.py
python3 order.py
python3 bench.py
python3 -B phase_check.py
OPENBLAS_NUM_THREADS=1 python3 replay.py
~~~

* [certify.py](certify.py) uses integer and rational arithmetic with
  outward rounding on [filters.json](filters.json). It checks the full
  integrals by inversion and Bernstein subdivision, including the tails.
  It also checks the cubic cascade coefficient from its closed form
  using Machin bounds for $\pi$. These checks certify finite inequalities.
  The existence and asymptotic results still require the analytic proofs.
* [order.py](order.py) evaluates the explicit tapered family at six
  target losses with 32- and 64-point Gauss panels. These figures
  illustrate a deliberately conservative analytic bound. The numerical
  losses are diagnostics.
* [replay.py](replay.py) refits four widths by solving the two probe
  balance pairs at each setting. It forms the full complex four-port,
  checks reciprocity and unitarity, compares entropy with excess hot heat,
  and repeats the integrations at higher order. The cascade uses 20
  and 36 Gauss points per panel. The sharper degree-six filters require
  64 and 96. Geometric panels extend to $|z|=110$. The simulation
  parameters and formulas are in the script. See [recorded output](replay.txt).
  The unaligned negative control uses the aligned prediction as a
  reference only. Its deliberately missing correction leaves a leading
  entropy loss.
* [optimize.py](optimize.py) is an optional deterministic BFGS search for
  promising main-filter polynomials. It uses a transformed 512-point rule
  then adaptive quadrature. Its rounded candidates were fixed for separate
  certification. The search makes no assertion of global optimality.
* [phase_check.py](phase_check.py) independently reconstructs seven
  Hamiltonians and compares the full complex scattering amplitudes.
  It also tests a correction caught during review. Omitting the inactive
  factors to the right of the active stage breaks the exact round-trip
  identity. The corrected first term uses the entire inactive product.
* [bench.py](bench.py) computes the isolated three-stage microwave test
  below. It has neither a thermal gradient nor probe balances.

Editable manuscript sources are [brief.md](brief.md),
[sharp-order.md](sharp-order.md) and [pole-budget.md](pole-budget.md).
Rebuild with Pandoc and pdfLaTeX.

~~~sh
for name in brief sharp-order pole-budget
do
  pandoc "$name.md" --pdf-engine=pdflatex -o "$name.pdf"
done
~~~

## What the finite examples show

At $T_H=2,T_C=1,V=3$ and state separation $e=0.01$, the following
simulations use $k_B=h=1$ and $t=10^{-7}$. Power and hot heat are
in $k_B^2 T_C^2/h$. The actual deficits differ, so the comparison is
of normalized coefficients. The reference $K_*$ is optimized over bias.

| Model | Power | Hot heat | Relative Carnot deficit | $P/(K_*\delta^2)$ |
|---|---:|---:|---:|---:|
| Missing static mixers | $8.9942\,10^{-14}$ | $1.7988\,10^{-13}$ | $1.3678\,10^{-7}$ | 1.73209 |
| Aligned cascade | $8.9968\,10^{-14}$ | $1.7994\,10^{-13}$ | $1.2266\,10^{-7}$ | 2.15439 |
| Degree-six reactance | $8.9977\,10^{-14}$ | $1.7995\,10^{-13}$ | $1.1648\,10^{-7}$ | 2.38937 |

In the degree-six calculation at $t=10^{-6}$, switching from 24 to 72
points changed one normalized balance by about $1.2\,10^{-7}$. That
failed the $10^{-8}$ replay tolerance and motivated the higher-order
rule. In the documented runs the maximum replayed normalized probe
residual is below $5\,10^{-12}$. This is a binary64 computation.
The larger table of limiting lower bounds takes the separation toward
zero after the width limit and uses the maximizing bias. The finite
examples do not demonstrate those limiting ratios at measurable power.

## Cheapest falsification test

Build just the three return stages $HA,HB,AB$, with unit reflectors
and their transposed reverse paths. Map the dimensionless coordinate
$z$ to a carrier via frequency $5\,{\rm GHz}+z\,(10\,{\rm MHz})$.
Use crossing coordinates $-1,0.5,2$, signed offsets $+,+,-$ and a
common half-width $w$ of 0.04 then 0.02, corresponding to 400 then
200 kHz. Stage centers are the crossings shifted by
$\pm\sqrt3 w$. Use the static mixer matrices in [bench.py](bench.py)
at the actual widths. This reduced bench uses equal widths to isolate
the cancellation mechanism.

Measure $|S_{HA}|^2$ at the shifted $AB$ center at each width.
With alignment the predicted leakage drops from $3.0024\,10^{-6}$
to $1.7088\,10^{-7}$, a 12.45 dB decrease. Without the two mixers it
drops from $5.1962\,10^{-4}$ to $1.1994\,10^{-4}$, a 6.37 dB decrease.
Before testing, set a 9 dB threshold for the measured drop. Require
the uncertainty interval to lie above it with alignment and below
it without alignment. Treat unresolved noise floors as inconclusive.
An aligned drop confidently below threshold rejects this implementation
of the cancellation mechanism. Neither outcome establishes thermal
conversion. The test is proposed and no measurement has been made.

## Prior work and open questions

This AI-assisted work builds on Blake Stone's one-window question, the
project's [fixed-state six-band construction](../2026-12-19-six-bands/fixed.md)
and the earlier [rational cascade](../2026-12-19-rational-filters/rational-six.md).
For the elastic benchmark see R. S. Whitney,
[Phys. Rev. B 91, 115425 (2015)](https://arxiv.org/abs/1408.3348),
Eqs. (31) and (47)–(50). For tapered approximation see the
[order paper](sharp-order.md), including the relationship to Newman
and to Trefethen, Nakatsukasa and Weideman. No priority, peer review
or prototype performance claim is made.

The principal mathematical question is the exact constant for
unrestricted four-port routing. The practical question is whether
static mixing errors and broadband loss stay small over the required
range of linewidths. An experimental test of cancellation is preferable
to extrapolating commercial power from a limiting coefficient.

**Further result.** [The finite-order optimum](../2026-12-19-cubic/README.md) is unique and symmetric after normalization. Integer certificates now bound the first seven optimal switch fractions to 20 decimal places.
