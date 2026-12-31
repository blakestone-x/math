# Verification

## Scope

Universal coefficient gcd for generic m×m matrix with m≥2 and exponent s≥1, and equivalent identity of polynomials over every nonzero commutative unital ring. Matrix size one and exponent zero are degenerate integral identities; fixed finite-ring pointwise polynomial function equivalence is not classified. The modular support corollary is not an integral nonvanishing theorem.

## Mathematical audits

Two independent internal auditors (root and a fresh cold referee) reconstructed the central no-carry digit extraction, exact 2×2 specialization and coefficients, Lucas prime necessity, Kummer valuation-one at a zero/nonzero digit boundary, and all-contiguous p−1 digit binomial product modulo p². They checked every parity and prime-power case, the universal integer coefficient gcd interpretation and ring Bézout equivalence. Both also checked the optional modular coefficient support corollary: digitwise row carry exclusion follows by conservation of total, and arbitrary determinant digit expansions have unique entrywise digits. Full PASS, not externally reviewed or Lean-formalized.

## Exact finite diagnostic

Run:

```sh
node verify.js
```

Expected:

```
{"two":250,"twoCoeffs":31625,"tableCases":14,"tableCoeffs":18752,"pass":true}
```

The diagnostic enumerates every coefficient of the specialized 2×2 polynomial difference for s=1..250 using BigInt binomial coefficients and gcd. It also builds complete determinant coefficient maps by signed permutation multiplicities for m=3,s=1..10 and m=4,s=1..4. Every nonnegative integer exponent matrix with row/column sum s is generated, and the central-form product coefficient is the product of its exact integer column multinomials. It computes the difference gcd in each case and verifies determinant monomial supports against the allowed exponent tables. Independent replay returned the recorded counts. These are exact finite diagnostics, not a substitute for the analytic all-size proof.

## Attribution

David G. Glynn, The modular counterparts of Cayley's hyperdeterminants, Bull. Austral. Math. Soc. 57 (1998), Theorem 4.1, DOI10.1017/S0004972700031890, directly gives the fixed exponent p−1 identity. Eric Katz arXiv:2612.48655v1 (December 28, 2026), Theorem 1 and Proposition 3, treat exponent p^e−1 and offer four proofs. Lucas and Kummer are classical; no novelty is claimed for either. Minoru Itoh and Jimpei Shimoyoshi arXiv:2104.00838v1, J Algebra DOI10.1016/j.jalgebra.2021.03.017, concerns integral determinant coefficient nonvanishing, a distinct question.

The exact source and original primary reference were checked, together with rolling recent and older searches for determinant-power coefficient extraction, arbitrary exponents, Frobenius digits and congruence modulus. No exact matching maximal-modulus classification was found in the searched sources; registry and literature coverage is not exhaustive, so publication priority remains provisional.
