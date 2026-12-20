# Oscillation under a constant voltage

[One-page waveform](brief.pdf) · [Paper](paper.pdf) · [Six-band proof](hopf.md) · [Certified cycle](annulus.md) · [Four-pole proof](two.md) · [Phase measurement](readout.md) · [Fourier check](harmonic.md) · [Simulated cycle](period.csv)

**Proposed computer-assisted theorem.** One floating Fermi probe cannot sustain a nonconstant periodic orbit under fixed lead conditions. **Two suffice.** A time-independent, passive, reciprocal four-port with one mode at each terminal can have a locally attracting periodic orbit. The current, temperatures and chemical potentials oscillate without any time-dependent input. Both basic examples consume electrical power.

A floating probe here is a finite reservoir with instantaneous Fermi equilibration and flat unit density of states. Its particle and energy inventories evolve according to the two net fluxes. This differs from imposing zero current instantaneously. A steady solution of the balance equations can be unstable and close to a stable cycle. The stationary problem alone then misses what a time-resolved measurement sees.

## Two independent constructions

* **Finite bands.** Put both leads at temperature 2, their potentials at $\pm M$, and use the six specified swap intervals in [the reciprocal path](hopf.md). The equilibrium undergoes a supercritical Hopf bifurcation as $M$ increases through $6.0007555343\ldots$ (enclosed to $10^{-8}$). A stable oscillation exists for every sufficiently small positive detuning. At $M=6.01$ a [numerical return calculation](orbit.txt) gives period 52,385.55 in the original model units. Its sampled peak-to-peak current is about 24.7% of the mean magnitude. An [independent full-cycle proof](annulus.md) certifies this specific voltage.
* **Four simple poles.** For distinct lead temperatures and sufficiently separated lead potentials, the [asymmetric construction](two.md) has an attracting cycle even with arbitrarily weak transmission at every energy. The auxiliary point problem has a Hopf crossing in $(1.09900052968,1.09900052969)$ in its weight parameter. Hyperbolicity lets us replace the points by finite reciprocal devices. Simultaneous noiseless readings of both lead currents [determine the phase](readout.md) on the selected small cycles. There is no lower guarantee on physical signal strength or speed.
* **Power accounting.** The four-pole oscillator draws power. An added direct energy-selective channel can pay for this draw or tune average output to zero. This fifth pole supplies a separate contribution to generation. The two instantaneous work conventions differ during charging. Their means agree over one full cycle.

## Direct check at a fixed bias

At $M=6.01$ a trapping annulus, positive angular velocity and contraction in both transverse directions prove stable cycling. The [integer calculation](annulus.txt) gives a ratio of maximum to minimum current magnitude between 1.28065 and 1.28070, with current negative throughout. A [finer replay](stress.txt) bounds the period between 52,376.9 and 52,394.2 in the original model time. The proof is local to the verified region. Other attractors may coexist.

For a physical test, calibrate the energy windows, temperatures, storage and flux law. Hold the voltage fixed and perturb the state within the attraction region. A sustained cycle should recover up to phase. A calibrated period or current range disjoint from the bounds would falsify the combined assumptions. The time units require a separate physical calibration. Delayed thermalization, finite bandwidth, noise or loading can change the result.

## Scope and prior work

[Shastry and Stafford, Theorems 2–3](https://arxiv.org/abs/1603.00096) study existence and uniqueness of a stationary reading for one probe. Earlier proposals for thermoelectric oscillation include [Alicki's plasma model](https://arxiv.org/abs/1506.00094) and [Marchegiani et al., equations (3)–(6)](https://arxiv.org/abs/1607.02850), with a Josephson phase and coupled circuits. [Mayrhofer et al., Section IV](https://arxiv.org/abs/2010.06853) identify stochastic cycles of capacitively coupled quantum dots. Here the oscillation is a deterministic attracting orbit of particle and energy inventories with static reciprocal scattering. The proposed contributions concern that model and the number of floating probes it needs. This is an AI-assisted research draft for independent review. No priority or experimental claim is made.

## Reproduce

Use Python 3.11 or later, NumPy, SciPy, a C++17 compiler with signed 128-bit integers and arithmetic right shift, and the neighboring [integer arithmetic module](../2026-12-19-nine-poles/exact.py). Enable assertions. The numerical solvers generate the plot and a scratch guide file. The interval tests run independently of the numerical error estimates.

~~~sh
export OPENBLAS_NUM_THREADS=1
for p in bands hopf orbit two harmonic readout plot annulus; do python3 -B "$p.py" || exit 1; done
g++ -std=c++17 -O3 -fsanitize=undefined -fno-sanitize-recover=all annulus.cpp -o ann
./ann < annulus.dat
~~~

See the [enclosure](annulus.md) for the finer build. Compare the [path](bands.txt), [thin limit](hopf.txt), [numerical orbit](orbit.txt), [four-pole](two.txt), [Fourier](harmonic.txt) and [phase](readout.txt) logs. Floating-point diagnostics may vary in the last digits. To rebuild the paper and brief with Pandoc, pdfLaTeX and TikZ after generating the curves, run

~~~sh
python3 -B paper.py
pdflatex -halt-on-error brief.tex
~~~
