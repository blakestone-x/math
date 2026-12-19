# Power limits of acyclic probe networks

**19 December 2026 · Proposed analytic and computer-assisted results**

[Brief](brief.pdf) · [Combined paper](paper.pdf) · [Joint rate](forest-modes.md) · [Finite examples](finite.md)

A forest of individually balanced Fermi probes can approach the [unrestricted reciprocal power ceiling](../2026-12-19-support/matched_saddle.md) of 0.43162296413… at the heat input of the best direct engine. Its cost depends on the longest path connecting probes. The absence of cycles permits a stronger loss bound than the [general temperature and link law](../2026-12-19-thermal/README.md). Here we propose matching constructions.

Both leads have one mode. Use temperatures 2 and 1, potentials 0 and $v$, and $k_B=h=1$. Require heat $Q_*=1.520925068455\ldots$ or impose the same positive cap. The direct benchmark power is $0.316346711370\ldots$. An internal edge counts an unordered probe pair that transmits on a set of positive measure. The diameter of a forest is the maximum number of edges on any one path.

## Main results

* With $N$ one-mode probes and no temperature bound the smallest loss from the unrestricted ceiling has order $1/N$ for a [single open path](path.md). A [single cycle](../2026-12-19-ring/README.md) permits order $1/N^2$.
* With diameter at most $D$ and probe temperatures at most $T\ge2$, the [one-mode forest rate](diameter-upper.md) is $[N\min(D,T)]^{-1/2}$. Disjoint paths suffice to attain the order.
* With unlimited probe modes, a [forest of stars](stars.md) has best loss of order $N^{-2}$. Increasing the allowed diameter from two to three gives order $N^{-4}$. Groups of six probes suffice. Each group consists of two adjacent centers with two leaves per center. The faster rate takes order $N^8$ total modes.

More precisely, let $N$ count the available probes and $M\ge N$ the total available probe modes. For maximum path length $1\le D\le N$ and maximum temperature $T\ge2$, the [joint loss law](forest-modes.md) is
$$
 \Delta\asymp
 \begin{cases}
 \max\{N^{-2},M^{-1/2}\},&D=1,2,\\
 \max\{N^{-4},\min(N^{-2},M^{-1/2}),(M\min(D,T))^{-1/2}\},&D\ge3.
 \end{cases}
$$
The proof builds on the [diameter obstruction](../2026-12-19-disconnected/diameter.md), the [four-bin rule](../2026-12-19-disconnected/cone.md), the [matching theorem](../2026-12-19-disconnected/matching.md) and the [resource estimates](../2026-12-19-resource-rates/resources.md). Repeated states are allowed. The constants in the asymptotic estimates are unspecified.

## Selected finite examples at exact heat

The [finite proof](finite.md) gives 15 examples with diameter three and temperatures strictly between the leads. It starts from previously [certified contact lines](../2026-12-19-contacts/contacts.json). All displayed counts are upper bounds. Gains are strict lower bounds on the power increase over the direct device.

| Six-probe groups | Probe modes | Gain |
|---:|---:|---:|
| 35 | 231,906 | >15.28% |
| 47 | 705,226 | >24.92% |
| 57 | 1,901,748 | >30.51% |
| 72 | 38,274,876 | >35.00% |
| 251 | $3.80\cdot10^{18}$ | >36.43974% |

The last bound is extremely large. These examples certify mathematical existence. No experimental stability, fabrication tolerance, bandwidth or rational-order guarantee is given.

## Replay

Use Python 3.11 or later with assertions enabled and the sibling [contact folder](../2026-12-19-contacts/README.md) available. The numerical witnesses use only the standard library.

~~~sh
python3 -B six.py
python3 -B trade.py
~~~

The [full example](six.py) checks all contact lines and the [smaller examples](trade.py) read [trades.json](trades.json). Compare with [six.txt](six.txt) and [trade.txt](trade.txt). All certifying comparisons use rational bounds. The examples test the finite construction. The asymptotic rates rely on the analytic proofs.

Rebuild the paper with **python3 -B paper.py** using Pandoc and pdfLaTeX. Rebuild the one-page brief with **pdflatex brief.tex**.

AI-assisted mathematical research for independent review.
