# Strict cyclic subset-sum orbit separation: Lean proof of the new arithmetic argument

## Exact formalized statements

For natural numbers N,k,a,b with 0<k<N, write g=gcd(N,k).
`DMP.classicalSum` is the exact signed Ramanujan expression in the
manuscript, with coefficients defined by the prime-power formula and
multiplicative product over the actual prime factorization of each
positive divisor. No inequality or injectivity of this expression is assumed.

- `classicalSum_iff`: the signed expressions are equal if and only if
  gcd(a,g)=gcd(b,g).
- `classicalSum_order`: for the least positive numerical prime power d0
  dividing g which distinguishes the two divisibility bits, the signed
  leading difference determines the strict order, exactly as in the source.
  `diff_exists` proves existence when the gcd classes differ;
  minimality is the literal predicate in the theorem and obtained by
  Nat.find in the equality proof.
- `source_subset_separation`, `source_subset_order`, and
  `source_number_of_values`: actual finite cyclic k-subset counts
  (powersetCard on Fin N, and a modular sum of the selected vertices),
  with the exact two equivalences and the divisor-count cardinality.
  These three statements have one explicit external hypothesis
  `ClassicalIdentity N k`, namely the previously known Ramanathan /
  Li–Wan count identity equating N times the literal count with the
  signed expression. The manuscript's new strict-separation proof
  is unconditional for that expression; this formalization does **not**
  independently verify the classical character/Fourier enumeration.
- `multiSum_iff`, `multiSum_order`, `necklaceSum_iff`,
  `necklaceSum_order`: unconditional strict separation and order
  for the exact two unsigned expressions in the paper, including the
  separate central-binomial exception for the multisubset weights.
  The classical interpretations of those expressions as multisubset
  and restricted-necklace counts remain cited mathematical inputs,
  not formalized count identities.

The GDRS coding reduction, multiplicities of code cosets, noncyclic
counterexample and exact affine group orbits remain in the manuscript
and are not asserted as Lean theorems here.

## Mechanism

- `Dominance.lean`: Vandermonde single summand and central binomial
  ratio prove the factor-three growth for all binomial weights, with
  exact rational strict weighted-tail dominance.
- `Ramanujan.lean`: prime-power values and their products. A general
  multiplicative two-sided interval bound proves the sharp range-width
  estimate |c_d(a)-c_d(b)|≤d without introducing a minimum-prime index.
- `Leading.lean`: gcd equivalence via divisibility by prime powers,
  cancellation of every earlier coefficient, and signed leading
  difference exactly d0 times the distinguishing bit difference.
- `Separation.lean`: actual finite divisor set, quotient injection
  into the shorter range, sharp absolute-tail bound, signed order,
  and full equality criterion.
- `Source.lean`: exact N/g,k/g scaling, signed expression and literal
  finite subset count results conditional only on the classical identity.
- `Unsigned.lean`: exact multisubset and necklace expressions, including
  their factor-three growth and strict separation.

## Provenance and clean replay

Byte-identical source manuscript at repository ref `09d66ea3`,
path `Coding-Theory/DavydovMarcuginiPambianco-CyclicSubsetSums-StrictOrbitSeparation-CompleteGDRSCosetSpectra-20261231/manuscript.tex`,
blob `3800a554894096d3a941421686e5df0ae0081f9e`,
SHA-256 `92b93ebbad6327fa4e907b866641cba2f8bcbe5154a8f70eb4e834b91e09e352`.
The source credits Ramanathan, Li–Wan, Kosters and the other antecedents;
this is a formal check of the new arithmetic argument, not a separate
priority claim.

Use Lean 4.30.0-rc1 and Mathlib commit
`a090f46da78e9af11fee348cd7ee47bf8dd219d2` with built dependencies.
Set `LEAN_BIN` and `MATHLIB_ROOT`, then run `bash build.sh`.
The script checks source hashes, recompiles every module into a clean
temporary directory, compares all axiom reports against independently
imported declarations, and checks the standard axiom whitelist.
