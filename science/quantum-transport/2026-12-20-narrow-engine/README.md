# Two floating reservoirs are necessary and sufficient to beat steady power

[Brief](brief.pdf) · [Paper](paper.pdf) · [Sharp threshold](minimal.md) · [Circuit and comparison](narrow.md) · [Steady bound](cap.md) · [Cycle](cycle.md)

**Proposed theorem with a computer-assisted example.** A fixed passive engine with two floating Fermi reservoirs can sustain higher electrical power than **every equilibrium of the device at any voltage, polarity or heat input**. With one floating reservoir this cannot happen, even with directional scattering. These claims use the instantaneous flat-density model. They allow no persistent net charging of the floating reservoirs.

With one probe we allow arbitrary bounded transmission spectra and any finite mode counts. Even if the temperature grows indefinitely, as long as stored energy grows sublinearly the limiting power can be approached at ordinary equilibrium settings. The proof minimizes a convex integral of relative entropy over a closed half-plane and handles the infinite-temperature boundary separately.

## A larger separation with eight filters

The two-probe example uses one channel per terminal and eight fixed energy intervals. Temperatures are 2 and 1. The cycle runs at lead potentials −0.78 and −1.90000160, with no external drive. In units with $k_B=h=1$, the mean heat input is about 0.00000939641729 and mean power is about 0.00000227771654. Efficiency is **24.2403%** and the period is between 4,221,654,831 and 4,221,654,832 model units.

| Steady comparison | Power shortfall in parts per million of cycle power |
|---|---:|
| At the cycle's own lead settings | 114.1131 to 114.1133 |
| Best over all pairs of lead potentials, no heat restriction | 114.111 to 114.114 |
| Best at the same heat or under the heat cap | 114.111 to 114.367 |

The global bounds include mixtures of unstable equilibria. The same brackets hold when voltage is fixed at the cycle value and only a common offset can change. Mixing compares averages of steady outputs and excludes energy transferred during switching.


## Reproduction and limits

Two direct filters generate power. The other six bands involve the probes and carry a smaller, opposing current. The cycle reduces that loss. The [first unrestricted example](../2026-12-20-cycle-power/README.md) delivers much higher absolute power, with a relative advantage of about 1.47 parts per billion. The change of widths here improves the relative margin while sacrificing output.

The [4,096-phase check](cycle.txt) and analytic bounds between samples enclose the whole turn and its transverse contraction. The [global search](gates.txt) uses 1,758 exterior boxes with 5,314 current projections and 1,617 central tests. The [comparison witness](witness.txt) encloses a branch of equilibria whose heat crosses the exact cycle mean. The proposed proof includes all probe potentials and all positive temperatures. The sharp intervals persist for sufficiently accurate finite passive filters, with no useful degree or fabrication tolerance yet known.

Use Python 3 and C++17, IEEE binary64 and assertions enabled. The adjacent research folders contain the earlier derivations. The optional guide construction requires NumPy, SciPy and mpmath. The proof verifies the supplied [integer data](guide.dat) directly. The cycle test can take several minutes. Rebuild documents with Pandoc and pdfLaTeX.

~~~sh
set -e
CYCLE_WORKERS=3 python3 -B cycle.py
python3 -B nodes.py
for p in gates witness
do
    g++ -std=c++17 -O3 -ffp-contract=off -fno-fast-math \
      -fsanitize=undefined,float-divide-by-zero -fno-sanitize-recover=all \
      "$p.cpp" -o "$p"
    "./$p"
done
python3 -B paper.py
pdflatex -halt-on-error brief.tex
~~~

A physical test would have to resolve a power difference near $2.60\cdot10^{-10}$ and rule out transients across several very long periods. Check noise, delays and control costs before assuming this can be done. The next design question is whether the separation can remain measurable at much higher absolute power. AI-assisted research draft for independent review.
