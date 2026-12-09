# Rank-72 signature-36 witness

Use a pentagon followed by 35 square–pentagon modules and a final square, with one bridge between consecutive cycles. In every internal cycle use adjacent bridge ports. The root has 324 vertices and 395 edges; its line graph has exact inertia $(215,1,179)$, attaining 36. The [exact rank-72 theorem](../rank-seventy-two-exact-max.md) supplies the matching upper bound.

[Exact rational congruence](verify_rank72_witness.py) ([receipt](rational.txt)) and [independent characteristic polynomial](verify_rank72_witness_charpoly.py) ([receipt](polynomial.txt)) agree. Both use Python 3; the polynomial replay also needs SymPy.
