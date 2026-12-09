# Rank-70 signature-35 witness

Use a pentagon followed by 34 square–pentagon modules and a final square, with one bridge between consecutive cycles. In every internal cycle use adjacent bridge ports. The root has 315 vertices and 384 edges; its line graph has exact inertia $(209,1,174)$, attaining 35. The [exact rank-70 theorem](../rank-seventy-exact-max.md) supplies the matching upper bound.

[Exact rational congruence](verify_rank70_witness.py) ([receipt](rational.txt)) and [independent characteristic polynomial](verify_rank70_witness_charpoly.py) ([receipt](polynomial.txt)) agree. Both use Python 3; the polynomial replay also needs SymPy.
