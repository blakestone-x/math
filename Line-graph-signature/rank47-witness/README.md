# Rank-47 signature-24 witness

Take a pentagon followed by 23 square–pentagon modules, with one bridge between each consecutive pair of cycles. At each internal cycle the two bridges attach at adjacent vertices. This gives a connected simple graph with 212 vertices and 258 edges, hence cycle rank 47. Its line graph has inertia $(141,0,117)$ and signature 24.

- [Exact rational congruence](verify_rank47_witness.py) ([receipt](rational.txt)).
- [Independent exact characteristic polynomial](verify_rank47_witness_charpoly.py) ([receipt](polynomial.txt)). The Descartes sign-variation upper bounds for positive and negative roots sum to the nonzero degree, so both counts are exact.

Run the two scripts with Python 3; the polynomial script also uses SymPy.
