# Rank-74 signature-37 witness

Use a pentagon followed by 36 square–pentagon modules and a final square, with one bridge between consecutive cycles. In every internal cycle use adjacent bridge ports. The root has 333 vertices and 406 edges; its line graph has exact inertia $(221,1,184)$, attaining 37. The [exact rank-74 theorem](../rank-seventy-four-exact-max.md) supplies the matching upper bound.

[Exact rational congruence](verify_rank74_witness.py) ([receipt](rational.txt)) and [independent characteristic polynomial](verify_rank74_witness_charpoly.py) ([receipt](polynomial.txt)) agree. Both use Python 3; the polynomial replay also needs SymPy.
