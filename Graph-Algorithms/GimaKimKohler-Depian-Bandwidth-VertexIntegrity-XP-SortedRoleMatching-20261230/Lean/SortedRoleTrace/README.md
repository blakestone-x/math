# Fixed-bucket bandwidth layouts and sorted-role prefix plans

The Lean theorem `BandwidthSorted.DPTrace.fixed_bucket_layout_iff_accepted_trace` gives an equivalence between a literal vertex-to-slot bijection satisfying all assigned-bucket edge-span constraints and an accepted cumulative-count dynamic-programming trace.

The formal development includes arbitrary role and named-separator types, role multiplicities, simultaneous sorted-rank matching, separator checks, exact prefix-count extraction and reconstruction, and a bijection between the bucket slot model and actual positions with a shortened final bucket.

This proves the central fixed-bucket equivalence used in the [Bandwidth XP algorithm](../../README.md). The separator enumeration, graph diameter bound, type guessing, and global running-time analysis are in the accompanying mathematical paper.

[Source](BandwidthSorted.lean) · [Build](build.sh) · [Proof records](VERIFICATION.md)
