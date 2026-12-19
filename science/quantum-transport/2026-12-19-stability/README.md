# One global equilibrium for the optimal two-probe engine

**19 December 2026 · Proposed computer-assisted theorem**

[One-page brief](brief.pdf) · [Paper](steady.md) ([PDF](steady.pdf)) · [Exact verification](check.py) · [Optimal device](../2026-12-19-two-probe-optimum/README.md)

Freeze the bias and all eight routing changes of the optimal reciprocal two-probe heat engine. Allow both probes any real potentials and positive temperatures. **The four balance equations have just one solution**, even when no heat or power constraint is imposed. The optimal state is also globally exponentially attracting under an instantaneous storage model with densities of states bounded above and bounded away from zero on the entire real line.

Each terminal has one mode. The lead temperatures are 2 and 1, and the bias is $v\simeq1.5140691998$ in units with $k_B=h=1$. The shifted potential is $\nu=\mu-2v$. The fixed routing selects the following steady state.

| Probe | Shifted potential | Temperature |
|---|---:|---:|
| A | $-1.37206086$ | $1.14842748$ |
| B | $-3.13830167$ | $1.89466197$ |

![Four numerical starts converging to the same probe temperatures, with relative storage decreasing](startups.png)

In these [numerical starts](startups.pdf) the individual temperatures can overshoot while the thermodynamic divergence decreases. The last panel shows the divergence divided by its starting value. The proof handles every initial temperature above zero and every finite initial potential, independently of the simulations.

## Method

Subtract the known stationary currents. A probe's external contact always damps its own deviation, while a swap between probes can contribute with either sign. At each energy charge any adverse swap to the probe with the larger absolute change in logit. The resulting inequalities involve only that probe. The [integer calculation](check.log) certifies the external dissipation margin on 503 boxes, including all unbounded directions.

With probe densities of states between $m>0$ and $M<\infty$, the storage divergence decays at least as fast as $\exp(-10^{-6}t/M)$. The rate bound is conservative. The paper also rules out freezing in finite time. Static uniqueness needs no storage assumption. The dynamic conclusion assumes instantaneous currents, fixed spectra and local equilibrium within the probes. It does not address microscopic transients or delays.

## Checks

Use Python 3.11 or later, assertions enabled, and the sibling [local root](../2026-12-19-local/root.txt). The proof takes the original root enclosure and exact balance as inputs. See the [local replay guide](../2026-12-19-local/README.md) for those checks. The only new proof command needs the standard library.

~~~sh
python3 -B check.py
~~~

For optional simulations use NumPy, SciPy and Matplotlib. The [startup script](startups.py) integrates the inventory dynamics for constant densities equal to one, checking the current formulas by independent quadrature at four times in each run. The [log](startups.log) records the differences. The following commands also rebuild the paper with Pandoc and pdfLaTeX.

~~~sh
OPENBLAS_NUM_THREADS=1 python3 -B startups.py --figure
pandoc steady.md --pdf-engine=pdflatex -o steady.pdf
pdflatex brief.tex
~~~

This is an AI-assisted research proposal for independent review.
