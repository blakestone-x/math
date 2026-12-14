# Failed extensions and audit checks

## Treating a small scale as a stabilized crossing

The [literal replay](replay.txt) gives the following exact behavior from seeds $1,2$.

| $B$ | First output at least $B$ (index) | $\tau_7$ (index) | Later outputs below $7T$ | Maximum through stop | Final-ten targets surviving |
|---:|---:|---:|---:|---:|---:|
| 8,000 | 2,065 | 8,252 | 39 | 10,711 | 0 |
| 80,000 | 69,185 | 78,853 | 362 | 92,801 | 7 |
| 800,000 | 731,300 | 787,664 | 0 | 895,617 | 8 |

At 8,000 all eight relevant targets are open at crossing. Six remain just before the singleton 8 answered by 7,080. All six clear later via 99, exceeding the large-scale capacity of four. The first such answer is 7,990 after 8,759 and 9,398. A leading digit 9 is still available. This falsifies using the final-ten capacity at arbitrary scales. The opposite behavior at 800,000 gives no conclusion about stabilization.

## Counting requests from the wrong population

A match of 92 may have been taken through some other request. Charging every earlier match of 92 to a low predecessor would be unjustified. First remove all matches through the high-ending cutoffs. This can discard some low answers as well, which is safe for the upper bound on the number of low predecessors required by the remaining matches. The uniform fraction must be proved on this restricted language.

The existence of a low predecessor count alone gives no rarity estimate for an arbitrary high-ending pair. For instance, banning 98 as a cutoff can leave many candidates but no 98 match. The two letters in the transfer must remain available after any digit. In the separate $0r9$ estimate the initial zero supplies this property for $r$, and the singleton $r$ cutoff is handled separately.

## Losing a digit or an event

A block of two free digits has one internal 97 match. With an incoming 9 it has eleven matches, as checked in [the second transcript](checks.txt). The proof retains that join when scoring strips and counting unions. Ignoring the join is safe only in the stated direction for an upper bound on block size or a lower bound counting internal hits.

The first output at least $8T$ and the first output equal to $8T$ have different roles. The tests can coincide, and all lower bounds are for the state before the test answer. Starting an arbitrary trial from the last ten or discarding the older hole identities can change the greedy order, as the [earlier obstruction](../windows/README.md) illustrates.
