# Fathom proof batch 1242: exact deficit-two classification for translated Catch-Up pairs

In the actual multi-pick game, at deficit two and min≥2D+r−1, a
board of r disjoint unit pairs draws exactly when r is even and
some odd-indexed pair touches the next pair. The [proof](../Catch-Up/high-translated-deficit-two-1242/theorem.md)
gives an optimal largest-counter opening in the draws and a
replacement-invariant response in the losses. Separately, boards with
no touching odd block lose for d≥2 and d+r even under min≥max(2D,d+r).
This is not a result on the initial segment draw conjecture.

Independent audit checked the four-pick same-turn exception and
height invariant. A separate C++ minimax matched 223 deficit-two
tests and 6,595 generalized cases across 19,705,907 computed
nonempty states. The supplied exact replay matches independently.
