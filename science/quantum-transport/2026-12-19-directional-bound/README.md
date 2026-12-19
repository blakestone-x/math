# Directional transport without links between probes

**19 December 2026 · Proposed mathematical bounds**

[One-page brief](brief.pdf) · [Replay](replay.py) · AI-assisted research for independent review

For two one-mode leads, arbitrarily many independent floating probes and directional scattering, every accumulation point of $P_{\max}(\delta)/\delta^2$ as $\delta\downarrow0$ is **greater than 2.13098631369783 and at most 3.5** times the direct coefficient. At a hot-to-cold temperature ratio of two the bounds tighten to **greater than 2.15050919 and at most 2.94**. The constructions use one mode per terminal. The upper bounds allow any finite probe mode counts, even when they grow as efficiency approaches Carnot.

## Papers

| Result | Argument | Files |
|---|---|---|
| Constructive lower bounds | Four-cycles in opposite directions on different bands, a sharp restricted reward and return gates at fixed physical energies | [Returns](returns.md) · [PDF](returns.pdf) |
| Base upper bound of $18/5$ | Circulation decomposition, affine prices, control of the Fermi occupations away from the crossing and a proof covering unbounded bias | [Independent probes](independent.md) · [PDF](independent.pdf) |
| Universal upper bound of $7/2$ | A slope-dependent choice of the price parameter, with pointwise bounds on two parts of the energy axis | [Seven halves](seven.md) · [PDF](seven.pdf) |
| Temperature-dependent upper bounds | A wider range of price parameters and restrictions on the Fermi occupations from the lead temperatures | [Temperature refinement](thermal.md) · [PDF](thermal.pdf) |

Both upper-bound supplements use the notation and equation numbers of [the base proof](independent.md).

## Model and normalization

Fix $T_H>T_C>0$, set Boltzmann's and Planck's constants to one and work on the full real energy line. Each positive-temperature Fermi probe separately has zero integrated particle and energy currents. Two different probes never transmit directly to each other. The lower bounds use energy-dependent unitary scattering. The upper bounds hold for all measurable nonnegative mode-summed transmissions with the row and column sums required by unitarity.

Let $P_{\max}(\delta)$ be the power supremum at positive hot heat current and efficiency at least $(1-\delta)(1-T_C/T_H)$, allowing all finite probe systems, biases and admissible transmissions. With the [single-mode direct coefficient](../2026-12-19-direct/direct.md)

$$
 K_* = \frac98 \frac{T_H}{T_C}(T_H-T_C)^2
       \max_{v>0}\frac{v^3 e^{-v}}{(1+e^{-v})^2},
$$

the quoted lower bounds apply to the liminf of $P_{\max}(\delta)/(K_*\delta^2)$ as $\delta\downarrow0$. The upper bounds apply to the limsup. An unrestricted limit and its sharp value have yet to be established.

## Achievable values

Each entry is a strict lower bound. The first row uses the supremum of a sequence of finite probe counts. The other rows give sufficient counts for selected designs.

| $T_H/T_C$ | Floating probes | Lower bound |
|---:|---:|---:|
| Any fixed ratio | Supremum over finite counts | 2.13098631369783 |
| Any fixed ratio | 4 | 2.09025885 |
| Any fixed ratio | 6 | 2.11175353 |
| Any fixed ratio | 12 | 2.12596507 |
| Any fixed ratio | 22 | 2.12948519 |
| Any fixed ratio | 66 | 2.13082159 |
| 2 | 4 | 2.10054281 |
| 2 | 66 | 2.15050919 |
| 4 | 12 | 2.19571510 |
| 10 | 12 | 2.26934887 |
| 20 | 66 | 2.34963493 |
| 50 | 66 | 2.39701985 |
| 199 | 4 | 2.19632462 |
| 199 | 66 | 2.43059064 |
| 19999 | 66 | 2.44448907 |

These constructions extend the [first directed-cycle examples](../2026-12-19-directed-cycles/README.md). The uniform improvement runs a reversed cycle near the edges of the central interval and a forward cycle farther below the crossing. For the selected fixed ratios, a return band at a fixed physical energy lets the Fermi occupations there determine the energy cost. In both methods the controls depend on the intended efficiency. The [restricted optimum](returns.md#a-sharp-restricted-problem) concerns a mirrored leading-order reward and a specified energy-return rule.

## Upper bounds

| Upper limit on $T_H/T_C$ | Upper bound |
|---:|---:|
| 1.5 | 2.88 |
| 2 | 2.94 |
| 2.5 | 3.00 |
| 3 | 3.08 |
| 4 | 3.18 |
| 6 | 3.30 |
| 10 | 3.40 |
| Any fixed finite ratio | 3.50 |

With reciprocity and independent probes, the [sharp ceiling is two](../2026-12-19-one-probe/independent.md). With a link, [two reciprocal one-mode probes](../2026-12-19-two-probes/README.md) already reach three in the limit using [six bands](../2026-12-19-six-bands/README.md). Thus for temperature ratios through two, even arbitrarily many independent directional probes cannot match this linked example.

## Reproduce

Run the five exact certificates from this directory with standard-library Python 3.9 or later and assertions enabled.

~~~sh
python3 replay.py
~~~

The driver checks each output against its archived log. Each script can be run separately. Integer and rational comparisons certify the claims. Displayed floating-point summaries in the upper-bound logs are diagnostic.

| Check | Inputs and saved output |
|---|---|
| [Fixed physical returns](verify_gates.py) | [Integer parameters](gates.json) · [Nine designs](gates.txt) |
| [Mirror values](verify_mirror.py) | [Five finite designs and a bracket on the supremum](mirror.txt) |
| [Base upper bound](chord_check.py) | [317,476 terminal boxes](chord.txt) |
| [Slope-dependent upper bound](verify_seven.py) | [1,055,681 terminal boxes and rational integral bounds](seven.txt) |
| [Temperature refinement](thermal_check.py) | [357,589 terminal boxes](thermal.txt) |

An [independent interval check](recheck.py) of the seven-halves refinement changes variables to reciprocal odds, decreases both chord parameters by $10^{-6}$ and integrates over a different mesh. Its [1,093,450 terminal boxes](recheck.txt) provide an additional check of the scalar inequalities. The same analytic reductions are required. Run it with `python3 recheck.py` and standard-library Python.

Optional numerical diagnostics use NumPy for [sampled inequalities](stress.py) and Python 3.10+ with mpmath 1.3.0 for [finite-scale balances](finite.py).

~~~sh
python3 stress.py
python3 finite.py
python3 finite.py --inside
~~~

The [usual broad band](finite.txt) and the [alternative band with probe temperatures strictly between the leads](inside.txt) were checked at 135 digits. These are floating-point tests at very small power. To run the certificates and all diagnostics together, use `python3 replay.py --recheck --stress --finite`.

Rebuild the papers using Pandoc and PDFLaTeX.

~~~sh
for paper in returns independent seven thermal
do
    pandoc "$paper.md" -o "$paper.pdf" --pdf-engine=pdflatex
done
~~~

The bounds concern limiting power and do not include a finite-deficit error estimate. The temperature ranges are sufficient conditions. No optimal transition temperatures, fabrication tolerances or hardware performance are established.

Rebuild the brief with `pdflatex brief.tex`.
