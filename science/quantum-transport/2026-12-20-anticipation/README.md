# A thermometer that responds before the voltage pulse

[Plain-language brief](brief.pdf) · [Paper](paper.pdf) · [Nonlinear proof](nonlinear.md) · [Pulse bounds](pulse.md) · [Finite test](test.md)

**Proposed nonlinear theorem.** A model of a floating thermometer can pass a periodic entropy test and still fail a causal response check. Connect one floating channel to a fixed-temperature lead by a perfect swap. Start from their common equilibrium and apply any nonzero smooth voltage pulse of compact support to the lead.

* Require a solution on the entire time axis with temperature bounded above and bounded away from zero. There is exactly one. Its temperature rises above the lead temperature **before the pulse starts**, however small the pulse.
* Require an undisturbed equilibrium past. The model then cools the thermometer below the lead temperature and eventually toward zero. For weak pulses the time to reach a fixed lower temperature grows logarithmically in inverse amplitude.

This is a contradiction between desired properties of the feedback model. It has no implication that future voltages can be measured in the laboratory.

## What produces the two answers?

The [coherent source](../2026-12-20-response/thermal_clock.md) includes a Schwarzian derivative in the energy flux. It was derived for externally driven sources in [earlier work](../2026-12-20-response/thermal-prior.md). Combining that flux with instantaneous feedback makes the temperature equation second order. Setting potential and temperature alone leaves the initial temperature derivative undetermined.

For one floating reservoir, arbitrary constant unitary routing to fixed-temperature leads and bounded smooth voltages, exactly one choice of initial derivative keeps the future temperature confined. A larger derivative gives finite-time divergence proportional to the inverse square root of time remaining. A smaller one gives cooling toward zero. The choice of the exceptional derivative depends on future inputs. This gives a nonlinear version of the [growing-mode obstruction](../2026-12-20-response/count.md) in a specific circuit.

## A falsifiable calculation

For the [specified smooth pulse class](test.md) the confined solution already exceeds 1.00429 at time $-1/4$ in scaled units. At time 5 after a start from exact equilibrium the temperature must be below 0.491. The confined branch is still above one. A solution between 0.51 and 0.98 at that time with certified error at most 0.01 would contradict both predictions under the stated assumptions.

[Exact rational estimates](margins.py) enclose the comparison bounds. Use Python 3 with assertions enabled, Pandoc and pdfLaTeX.

~~~sh
python3 -B margins.py | diff -u margins.txt -
python3 -B paper.py
pdflatex -halt-on-error brief.tex
~~~

Challenge the driving term by independently subtracting the chemical work from the local energy current. Check the direction of the backward comparison when proving that an everywhere confined trajectory is unique. The four [numerical bounds](margins.txt) test constants, leaving these steps analytic.

The model uses an unbounded spectral range, instantaneous local fluxes and deterministic flat storage. The illustrative test at 50 mK would have a time unit of about 24 ps and equilibrium heat capacity of only one twelfth of Boltzmann's constant. A finite bandwidth or a different detector law can change the equations. The highest priority is to find a physically consistent replacement for this feedback rule.

AI-assisted research draft for independent review.
