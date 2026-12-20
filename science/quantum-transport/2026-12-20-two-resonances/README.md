# Passive oscillation with two resonances

[One-page brief](brief.pdf) · [Paper](paper.pdf) · [Point contacts](three.md) · [Two-pole construction](two-poles.md)

**Proposed proof.** Fix any two different positive-temperature lead states. A time-independent, reciprocal, lossless four-port with one channel per terminal, two floating Fermi reservoirs and two simple determinant poles can have a locally attracting periodic solution with nonconstant lead current and a separate unstable equilibrium. The static term can be as close to reflection as desired. Use the [instantaneous flat-density model](../2026-12-20-thermal-cycle/fixed-two.md).

* For unequal temperatures both probes can stay strictly between them, with hot heat positive. At nonzero voltage either sign of mean power is possible by design.
* At equal temperatures a voltage difference supplies work. At equal potentials electrical power is zero.
* The design depends on the leads. A fixed connected device [settles near common equilibrium](../2026-12-20-thermal-cycle/README.md).

With contacts at just two isolated energies the steady harmonic occupations determine two reference logits per probe. An affine function fits both, even with an unphysical slope. It gives a strict Lyapunov function that precludes cycles at any finite probe count. [Three sites suffice](three.md), leading to eight swap intervals or three simple poles with reflecting background. One probe alone [cannot oscillate](../2026-12-20-thermal-cycle/fixed-two.md).

A resonance is spread over energy. The [second construction](two-poles.md) uses interference between a constant amplitude and a distant resonance. Near the thermal energies this leaves a quadratic transmission profile in addition to the two narrow lines. The scaled feedback undergoes a supercritical Hopf bifurcation. Independent review should challenge the first-derivative tail estimates after magnifying the time scale in Chapter 2, Section 5.

The [earlier four-pole result](../2026-12-20-thermal-cycle/README.md) also permits zero direct lead transmission. Here the two-pole theorem allows a lead-to-probe background. With that background zero, [one pole forces convergence](../2026-12-20-equal/minimum.md). The minimum degree with arbitrary background and the two-pole question with vanishing lead background remain open here.

## Evidence and limits

The checks compare cubic formulas with eigenvector projections and shoot periodic solutions in the reduced equations. At 1% above the tested crossing in the second limit, the period is about 8.198 in scaled units and the larger transverse multiplier has magnitude about 0.881. A 70-digit test samples seven central energies and offsets around both lines for each of three separations. See [first output](three.txt) and [second output](two_poles.txt).

The existence proof uses persistence of hyperbolic orbits. The tests do not enclose a finite circuit's cycle. Physical widths and frequencies can be extraordinarily small. No minimum usable signal, speed or power is claimed. A separate [finite band example](../2026-12-20-oscillation/README.md) has quantitative orbit bounds.

Use Python 3.11+, NumPy, SciPy, mpmath, Pandoc and pdfLaTeX in this directory.

~~~sh
export OPENBLAS_NUM_THREADS=1
python3 -B three.py | diff -u three.txt -
python3 -B two_poles.py | diff -u two_poles.txt -
python3 -B paper.py
pdflatex -halt-on-error brief.tex
~~~

AI-assisted research draft for independent review.
