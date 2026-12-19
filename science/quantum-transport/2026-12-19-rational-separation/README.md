# A passive rational network beats the two-probe ceiling

**19 December 2026 · Proposed computer-assisted results**

[171-pole proof](compact.md) ([PDF](compact.pdf)) · [Geometric construction](dyadic.md) ([PDF](dyadic.pdf)) · [Two-probe ceiling](../2026-12-19-three-probe-separation/README.md)

Three separately balanced Fermi probes and a symmetric rational five-port can deliver **more than 0.3753016** at the direct engine's best-power heat. The ceiling for any two probes is 0.37530, even allowing arbitrary measurable reciprocal scattering. Every terminal has one mode.

| Circuit | Distinct poles | Determinant pole count | Guaranteed power |
|---|---:|---:|---:|
| [Direct integration of the rational matrix](compact.md) | 171 | 844 | Above 0.3753016 |
| [Uniform error estimate from ideal swaps](dyadic.md) | 937 | 4,674 | Above 0.3753029 |

The two designs use different filters. Each is analytic and contractive in the upper half energy plane and symmetric and unitary on the real axis. They use the same ideal model with $k_B=h_{\rm Planck}=1$, lead temperatures 2 and 1, and hot heat $Q_*\simeq1.520925068455$. Each probe balances both particle and energy currents after integration. All three probe temperatures are distinct and strictly between the lead temperatures.

The seven ideal windows of the [three-probe swap network](../2026-12-19-networks/windows.md) suggest the seven matrix factors. In the rational circuits all factors operate simultaneously. The first proof bounds interference by directly integrating the actual matrix probabilities and their moments. The second proves a uniform error estimate independent of the adjusted probe states.

## Replay

Place the sibling [network certificate](../2026-12-19-networks/) alongside this directory. Use Python 3.11 or later with assertions enabled. The proof checks require only the standard library.

~~~sh
python3 -B compact.py
python3 -B dyadic.py
~~~

The [compact checker](compact.py) verifies the pole counts, constructs a rational quadrature rule, checks 1,245 integration panels and proves existence of the exactly balanced state ([log](compact.log)). The [geometric checker](dyadic.py) bounds the probability error on dyadic shells and verifies the state-adjustment inequalities ([log](dyadic.log)).

The optional [numerical reconstruction](port_check.py) needs NumPy and SciPy. It reconstructs all 171 stable poles, the complex five-port matrix and the adjusted state ([log](port_check.log)). The largest sampled unitarity residual was about $3.4\cdot10^{-11}$. This floating-point diagnostic is independent of the proof. Pandoc and pdfLaTeX rebuild the two papers.

~~~sh
OPENBLAS_NUM_THREADS=1 python3 -B port_check.py
pandoc compact.md --pdf-engine=pdflatex -o compact.pdf
pandoc dyadic.md --pdf-engine=pdflatex -o dyadic.pdf
~~~

These are sufficient pole budgets. No minimal order, practical tolerance, equilibration dynamics or measured performance is claimed. The small pole damping in the reconstruction and the narrow separation margin make robustness a separate question. This is AI-assisted mathematical research for independent review.
