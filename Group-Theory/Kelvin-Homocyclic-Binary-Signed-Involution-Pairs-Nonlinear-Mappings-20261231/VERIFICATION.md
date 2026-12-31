# Verification record

Full homocyclic signed-pair criterion: two nonauthor analytic/actual PASS reviews. Exact nonlinear base masks for C4² and C8², and proof of swap conjugacy + compatible quotient induction. Earlier stronger [ProofXiv version 3, Theorem D](https://proofxiv.org/papers/80eb8758-525d-4841-88e5-04bc53b45707), and the independently established elementary two-test results, supply the mod2 linear lifting, explicitly credited.

## Exact execution

- Author fixed-mask checker: 16+64=80 inputs; all five maps at both orders, 400 output values PASS including id−swap φ.
- Independent checker `verify-independent.js`: 820 cases, 2,584,400 outputs PASS; all involutions modulo 4 (28 cases), 8 (176), 16 (608) and explicit swap lifts through exponent parameter 9. This is an overlap/corroboration, not disjoint totals.
- Root independent audit directly checked both signs, abstract swap conjugacy, stable subgroup lift and linear cases.

## Commuting-family contrast

C4² obstruction reconstructed by two nonauthor reviewers. Eight symmetric involutions commute, opposite q-parity vector orbit consists of all eight one-odd vectors, forcing q∘φ constant if every φ+α were injective. Exact author checker confirms 8 orbit cases, all pairwise commutations, and normalized exhaustive search with 180 nodes and no common map. The graph/parity argument proves impossibility independent of search.
Elementary F2^d obstruction supplied by independent reviewer and independently reconstructed by author and root: transvections I+uℓ, u∈kerℓ, commute and act transitively on ℓ=1; same parity contradiction. d≥3 each individual paired mapping possible by prior elementary theory. No more general family characterization.

## Prior / scope

Evans EJC abelian criterion, Hall–Paige necessity; Loukaki arXiv2610.21600v2 simultaneous automorphism lists; Handelman arXiv2511.17383v2 and earlier Kelvin immutable 40e29c31999f8e0335d7afd0e62b3b3306060d3a elementary and four-unit-translate semilocal results. Earlier canonical Mixed-Cyclic-Times-Two-All-Automorphisms theorem is P2 (two prescribed maps) and distinct. Exact current/older searches homocyclic compatible involutions, rank2 nonlinear and C4/C8 swap found no matching new rank2 five-map result or C4² commuting-family obstruction; unavailable Evans later book means no absolute originality claim. The new positive scope is nonlinear rank2 homocyclic 2-power exponent≥4 with nonidentity mod2 involution, paired signs only. Elementary P2 cases are antecedents. No arbitrary P4 nor general commuting-family theorem, nor nonhomocyclic binary classification.

Runnable companion files: `node verify.js`, `node verify-independent.js`, `node verify-negative.js`.