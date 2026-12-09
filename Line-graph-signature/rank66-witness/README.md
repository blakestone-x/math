# Rank-66 signature-33 witness

Use a pentagon followed by 32 square–pentagon modules and a final square, with one bridge between consecutive cycles. In every internal cycle use adjacent bridge ports. The root has 297 vertices and 362 edges; its line graph has exact inertia $(197,1,164)$, attaining 33. The [exact rank-66 theorem](../rank-sixty-six-exact-max.md) supplies the matching upper bound.

[Exact rational congruence](verify_rank66_witness.py) ([receipt](rational.txt)) and [independent characteristic polynomial](verify_rank66_witness_charpoly.py) ([receipt](polynomial.txt)) agree. Both use Python 3; the polynomial replay also needs SymPy.
