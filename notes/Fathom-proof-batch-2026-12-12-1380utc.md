# Batch 1380: A nonloss threshold for punctured Catch-Up boards

[Proof](../Catch-Up/punctured-board-nonloss-1380/theorem.md) · [Exact check](../Catch-Up/punctured-board-nonloss-1380/check.py) · [Whole-turn minimax](../Catch-Up/punctured-board-nonloss-1380/turns.cpp)

For arbitrary remaining counters inside [1,N] with h holes and deficit x in the stated range, a recipient can avoid losing whenever 7x≥3N+31h+48; if the counter x is still available, 7x≥3N+24(h+1) suffices. An analytic unique-hole charging bound works under the actual compulsory multi-pick rules, without relying on how the holes arose. Independent proof and exact replay passed, including 1,124 whole-turn states. This constrains winning handoffs but does not settle the canonical starting game.
