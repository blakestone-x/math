# Verification

## Analytical scope
- Covered alternative uses Evertse, Compositio Math. 53 (1984), 225–244, Theorem 2 (13)–(14), all infinite places. The argument bounds distinct resultant values after deletion of vanishing subsums, not original tuples.
- Noncovered alternative: residue-field polynomial fiber bounds; convergent weighted maximum order series by norm-product/Mertens; entire large-order row product; uniform relative lower bound via Cauchy and Chen et al. arXiv:2612.48630v1 Lemma 3.1 (denominator φ(M), not M; no modulus-divides-gap restriction).
- Exceptional primes and branch refinements preserve a surviving index, then the digitwise noncover lemma yields 2^{-Dr}.
- Rationality classification by ordinary Vandermonde independence, conjugate absolute-value matching and common root-of-unity orders. Coefficients belong to the reduced field by a second Vandermonde system; integrality of refined coefficients not asserted.

## Reproduction 
From this folder run `node verify.js`. Exact finite diagnostic covers degree-two examples and is not an empirical test of prime density. Observed author replay:
- 335 (P,Q,q) recurrence systems with Q=±1, P≤8 and primes ≤101 excluding discriminant.
- 582,900 same-parity pair tests; 74,978 equal residues.
- 32,924 even rank zeros; 64,260 pure U/V two-fiber checks.
- 335 split/nonsplit root-order checks.
- 3,928 nonconstant Laurent polynomial reductions in six expression templates; 192,362 fiber degree comparisons.
- 128,520 finite-interval row residue comparisons.
All exact assertions passed. The analytic proofs rather than finite tests cover arbitrary generator degree and the rationality statement.

## Reviews and source gates
Quadratic packet independently reconstructed by two cold reviewers; one reviewer separately reconstructed arbitrary-degree large-order row-product bound and rational generator collapse. A second reviewer (root) independently reconstructed both arbitrary-degree row-product and collapse as well as the base; all three scopes passed the independent analytical gates. Direct sources: Evertse PDF Theorem 2 (13)–(14); Ballot–Luca primary PDF Theorem 1 and Lemmas 16–17, and reference to Lee 2010; Chen et al. arXiv:2612.48630v1 Lemma 3.1/§9.3; Wang arXiv:2506.12047v1; Chen–Li DOI10.1080/00150517.2025.2475883 abstract only. Rolling 90-day/older search included Radomskii arXiv:2609.38207v1/2609.38408v1 (global product and gap) and Gao DOI10.3934/math.20261412 (global sparse Fibonacci sums). Exact repository snapshot 4892ae38296ef2241c93bac24ea99af83406b8c1 screened for overlap at selection; refresh before release. Search incomplete, especially unavailable full Chen–Li paper and proof registries. Priority provisional. No Lean or external peer review claimed.
