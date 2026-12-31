# Verification

## Exact scope
Normalized extreme-simplex Gale class e=0, r=4 and arbitrary integer residual dimensions d_i≥1. Exclusion under strict cap R²−B0<12001/1000 for at most three distinct groups attaining the four axial minima. The one-selected and four-distinct uncut cases are analytic consequences of the centered-core law (the latter gives only ≥12). Four distinct selected groups plus actual extra cutters, and e=1,r=2, remain unresolved. No full deficit-four theorem or formal proof-assistant claim.

## Reproduction
Run the two exact standalone JavaScript sources:

```sh
node verify-two-selected.js
node verify-three-selected.js
```

The scales are 2^20 with outward bounds. Integer product tests verify quotient and square-root proposals; if necessary the implementations use BigInt arithmetic. Every box is either discarded by a necessary inequality/order check or certified to contradict the assumed strict cap. Closed child domains cover the parent's domain, and the terminal full binary tree identity is n=2L−1.

| Assignment partition | Nodes | Leaves | Depth | Exact category counts | Quotient fallback counter |
|---|---:|---:|---:|---|---:|
| 3+1 | 1,325 | 663 | 20 | [0,14,3,260,380,6] | 0 |
| 2+2 | 9,433 | 4,717 | 25 | [0,487,0,2227,1964,39] | 0 |
| 2+1+1 | 116,781 | 58,391 | 33 | [0,172,2,13622,4179,40416] | 0 |

All three terminal outputs are PASS, no unresolved domain. Fallback count tracks quotient arithmetic only. The symmetric 4D chart raw source (with a final newline added by the replay heredoc) had SHA256 7cd3f2828c0858d4ab3b166be87b066fc2432b3668ac691719bbcf68f38ddec4. File-level hashes of the distributed copies may differ if newline normalization is applied; terminal counts are authoritative.

## Independent mathematical and computational review
Two nonauthor reviewers independently audited the 3+1 and 2+2 proof, including weighted Jensen transfer, central cap and axial domain, trace and diagonal lower bounds, and exact checker coverage. They independently reproduced both raw terminal outputs. Pure BigInt quotient floors and square-root floors substituted in the checker produced the same counts.

For 2+1+1, two nonauthor reviewers independently verified the compact domain, harmonic grouped-coordinate bound, singleton convex minimization and trace supporting lines, weighted transfer, and all directed intervals. Both independently reproduced the terminal raw output; an independent pure-BigInt replacement of the arithmetic primitives also matched. The alternate primitive implementations preserve the interval and subdivision logic rather than constituting a separately implemented geometric certificate. These are repeat validations, not additional distinct boxes or discovery counts.

## Source and prior
Primary source arXiv:2612.30920v1 Conjecture 2.6. Existing exact full-size 2n−2 and 2n−3 manuscripts, normalized Gale regularization, weighted shared direction transfer and Liu's centered cone-volume trace provide prerequisites, credited in the bibliography with immutable revision links. Prior review found no exact overlapping four-shared restricted theorem; this is not an absolute priority or external peer review claim.
