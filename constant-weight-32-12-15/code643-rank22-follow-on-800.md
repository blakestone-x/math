# Five follow-on deletions from every rank-22 neutral exit

Start from [Blake's original 643-word code](code643.txt), of length 32, weight 15 and minimum distance 12. [Batch 796](code643-ambient-five-796.md) found 96 neutral four-for-four neighbors of this original code. Exactly 20 have affine rank 22. This note identifies all 20 and proves:

**No strict gain is possible with at most five further deletions from any of these 20 rank-22 neighbors, allowing every weight-15 word as a potential addition.** This is not an arbitrary nine-deletion bound about the original seed, a five-deletion bound about every other neutral neighbor, or a global bound for constant-weight codes.

A blocker is a word of the starting code at distance less than 12. A word outside the original seed with at most five blockers against such a neighbor had at most nine blockers originally, because its four original deletions could erase at most four blockers. It is therefore sufficient to scan the full weight-15 layer once through nine original blockers; also try the four originally removed seed words as incoming words at each neighbor, and exclude all current incumbents. The two scanner modes agree on the full original histogram through nine,
\[
 (0,7,200,1118,4680,12466,25121,44268,93012,252579),
\]
the 20 rank-22 exits, their incoming and outgoing words, and all exact per-neighbor counts.

Across the 20 neighbors, the numbers of compatible sets of one through six incoming words whose **union** of blockers fits five deletions are respectively
\[
 330939,\quad 4473432,\quad 3061783,\quad 240392,\quad 1848,\quad0.
\]
The largest candidate pool has 17,570 words. Every listed set was tested for gain. If a larger incoming set could improve at this budget, any six of its words would already improve, so the search is exhaustive at the stated scope. Some equal-size moves exist; no larger code was obtained.

The [C++20 checker](verify-code-rank22-follow-on-800.cpp) can be compiled in default and `-DALT` modes. The first visits increasing coordinate tuples and updates blocker sets using the swap; the second visits upper-bit banks with fixed-weight next masks and directly recomputes blockers against each modified seed. Both calculate rank with opposite binary pivot conventions. The [complete common replay](code-rank22-follow-on-800.out) lists the exact swap words for all 20 exits; the two native output files are byte-identical. Check the original seed's SHA-256 `2965e01080a94d7f5cb8ff6e8409d2397231bc6e6e2a034eb0ba020bb4239522` before running.
