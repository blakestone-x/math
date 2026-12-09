# Rank-81 line-graph signature witness

Start with a pentagon and attach 40 square–pentagon modules by bridges. The resulting graph has 365 vertices and 445 edges. Its line-graph adjacency inertia is exactly (243, 0, 202), attaining signature 41. This attains the [proved maximum](../rank-eighty-one-exact-max.md).

Run `python verify_rank81_witness.py` for exact rational congruence and independently `python verify_rank81_witness_charpoly.py` for an exact characteristic polynomial and root count (SymPy). [Expected replay](replay.txt).
