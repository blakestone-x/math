# Rank-86 line-graph signature witness

Take a pentagon and attach 42 square–pentagon modules by bridges. Attach one extra terminal square by a bridge. The connected simple graph has 387 vertices and 472 edges. The exact line-graph adjacency inertia is (257, 1, 214), so the signature is 43. This establishes a lower bound, not an upper bound at rank 86.

Run `python verify_rank86_witness.py` for exact rational congruence and independently `python verify_rank86_witness_charpoly.py` for exact characteristic polynomial and root counts (SymPy). See [replay.txt](replay.txt).
