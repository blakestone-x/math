# Rank-68 signature-34 witness

Use a pentagon followed by 33 square–pentagon modules and a final square, with one bridge between consecutive cycles. In every internal cycle use adjacent bridge ports. The root has 306 vertices and 373 edges; its line graph has exact inertia $(203,1,169)$, attaining 34. The [exact rank-68 theorem](../rank-sixty-eight-exact-max.md) supplies the matching upper bound.

[Exact rational congruence](verify_rank68_witness.py) ([receipt](rational.txt)) and [independent characteristic polynomial](verify_rank68_witness_charpoly.py) ([receipt](polynomial.txt)) agree. Both use Python 3; the polynomial replay also needs SymPy.
