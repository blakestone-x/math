# Chebyshev ray certificates for grid q-Markov log-concavity

A partial resolution of Kantarcı Oğuz–Sagan Question 6.12, arXiv:2612.50545v1. The classification covers every positive dilation of all 5,023 primitive rays with reduced denominator at most 128. Exactly the two undilated indices (2,1) and (3,2) fail. The source already gave the first exception. We also give a reusable sufficient criterion for arbitrary primitive seeds via the trace and Chebyshev factorization, and uniformly certify the four exceptional small rays, including the horizontal axis.

This is not a finite point-range assertion: the factorization and uniform angle-box proofs certify arbitrary positive dilation. It is not a complete solution for unrestricted primitive denominators or arbitrary products of the two matrices.

Exact checkers (Python 3, standard library):

    python3 rays.py 128
    python3 special.py
    python3 axis.py

The outputs are attached. The ray enumeration checks exact sufficient conditions, the special checker tests tensor Bernstein certificates, and the axis checker gives a rigorous angle-group certificate for all d≥801 plus direct integer recursion for the first 800 powers.
