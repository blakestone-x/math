# Repeating four Fermi states leaves a power gap

**19 December 2026 · Proposed computer-assisted bounds**

[Two and three states](states.md) ([PDF](states.pdf)) · [Checker](check.py) · [Replay log](check.log) · [Four states](four.md) ([PDF](four.pdf)) · [Checker](four.py) · [Log](four.log)

Take a reciprocal engine with one mode per external lead at temperatures 2 and 1. Give each balanced Fermi probe any finite mode count and allow any finite number of probes. Count only different temperature and chemical potential pairs among the probes.

| Distinct probe states | Power at the direct engine's best-power heat |
|:---|---:|
| At most two | Below 0.43154 |
| At most three | Below 0.43162 |
| At most four | Below 0.431622 |
| [Any finite number](../2026-12-19-contacts/README.md) | Supremum above 0.4316226 |

The same strict separation holds under a positive heat cap. Here $k_B=h_{\rm Planck}=1$ and $Q_*\simeq1.520925068455$. The gap counts distinct states, so the result allows any number of identical copies. Two different temperatures with enough different potentials still [suffice in the limit](../2026-12-19-contacts/rational.md).

At each energy the contact bound asks for two optimal occupations. Their Fermi logits vary along curved profiles. With few states a network must reuse an affine logit at multiple energies. A weighted least-squares estimate gives a positive power loss even allowing the labels to switch freely. The proof includes all biases and all positive probe temperatures.

## Replay

Keep the sibling [contact certificate](../2026-12-19-contacts/) in place and run with standard-library Python 3.11 or later, with assertions enabled.

~~~sh
python3 -B check.py
python3 -B four.py
pandoc four.md --pdf-engine=pdflatex -o four.pdf
pandoc states.md --pdf-engine=pdflatex -o states.pdf
~~~

The first command recomputes all contact envelopes and checks the two finite-state corrections. Each row gives bias endpoints in thousandths, cells per energy unit, the base upper bound, both certified losses and the two corrected bounds. Values in the log are rounded. All threshold comparisons use rational arithmetic. The second command computes the four-state bound with a separate combinatorial test. The last two commands rebuild the papers.

See also the [four-band two-state family](../2026-12-19-networks/split.md) and the [asymptotic resource law](../2026-12-19-resource-rates/README.md). The most delicate step is charging affine losses for all label assignments, including mixed hot and cold labels. Finding sharp finite-state bounds remains open. This is AI-assisted ideal-model research for independent review.
