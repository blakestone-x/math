# An autonomous heat engine beats every steady operating point

[Brief](brief.pdf) · [Paper](paper.pdf) · [Global comparison](power.md) · [Orbit](cycle.md) · [Near match](witness.txt)

**Proposed computer-assisted counterexample.** The best steady power of a passive thermoelectric circuit need not be its best sustained power. In one eight-band circuit, a stable periodic current delivers more mean power than **every equilibrium** for the same filters at the same lead temperatures. The steady competitor can choose both chemical potentials independently, reverse voltage, draw any heat, and use unstable solutions. Even arbitrary mixtures of those steady outputs fall short.

This is an existence result for one device with two floating probes, one mode per terminal and instantaneous internal equilibration. The model allows unlimited time to settle. Energy exchanged during transitions between steady settings is outside the mixture comparison.

## How close is the best steady point?

Use $k_B=h=1$, temperatures 2 and 1, and unit flat storage density. The periodic orbit operates at lead potentials −0.78 and −1.98466264. No parameter varies externally during operation.

| Quantity | Enclosure |
|---|---|
| Mean power | 0.007429506452619 to 0.007429506452622 |
| Mean heat from hot lead | 0.025077873563177 to 0.025077873563184 |
| Efficiency | 29.62574332% to 29.62574333% |
| Period | 2,824,273,877 to 2,824,273,878 |
| Best steady power, as a supremum | 0.007429506441697 to 0.007429506441710 |

The gap is **1.468 to 1.471 parts per billion of cycle power**. Both bounds apply even if one instead requires exactly equal heat, because a single steady solution with that heat comes very close. At the cycle's exact controls, a steady solution draws more heat while giving less power. The difference is extremely small. No experimental resolution is claimed.


## What changed?

The [earlier free-voltage comparison](../2026-12-20-free-voltage/README.md) puts a price on heat. Here the price is zero. Two direct bands supply power at negative voltage. The current through the probes runs the other way. Oscillation reduces that opposing current. A small direct band far from the main one suppresses the steady competitor of opposite polarity.

* The [orbit verifier](cycle.py) and analytic tails cover the intervals between all 2,048 sampled phases. A [nonzero first harmonic](cycle.txt) rules out a shorter period.
* A [global bound](gates.cpp) uses the entropy and particle supply of the individual paths before projecting to internal states. [The transcript](gates.txt) covers 1,722 exterior and 2,278 central tests including refinements.
* A [second calculation](witness.cpp) bounds a smooth branch of equilibria whose heat crosses the mean of the orbit. This puts an upper bound on the size of the advantage.
* The [finite-filter argument](power.md) extends strict separation to sufficiently accurate passive rational scatterers. It assumes instantaneous current evaluation. The degree, required tolerances, delay and impact of noise on a real device are unknown.

## Reproduce

Keep the neighboring project directories. Use Python 3 and C++17 with assertions and the binary64 assumptions in the proof. The supplied [integer guide](guide.dat) is verified directly. Its optional [generation](make.py) uses NumPy, SciPy and mpmath. Rebuilding the papers requires Pandoc and pdfLaTeX.

~~~sh
set -e
python3 -B cycle.py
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

The [two-probe optimum over freely designed filters](../2026-12-19-two-probe-optimum/README.md) addresses a different question. The result here compares only operating points of one circuit. A useful next test is to increase the relative advantage while retaining an explicit lower bound on delivered power. AI-assisted draft for independent review.
