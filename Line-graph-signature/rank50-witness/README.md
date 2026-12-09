# Rank-50 signature-25 witness

Take one pentagon followed by 24 square–pentagon modules and one final square, with one bridge between every consecutive pair of cycles. At an internal cycle, the two bridges attach at adjacent vertices. This gives 225 vertices and 274 edges. Its line graph has exact inertia $(149,1,124)$, hence signature 25. The [exact rank-50 theorem](../rank-fifty-exact-max.md) supplies the matching upper bound.

[Exact rational congruence](verify_rank50_witness.py) ([receipt](rational.txt)) and [independent characteristic polynomial](verify_rank50_witness_charpoly.py) ([receipt](polynomial.txt)) agree. Run with Python 3; the latter also uses SymPy.
