# The resonance and delay cost of approaching the matched-heat maximum

**19 December 2026 · Proposed sharp asymptotic result with computer-assisted inputs**

[One page](brief.pdf) · [Paper](paper.pdf) · [Pole lower bound](cost.md) · [Delay obstruction](speed.md) · [Moment correction](balance.md) · [Sharp construction](sharp-delay.md) · [Explicit rotation gates](product.md)

At temperatures 2 and 1, the [two-probe local maximum](../2026-12-19-local/README.md) gives power $P_0=0.37038077406153\ldots$ versus the direct maximum $0.31634671137\ldots$ at the same heat $1.520925068455\ldots$. There is one mode per terminal, two separate moment balances at each probe, and no heat leak or control cost. We keep the previous state box of radius $3\times10^{-5}$ in the bias and four probe coordinates. We now require a **causal lossless rational four-port**. The lower bounds require only reciprocal probabilities. The constructions have symmetric amplitudes.

For absolute power loss at most $\varepsilon$ the minimum count of poles in the scattering determinant, including multiplicity, is asymptotic to
$$
 \frac{7}{2\pi^2}\log^2(1/\varepsilon).
$$
The minimum peak proper delay has order $1/\varepsilon$. Both leading count and delay order are achieved **together**, with exact heat and balance. Every approaching sequence has $\liminf D(P_0-P)>0.01168$. Delay here uses the original energy coordinate, with fixed reference planes. The [normalized switch delay](../2026-12-19-delay/README.md) uses a different width convention and limit. The optimal constant for this new delay law remains open.

## Two expensive changes

Each of six single swaps starts or stops at a zero of its reward. At two other energies the contact pair gives way to a direct path or returns. These patterns disagree in every row. Orthogonality of scattering amplitudes forbids the obvious probabilistic interpolation. As a result, each full change costs **four times** the leading pole count of a single change. The lower proof chooses a new center at each height above the real energy line to follow the change, even for fragmented spectra.

The construction prescribes active phases through scalar outer functions, projects the matrix to an analytic unitary one and adjusts five energy boundaries to restore the moment equations. The main point to challenge is the uniformity of the nonlinear projection with two different error estimates. A second, explicit construction avoids this projection at a factor $9/7$ in the leading count. It uses one rotation acting twice around two independently controlled blocks.

## Checks

Run with Python 3.11 or later, assertions enabled. The first two commands require only the standard library and the sibling [local data](../2026-12-19-local/root.txt) and [price matrix](../2026-12-19-local/price-matrix.txt). The speed checker includes the [endpoint checks](endpoints.py), then bounds a three-variable minimum over 300 angular cells by 1.9 million subdivisions. The [moment checker](balance.py) proves the required Jacobian is invertible with inverse maximum row sum below 22,830. [Speed output](speed.txt) · [Moment output](balance.txt).

~~~sh
export OPENBLAS_NUM_THREADS=1
python3 -B speed.py
python3 -B balance.py
python3 -B balance_numeric.py
python3 -B gates.py
python3 -B signs.py
python3 -B paper.py
pdflatex brief.tex
~~~

The [numerical Jacobian replay](balance_numeric.txt) needs mpmath. The [gate simulation](gates.txt) needs NumPy and SciPy. It uses midpoint-separated panels geometrically spaced about all eight endpoints on $[-90,90]$, with 20 Gauss nodes per panel in the correction and 33 in the replay. It checks the congruence directly, including interference between reflected amplitudes. A development version used the wrong sign for one polynomial on odd products. The corrected output uses $Q$ as printed in the paper. A separate [sign check](signs.txt) compares complex amplitudes with direct polynomial products. The build needs Pandoc and pdfLaTeX.

| Determinant poles | Simulated power | Absolute loss | Largest moment residual |
|---:|---:|---:|---:|
| 234 | 0.37038045078 | $3.233\times10^{-7}$ | $2.01\times10^{-15}$ |
| 324 | 0.37038076803 | $6.033\times10^{-9}$ | $2.23\times10^{-16}$ |
| 426 | 0.37038077395 | $1.117\times10^{-10}$ | $7.29\times10^{-16}$ |

Residuals are rounded up from floating-point diagnostics. These finite examples do not certify feasibility, minimum degree, stability or robustness. The proof concerns asymptotic limits, with no finite crossover. An operating state elsewhere may give higher power. The earlier [three-pole designs](../2026-12-19-three-poles/README.md) are more accessible first tests. AI-assisted research for independent review.
