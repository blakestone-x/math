# Rank-75 signature-38 witness

Use a pentagon followed by 37 square–pentagon modules, with one bridge between consecutive cycles. In every internal cycle use adjacent bridge ports. The root has 338 vertices and 412 edges; its line graph has exact inertia $(225,0,187)$, attaining 38. The [exact rank-75 proof](../rank-seventy-five-exact-max.md) supplies the matching upper bound.

[Exact rational congruence](verify_rank75_witness.py) ([receipt](rational.txt)) and [independent characteristic polynomial](verify_rank75_witness_charpoly.py) ([receipt](polynomial.txt)) agree. Both use Python 3; the polynomial replay also needs SymPy.
