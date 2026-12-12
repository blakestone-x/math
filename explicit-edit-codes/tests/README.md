# Finite checks

Run `python3 run_all.py` from this directory with Python 3.10+ and assertions enabled. Only the standard library is required. The runner compares standard output to the paired transcripts. The results are finite checks of particular mechanisms, alongside proofs for the general claims.

| Check | What it exercises |
|---|---|
| [Closure](closure_notes.md) | 602,356 confusable pairs in six small two-deletion models. All 296 accepted equal-hash conflicts separated. Five deliberately broken variants have concrete failing pairs. |
| [Prefix indexing](prefix_notes.md) | Signed capacity at 22,846 prefixes, including overlapping repeats, negative capacity and invalid inverse ranks. |
| [Seed compression](seed_notes.md) | Sparse projection, every one of 4,096 toy matrices, and 258,048 buffers of lengths 12–17. |
| [Witness recovery](witness_notes.md) | Fifty supplied 16-bubble configurations and an odd dependence, including recursive transfers. |
| [Trimming and sizes](boundaries.py) | Small mixed-edit graphs and literal parameter sizes in the main construction. |
| [Independent checks](referee_check.py) | 8,384 local edits, 267,661 transfers, 532,996 trims and 47,244 synthetic buffer round trips. |
| [Alternative preprocessing](selfcheck.py) | A repeat-removal alternative and buffer inversion on toy examples. |
| [Miniature code](miniature.py) | All 2,048 inputs of a toy 11-to-132-bit code and 18,432 sampled corruptions, one per ordered pair of edit types per input. The small catalogue and repeated tags differ from the general code. |
| [Overlapping endpoints](overlap_check.py) | 27,664 edits on a binary de Bruijn word, including 12,654 with overlapping common prefix and suffix. |
| [Tuple buckets](tuple_check.py) | 234,880 counts by inclusion–exclusion, 882 parity comparisons and 27 row-halving steps against brute force. |
| [Local projections](atom_check.py) | 269,504 signed spectrum differences and exact reachability of trimmed histories, including overlapping changes. |
| [Fast decoding](fast_decode_sanity.py) | 35,020 prefix scores and 166,740 interval and window filters compared with direct calculations. |
| [Activation and replay](linked_activation.md) | Two constructed rejection cases. The recovered witnesses have ranks 3 and 19. Each restores 22,832,640 active seed bits from one fewer bit and replays the rejection. |
| [Uniform and compact parameters](uniform_check.py) | 171 finite parameter settings for two constructions and 596,280 rank lengths in the optional certificate calculation. |

The last check evaluates inequalities using integer arithmetic. It cannot certify an asymptotic threshold. The integration fixture has a restricted catalogue and four active Vandermonde powers. No test measures the performance of an implementation of the full asymptotic family.
