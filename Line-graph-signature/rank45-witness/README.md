# Rank-45 lower witness

Start with a pentagon and append twenty-two square–pentagon modules using the [same bridge convention as rank 43](../rank43-witness/README.md). The simple connected graph has 203 vertices and 247 edges and therefore cyclomatic number 45. Its line-graph adjacency inertia is $(135,0,112)$, so its signature is 23. Replay `python3 verify_rank45_witness.py` for exact rational congruence and `python3 verify_rank45_witness_charpoly.py` for independent exact characteristic-polynomial verification (SymPy). Both receipts agree on the canonical graph hash.
