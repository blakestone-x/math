# Rank-60 signature-30 witness

Use a pentagon followed by 29 square–pentagon modules and a final square, with one bridge between consecutive cycles. In each internal cycle use adjacent bridge ports. The root graph has 270 vertices and 329 edges; its line graph has exact inertia $(179,1,149)$, giving signature 30. The [exact rank-60 theorem](../rank-sixty-exact-max.md) gives the matching upper bound.

[Exact rational congruence](verify_rank60_witness.py) ([receipt](rational.txt)) and [independent characteristic polynomial](verify_rank60_witness_charpoly.py) ([receipt](polynomial.txt)) agree. Run the scripts with Python 3 and use SymPy for the polynomial replay.
