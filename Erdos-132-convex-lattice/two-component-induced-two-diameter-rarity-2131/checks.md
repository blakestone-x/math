# Reproduction and scope

Run `python3 -IB verify.py | cmp - replay.txt` (Python 3 standard library).

The proof is analytic at all sizes. The script checks each path length with a left occupied jump, right vacant or occupied, and all connected monotone staircases with each cut list length 1 through 4, including one-site extremes. It even includes the singleton-singleton case ruled out separately by geometry. The pair sets are computed by scanning the cyclic above-third-rank blocks and intersecting the two flank conditions, then compared with the noninternal table and the per-jump upper bounds. It also checks three rational guards in the main and two-vacancy proofs.

This finite diagnostic concerns necessary incidence lists and the indicated scalar checks, not Euclidean realizability or a search over all planar sets.
