# How many growing modes can a floating thermometer have?

[Plain-language brief](brief.pdf) · [Complete paper](paper.pdf) · [Counting theorem](count.md) · [Arbitrary passive loading](passive-count.md) · [Reciprocal case](real.md)

**20 December 2026 · Proposed analytic results and two numerical checks**

A reservoir with prescribed temperature and potential histories can satisfy the Clausius inequality over every period while its linearized floating-probe equation admits a growing exponential. Under the conditions below, varying the passive filter in the sign test forces the temperature response responsible for that growth. The distinction matters when using a coherently driven source as a model of a floating thermometer.

## An exact count

At common equilibrium take $n$ floating reservoirs with any positive finite channel counts. Each must be connected to a fixed lead, possibly through other reservoirs. Use a time-independent rational inner scattering matrix, independent coherent sources with a common thermal clock prescription, and instantaneous local particle and energy currents.

* The [linearized system](count.md) has **exactly $n$ characteristic roots in the open right half-plane**, counted with multiplicity. This is a network total. A single mode of growth can move many reservoirs.
* The [same count](passive-count.md) holds with **any analytic passive admittance** in the specified conjugate variables. No rationality, high-frequency expansion, positive lower bound or boundary continuity of this load is needed. Every nonzero fixed thermal input measured along the same direction detects at least one growing pole. The incident source and measurement assumptions remain essential.
* With [reciprocal amplitudes and ordinary storage](real.md), all the growing roots are real. Increasing all storage densities increases each ordered growth rate strictly. In a directed ring, all but one or two can be complex. An [independent polynomial check](rings.py) gives the counts for [sizes 3 through 40](rings.txt).
* For a single probe the unique growing root is simple and real for a real passive law. This conclusion holds even at unequal fixed lead states if the probe is at equilibrium. For several probes away from common equilibrium we give a separate [large-density theorem](multigrowth.md) with different hypotheses.

These results concern a particular source and feedback law. They do not imply that passive materials generically destabilize a physical thermometer.

## Which tests determine the response?

Use exact static Fermi occupation, independent incident channels and local particle and energy fluxes. At unit temperature, zero potential and ordinary frequency $q>0$, let $m,b$ be the complex potential and temperature amplitudes. With chemical phase covariance the forced first variation from energy $y-q/2$ to $y+q/2$ is
$$
            (m+yb)\frac{F(y-q/2)-F(y+q/2)}q,
                \qquad F(x)=\frac1{1+e^x}.
$$

| Question | Result |
|---|---|
| Can a causal source meet the periodic sign requirement? | [The thermal clock](thermal_clock.md) does, including a version with finite coherence and a changed static spectrum. |
| What fixes the two incident moments? | [Delay and resonance tests](source_obstruction.md) force the temperature-to-energy gain $\pi^2/3+q^2/12$ in the Fermi case. |
| What fixes the entire harmonic? | [General phase tests](source_rigidity.md) characterize the response even before specifying the chemical law. Under the chemical law, [two resonances suffice](two-poles.md). |
| Can one resonance miss a defect? | [A complex example](one-pole-gap.md) passes all one-pole tests at one frequency. [Amplitude regularity and Pauli positivity](pauli.md) can exclude such defects. |
| How does the probe react? | [One probe](thermal_clock.md) admits a growing real mode at every finite positive density. [Passive storage](passive.md) cannot remove it under the stated admittance conditions. [Several probes](multigrowth.md) admit growth at sufficiently high density. |

When the coupled causal response is analytic in the open right half-plane and continuous to the tested harmonics, exact sign tests on an open frequency interval suffice for the [continuation argument](source_rigidity.md). The filter centers and widths can vary across tests. The argument does not give an error bound for noisy data or for finite sampling.

## Concrete challenges

- [One fixed filter](finite-test.md) gives opposite quadratic signs for two preparations with identical static Fermi spectra. Exact interval bounds separate $-0.06655$ from $+0.10095$.
- [One resonant channel](exact.md) gives exactly one positive real root with ordinary flat storage. In the finite-coherence version its rate grows inversely with the coherence duration in the short-duration limit. A separate example with passive cross coupling brackets a real rate between $8\pi^2$ and $12\pi^2$.

Run the [checker](finite_test.py) in this directory with Python 3.11 or newer, standard library and assertions enabled. Compare with [expected results](finite_test.txt).

~~~sh
python3 -B finite_test.py | diff -u finite_test.txt -
python3 -B rings.py | diff -u rings.txt -
python3 -B paper.py
pdflatex -halt-on-error brief.tex
~~~

The interval certificate tests the two explicit examples. Document builds use Pandoc and pdfLaTeX. The general proofs are analytic. The [prior-work note](thermal-prior.md) identifies published and preprint formulas for externally driven heat pulses. Our claims concern what the sign tests imply and how the source law interacts with feedback.

The analysis uses an unbounded energy continuum, instantaneous local flux measurement and ideal histories. It does not include an experimental cutoff or all costs of preparing the incident state. Growth is a feature of the linearized feedback equation. Nonlinear well-posedness and the stability of actual thermal reservoirs are separate questions. These AI-assisted proposals have not been peer reviewed.
