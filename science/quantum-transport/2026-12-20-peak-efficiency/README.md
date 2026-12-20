# Efficiency at an engine's own maximum power

[Plain-language brief](brief.pdf) · [Complete paper](paper.pdf) · [Earlier work and numerical table](comparison.md) · [Fermi proof](efficiency.md) · [All statistics](statistics.md)

**Proposed sharp theorem.** Choose a fixed elastic two-terminal spectrum. Vary the hot and cold chemical potentials independently to maximize electrical power, then measure efficiency there. For every temperature ratio the single sharp energy level sets the **Fermi efficiency ceiling**. This holds even for a positive stationary point that is only a local maximum or a saddle. Equality requires a single line. The proof allows arbitrary nonnegative spectra satisfying the stated integrability conditions, including energies that produce reverse current.

With Bose occupations and both chemical potentials below the spectrum, the exact supremum is the **Curzon–Ahlborn value** $1-\sqrt{T_C/T_H}$. It is strict at every interior positive stationary point. Luo, Liu and Qiu suggested this limit from rectangular filters in [Eqs. (7)–(8)](https://arxiv.org/abs/1602.08630). The proof here covers arbitrary fixed spectra and establishes sharpness. It also gives the strict ordering Bose below classical below Fermi, continuously through the interpolating occupation family.

At $T_H=2,\ T_C=1$, Carnot efficiency is 50%. The three peak-power ceilings are approximately **29.2893%, 29.5308% and 29.6331%** respectively. Approaching them with bounded transmission can mean vanishing peak power. They concern the maximum on each fixed device. Optimizing power across all possible devices with a heat or efficiency constraint asks a different question.

## What happens at finite peak power

* With a one-channel Fermi transmission between zero and one, a single full interval uniquely maximizes efficiency for [sufficiently small peak power](efficiency-power.md) and [power near the largest possible](efficiency-step.md), up to symmetry and null sets. At the low end the loss is quadratic. Near the step optimum the gain over the step has order $\delta\log(1/\delta)$ for a peak power reduction $\delta$.
* In [linear response](linear.md) the Fermi interval wins for **every** positive peak power. The normalized efficiency decreases from one half of Carnot in the zero-power limit. The same conclusion holds [throughout a neighborhood of equal temperatures](linear-lift.md), uniformly in power. The intermediate frontier at large temperature differences remains open here.
* In the below-support [Bose comparison](bose-power.md) the small-power loss is linear. The [entire frontier](bose-full.md) is strictly decreasing and unattained at every positive power below the largest one. A second interval of vanishing width imposes a cold-potential restriction while contributing negligible current. This conclusion depends on the prescribed domain of potentials.

These results assume that both potential controls leave the spectrum unchanged and that the same transmitted particles carry the heat. They do not incorporate bias-dependent level shifts, other heat carriers or interacting probes.

## Checking the work

The [integer interval test](limits.py) verifies 56 efficiency values at eight ratios, rounded to 12 decimal places. See [output](limits.txt). The inequalities for all spectra are analytic. An independent audit should check the hot tangent for large temperature differences, the harmonic-mean comparison in linear response and the passage to a maximum with a disappearing Bose interval, especially the strict sign in Section 5 of the last chapter.

Use Python 3.11+, the adjacent [arithmetic library](../2026-12-20-optimal-bias/frontier.py), Pandoc and pdfLaTeX. Run here.

~~~sh
python3 -B limits.py | diff -u limits.txt -
python3 -B paper.py
pdflatex -halt-on-error brief.tex
~~~

AI-assisted research draft for independent review. No priority claim.
