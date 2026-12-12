# Row 34: three sole surviving seams are strictly excluded

The previous complete one-swap ledger left just one surviving
linear seam in each of circular edges 12, 13 and 16. This
certificate checks **only those three words**, against the
certified feasible score of **13,166,277,450**. It computes
no exact profile, dense layer, or disk score. The three words
are strictly excluded, so all of their circles are now ruled
out, in addition to the already excluded circle at edge 17.

## Three comparisons, with the paired-only outcomes separate

| Cut / slot | Edge | Prior one-swap upper | Paired upper | Paired upper minus feasible lower | Final upper used |
|:--|--:|--:|--:|--:|--:|
| 13 / 3 | 16 | 13,179,445,403 | **13,153,148,869** | −13,128,581 | 13,153,148,869 |
| 13 / 0 | 13 | 13,205,820,518 | 13,186,650,309 | +20,372,859 | **13,014,986,611** |
| 12 / 33 | 12 | 13,206,256,738 | 13,187,040,133 | +20,762,683 | **13,014,986,611** |

The first row is a strict paired-shadow exclusion. The other
two paired bounds are valid upper bounds but are not strict
exclusions at this threshold. They are beaten instead by the
separate elementary endpoint partition proved below.

The global count is now **686 strictly excluded linear
words**, with **436** not excluded. The following maxima are
the safe upper bounds over **all 34 seams** of each excluded
circle, recomputed after the three updates:

| Excluded edge | Seam attaining the largest recorded bound | Largest bound | Strict gap to feasible score |
|--:|:--|--:|--:|
| 12 | 12 / 33 | 13,014,986,611 | 151,290,839 |
| 13 | 13 / 0 | 13,014,986,611 | 151,290,839 |
| 16 | 14 / 2 | 13,163,554,630 | 2,722,820 |
| 17 (earlier) | 17 / 33 | 13,152,488,065 | 13,789,385 |

The largest bound on edge 16 is now an earlier eliminated seam,
not the newly eliminated one. No other entire circle is ruled
out here. The exact row-34 winner and its score are unresolved.

## Symbolic paired-shadow computation

Use the verified old-score cap for each specific cut. If a
novel pattern has several realizing old masks (with the new
maximum 34 selected), choose the least binary label mask.
A simultaneous replacement of a selected donor pair by an
absent receiver pair discards the original mask if it makes
the mask smaller and preserves standardization. It suffices
that the largest changed value be a donor, that the two pairs
have the same internal value order when ordered left-to-right,
and that no unchanged selected label lie strictly between
a donor and its corresponding receiver in position or value.
The two donors themselves are not unchanged labels. If the
replacement removes 34, the pattern was old and is not novel
anyway. A cube forbidding the fixed selected 34 is impossible.

Join the paired cubes with the one-swap cubes, remove absorbed
cubes, and count union masks by old cardinality. For compatible
merged required and absent sets of sizes $a,b$, the number
at cardinality $j$ is $\binom{33-a-b}{j-a}$. The visit limit
is 2,200,000. If a count is interrupted, discard it entirely
and recount a strictly shorter cube list. Signed arithmetic
modulo $2^{64}$ uniquely recovers the completed nonnegative
counts, at most $2^{33}$. Thus the resulting unexcluded masks
are safe upper caps on novelty.

For each declared address use widths 12, 15 and 18 fixed old
literals for the paired cubes. Take the minimum separately at
each cardinality of these caps, the previously verified
one-swap cap, and the position/factorial cap. Adding the
verified old rotation cap gives the paired upper in the table.
Only strict inequality is used to reject, so possible ties are
not discarded.

## Elementary endpoint partition for cuts 13 / 0 and 12 / 33

Let $Q$ be the exact row-32 winning word, with
$C(Q)=3{,}253{,}746{,}652$ distinct nonempty standardized
linear patterns. The two row-34 words in question are
$(34,Q,33)$ and $(33,Q,34)$. This identification is verified
literally by the address mapping.

Partition subsequence embeddings by the two endpoint labels
33 and 34 they select. Embeddings selecting neither endpoint
yield at most $C(Q)$ patterns. For any of the other three
endpoint choices, the selected endpoints have fixed order,
positions at the first and/or last selected entries, and the
highest rank or two highest ranks. Thus the standardized
pattern is uniquely determined by the standardized pattern
remaining in $Q$ (which may be empty). Each nonempty
endpoint choice contributes at most $C(Q)+1$ distinct patterns.
Summing upper bounds on the four classes, even if they overlap,
gives
\[
C(Q)+3(C(Q)+1)=4C(Q)+3=13{,}014{,}986{,}611.
\]
This is a safe strict upper for both former sole survivors
and uses no row-34 scoring.

## Replay

From this directory with Python 3 (without optimization) and a
C++20 compiler:

    python3 -B replay.py ledger
    (ulimit -v 256000; python3 -B replay.py bounds)

The replayer checks the pinned full one-swap ledger, the
three exact addresses, their sole-survivor status, and the
earlier exact row-32 score. It runs only one symbolic process
at a time with a 60-second aggregate budget for the three
widths per address and 256,000 KiB (250 MiB) virtual memory.
The original per-address batches took 1.387s, 1.775s, and
1.831s. There are no large scratch files. Use
--full, --first and --row32 to select predecessor directories
if their names differ from the defaults.
