# Rank-63 signature-32 witness

Use a pentagon followed by 31 square–pentagon modules, with one bridge between consecutive cycles. In every internal cycle use adjacent bridge ports. The root has 284 vertices and 346 edges; its line graph has exact inertia $(189,0,157)$, giving signature 32. The [exact rank-63 proof](../rank-sixty-three-exact-max.md) gives the matching upper bound.

[Exact rational congruence](verify_rank63_witness.py) ([receipt](rational.txt)) and [independent characteristic polynomial](verify_rank63_witness_charpoly.py) ([receipt](polynomial.txt)) agree. Both use Python 3; the polynomial replay also needs SymPy.
