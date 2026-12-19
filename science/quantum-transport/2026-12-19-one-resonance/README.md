# One resonance location suffices at low heat

**19 December 2026 · Proposed analytic formula, quantitative bound and eight computer-assisted constructions**

[One-page brief](brief.pdf) · [Combined paper](paper.pdf) · [Analytic theorem](affine.md) · [Heat interval](finite.md) · [Finite examples and proof](poles.md)

**Two probes cannot match the arbitrary-probe limit, even with unlimited modes.** The difference first appears at fourth order in heat input. The two-probe supremum can be approached with just one distinct resonance location, repeated across many parallel channels. A pole-free rational scatterer cannot deliver positive power in this model.

Use one channel per lead, exactly two internal Fermi reservoirs and elastic reciprocal unitary scattering on the full energy line. Each internal reservoir balances particle and energy currents separately. There is no cap on its finite mode count. Only the leads can supply heat and take electrical power. Use $k_B=h=1$.

For temperatures 2 and 1 and $0<q\le0.75$ the exact-heat and heat-cap suprema both equal
$$
 p_2(q)=q\left(1-\frac{\xi+\sqrt{1-\xi+\xi^2}}{2(1-\xi)}\right),
 \qquad \xi=\frac{3q}{2\pi^2}.
$$
At heat 0.75 this gives power about 0.30045309 and efficiency about 40.06%. The [unrestricted reciprocal power](../2026-12-19-jeffreys/README.md) is about 0.30067461. The voltage must diverge to approach either limit. For any fixed pair of lead temperatures there is a corresponding [affine Fermi formula](affine.md) at sufficiently small heat.

## Example at power 0.27

At heat 0.75 the electrical efficiency is 36%. Use a constant swap at each lead and parallel copies of one two-port filter between the reservoirs.

| Per-channel filter | Bias | Internal channel pairs | Determinant degree |
|---|---:|---:|---:|
| Lorentzian | 3.1 | 28,800 | 28,800 |
| Fourth power of a Lorentzian | 3.33 | 175 | 700 |

Each probe has one additional mode for the lead contact. The counts are sufficient, with locations and widths separately chosen for the two designs. They do not prove an order optimum. Neither design includes losses, precision constraints or equilibration delays.

## Reproduction

From this directory use Python 3.11 or later with assertions enabled. The first two checks use the standard library and require the adjacent [small-heat](../2026-12-19-jeffreys/README.md) and [corner](../2026-12-19-corner/README.md) directories in place. The independent diagnostic also uses mpmath.

~~~sh
python3 -B finite.py
python3 -B poles.py
python3 -B audit.py
~~~

The [first log](finite.txt) covers 7,500 heat cells, 69 nonzero slope checks and 1,198 bias and heat rectangles. The [second](poles.txt) bounds both signs of the moment equation and the transmission margin for each design. The [independent calculation](audit.txt) uses a digamma expression and its derivatives to recover the center and weight. Run **python3 paper.py** with Pandoc and pdfLaTeX to rebuild the paper. The [brief source](brief.tex) uses pdfLaTeX.

The most important proof challenges are the positive-part estimate for arbitrary filtering of a single affine contact and the assignment of one probe to each lead at high voltage. An admissible two-probe engine at heat 0.75 with power 0.30046 would refute this result. The exact channel cost at prescribed loss is a separate question. This work develops the contact approach of the earlier [matched-heat analysis](../2026-12-19-contacts/README.md) and the two-probe question proposed by Blake Stone. No formal verification or laboratory confirmation is claimed.
