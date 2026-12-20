# Universal local dynamics from passive Fermi reservoirs

[One-page brief](brief.pdf) · [Paper](paper.pdf) · [General theorem](arbitrary.md) · [Measured observable](observer.md) · [Chaotic attractor](chaos.md)

**Proposed realization theorem.** Fix two distinct Fermi leads at positive temperatures. For any $C^1$ vector field and scalar observable on a neighborhood of a compact box, a static, reciprocal scattering device approximates both arbitrarily closely in value and first derivatives. There is one channel per terminal. The field acts on a locally invariant, normally attracting graph in the physical states of finitely many floating probes. The readout is a single particle current at a lead. Time has one positive constant scale factor and the current has an affine calibration.

**Consequence.** Heat alone at zero bias can sustain a chaotic attractor. For any integer $k\ge2$ there is a design whose successive crossings of one current threshold give a mixing return map of topological entropy $\log k$, with exactly $k^n-1$ fixed points of the $n$th return. For almost every selection of five times in any given time interval of positive length the five exact samples of that same current identify every state on the attractor. The samples need not be taken at crossings. This is injectivity. No precision or speed guarantee follows.

## What is allowed to vary?

Choose the device after the leads, box, field, observable and accuracy. At unequal temperatures all probe temperatures on the graph can lie arbitrarily close to a selected intermediate temperature, and potentials arbitrarily close to the midpoint of the lead potentials. The hot side supplies heat throughout. At nonzero voltage a designer can choose either sign of mean power for bounded motions. At zero voltage the work is zero. At equal temperatures with nonzero voltage the device consumes work.

The device can use a finite number of disjoint interval swaps without direct lead transfer. Alternatively it can have simple determinant poles and uniformly weak transmission, allowing parasitic lead transfer. The probes obey [instantaneous flat-density inventory dynamics](../2026-12-20-existence/index.md). No bias modulation or dependence of the scatterer on the probe states is used. [Fixed connected devices relax close enough to equilibrium](../2026-12-20-thermal-cycle/quiet.md). No single design spans all drives.

## Proof guide and checks

1. A [three-probe ring](ring.md) and an [interior version](interior.md) show how two fast contacts fix a logit at a selected energy while leaving a slower slope free to evolve. Although each individual transfer is reciprocal, its effect on the two slope coordinates can be very different.
2. A [signed recurrent network](universal.md) illustrates this imbalance at large bias. The [four-layer construction](arbitrary.md) approximates a polynomial in exponential coordinates for arbitrary fixed leads. Graph persistence controls the derivative and the time scale. Approximation alone would not preserve an arbitrary nonhyperbolic orbit.
3. [One additional probe](observer.md) lets a chosen scalar observable dominate the variable part of the lead current. [The hyperbolic example](chaos.md) builds a clock as an evolving state, derives the full return map and bounds the dimension of pairs of histories. Real analyticity of the physical currents gives the five-sample conclusion.
4. [Exact arithmetic](return_check.txt) checks target contraction bounds at 4,097 integers and separation of periodic histories for 42 choices of $(k,n)$. A separate [15-interval periodic example](simulation.md) gives a [waveform](waveform.pdf) and two return estimates near 0.721. This is a test of the simpler ring. The chaos theorem is analytic. We have no certified finite set of circuit parameters for its attractor.

## Context and open test

Realization of dynamics in constrained systems has a long history, including [Smale on species competition](https://doi.org/10.1007/BF00307854) and [Funahashi and Nakamura on continuous recurrent networks](https://doi.org/10.1016/S0893-6080%2805%2980125-X). The graph steps use [Fenichel's persistence theory](https://doi.org/10.1016/0022-0396%2879%2990152-9). The solenoid model is classical, see [Williams, Section 3 and Theorems B and D](https://www.numdam.org/item/PMIHES_1974__43__169_0/). Compare [Sauer, Yorke and Casdagli on embedding](https://doi.org/10.1007/BF01053745). Here the rate law, symmetric scattering, two fixed drive states and access only to an existing lead current are simultaneous constraints. The sampling argument fixes the readout and varies the times.

The hardest objection to application is the order of limits. A mathematical coordinate can be magnified from very small temperature changes and an exponentially weak signal. Remote energies, fast internal equilibration and arbitrarily small contact widths matter. The next task is to certify decoding with bounded current error and specified sample spacing. No measurement, engineering viability or priority claim is made.

## Reproduce

Run in this directory with Python 3, NumPy, SciPy and Matplotlib. Floating-point digits in the trajectory and return tests may vary. Rebuilding the papers requires Pandoc and pdfLaTeX with TikZ. The replay scripts use the stated model only.

~~~sh
export OPENBLAS_NUM_THREADS=1
python3 -B return_check.py
python3 -B oscillator.py
python3 -B section.py
python3 -B waveform.py
python3 -B paper.py
pdflatex -halt-on-error brief.tex
~~~

AI-assisted proposal for independent review.
