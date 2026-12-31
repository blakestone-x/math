# Exact extension stability of geometrically irreducible Galois-orbit linear systems

A research companion to Asgarli–Ghioca, arXiv:2612.47648v1. The source establishes the maximum dimension over the initial finite field; that result is credited, not claimed new.

## Main results
- Exact integer capacity criterion for a generic Galois orbit (and arbitrary finite Frobenius-stable point sets) to admit a geometrically reducible member after any scalar extension. A failure certificate works for arbitrary point sets, without general position.
- Simultaneous general evaluation position with an explicit large-field threshold and positive proportion.
- For source-size point systems at degree m=binom(n+d−1,n), initially good generic systems remain good over F_{q^s} exactly when m/gcd(m,s)>n. First failure is m divided by the largest divisor of m at most n. Covers all source nonexceptional point constructions for sufficiently large q.
- For all fields, source optimal quadrics constructed from linearly independent coordinates in the least odd point degree m≥n+1 remain good exactly when gcd(m,s)=1, including odd n.
- **Global upper bound and sharpness beyond point systems:** any good linear system of source upper vector dimension N_d−m has a failing extension degree at most m. For sufficiently large q, in the nonexceptional regime where the least prime divisor of m exceeds n this is attained, so the optimal first-failure degree among all such spaces equals m. For example, plane degrees 5 and 6 give 15 and 21.

The theorem does not classify all maximal spaces or assert global sharpness for m with small prime factors. General point constructions for plane cubics and quartics at the source point degree are already impossible, as noted by the source; alternative source constructions are not covered here.

See [proof PDF](paper.pdf), paper.tex and VERIFICATION.md. The Python verifier is an exact integer corroboration only; the proof is analytic. External priority and expert validation remain provisional.

**Mixed-orbit companion:** [Exact shortened-orbit stability and CRT lifetime improvement](Mixed-Orbit-Stability-CRT-Lifetime/) proves the higher-degree mixed threshold and infinite two-orbit families that beat every single-orbit system of the same point count, with explicit plane exceptions. No global arbitrary-linear-system optimum is claimed.
