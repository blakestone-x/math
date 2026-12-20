# A 20.9% power advantage at exactly matched heat

[Brief](brief.pdf) · [Paper](paper.pdf) · [Comparison and circuit](comparison.md) · [Orbit](cycle.md) · [Global search](global.md) · [Counterexample under a cap](cap_counter.md)

**Proposed computer-assisted result.** A fixed passive heat engine with two floating probes has a stable oscillation with **20.9013% to 20.9016%** more mean power than its best attracting equilibrium at the same mean heat. This includes every real common gate offset, all probe potentials and all positive probe temperatures. Both runs have the same voltage and use different static offsets. There is one mode per terminal, seven reciprocal exchange bands, no periodic forcing and no feedback.

## Competing settings

Temperatures are 2 and 1, voltage is 1.793536931414427 and $k_B=h=1$. Heat and power below are rounded in units of $10^{-9}$. The first three rows have **exactly** the same hot heat. Efficiency means mean power divided by mean heat.

| State | Gate offset | Heat | Power | Efficiency |
|---|---:|---:|---:|---:|
| Attracting steady | +0.084665 | 1237.6682 | 162.581 | 13.14% |
| Attracting cycle | −0.120000 | 1237.6682 | 196.563 | 15.88% |
| Unstable steady | −0.120339 | 1237.6682 | 196.611 | 15.89% |
| Attracting steady at less heat | −0.200000 | 1236.4695 | 207.249 | 16.76% |

**Either relaxation reverses the verdict.** Allow a heat cap and the last setting wins against the cycle. Allow unstable equilibria and the third wins. The comparison also excludes time sharing, variation of voltage and competing filter designs. Power is small and the period exceeds three billion model time units. A long-lived transient is an especially serious alternative explanation for a simulated oscillation here.

## How to check the result

The [earlier local proof](../2026-12-20-engine-cycle/README.md) treats tiny oscillations close to onset. Here a [Fourier guide](guide.dat) defines an entire candidate orbit and moving frame. The [interval checker](cycle.py) and analytic tail estimates verify inward flow and contraction around it. This gives a nonconstant attracting cycle with [certified means](cycle.txt). Its fundamental period is between 3,217,264,857 and 3,217,264,858. The [shooting test](shooting.txt) compares Radau and BDF estimates separately.

A [global exclusion](gates.cpp) starts from conservation, monotonicity and the heat constraint. Only 302 of 19,320 gate panels survive the first cuts at the finite orbit's heat. [Contraction and stability tests](gates.txt) leave exactly two equilibria with nonnegative power. The heat range tested encloses every possible value from the cycle proof. The [lower heat example](cap_counter.txt) is certified separately. A second sweep near onset gives a global transition from a linear to a square-root law. A small error in the direct width can even make the best attracting steady power discontinuous in the exact heat target.

Keep the neighboring project directories. Use Python 3 with assertions and C++17 with IEEE binary64. NumPy and SciPy are required for the shooting diagnostic, mpmath for optional [guide regeneration](cycle.md). Rebuilding the PDFs uses Pandoc, pdfLaTeX and TikZ.

~~~sh
set -e
for p in cycle nodes critical cap_counter
do
    python3 -B "$p.py" > "$p.new"
    diff "$p.txt" "$p.new"
done
g++ -std=c++17 -O3 -ffp-contract=off -fno-fast-math \
  -fsanitize=undefined -fno-sanitize-recover=all gates.cpp -o gates
./gates
OPENBLAS_NUM_THREADS=1 python3 -B shooting.py
python3 -B paper.py
pdflatex -halt-on-error brief.tex
~~~

Floating-point diagnostic digits may vary. The model assumes instantaneous equilibration and unit flat density in both floating reservoirs. Real relaxation, noise and control costs remain open. The next design test is a separating inequality against all steady mixtures under a heat cap. AI-assisted research draft for independent review. No bench or priority claim.
