# Disconnected pairs reach the full limiting power

**19 December 2026 · Proposed analytic theorems**

[Brief](brief.pdf) · [Paper](paper.pdf) · [Basic construction](pairs.md) · [Four-bin rule](cone.md) · [Forest lower bound](diameter.md) · [One-mode schedules](bands.md) · [Multiple modes](matching.md) · [Joint band cost](intervals.md) · [Variation and unitarity](variation.md)

The [global reciprocal ceiling](../2026-12-19-support/matched_saddle.md) of 0.43162296413… is unchanged when each floating probe can meet only **one other probe and one lead**. Use disjoint hot–cold pairs of probes. Their internal exchanges can all take place in the direct band while the two leads exchange directly. All probe temperatures can stay strictly between the lead temperatures. By comparison, forbidding every internal link leaves a fixed power gap.

Use temperatures 2 and 1, one mode per lead, full-line reciprocal scattering and $k_B=h=1$. Each Fermi probe separately balances particle and energy currents. The hot heat is that of the maximum-power direct engine, $Q_*=1.520925068455\ldots$, or has this positive cap. The direct power is $0.316346711370\ldots$. No finite probe count reaches the limiting 36.44% gain.

## What the separation costs

Take upper bounds of $N$ probes, $M\ge N$ total probe modes and $B$ consecutive intervals of constant disjoint swaps and reflections. A band can contain many simultaneous swaps. As $\min(N,B)$ grows, the smallest absolute power loss from the unrestricted ceiling has these orders.

| Internal graph and modes | Order of loss |
|---|---|
| Disjoint pairs, one mode per probe | $\max\{N^{-1/2},B^{-1/2}\}$ |
| Disjoint pairs, variable modes per probe | $\max\{N^{-2},M^{-1/2},B^{-2}\}$ |

The lower bounds allow arbitrary positive temperatures and each probe may meet both leads. In the second row, choosing fewer probes with more modes per probe can save bands. Without a band budget simply omit the term involving $B$.

The same unitary orders hold when the interval constraint covers just the lead-to-probe probabilities, or when the budget instead limits their summed peaks or total variation. With one mode per probe, relaxing unitarity to fractional reciprocal capacities changes the band term to $B^{-2}$. Reaching loss of order $N^{-1/2}$ then costs order $N^{1/4}$ intervals instead of order $N$.

For any forest with maximum path length $D$ and sum $C$ of smaller endpoint mode counts over its internal edges, loss is at least order $(1+CD)^{-1/2}$. This strengthens the [earlier acyclicity test](../2026-12-19-ring/forest.md) for short paths. In contrast, a [single ring](../2026-12-19-ring/README.md) with one mode per probe can reach inverse-square loss when temperatures and energy ranges can grow.

## Construction and checks

At each lead split the limiting contact curve into small bins. The four-bin rule groups them into two hot and two cold shares with matching particle, energy and logit moments. Every permitted quartet works. One can empty at least one bin per iteration, with no numerical optimization. The two lines through the bin means cross well inside the direct interval. Shifting one line slightly allows a real current to pass. Dividing each bin into pieces of equal mean energy preserves both balances even as the number of bands is restricted.

Use Python 3.11 or later with assertions enabled. Keep the sibling [saddle arithmetic](../2026-12-19-support/single_band.py) and [matched prices](../2026-12-19-support/matched_saddle.py). From this directory run

~~~sh
python3 -B cones.py
~~~

The [interval test](cones.py) checks the endpoint inequalities of the cone proof and 2,027,025 chord intersections using sample points on both contact rays. The [transcript](cones.txt) gives the outer enclosure on this grid. Floating proposals for shifts are checked with integer bounds on the residual before use. The sample cannot establish the continuous geometry or the rate laws. The most sensitive estimates are the correction for very unequal bin positions, the low-slope price test and conservation under subdivision of a small share.

Use **python3 -B paper.py** with Pandoc and pdfLaTeX and **pdflatex brief.tex** for the brief. These ideal networks have no finite-bandwidth, equilibration, rational order or stability guarantee. AI-assisted research for independent review.
