# Fathom proof batch 1246: exact outcome cutoff for high translated Catch-Up pairs

In actual multi-pick Catch-Up on r adjacent pairs, let L be the
minimum, D the span, and d the starting deficit. Under
L≥max(2D,d+r), the [cutoff theorem](../Catch-Up/high-translated-cutoff-1246/theorem.md)
classifies all outcomes in one bottom-up scan of the pair spacings.
At a tie with odd r the mover wins. In even parity the mover draws
exactly below or at the computed cutoff; all other cases lose.
A fixed board is covered only up to d≤L−r. The initial-segment
draw conjecture remains open.

The proof handles continued-turn double picks and a signed tie
repair. A separate single-pick solver agreed on 1,916 initial
deficits on 90 boards, 63,572 loss-invariant states and 48,448
signed nonloss states. The supplied whole-turn replay also matched
exactly, including 9,156 positions and 91 tie repairs.
