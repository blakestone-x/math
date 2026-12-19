# The delay cost of a thermoelectric switch

**19 December 2026 · Proposed analytic results and a computer-assisted design**

[One page](brief.pdf) · [Paper](paper.pdf) · [Phase theorem](delay.md) · [Delay budget](free.md) · [Joint limit](joint.md) · [42-pole design](finite.md) · [Sharper certificate](peak.md)

Keep the leading power coefficient within **one part per million** of the ideal two-pair switch. The [minimum pole count](../2026-12-19-elliptic/README.md) is 42, counted in the determinant with multiplicity. Within that same count there is room to cut peak proper delay by **more than 39.35%**. The construction spends about 0.259 parts per million of slack in the specification.

| Rational four-port | Loss in parts per million | Normalized peak proper delay |
|---|---:|---:|
| Best power at 40 determinant poles | 1.176638 | fails the power target |
| Best power at 42 | 0.737293 | above 2697.15 |
| [Explicit alternative at 42](witness.json) | 0.995885 | between 1635.63758465 and 1635.63758466 |

Losses are rounded. The lower bound on the second row extends to all profiles maximizing power at their respective orders and meeting the target, including any choice of phases. Finding the least possible delay at 42 under this specification remains open.

## Two resources

The energy coordinate centers the transmission and sets its standard deviation to $1/\sqrt3$. If the energy unit is $h_0$, multiply delay by $\hbar/h_0$ for seconds. The peak uses the largest eigenvalue of the Wigner–Smith matrix over all real energies with fixed reference planes. The [switch coefficient](../2026-12-19-resonances/exact-switch.md) refers to the near-Carnot limit at fixed order, with one mode on each of four terminals. Actual power vanishes in that limit. Scattering delay and reservoir equilibration time are different observables.

* For each power-optimal profile, two commuting phases minimize every ordered proper delay simultaneously at every energy. This uses the real transmission and reflection zeros. Adding other all-pass factors cannot improve the delay.
* With a large delay cap $D$ and free finite rational order, the best loss has order $D^{-2}$. Restricting the search to power maximizers at each order incurs a loss of order $D^{-2}\log D$.
* A tapered construction has both $D=O(1/\sqrt\varepsilon)$ and determinant count $(L^2+2L\log L+O(L))/\pi^2$ for loss at most $\varepsilon$, with $L=\log(1/\varepsilon)$. This recovers the first two necessary degree terms and the necessary delay order in one family. The constants and the minimum extra count remain open.

## Replay

Use Python 3.11+ with assertions enabled. The first two checks use only the standard library and the sibling [elliptic calculator](../2026-12-19-elliptic/budget.py). They enclose 21 upper roots, evaluate moments by residues, and control the full real line including both delay peaks. The [integer log](peak.txt) gives 53 final Bernstein intervals. The [independent numerical check](lag_check.txt) uses mpmath for direct integration, polynomial stationary points and matrix derivatives. The [two asymptotic families](construction.txt) use NumPy. Finite diagnostics cannot establish the analytic limits.

~~~sh
export OPENBLAS_NUM_THREADS=1
python3 -B finite.py
python3 -B peak.py
python3 -B lag_check.py
python3 -B construction.py
~~~

Optional discovery replay needs SciPy and NumPy. The first survey ties the two sets of roots. The second starts again at each delay constraint, releases that restriction and uses eight SLSQP passes with local step bounds. Iteration limits and platform dependence make these runs provisional. We retained the rounded parameters at nominal cap 1640. Run the center generator in a temporary directory to reconstruct the fixed witness from these parameters using mpmath. The paper build uses Pandoc and pdfLaTeX.

~~~sh
python3 -B search.py
python3 -B tune.py
work=$(mktemp -d)
cp centers.py "$work/"
python3 -B "$work/centers.py"
cmp witness.json "$work/witness.json"
python3 -B paper.py
~~~

The most useful challenges are the uniform comparison to the [elliptic solutions](../2026-12-19-geometry/README.md), the separation of pole widths in the joint construction and optimization over arbitrary off-optimum profiles. An RF test could measure the phase derivative at fixed reference planes. Fabrication errors, loss, heat leaks and latency of the probes would require additional modeling. AI-assisted research for independent review.
