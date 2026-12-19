# Mode cost as probe temperatures coalesce

**19 December 2026 · Proposed sharp asymptotic laws**

[One-page brief](brief.pdf) · [Combined proofs](paper.pdf)

A fixed improvement over direct power remains possible with arbitrarily close probe temperatures. The required total probe mode count depends sharply on the permitted intermediate temperatures.

Use one mode on each external lead at temperatures 2 and 1. Impose either the heat cap at the direct maximum-power input or exact equality of heat with that input. Fix a power target strictly above the direct maximum and strictly below the unrestricted reciprocal supremum for the chosen heat condition. By the [matched-heat bounds](../2026-12-19-contacts/contact.md), every target from 0.316347 through 0.4316226 qualifies.

Suppose the allowed probe inverse temperatures have endpoints $\beta\pm\delta/2$, with $1/2\le\beta\le1$. Write $\gamma$ for the supremum over allowed values of the distance to the nearer end. Then the proposed sharp asymptotic order of the minimum total number of probe modes is
$$
 M\asymp\frac{1}{\delta^2\max(\gamma,\delta^2)^2}.
$$

| Allowed inverse temperatures | Required mode order |
|---|---:|
| Two endpoints only | $\delta^{-6}$ |
| Endpoints plus any choices within $O(\delta^2)$ of an end | $\delta^{-6}$ |
| Endpoints plus one choice at distance $\delta^{3/2}$ from an end | $\delta^{-5}$ |
| Endpoints plus midpoint | $\delta^{-4}$ |
| Entire interval | $\delta^{-4}$ |

The lower bound allows arbitrary reciprocal probabilities, all biases and unbounded intercepts. The constructive upper bound uses at most three allowed temperatures. It permits distinct one-mode probes with exact integrated balances and passive reciprocal rational scattering. It does not bound the number of poles, delay, or precision required.

Use the full real energy line with $k_B=h=1$, direct power $P_*\simeq0.31634671137$ and heat $Q_*\simeq1.52092506846$. For example, power 0.4 at this heat gives efficiency about 26.3%. The resource count includes every probe mode, even those used at the external contacts. The total hardware count adds the two external modes. The constants can depend strongly on the target. The powers of the width are limiting orders with no numerical promise for a fabricated device.

The [contact result](../2026-12-19-contacts/contact.md) uses Blake Stone's internal completion argument. Here the new question is the price in modes for restricting the temperatures. The critical checks are the uniform entropy bound for large biases and simultaneous channel reuse at every probe. An admissible sequence with only two allowed levels, fixed power above the direct maximum and a mode count growing more slowly than the inverse sixth power would refute the result. Sharp constants remain open.

## Proofs

* [The two basic mode laws](spread.md) derive the lower bounds for bounded bias and give the matching constructions. The extra constraint in a two-row array forces larger correction currents. Interleaving shifted arrays lets many partners share the same channels on disjoint bands.
* [Prescribed sets](alphabet.md) handle the transition as the third temperature moves toward an endpoint. The local solve uses only edges crossing a substantial fraction of the full spread.
* [Uniformity in bias](unrestricted-bias.md) gives the full target range stated above. Expanding each probe's price at its own Fermi level keeps the error estimate independent of the potential and bias. The proof treats the two heat conditions separately.
* [Required allocations](composition.md) show that both levels need order $\delta^{-6}$ modes in a two-level device of polynomial size. To attain order $\delta^{-4}$ with more choices, at least three separated groups must each carry a positive fraction of the modes.

## Optional diagnostics

Run with Python 3.10+ and NumPy. Both scripts are floating-point illustrations. The proofs are analytic and use the existing contact bounds for the numerical target interval.

~~~sh
OPENBLAS_NUM_THREADS=1 python3 -B spread_check.py
OPENBLAS_NUM_THREADS=1 python3 -B alphabet_check.py
~~~

[Array diagnostic](spread_check.py) ([sample output](spread_check.txt)) checks sampled local ranks, then constructs synthetic loads, currents and positive two-band coefficients. [Third-temperature diagnostic](alphabet_check.py) ([sample output](alphabet_check.txt)) checks the changing rank and the linear scale of the smallest positive singular value as two of three rows merge.

AI-assisted mathematical proposals for independent review. No physical measurement or fabrication claim.

Rebuild the paper with **python3 paper.py** using Pandoc and pdfLaTeX. The [brief source](brief.tex) uses pdfLaTeX.
