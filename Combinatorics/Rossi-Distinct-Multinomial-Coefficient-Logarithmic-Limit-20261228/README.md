# Exact logarithmic law of distinct multinomial coefficients

[Complete answer to Giovanni Rossi’s Hexagon Question 3](https://hexagonmath.org/2612.00750v1): choose a multinomial coefficient uniformly from the set of distinct values, with total n. Its log divided by log(n!) concentrates at 1/2, with probability of fixed deviation at most exp(−c√(n/log n)). Stronger, all partition representations of a typical value have essentially all mass in a narrow logarithmic band around √n. The proof uses Rossi’s prior counting upper bound, independent prime-factorial valuation vectors and Brunn–Minkowski lattice expansion; no new counting asymptotic claim.

- [Exact proof of Question 3](Uniform-Distinct-Log-Limit.md)
- [All fixed factorial shifts and stable permutohedral rank spectra](All-Fixed-Shifts-and-Permutohedra.md)
- [Two independent mathematical/source audits](Audit-Hypercube.md) · [Formal lane audit](Audit-Formal.md)

Source counting and fixed-arity results credited. External review and historical priority remain provisional.

[Actual finite Lean theorem](PrimeFactorialExpansion-Lean/README.md): 53 checked declarations, independently root-replayed fresh module and importer with 106 standard-or-fewer axiom reports, no warnings or admissions. Formalizes actual factorial-product valuation, normalized fixed-shift semigroup, independent prime-factorial digit cube and finite growth via classical Plünnecke–Ruzsa, and exact bad-signature image-count upper bound across all representations. The Plünnecke route is an alternative to the prose Brunn–Minkowski argument, not a claim of new additive-combinatorics machinery. Prime availability and asymptotic concentration remain audited prose.
