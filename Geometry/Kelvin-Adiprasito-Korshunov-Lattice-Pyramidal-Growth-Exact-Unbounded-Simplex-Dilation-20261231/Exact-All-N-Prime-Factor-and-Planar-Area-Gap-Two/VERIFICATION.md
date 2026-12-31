# Verification

The main proof uses the exact visibility definition in Adiprasito–Korshunov arXiv:2612.48811v1, Theorem 1.1 and source setup, and the earlier rational Gubeladze problem. Previous even threshold pinned bdb66b56186d49bd7bb5f42f3aedc76581029784 is explicitly credited. Latest all-parameter proof is a new companion to the same geometric lattice source, not a fresh source count.

The key lower proof is entirely analytic: last interior-vertex disappearance, local cap support restriction, exact boundary chord crossing and primitive lattice segment criterion. Upper uses opposite boundary chord at exact dilation; the two-step prime case is handled separately. The standard join extension uses earlier exposed-base restriction.

Actual author V8 execution of the supplied integer checker passed:
- 300 families N=1..300.
- 4,441,745 lower boundary-pair comparisons, 8,471 support-crossing pairs, all primitive.
- 900 upper chains (300 each triangular, parallelogram and pentagonal lower polygon), 2,517 legal attachments.
- 61 N+2 prime cases.
All coordinates and determinants in the diagnostic are small safe integers, and the theorem is not inferred by finite testing. To replay with Node: `node check_exact.js`. The checker prints exact counts and fails on any violated assertion.

Scope: arbitrary planar gap<=2 exact classification, and all-dimensional standard simplex joins only. Two independent nonauthor mathematical audits reconstructed the full all-parameter proof including arbitrary planar bystander transfer, support-line limits, primitive boundary chords, prime and composite upper construction, and exact standard-join extension, with PASS. No external acceptance, Lean proof or arbitrary-volume-gap assertion.
