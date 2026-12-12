# Rank-77 line-graph signature witness

Start with a pentagon and attach 38 square–pentagon modules by bridges. The resulting connected simple graph has 347 vertices and 423 edges. Its line-graph adjacency inertia is exactly (231, 0, 192), so its signature is 39. This attains the [proved maximum](../rank-seventy-seven-exact-max.md).

Verify by exact rational congruence with `python verify_rank77_witness.py`, and independently by an exact characteristic polynomial with Sturm root counts with `python verify_rank77_witness_charpoly.py` (Python and SymPy). The expected output is in [replay.txt](replay.txt).
