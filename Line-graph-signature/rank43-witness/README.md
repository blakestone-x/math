# Rank-43 lower witness

Start with a pentagon and append twenty-one square–pentagon modules using the [same bridge convention as rank 41](../rank41-witness/README.md). The resulting simple connected graph has 194 vertices and 236 edges, so its cyclomatic number is 43. The line-graph adjacency inertia is $(129,0,107)$, giving signature 22. Replay `python3 verify_rank43_witness.py` for exact rational congruence and `python3 verify_rank43_witness_charpoly.py` for independent exact characteristic-polynomial verification (SymPy). The two receipts check the same canonical graph hash.
