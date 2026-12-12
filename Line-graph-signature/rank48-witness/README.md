# Rank-48 signature-24 lower witness

Take a pentagon followed by 23 square–pentagon modules and one final square, joining consecutive cycles by bridges. At each internal cycle the two bridges attach at adjacent vertices. This gives a connected simple graph with 216 vertices and 263 edges, hence cycle rank 48. Its line graph has inertia $(143,1,119)$ and signature 24. **This is a lower bound only**; it does not establish the rank-48 maximum. The [exact theorem](../rank-forty-eight-exact-max.md) proves the matching upper bound.

- [Exact rational congruence](verify_rank48_witness.py) ([receipt](rational.txt)).
- [Independent exact characteristic polynomial](verify_rank48_witness_charpoly.py) ([receipt](polynomial.txt)). The Descartes sign-variation upper bounds for positive and negative roots sum to the nonzero degree, so both counts are exact.

Run the two scripts with Python 3; the polynomial script also uses SymPy.
