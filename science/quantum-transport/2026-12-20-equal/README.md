# The same heat input can accompany opposite electrical powers

**Proposed computer-assisted theorem.** Two locally attracting states of a passive reciprocal four-port have the same scattering matrix, the same lead settings and **exactly the same heat extracted from the hot lead**. One state generates electrical power while the other consumes it. The probe readings differ.

[One-page comparison](brief.pdf) · [Paper](paper.pdf) · [Seven-pole proof](equal.md) · [Six-pole proof](equal6.md) · [Heat crossing](crossing.md)

Take one channel per terminal, two floating Fermi probes, temperatures 2 and 1, cold potential 11, and $k_B=h=1$. In the seven-pole case a common hot chemical potential in $(1.16353272954711,1.16353272954712)$ gives the following rounded values.

| State | Hot heat input | Electrical power |
|---|---:|---:|
| Warmer probes | $7.42102049238\cdot10^{-8}$ | $-4.63913924\cdot10^{-12}$ |
| Cooler probes | $7.42102049238\cdot10^{-8}$ | $+4.83255731\cdot10^{-12}$ |

The eight probe balances and equality of heat are a single nine-variable system. The proof encloses an exact common root. A rounded voltage is insufficient for exact equality. The heat curves cross with different slopes, so small smooth changes permit restoration by local retuning. Both probe temperatures and potentials are strictly inside the lead ranges here. The six-pole version has different lead settings and probe potentials outside the lead range.

The first useful test is to change the prepared probe states, keep the same lead conditions and measure the **signed electrical current** after settling. Both outputs in the table are tiny. Delays, noise, heat leaks and preparation costs have not been validated.

## A different tradeoff under external power

* [Two broad resonances](binary.md) suffice for bistability. At temperatures 2 and 1 and bias 16 the stable particle currents are about $-0.298$ and $-0.731$. A second example at bias 13 gives a ratio above 4.43. These examples consume power and require very hot probes.
* [Two poles are minimal](minimum.md) when the transmissions from leads to probes vanish at infinite energy. The degree-one proof permits directionality, any number of channels and finitely many probes. The general nonzero background case is open here.
* [Two shared resonances](multiplicity.md) support at least $2^N$ stable states with $2N$ floating probes and one channel per lead. The total range of the currents stays bounded away from zero, and local relaxation times grow linearly with $N$. [Minimum spacing](digits.md) is achievable at order at least $2^{-N}/N$ and cannot exceed order $2^{-N}/\sqrt N$ in that family. The ten-pair [simulation](array_check.txt) finds 1,024 different stable readings. No addressing or memory performance is established.

See the [one-probe comparison](../2026-12-19-bistability/scope.md) and the [complementary result with two probes and increasing order](../2026-12-20-multistability/README.md). Stability throughout uses instantaneous equilibrium and flat reservoir densities.

## Replay

Use Python 3.11 or later with assertions enabled. Keep [the interval tools](../2026-12-19-bistability/rational.py) and [residue routines](../2026-12-19-nine-poles/exact.py) in their adjacent directories. These four proofs use the standard library.

~~~sh
python3 -B equal.py
python3 -B equal6.py
python3 -B binary.py
python3 -B multiplicity.py
~~~

Compare [seven poles](equal.txt), [six poles](equal6.txt), [two poles](binary.txt) and [the limiting pair](multiplicity.txt). The count for arbitrary $N$ requires the separate uniform continuation argument.

The numerical checks use NumPy and SciPy. Compare the [two-pole quadrature](independent.txt), [seven-pole](equal_mesh.txt) and [six-pole](equal6_mesh.txt) integrations, and [array check](array_check.txt). Pandoc and pdfLaTeX rebuild the documents.

~~~sh
export OPENBLAS_NUM_THREADS=1
python3 -B independent.py
python3 -B equal_mesh.py
python3 -B equal6_mesh.py
python3 -B array_check.py
python3 -B paper.py
pdflatex -halt-on-error brief.tex
~~~

AI-assisted proposals for independent review. No claim of laboratory verification or priority.
