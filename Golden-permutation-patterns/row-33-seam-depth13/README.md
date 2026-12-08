# Row 33: a bounded three-candidate depth-13 tier

This companion uses the preceding depth-12 certificate, which
left four linear seams of the already certified unique maximizing
circle. The exact incumbent is cut 20 / slot 12, score
**6,617,973,188**. Only the other three addresses are tested here.
There are two strict exclusions and one remaining challenger.
This companion alone does not identify the unique linear winner.

| Cut / slot | Upper after exact depth 13 | Upper after inherited parent splice |
|:--|--:|--:|
| 19 / 13 | 6,604,459,719 | 6,601,375,995 |
| 21 / 11 | 6,619,979,623 | 6,618,302,293 |
| 22 / 10 | 6,605,492,651 | 6,600,832,197 |

The recurrence is unchanged from the earlier certified shallow
tiers. An old standardized core pattern ID and insertion rank of
the largest label uniquely specify its child key. Compute the
novelty exactly for each old cardinality up to 13 by comparing
realized insertion keys and already-occupied old keys. Add a
valid score cap for the old rotation and keep its verified
unvisited cardinality bounds as upper bounds. This stage uses
only one child process at a time and computes no complete score.

## Inherited parent splice (no new dense computation)

Remove old-row-32 label 32 to map the three rotated parents to
row-32 insertion addresses (18,25), (20,23), and (21,22).
Each has an already verified earlier score decomposition:
a row-31 parent score cap, an exact early novelty sum through
old cardinality $d$, and shadow upper bounds in the remaining
layers. The old paired-shadow ledger from the preceding seam
tier independently supplies another set of upper bounds on
those same row-32 novelty layers.

Keep that earlier exact novelty sum unchanged. At each old layer
strictly after $d$, take the minimum of the earlier single-swap
count, the paired-shadow count, and the prior position/factorial
cap. Add these to the valid row-31 score cap. Because the old
prefix is exact, this splicing safely improves the bound on the
old row-32 word, which is the parent-score term of the row-33
candidate. It does not change any row-33 novelty count.

For cut 21 / slot 11, the old score cap drops from
3,245,632,096 to **3,243,954,766**, a gain of 1,677,330.
The revised upper bound is 329,105 above the exact incumbent,
so this address is retained here. Neither the upper bound nor the
incumbent is stated to be an exact runner-up.

## Replay

From this directory with Python 3 (without optimization) and C++20:

    python3 -B replay.py ledger
    (ulimit -v 2750000; timeout 220s python3 -B replay.py bounds)

The input directories are the verified depth-12, depth-11/old-pair,
and row-32 global certificates. Their paths may be selected with
--prior, --preprefix, and --row32. The replayer derives and checks
the splice directly against those ledgers, and re-scores only
the three bounded prefixes sequentially, with a 60-second cap per
child. The original run completed in **143.645 seconds** under
2,750,000 KiB virtual memory. There are no large scratch files.
