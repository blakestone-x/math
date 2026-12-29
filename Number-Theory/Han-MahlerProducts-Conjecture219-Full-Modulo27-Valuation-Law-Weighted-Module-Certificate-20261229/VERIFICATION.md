# Verification record

## Primary exact certificate

`verify.js` (11,367 bytes), SHA-256
`6a7bd397c996489ca41dde2d810f95150ec5e5e4957430f4594393ba1f0d469d`

The standalone Node checker completed with exit code 0, both in its author's run and in a separate root replay. It verified the exact continued fraction preperiod 1/period 8, trace (1+z^6-z^9), and initial denominator identities. The exact reachable-module outputs were:

- scalar modulo 3: 8, 14, 14 inserted generators for the three lowest digits;
- scalar modulo 9: 42 inserted generators, 6 swaps, 34 annihilator checks;
- five simultaneous cross identities: 44, 39, 45 inserted generators in the three comparison states (128 total), 23 swaps, 103 annihilator checks.

Every accepting discrepancy was zero and all queues exhausted. These are forward-invariant module certificates; no index cutoff is used.

## Independent cold audits

Two separate independent mathematical reconstructions returned HARD PASS.

1. One independent implementation used separate unit/torsion module closure, yielding 35 scalar-mod9 generators and 120 cross generators (43/36/41), with 1,080 cross transitions. It separately verified 101 scalar and 845 cross polynomial contractions, and 299 direct Hankel determinants for n=2..300.
2. The supplementary `verify_independent.py` (6,361 bytes), SHA-256 `409728282ab10bcd715988ef2615c80b9aed80e2f7011c1c65489a54451f6492`, reconstructs the representation with tuple exponents and Python/SciPy sparse matrices. Its independent closure retains both torsion and unit pivots without the primary checker’s swap or annihilator scheduling. It found scalar-mod3 counts 8/14/14, scalar-mod9 count 39, cross counts 44/38/45, all accepting discrepancies zero. The same reviewer separately reconstructed the continued fraction and checked all 149 direct determinants n=2..150.

These independent module counts differ because generating sets and reduction strategies differ, not because the output law differs. All mathematical scopes, coefficient-index padding, ring orientation, cross identities, Schur isotropy and the full deduction were checked. The independent finite determinant checks are diagnostics only; the all-word module proof supplies the infinite conclusion.

## Priority and scope

The source's revised author PDF retains Conjecture 2.19 and explicitly leaves the mod27 gap automaton unwritten. The current source-linked repository and targeted registry searches gave no matching completed result at the time of preparation. Prior modulo9 gap/automaton theory, classical continued fractions and prime-power Cartier extraction are credited. Priority remains provisional. No external peer review, formal Lean verification, or other conjecture claim.


## Partial Lean verification
The abstract reachable-module implication has a pinned local kernel proof (seven declarations, 14 standard-or-fewer reports, Full and independent importer replays): [lean/reachability](lean/reachability/README.md). The actual numerical certificate and full Hankel theorem are not Lean-formalized.
