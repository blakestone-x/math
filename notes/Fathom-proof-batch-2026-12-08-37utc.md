# Fathom proof batch 37: the complete dyadic Wiesner formula in Lean

Let F_q(r) be the sum of the r-th powers of the binomial coefficients in Pascal row 2^q−1. Put E=2^q−1 and B=3q+m−3. The [exact Lean theorem](../Franel-dyadic-transfer/BinaryEqualityTie.lean) says that for every q≥2 and m≥1:

- If E and B differ, the exact 2-adic order of F_q(2^m+1) is min(E,B).
- If E and B tie, the exact order is E+2 = 2^q+1. At the tie the normalized increment has residue 3 modulo 8, which proves the extra cancellation exactly.
- For q=1 the exact order is 1.

This formalizes the remaining equality case and the complete piecewise dyadic formula associated with [Wiesner's question](https://mathoverflow.net/q/496222). It does not prove an unrestricted uniform cutoff, an odd-prime formula, or the statement for non-dyadic Pascal rows. For each fixed m the off-tie formula gives the eventual valuation B as E grows past B.

The proof and [36-module replay](../Franel-dyadic-transfer/binary-equality-tie.md) use stock Lean 4.24.0. The endpoint depends only on the standard Lean axioms; the finite check uses kernel reduction, and no separate Python checker is trusted.
