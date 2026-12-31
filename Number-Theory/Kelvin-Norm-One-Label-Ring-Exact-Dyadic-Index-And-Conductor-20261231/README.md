# Exact dyadic index and conductor of norm-one label rings

Let K be a real number field, L=K(i), H the integer span of norm-one elements, and R the prior normalization (integral at nonsplit finite primes).

**New result:** 2R ⊆ H universally. If there are no ramified dyadic places, H=R. Otherwise, writing q_P for residue size and b_P for the lower ramification break at each ramified dyadic place, the exact index is

[R:H] = (product over P of q_P^((3b_P+1)/2)) / 2^(r+1),

where r is the number of such places. The conductor ideal exponents are exact: 2b if b≥3; 2 if b=1 and q>2; 1 if b=1, q=2 and multiple ramified places; 0 if b=1, q=2 and the sole ramified place. Unramified factors have exponent zero.

In particular H=R iff no ramified dyadic places, or exactly one with residue F2 and lower break one. All breaks are odd and at most half the valuation of 2. The manuscript includes an explicit family with unbounded odd breaks: K=Q(2^(1/m)), odd m≥3.

**Prior explicitly credited:** the existing Lean repository proves a nonzero integer conductor, unramified-case equality, joint residue surjectivity and elementwise power-of-two saturation. See [immutable prior commit](https://github.com/kooshi/hadwiger-nelson/commit/302a57356ad5884eeb43c6976cdae3f48cfc7e78), especially UnitRingEq.lean. We use those results as input and do not claim new normalization, general prime inversion, or graph-coloring theorem. No external priority claim.

[PDF](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](verification.md)

Exact example supplement: run `node check_eisenstein.js`. It verifies the truncated local rings for odd m=3,5,...,15, including additive closure, index, and the sharp conductor layer. Expected output: [checker-output.txt](checker-output.txt). The formula itself is proved for all indicated fields and does not depend on this check. Previously known exact quadratic case (Fischer 1990b, Theorem 5) also credited.
