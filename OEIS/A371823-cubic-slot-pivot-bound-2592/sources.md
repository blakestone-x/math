# Sources, dependencies and finite checks

## Scope

The finite estimate has no structural hypothesis on the host. The cubic sum in (1) is weighted; when the occupancy ratio is arbitrarily small it does not by itself control the unweighted total at the same scale. The extra unweighted term and the stated occupancy corollary specify exactly which pairs are covered without a weight.

The following links refer to the repository at commit `2de5d268b77cccd1dd426659452782ad484addb2`. Hashes are for the exact theorem files.

* [2573: recovering total prefix-rank excess from the insertion score profile](https://github.com/blakestone-x/math/blob/2de5d268b77cccd1dd426659452782ad484addb2/OEIS/A371823-rank-score-profile-2573/theorem.md)

SHA-256: `ab1775006636692df3dc6cd881426ec1c940a60c3852c0074948262eba4c2a9d`.

Only the actual-row corollary uses a theorem from this list. It imports §1, greedy consequence (3) of 2573 for the indicated maximizing insertion paths (with or without cyclic shifts, according to the rule fixed for that path). The cost there is the same $W_x$ and the same scale $L$. The exceptional-set statement concerns weighted mass, not a bound on the number of late exceptions.

* [2567: multiscale pivot geometry](https://github.com/blakestone-x/math/blob/2de5d268b77cccd1dd426659452782ad484addb2/OEIS/A371823-multiscale-pivot-geometry-2567/theorem.md)

SHA-256: `a5e14a04e89a7820051bc0420f394201495f5a933d9f0b3ce3cdf4f92f154f70`.

The fair-mask matching method and short-range transfer come from this work. The transfer is proved again here. The cubic weight here instead uses occupancy in a type's slot square, and gives a different criterion for counting unweighted pivots.

* [2534: sharp one-site pivot bound](https://github.com/blakestone-x/math/blob/2de5d268b77cccd1dd426659452782ad484addb2/OEIS/A371823-sharp-one-site-pivot-bound-2534/theorem.md)

SHA-256: `3a8125b3124b8031a4af982317a6cdc62445f815331a17850c009148a3e77a88`.

* [2551: fair-mask one-site aggregate](https://github.com/blakestone-x/math/blob/2de5d268b77cccd1dd426659452782ad484addb2/OEIS/A371823-fair-mask-one-site-aggregate-2551/theorem.md)

SHA-256: `b484505dd721dc908c8dd5de0136745c5eb5167f0ce9674d516e22f1f585f676`.

These provide background on the slot-pair encoding and the difference between one-site and summed estimates. No separate lower-bound construction is used. This is a mathematical research note, not a priority or external-review claim.

## Reproduction

Run from this directory with Python 3.10 or newer and assertions enabled:

```
python3 -IB verify.py
```

Compare standard output with [replay.txt](replay.txt). No network access, external packages, random data, or floating-point computations are needed.

* `fibers` enumerates every host of lengths 2 through 6 and all masks, using zero-based site coordinates. It checks matched through-count identities in both orders, cross-site slot injectivity within each repeated type, ambiguity at the preceding gap for singleton through-ranks, the elementary bound before transfer, and last-label transfer at test scale $L=1$ whenever the full-list coverage criterion applies. To exercise both neighborhood cases on small hosts it uses the actual maximum matched displacement $d$ of each repeated type in place of $8D$, then $2d$ in place of $16D$. It checks the collective slot capacity and the source of every possible selected baseline mate. A center in this output means a type/site pair with a positive number of pivots.
* `lists` checks scaled list models on all the same hosts with radii 1 and 2, dyadic levels 1, 2 and 4, positive synthetic weights $w_z$, and rational spreading parameters $T_z=w_z^2/q^2$. At each gap it tests every nonempty subfamily of the eligible centers charging that gap. It checks containment in the largest-radius reference list, exact incidence summation and the capacity bound with overlapping neighborhoods. It tests the integer clipping bound only when $T_z\le m$ as required; the final clipping counter records instances where one side is shortened.
* `scales` checks the actual large-center constants and exact rational arithmetic of §§3–5 for $m=2^e$, $1\le e\le300$, including selected diameters up to the fair ceiling and pivot counts up to the slot ceiling. It checks both sides of (7), clipping at three locations including an endpoint and the cancellation in the cubic charge. The output distinguishes all three possible comparisons between $T_z$ and $D$. These numerical parameter tests do not imply realization by a permutation.

The scaled models are diagnostics, not proofs by exhaustive search. The full argument, including the uniform probability bound for the deterministic menu, is in [theorem.md](theorem.md).
