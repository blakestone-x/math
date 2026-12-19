# When does infinite bias maximize thermoelectric power?

**19 December 2026 · Proposed analytic results with two computer-assisted bounds**

[One-page brief](brief.pdf) · [Combined paper](paper.pdf) · [Independent numerical table](numerics.txt)

With one mode per lead and arbitrarily many finite, individually balanced Fermi probes, the **reciprocal power supremum at small fixed heat requires voltage tending to infinity**. Current tends to zero while power tends to a positive value. Two prescribed distinct probe temperatures suffice with unrestricted numbers of distinct one-mode probes and unlimited finite degree of rational symmetric scattering.

At every temperature ratio this rule eventually fails. At first onset for exact heat, maximizing sequences with finite positive limiting voltage and with diverging voltage coexist. Improving on the high-voltage curve requires direct hot-to-cold transmission.

## A factor of two at equal efficiency

Set $k_B=h=1$, $T_H>T_C>0$ and $\Delta=T_H-T_C$. At efficiency at least $(1-\delta)\Delta/T_H$ the reciprocal and directional power suprema satisfy
$$
 P_R(\delta)\sim\frac{\pi^2}{3}\frac{T_H\Delta^2}{T_H+T_C}\delta,\qquad
 P_D(\delta)\sim2P_R(\delta).
$$
The directional model allows unequal transmission probabilities in opposite directions. At temperatures 2 and 1 the leading slopes are about 2.19325 and 4.38649. Both powers vanish. With any [fixed finite reciprocal mode budget](../2026-12-19-mode-law/README.md) power is quadratic in the shortfall.

## At equal heat

For temperatures 2 and 1 the first onset lies in $[0.75,1.066)$. The first three high-voltage values below are optimal among reciprocal engines. Entries are rounded.

| Heat input | High-voltage reciprocal | Directional supremum |
|---:|---:|---:|
| 0.100 | 0.04883816 | 0.04942570 |
| 0.500 | 0.21858934 | 0.23518318 |
| 0.750 | 0.30067461 | 0.34097269 |
| 1.066 | 0.37273019 | 0.46238927 |

At heat 1.066 and voltage 3.11 the finite construction reaches 0.37273030 with efficiency about 34.97%. This narrow margin establishes a change of optimum. No practical circuit size or tolerance follows. See also the [global enclosure](../2026-12-19-contacts/README.md) at heat 1.520925068455.

## Proofs and challenges

1. [Scalar frontier](frontier.md) bounds the shortcut of a direct swap uniformly in voltage and constructs exact balances. The directional comparison draws on Blake Stone's return-entropy and probe-completion arguments recorded in the [directional study](../2026-12-19-directional/counts.md) and [contact proof](../2026-12-19-contacts/contact.md).
2. [One contact](contact.md) determines the unique profile. Requiring a Fermi return costs additional entropy starting at fourth order in heat.
3. [Voltage penalty](voltage.md) gives the inverse-square loss at fixed small heat. A direct link changes the high-voltage asymptote only exponentially.
4. [Change of optimal voltage](change.md) proves coexistence at first onset by exact-heat dilution and uniform exclusion of sufficiently large finite biases.
5. [Lower bound on onset](bypass.md) prices both particle currents and removes the two contact rewards displaced by a direct transmission. The key comparison uses 1,003 rational rectangles and a tail bound.
6. [Finite-voltage improvement](transition.md) gives a constructive bypass with error bounds. Independent integration in physical energy reproduced the entropy reserve of approximately $3.67642\cdot10^{-7}$ and gave four moment residuals below $10^{-13}$.

The key challenges for review are the uniform shortcut bound and the passage to finitely many individually balanced modes. An admissible device exceeding the scalar root at temperatures 2 and 1 and heat at most 0.75 would contradict the quantitative result. Does the change produce a corner in the power curve?

## Reproduction

Use Python 3.11 or newer with assertions enabled. The two bounds use only the standard library. The diagnostics also use SymPy, mpmath, NumPy and SciPy.

~~~sh
python3 -B bypass.py
python3 -B transition.py
python3 -B series.py
python3 -B check.py
OPENBLAS_NUM_THREADS=1 python3 -B numerics.py
~~~

Compare [rational bounds](bypass.txt), [decimal bounds](transition.txt), [ten orders](series.txt), [signed small-heat tests](check.txt) and [independent quadrature](numerics.txt). The decimal proof relies on the documented rounding, analytic strip and truncation estimates. These checks do not formally verify the proofs. Rebuild with **python3 paper.py** using Pandoc and pdfLaTeX. The [brief source](brief.tex) uses pdfLaTeX.
