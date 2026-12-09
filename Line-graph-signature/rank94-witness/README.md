# Rank-94 witness: line-graph adjacency signature 47

A chain of cycles joined by bridges, with 423 vertices and 516 edges. Exact inertia is `(281, 1, 234)` in positive/zero/negative order. This supplies a lower bound only.

`python verify_rank94_witness.py` uses rational congruence. `python verify_rank94_witness_charpoly.py` independently constructs the graph and counts the characteristic polynomial's positive and negative roots using purely real-rootedness and integer sign variations (SymPy). Both agree with the [replay](replay.txt).
