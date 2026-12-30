# Verification

## Mathematical checks

Two nonauthor internal mathematical reviewers independently reconstructed and passed the full field classification, including:

- The contraction argument for two and three active ports, using intrinsic admissible ranks even in a larger graph and without assuming closure under arbitrary edge deletion.
- The exact matrix construction, isotropy, rank, full rooted induction, and handling of loops, 2-cycles, bridges, disconnected fragments, optional descendant axes and parity.
- The simple-cactus counterexample and the preservation of the cactus property under forest contractions.
- The priority distinction: the characteristic-not-two result is immediate from Ganguly’s Theorem 5.1, and the literal multigraph Question 9.2 was already refuted by the Omega Institute (November 21, 2026, PR #32417). The looped triangle obstruction is expressly credited.

The second review additionally reconstructed an alternative annihilator calculation: per selected path between two active ports, endpoint values on an annihilating linear functional obey an invertible scalar relation; a fully selected odd cycle forces the relevant component’s scalar to vanish. This is consistent with the manuscript’s independent anchored column proof.

The reviews were analytical. Neither reviewer claimed an independent numerical checker replay.

## Exact author diagnostic

Run `node checker.js` (standard JavaScript, no third-party packages). The checker uses exact finite-field arithmetic over F₂ and F₄, Gaussian-elimination ranks, and a disjoint-set connected-component implementation of the Chow independence criterion. Results:

| Diagnostic | Count |
|---|---:|
| Cactus fixtures (12 designed + 110 seeded) | 122 |
| Positive graph–field cases | 189 |
| Positive F₂ cases | 71 |
| Positive F₄ cases | 118 |
| Exhaustive admissible signed selections | 603,051 |
| Chow-independent selections | 239,458 |
| Isotropy entries tested | 3,913 |
| Full matrix-rank checks | 189 |
| Mismatches | 0 |

Fifty-five negative graph–field criterion cases are skipped by the positive matrix-construction checker: their nonrepresentability follows from the analytic necessity proof, not exhaustive search over every representation. Finite checks supplement the proof and do not establish it on their own.

## Prior-art and scope

Latest source at screening was [arXiv:2611.01241v2](https://arxiv.org/abs/2611.01241v2), November 6, 2026. The [Omega Institute formal-result dossier](https://the-omega-institute.github.io/trureturing-mdbook/Problems/ganguly-2026-graphical-symplectic-joins.html) (November 21) expressly records prior refutation of the unrestricted multigraph Question 9.2 and leaves loopless closures and Question 9.1 open in that report. Source-linked, recent and older exact-concept searches, direct registry checks, and repository overlap checks found no matching complete cactus classification. Such screening is bounded and cannot establish absolute priority.

The new result is an exact cactus characterization and the resulting *simple-cactus* obstruction/closure examples. It does not purport to solve the unrestricted characterization in Question 9.1, Question 9.3, or give first refutations of the already-settled multigraph closure laws. No external peer review or formal proof certification is claimed.

PDF SHA-256: 23c2bfa1516b7800387a662208c2d05a2ae04b98941348c58959823f957624fa
TeX SHA-256: 980ef8e3a4782123dc5e22b4fa28335831ebefbf47e3e36a3619b3d95f15fe67
