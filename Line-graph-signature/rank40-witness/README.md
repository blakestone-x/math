# Rank-40 attainment certificate

Use one initial pentagon, nineteen square–pentagon modules and a terminal square, joined the same way as the [rank-38 witness](../rank38-witness/README.md). This graph is connected and simple, with 180 vertices, 219 edges and cyclomatic number 40. The line-graph inertia is $(119,1,99)$, hence signature 20. This is a lower bound, not an unrestricted upper bound.

Run `python3 verify_rank40_witness.py` for exact rational inertia, and `python3 verify_rank40_witness_charpoly.py` for the independent integer characteristic polynomial (requires SymPy). Their outputs are `rational.txt` and `polynomial.txt`.
