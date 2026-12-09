# Rank-64 signature-32 witness

Use a pentagon followed by 31 square–pentagon modules and a final square, with one bridge between consecutive cycles. In every internal cycle use adjacent bridge ports. The root has 288 vertices and 351 edges; its line graph has exact inertia $(191,1,159)$, giving signature 32. The [exact rank-64 theorem](../rank-sixty-four-exact-max.md) supplies the matching upper bound.

[Exact rational congruence](verify_rank64_witness.py) ([receipt](rational.txt)) and [independent characteristic polynomial](verify_rank64_witness_charpoly.py) ([receipt](polynomial.txt)) agree. Both use Python 3; the polynomial replay also needs SymPy.
