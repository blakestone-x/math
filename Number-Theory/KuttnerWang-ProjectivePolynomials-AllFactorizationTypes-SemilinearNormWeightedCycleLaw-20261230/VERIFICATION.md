# Verification and priority

## Mathematical reconstruction
Two independent review passes reconstructed and accepted the full proof, including:
- the finite reduced algebra counting all equivariant Frobenius maps and invariant-subspace Möbius inversion;
- arbitrary-generator semilinear norm classes, unit norm lifting through the nilpotent filtration, finite-field descent, centralizer equality and invariant-subspace lattice compatibility;
- exact rational canonical class weights, joint factor cycle counts via powers and field norms, occurrence criterion, dimension-free total variation bound and first-order limit;
- equivalent generating-vector conditioning.

The manuscript compiled twice without errors or warnings, and all six pages were rendered and visually inspected.

## Exact finite diagnostic
Independent replay of `check.py` matched `check.out` exactly for all ten tests. The direct side enumerates every admissible coefficient vector and computes all coupled factor degrees from polynomial gcds with Frobenius powers. The model side independently enumerates ordinary norm matrices and their generating-vector tuples. It checks count equality for all joint types and total variation bounds. The diagnostic covers mismatched field exponents, the exceptional source trinomial case, odd characteristic, a noncanonical Galois generator and a proper non-prime fixed subfield.

- check.py SHA256: 38fc84a71c80bf8936249eaa01df6785a7a733aec9c1ff79efde849f40e12de4
- check.out SHA256: 70832fa9ed083d36a98cd0662ce77760277ca3a870da29ca60c83255fd22a192

This finite check is supplementary; the proof does not depend on it.

## Priority and scope
- Actual current source [arXiv:2611.18927v1](https://arxiv.org/html/2611.18927v1), Theorem 1.1 and Sections 2–3: irreducibility existence/count for all parameters, central-class counts in the simple case. These are prior.
- Direct current source and title/topic checks in the repository and live research index returned no matching packet; focused recent and historical searches returned no matching full weighted semilinear joint projective law or universal total variation bound.
- Classical antecedents explicitly cited: Shintani 1976, Ore 1934, Odoni 1999, Le Borgne 2011 (skew modules and deterministic Galois calculation), Bary-Soroker–Entin–McKemmie arXiv:2304.13709 Section 2.2, Fulman 1999, McGuire–Sheekey 2019 (root counts), Jia–Li–Sun–Yue 2026 (dimension-two trinomial factorization), Kociecki–Przyluski 1989 and Helmke–Jordan–Lieb 2016 (finite-field controllability/reachability).
- The manuscript does not claim novelty for norm descent, ordinary root orbit counting, low-dimensional prior factorization formulas, generic cyclic/generating-vector probabilities, or the source's separate irreducibility theorem.

