# Rank-78 line-graph signature witness

Start with a pentagon and attach 38 square–pentagon modules by bridges. Attach one extra terminal square by a bridge. The resulting connected simple graph has 351 vertices and 428 edges. Its line-graph adjacency inertia is exactly (233, 1, 194), so its signature is 39. This is a lower bound only; the rank-78 upper bound is not asserted.

Verify by exact rational congruence with `python verify_rank78_witness.py`, and independently by an exact characteristic polynomial with Sturm root counts with `python verify_rank78_witness_charpoly.py` (Python and SymPy). The expected output is in [replay.txt](replay.txt).
