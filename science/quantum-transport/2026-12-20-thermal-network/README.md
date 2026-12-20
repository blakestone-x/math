# Existence and anticipation in a thermal feedback network

[One-page brief](brief.pdf) · [Paper](paper.pdf) · [Quantitative two-probe test](ring-test.md)

**Proposed model diagnosis.** When does the [coherent-source model](../2026-12-20-response/README.md) with instantaneous local fluxes admit a response that stays within positive temperature limits? Can a rule based on past data select such a response?

Use any constant unitary matrix, including directional scattering, fixed positive lead temperatures, positive flat probe storage densities and finitely many channels. Every probe must be connected to a lead. A confined trajectory has bounded potentials and temperatures bounded above and away from zero.

* [Existence](network.md) holds on a line or half-line for bounded smooth voltages. On a half-line the initial potentials and positive temperatures can be arbitrary. One chooses the initial temperature derivatives. Periodic forcing admits a response of the same period. Every confined future at constant voltages converges exponentially to the equilibrium.
* [Sharp input condition](network-rms.md) in the extended equations. Confinement is possible exactly when the mean square of the voltage on each active lead is bounded over all unit time windows. Brief arbitrarily high pulses can satisfy this condition.
* [Selection](network-branch.md) is unique near any constant drive, with nearby initial data if prescribed. Starting in equilibrium before a nonzero voltage pulse from equal lead potentials instead cools each affected probe toward zero exponentially. This holds even for unequal lead temperatures. Every confined solution departs from equilibrium before the pulse.
* [Signs on rings](ring-pulse.md) can alternate between neighboring probes. For odd directed rings of at least three probes, the unique confined response can switch sign relative to equilibrium infinitely often at every site as time runs back into the past. The chapter includes a second dissipation argument near common equilibrium.
* [Finite example](ring-test.md) at scaled time −3 for a reciprocal pair. With amplitude parameter 0.1, one temperature exceeds one and the other falls below it, each by more than $4.8\times10^{-9}$, before the pulse.

These predictions diagnose the combination of an unbounded continuum, coherent incoming states and instantaneous feedback. They give no evidence for physical signals preceding a drive. The [single-probe result](../2026-12-20-anticipation/README.md) gives a larger quantitative example and arbitrary-drive uniqueness with one probe. Uniqueness far from steady operation for coupled probes remains open here.

## Replay and review

Use Python 3.11+, Pandoc and pdfLaTeX in this directory.

~~~sh
python3 -B ring_check.py | diff -u ring_check.txt -
python3 -B paper.py
pdflatex -halt-on-error brief.tex
~~~

The [rational checker](ring_check.py) verifies numerical inequalities in the finite example. It does not integrate the equation. See [output](ring_check.txt). Independent review should focus on exclusion of vanishing temperatures by the cutoff argument in Section 3 of the network proof, and on decay of the nonlinear remainder before the pulse. The existence and selection arguments are analytic.

AI-assisted research draft for independent review.
