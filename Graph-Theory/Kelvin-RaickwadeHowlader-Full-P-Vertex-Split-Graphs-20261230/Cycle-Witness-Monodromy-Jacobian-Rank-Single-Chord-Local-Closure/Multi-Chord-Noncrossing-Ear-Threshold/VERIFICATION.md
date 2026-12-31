# Verification

## Scope and dependency

The statement is local closure at a fixed dense inverse witness of an odd cycle (n≥5), not global property (P) or unrestricted crossing-chord families. Exact support of all requested edges is required in the approximating matrices.

The immutable parent is [Cycle-Witness-Monodromy-Jacobian-Rank-Single-Chord-Local-Closure](https://github.com/blakestone-x/math/tree/497004023a0f93c2f61ed4d1668042376b30df80/Graph-Theory/Kelvin-RaickwadeHowlader-Full-P-Vertex-Split-Graphs-20261230/Cycle-Witness-Monodromy-Jacobian-Rank-Single-Chord-Local-Closure). It supplies the cycle monodromy, inverse entry formula, old derivative quadratic-evaluation image of dimension three, and the smooth old locus. The parent expressly excludes simultaneous multiple chords.

Primary source: Raickwade, [arXiv:2612.24884v2](https://arxiv.org/abs/2612.24884v2), Theorem 4.9 and Remark 4.10 already prove global one-edge preservation for unicyclic graphs. Older unicyclic and cycle results are credited. The local obstruction here is compatible with those existence results.

## Independent mathematical review

Two nonauthor reviewers independently reconstructed the analytical argument and both returned full PASS on the noncrossing obstruction and exact ear threshold (31 December 2026). They checked:

- The dense inverse forces all projective evaluation directions distinct; the inverse-column derivative products change sign exactly on one chord arc.
- The old cycle derivative image and smooth witness locus, with one reviewer independently obtaining the monodromy rank-three condition from determinant-one recurrence transfers.
- The quotient residual implicit-function criterion, including genuine local isolation for arbitrary approximating sequences, not just a tangent obstruction; and smooth curve realization with every selected chord entry nonzero.
- The triangulation ear-deletion induction, including shared chord endpoints and no order assumption on projective evaluations.
- The sharp threshold n−2 for ear chords, using a quadratic with precisely the unselected projective directions as its zeros among the list.

## Exact checker

Run `node check.js` (plain Node.js, no dependencies).

An independent reviewer enumerated and actually ran 6,165 triangulation quotient-rank tests: all triangulations at polygon sizes 3 through 10, under three different orderings of distinct integer slope evaluations. The checker uses exact BigInt row elimination with gcd normalization. It also ran 669 ear-subset quotient-rank tests (all nonempty subsets at n=5,7,9), testing rank = 3 + min(number of selected ears, n−3). All passed.

These are independent algebraic diagnostics, not an automated proof of the implicit-function theorem. No Lean formalization or numerical perturbation simulation is claimed. All exact statements are proved analytically in the manuscript.

A two-pass LaTeX build completed without warnings, and all four rendered pages were inspected.

Priority: targeted source and older equivalent searches located the prior global graph results and the already published single-chord companion, but no exact simultaneous local statement of these two cases. This is provisional priority, not evidence of absolute novelty or external acceptance.
