# Verification

The exact public claim is the signed normalized Gale branch e=1,r=2 with arbitrary integer residual dimensions. The strict reciprocal-squared polar surplus is > B0+11. This excludes the branch at balanced k+3t for k≥t≥4; the remaining e=0,r=4 four-distinct extra-cutter branch is not claimed.

## Execute
Python 3 with NumPy and SciPy. Observed SciPy 1.17.0:
```sh
OPENBLAS_NUM_THREADS=1 python verify.py
```
All ten partitions complete (optional numeric indices 0–9 select individual partitions). For each accepted LP certificate the numerical solver only proposes rational cut vectors and nonpositive dual multipliers; a fresh exact Fraction rebuild of the inequalities and objective lower bound proves strict exclusion. Numerical infeasibility requires a positive exact phase-slack lower bound. Exact ordering and merged-marker rejections and closed dyadic subdivision cover the domain. Enhanced leaves require every conditional sign/row disjunct. Failed certificates split or fail closed; stack exhaustion and full tree identities are checked. No numerical tolerance directly accepts a leaf.

## Observed terminal
All three actual executions (author and two nonauthor independent reviews) reproduced:
```json
{"partitions":10,"nodes":310,"leaves":160,"ordinary":30,"geometry":27,"enhanced":103,"enhanced_calls":1190,"status":"PASS"}
```
Pure four-marker partition: 297 nodes,149 leaves,19 ordinary,27 geometric,103 enhanced, depth20; the other nine partitions total 13 nodes,11 ordinary leaves. There are nine individually accepted conditional LP disjuncts per enhanced terminal leaf. Attempted calls 1190 include failed attempts on subsequently divided boxes; these are not additional terminal leaves or distinct geometric domains. The two repeat exact replays are not added to the author counts. The smallest reported ordinary bound 11.000306550336502 is a float diagnostic, not the acceptance computation.

Two nonauthor reviewers independently reconstructed the canonical geometry, signed normalization, all witness laws, exact compact truncation, coupled gamma-product inequality, complete marker and bad-row disjunction, and all mathematical and executable details of the rational LP dual verification. Both successfully executed the unchanged final source, exit zero, SciPy 1.17.0. Author replay detail in `replay.json`.

Primary arXiv:2612.30920v1 Conjecture 2.6, Hare–Jarry-Bolduc–Planiden orthogonal prior, Liu covering/centered trace, and immutable canonical Gale/weighted-transfer prerequisites are cited in the paper. No unrestricted deficit-four, absolute priority or proof-assistant formalization claim.

Root also executed the unchanged final checker independently, exit zero, identical terminal totals. PDF SHA-256: `2a6a76b1c839a7548cbc7a6d39203eba382116faaca4fb2fd4643e6dc709b8c2`.
