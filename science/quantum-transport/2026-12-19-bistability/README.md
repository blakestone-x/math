# One fixed circuit can consume or generate power

**Proposed computer-assisted counterexample to joint uniqueness.** A single active floating Fermi probe has at most one solution. Two coupled probes can have at least three, including two locally attracting solutions. With the **same** passive reciprocal scattering matrix, temperatures, voltages and one mode per terminal, settling into different states can reverse the sign of electrical output.

[One-page comparison](brief.pdf) · [Paper](paper.pdf) · [Prior work and scope](scope.md) · [Finite bands](roots.md) · [Smooth examples](rational.md) · [Six-pole sign reversal](split6.md)

Each probe must have zero net particle and energy currents. Both its temperature and chemical potential float. Each can change what reaches the other. The examples with opposite power signs place both temperatures and both potentials strictly inside the respective lead ranges. Stability here means local exponential attraction under an instantaneous equilibrium model with unit flat reservoir densities of states.

## Same settings, different outcomes

Use $k_B=h=1$. The table gives **actual** power in model units, rounded. Each row compares two stable states within a single device. The lead conditions differ across rows.

| Design | Hot $(T,\mu)$ | Cold $(T,\mu)$ | First state | Second state |
|---|---|---|---:|---:|
| Disjoint bands, $D=19523000$ | $(2,3)$ | $(1,11)$ | $-6.70\cdot10^{-8}$ | $6.96\cdot10^{-8}$ |
| Seven simple poles | $(2,3)$ | $(1,11)$ | $-6.56\cdot10^{-12}$ | $6.89\cdot10^{-12}$ |
| Six simple poles, $d=1$ | $(2.2,11.11)$ | $(0.1,0.737)$ | $-6.63\cdot10^{-11}$ | $1.96\cdot10^{-11}$ |

In the last row the two hot heats are about $7.07\cdot10^{-10}$ and $7.98\cdot10^{-10}$. The generating state converts about 2.45% to electrical power. Adjusting one splitting ratio also gives two positive outputs with an arbitrarily large ratio as one tends to zero. The outputs are small, linewidths narrow and relaxation times long. No comparison at equal heat or commercial advantage follows.

Bistability also occurs for a pure temperature gradient or a pure voltage bias. The intervals occupied by all regular roots are not classified. A convergence proof for a particular [optimized device](../2026-12-19-stability/README.md) still holds under its own conditions. This result does not contradict the uniqueness of a one-probe measurement or of probes that adjust a single quantity under the hypotheses of the [earlier theorems](scope.md).

## Replay

Use Python 3.11 or later with assertions enabled. Keep the adjacent [residue arithmetic](../2026-12-19-nine-poles/exact.py). The four interval proofs require only the standard library. Run in this directory.

~~~sh
python3 -B roots.py
python3 -B rational.py
python3 -B split6.py
python3 -B splitter.py
~~~

Compare the logs for [nine finite-band equilibria](roots.txt), [six smooth equilibria](rational.txt), [six further smooth equilibria](split6.txt) and [three limiting states](splitter.txt). Each local proof uses a contraction and a spectral sign check at the enclosed solution. The spectral signs are for the **negative** of the scaled dynamic linearization.

The two optional real-axis calculations use NumPy and SciPy. They solve the balances by direct quadrature and do not use the pole residues. Compare [the first numerical check](mesh.txt) and [the second](split6_mesh.txt). Rebuild the PDFs with Pandoc and pdfLaTeX.

~~~sh
OPENBLAS_NUM_THREADS=1 python3 -B mesh.py
OPENBLAS_NUM_THREADS=1 python3 -B split6_mesh.py
python3 -B paper.py
pdflatex -halt-on-error brief.tex
~~~

A practical falsification test would hold all lead conditions fixed and prepare the two probes separately near each of the predicted states. Measure both equilibria and the sign of the current after settling. Establish the validity of the instantaneous thermalization and storage assumptions independently. A microwave spectrum alone cannot test state selection. The next theoretical question is whether the number of locally attracting states can grow with only two probes.

AI-assisted research draft for independent review. No claim of experimental confirmation, priority or formal verification.
