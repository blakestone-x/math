# Row 33 linear seam: one bounded depth-11 tier

The [row-33 unique-circle certificate](../row-33-offedge-caps/README.md)
shows any maximizing A371822 word has circular edge 0. Its prior
linear-score ledger left 21 possible seams. The independently exact
incumbent, cut 20 / slot 12, still has score **6,617,973,188**.
This tier restricts exactly the 20 remaining unscored edge-0
addresses. Nine are strictly beaten using old-core depth at most 11.
A separate earlier-row cap yields one more strict exclusion. Exactly
**11** linear seams remain: one exact incumbent and ten unscored.
No total score of a new word is computed.

The ten surviving unscored cuts, all at slot $32-c$, are
4, 6, 7, 15, 17, 18, 19, 21, 22 and 23. The three largest
remaining upper bounds are 6,652,430,250 (cut 21 / slot 11),
6,638,533,802 (cut 19 / slot 13), and 6,635,254,081
(cut 22 / slot 10). These are bounds, not runner-up scores.

## Two safe refinements

For a candidate, decompose its child score into the old rotation's
score and the sum of novelty increments at child length $j+1$.
Intersect the inherited one-swap and pair-swap upper counts on
novelty at each old-core cardinality $j$, and the position/factorial
cap $(\min(j,g)-\max(0,j-(32-g))+1)j!$. The shallow routine
computes the novelty increments through at most $j=11$ exactly:
the old standardized core ID and the number of old entries before
the new maximum determine the entire key. The difference between
the realized keys and keys of previously existing patterns is
the required increment. The old-ID recurrence enumerates increasing
old-label masks and uses exact ranks in occupied-key bitmaps.
Use the exact increments where available and retain the proven
tail upper bound. Stop early only for a strict comparison below
the exact incumbent.

For each of the 20 old orientations, removing 32 recovers
an insertion address of the preceding row-31 word. The input
derivation checks that reinserting 32 at that address yields
exactly the required old orientation. The old-paired executable
applies the verified two-swap shadows at that earlier address
under the same 2,200,000-visit fallback and 15 fixed-literal cap.
At old row 32, use the pinned row-31 rotation cap plus the sum
of the layered swap and position/factorial upper bounds, with 31
old labels rather than 32. This gives a valid upper bound for
the row-32 word. The smaller of this bound and its previously
archived score cap can replace that old-score term in the
row-33 inequality, without changing any novelty count.
Eleven of the twenty old caps improve under this transfer.

In particular cut 14 / slot 18 has depth-11 bound 6,620,162,405
before this replacement. Its old rotation cap drops from
3,243,684,131 to 3,235,090,997, giving the strict final upper
bound **6,611,569,271**. The other nine strict comparisons
were already strict without the transferred old caps.

## Replay

From this directory run Python 3 without optimization and a C++20
compiler:

    python3 -B replay.py ledger
    python3 -B replay.py old
    (ulimit -v 930000; timeout 180s python3 -B replay.py bounds)

The virtual limit is in KiB. The depth-11 scorer is hard-limited
to these 20 addresses and at most 25 seconds per old cut in
the replay. No large scratch files are used. The original
shallow run completed in 121.942 seconds at the stated cap.
The modes respectively check the ledger, regenerate just the
20 old paired-shadow upper bounds, or also regenerate every
exact shallow comparison. The switches --unique, --paired,
--scored and --prior select the aligned prior certificate directories.
