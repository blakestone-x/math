# Rank-62 signature-31 witness

Use a pentagon followed by 30 square–pentagon modules and a final square, with one bridge between consecutive cycles. In each internal cycle use adjacent bridge ports. The root has 279 vertices and 340 edges; its line graph has exact inertia $(185,1,154)$, giving signature 31. The [exact rank-62 theorem](../rank-sixty-two-exact-max.md) supplies the matching upper bound.

[Exact rational congruence](verify_rank62_witness.py) ([receipt](rational.txt)) and [independent characteristic polynomial](verify_rank62_witness_charpoly.py) ([receipt](polynomial.txt)) agree. Run both with Python 3, with SymPy installed for the polynomial replay.
