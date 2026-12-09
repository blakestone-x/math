# Rank-65 signature-33 witness

Use a pentagon followed by 32 square–pentagon modules, with one bridge between consecutive cycles. In every internal cycle use adjacent bridge ports. The root has 293 vertices and 357 edges; its line graph has exact inertia $(195,0,162)$, attaining 33. The [exact rank-65 proof](../rank-sixty-five-exact-max.md) supplies the matching upper bound.

[Exact rational congruence](verify_rank65_witness.py) ([receipt](rational.txt)) and [independent characteristic polynomial](verify_rank65_witness_charpoly.py) ([receipt](polynomial.txt)) agree. Both use Python 3; the polynomial replay also needs SymPy.
