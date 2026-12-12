# Rank-80 line-graph signature witness

Start with a pentagon and attach 39 square–pentagon modules by bridges. Attach an extra terminal square by a bridge. The resulting connected simple graph has 360 vertices and 439 edges. Its line-graph adjacency inertia is (239, 1, 199) so its signature is 40. This is a lower bound only; no rank-80 upper bound is claimed.

Run `python verify_rank80_witness.py` for exact rational congruence and `python verify_rank80_witness_charpoly.py` for an independent characteristic polynomial and exact root count (SymPy). See [replay.txt](replay.txt) for expected output.
