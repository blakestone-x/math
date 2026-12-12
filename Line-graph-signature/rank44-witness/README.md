# Rank-44 attainment certificate

An initial pentagon, twenty-one square–pentagon modules and a terminal square, using the [rank-40 bridge convention](../rank40-witness/README.md), give a simple connected graph with 198 vertices, 241 edges and cyclomatic number 44. The line graph has inertia $(131,1,109)$, hence signature 22. This proves attainment, not an upper bound.

Replay `python3 verify_rank44_witness.py` or `python3 verify_rank44_witness_charpoly.py` (the second needs SymPy). The two exact outputs agree on inertia and graph hash.
