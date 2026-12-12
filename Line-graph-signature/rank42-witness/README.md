# Rank-42 attainment certificate

An initial pentagon, twenty square–pentagon modules and a terminal square, using the [rank-40 bridge convention](../rank40-witness/README.md), give a simple connected graph with 189 vertices, 230 edges and cyclomatic number 42. The line graph has inertia $(125,1,104)$, hence signature 21. This proves attainment, not an upper bound.

Replay `python3 verify_rank42_witness.py` or `python3 verify_rank42_witness_charpoly.py` (the second needs SymPy). The two exact outputs agree on inertia and graph hash.
