# Calibration limits for a thermoelectric switch

**19 December 2026 · Proposed analytic results and rational certificates**

[One-page brief](brief.pdf) · [Paper](paper.pdf) · [Power theorem](resolution.md) · [Sample cost](samples.md) · [Energy bins](blur.md) · [Uniform correction](uniform.md)

A thermoelectric switch routes electrons between a hot lead, a cold lead and two floating Fermi probes. If the entire energy filter shifts unpredictably, how much power can the switch guarantee? A bound on the root mean square (RMS) displacement can leave room for rare excursions that generate entropy with little useful current.

![Leading power relative to an ideal direct channel at four and six determinant poles, comparing fixed noise shape and a worst case over all centered laws](resolution.png)

For $T_H=2$, $T_C=1$, zero systematic offset and relative Carnot deficit $\delta$, the RMS displacement limit is $S_0 T_H\delta/(1-\delta)$. At the marked $S_0=0.50$, a six-pole switch with a fixed standardized noise shape reaches about 1.70 times the ideal direct power coefficient. With only the RMS bound, the six-pole guarantee falls to just over 1.05 times direct, while a four-pole switch falls below 0.81. The comparison uses one mode per terminal and counts poles of the scattering determinant with multiplicity.

## What the calibration specification changes

The [exact limiting power](resolution.md) is the ideal two-pair coefficient multiplied by two factors. The first is the [elliptic optimum](../2026-12-19-elliptic/optimum.md) at the given pole count. The second depends on the displacement uncertainty and the chosen bias. The same nominal filter shape remains optimal after shifting its center and scaling its width.

* **Fixed shape.** If the standardized jitter law is fixed as the deficit shrinks, the variance gives its entire leading penalty. At zero systematic offset a positive coefficient is achievable at every finite $S_0$ with at least four poles.
* **RMS only.** A guarantee over all centered laws within the RMS bound allows different laws at different deficits. For the temperatures above, the critical $S_0$ lies between 0.67991394 and 0.67991395. At and above that threshold the guaranteed coefficient vanishes, even for an arbitrary measurable switch.
* **A measured restriction on outliers.** If at most 1% of the variance budget can come from displacements beyond a fixed multiple of the RMS limit, the critical $S_0$ lies between 2.26587003 and 2.26587004. The multiple must be at least one and remain fixed as the deficit changes.

These are near-Carnot coefficients. The deficit limit comes first at fixed determinant budget and scaled tolerances. The switch is reciprocal and lossless. Its nominal scattering matrix is rational, unitary on the real axis, analytic and contractive above it. The shift acts on every resonance together. Each shift preserves the nominal pole count. The stationary average of the elastic probabilities need not be rational. The probes balance against this average. Independent errors of individual resonances, inelastic modulation and finite probe relaxation require separate analysis.

## Detecting the adverse displacements

The [sampling theorem](samples.md) studies independent, exact observations of displacement. It specifies a screen that must pass every centered law in a bounded reference class with certainty. The leading sample count needed to detect a prescribed excess entropy penalty is proportional to $\delta^{-2}$. At $\delta=0.001$, one explicitly specified screen with a 5% maximum miss probability requires **more than 412 million and at most 415 million samples**. The bound depends on the test specification. A separate calculation allows statistical errors on both sides.

## Measuring the filter width

A finite energy bin changes the observed half-transmission width even if the device is stationary. The [bin analysis](blur.md) and [uniform refinement](uniform.md) build on the [real-axis geometry](../2026-12-19-geometry/roots.md). Write $s=\pi\sqrt{n/2}$ for scalar order $n$, $\kappa\sim16e^{-s}$ for the edge scale and $R_n$ for the elliptic optimum. The inward shift of the positive half-transmission point divided by $1-R_n$ tends to $4/3$ for a point measurement, $2/3$ for a bin spanning $\sqrt{s}$ edge scales and $1$ for a fixed normalized half-width strictly between zero and one.

![Numerical bin averages of the order 20 polynomial profile compared with the limiting curve and its finite-order correction](width.png)

These are numerical measurements of mathematical profiles. No hardware has been tested. This AI-assisted research draft relies on the earlier [rational switch transfer](../2026-12-19-resonances/sharp-order.md) and elliptic analysis. Independent review of the tails, order of limits and width asymptotics is welcome.

## Reproduction

Run in this folder with Python 3.11 or later and assertions enabled. The two exact checks use only the standard library and existing interval routines in the sibling [matched-heat](../2026-12-19-matched-heat/README.md) and [elliptic](../2026-12-19-elliptic/README.md) folders.

~~~sh
python3 -B calibrate.py
python3 -B screen.py
~~~

The [calibration intervals](calibrate.txt) cover the two critical tolerances above, the four- and six-pole power ratios and ten direct parity thresholds. The [screening checks](screen.txt) include the calibration checks and enclose the finite sample requirement. Neither certificate depends on floating-point quadrature.

The following numerical checks require NumPy and SciPy. The bin tests use the sibling [cubic certificate data](../2026-12-19-cubic/README.md).

~~~sh
python3 -B tradeoff.py
python3 -B blur_check.py
python3 -B oscillation.py
python3 -B moment.py
python3 -B broad.py
~~~

The [transport replay](tradeoff.txt) solves the balance equations numerically on two grids. The [width replay](blur_check.txt) tests the correction on polynomial designs. The [oscillation](oscillation.txt), [moment](moment.txt) and [broad-bin](broad.txt) comparisons test asymptotic predictions. Some converge slowly at the available orders. These diagnostics do not enter the proofs.

Run `python3 -B figure.py` with Matplotlib, NumPy and SciPy to regenerate all three figures. Run `python3 -B paper.py` with Pandoc and pdfLaTeX to rebuild both PDFs from the figures, the [opening](opening.md), the four manuscripts and the [brief source](brief.tex).
