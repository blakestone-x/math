# Rank-82 line-graph signature witness

Start with a pentagon and attach 40 square–pentagon modules by bridges. Attach one extra terminal square by a bridge. The resulting graph has 369 vertices and 450 edges. Its line-graph adjacency inertia is exactly (245, 1, 204), attaining signature 41. This is a lower-bound witness only, not a rank-82 upper bound.

Run `python verify_rank82_witness.py` for exact rational congruence and independently `python verify_rank82_witness_charpoly.py` for an exact characteristic polynomial and root count (SymPy). [Expected replay](replay.txt).
