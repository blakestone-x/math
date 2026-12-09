# Rank-73 signature-37 witness

Use a pentagon followed by 36 square–pentagon modules, with one bridge between consecutive cycles. In every internal cycle use adjacent bridge ports. The root has 329 vertices and 401 edges; its line graph has exact inertia $(219,0,182)$, attaining 37. The [exact rank-73 proof](../rank-seventy-three-exact-max.md) supplies the matching upper bound.

[Exact rational congruence](verify_rank73_witness.py) ([receipt](rational.txt)) and [independent characteristic polynomial](verify_rank73_witness_charpoly.py) ([receipt](polynomial.txt)) agree. Both use Python 3; the polynomial replay also needs SymPy.
