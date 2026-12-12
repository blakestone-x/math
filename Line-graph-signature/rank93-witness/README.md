# Rank-93 witness: line-graph adjacency signature 47

A chain of cycles joined by bridges, with 419 vertices and 511 edges. Exact inertia is `(279, 0, 232)` in positive/zero/negative order.

`python verify_rank93_witness.py` uses rational congruence. `python verify_rank93_witness_charpoly.py` independently constructs the graph and counts the characteristic polynomial's positive and negative roots using purely real-rootedness and integer sign variations (SymPy). Both agree with the [replay](replay.txt).
