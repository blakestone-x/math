# Rank-71 signature-36 witness

Use a pentagon followed by 35 square–pentagon modules, with one bridge between consecutive cycles. In every internal cycle use adjacent bridge ports. The root has 320 vertices and 390 edges; its line graph has exact inertia $(213,0,177)$, attaining 36. The [exact rank-71 proof](../rank-seventy-one-exact-max.md) supplies the matching upper bound.

[Exact rational congruence](verify_rank71_witness.py) ([receipt](rational.txt)) and [independent characteristic polynomial](verify_rank71_witness_charpoly.py) ([receipt](polynomial.txt)) agree. Both use Python 3; the polynomial replay also needs SymPy.
