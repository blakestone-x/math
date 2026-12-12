# Fathom proof batch 1236: exact outcomes for high translated Catch-Up pairs

In actual multi-pick Catch-Up, take a set of r disjoint adjacent pairs,
with span D and minimum at least 2D+r−1. From a tie, the designated
mover draws for even r and wins for odd r. At deficit one, that mover
loses for even r and draws for odd r. The [theorem and verifier](../Catch-Up/high-translated-pairs-1236/theorem.md)
also show nonwin at every positive deficit under the separate stated
height condition, and a distinguished-gap strategy. The initial
segment draw conjecture remains open.

The proof preserves real turns even when a player remains behind after
a pick. Fresh replay matches 60,826 strategy branches (1,200 same-turn
continuations) and 469,395 single-pick minimax states. A separate
whole-turn subset minimax audit also matched all 924 ordinary tests
and 8,810 U, 143 T and 27 P distinguished-state checks at the minimal
stated height through span 10. Taking the largest counter at a tie is
optimal, not always uniquely so.
