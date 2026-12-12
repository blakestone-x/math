# Row 33: the unique maximizing circle is edge 0

From the independently certified unique row-32 parent, every
maximizer in the next literal [A371822](https://oeis.org/A371822)
greedy step lies on the **same child circle modulo rotation**.
It inserts 33 between 20 and 12, at circular edge 0. One
representative of this circle is

    12 25 4 17 30 9 22 14 1 27 6 19 32 11 24 16 3 29 8 21 13 26 5 18 31 10 23 2 15 28 7 20 33

This statement does **not** say its 33 linear rotations
all maximize. Previous work and these new bounds leave
21 linear addresses, of which the cut 20 / slot 12
incumbent is exactly scored and **20 are not fully scored**.
The maximizing linear word and its score remain unresolved.

## The two persistent circular equalities

Write $\operatorname{cstd}$ for standardization followed by
rotation to put label 1 first. A deletion set always means
labels, not positions. In every greedy row-33 maximizing
circle $q$, the tracked equalities are precisely

$$
\operatorname{cstd}(q\setminus\{1,2,5\})
=\operatorname{cstd}(q\setminus\{3,32,33\}),
$$

$$
\operatorname{cstd}(q\setminus\{1,2,18\})
=\operatorname{cstd}(q\setminus\{16,32,33\}).
$$

The earlier [row-33 structural proof](https://github.com/blakestone-x/math/blob/4cb0b3de5f56e59f6c37f0b1ab10e8ff5ba1d49c/Golden-permutation-patterns/row-33-structural/README.md)
shows that exactly edge 0 preserves either equality, and
then preserves both. The new comparison shows that this is
not merely an allowable edge: every actual greedy maximizer
uses it. No persistence at later sizes is claimed.

## Seven strict exclusions

The two predecessor ledgers were independently replayed and
archived in [batch 224](https://github.com/blakestone-x/math/commit/670e8d15f1d5bc998fc5e628b7bbfc4382be4668).
The exact incumbent (old cut 20, insertion slot 12) has
**6,617,973,188** distinct nonempty linear standardized
subsequences. Its full child and old rotation profiles are
in exact-20-12.txt in that predecessor; the file SHA-256 is
113c3b29fc181ad50a8bbbb34f4cafdf6c224d9c748905738d968eadadea040e.

There are 1,056 eligible words. The predecessor ledgers
exclude 396 by structural breadth, a further 618 by the
initial finite score comparison, and a further 14 by
simultaneous replacement shadows. They leave 28 words, of
which precisely the following seven have a nonzero circular
edge $(c+g)\bmod32$. All seven are now strictly beaten by the
exact incumbent.

| Cut | Slot | Circular edge | Last exact core size | Final upper bound |
|--:|--:|--:|--:|--:|
| 1 | 19 | 20 | 10 | 6,612,724,217 |
| 19 | 14 | 1 | 9 | 6,617,926,075 |
| 20 | 11 | 31 | 12 | 6,612,409,361 |
| 20 | 13 | 1 | 12 | 6,614,259,853 |
| 21 | 10 | 31 | 11 | 6,611,551,413 |
| 21 | 12 | 1 | 11 | 6,611,728,264 |
| 31 | 21 | 20 | 10 | 6,611,070,000 |

The complete combined ledger has no nonzero-edge address
above **6,617,926,075**, at least **47,113** below the exact
incumbent. This is a certified separation from other circles,
not an exact runner-up score or a separation between the
remaining seams of edge 0.

## Why each upper bound is valid

For cut $c$, slot $g$, let $\nu_j$ count distinct new
patterns at child length $j+1$. Each new pattern uses the
new largest value 33. Its key is the old core's standardized
length-$j$ pattern and the number of selected old entries
before 33. This uniquely determines the standardized new
pattern. Thus the total child score is the old score plus
$\sum_j \nu_j$.

Use the intersection of the one-swap and paired-swap upper
counts at each old cardinality and the position/factorial cap
$R_j j!$, where $R_j=\min(j,g)-\max(0,j-(32-g))+1$ counts
possible insertion ranks. At cut 20 the independently scored
old rotation supplies its exact score 3,244,018,303 and
exact core profile $P_j$ (with $P_0=1,P_{33}=0$). Its number
of new keys is bounded also by $R_jP_j$ and by
$(j+1)P_j-P_{j+1}$: the latter is the number of keys among
*all* insertion ranks that are not already used by any old
pattern of size $j+1$. For other cuts use existing old-score
upper bounds. The executable counts $\nu_j$ exactly through
a shallow prefix and retains the proved upper counts for
the remaining layers.

Dense IDs are ranked exact bitmaps, not hash fingerprints.
The old core-ID table is by increasing mask on the old labels.
At a fixed largest available old label $v$, masks below the
corresponding bit comprise an initial segment of that table.
Iterating $v$ in order, and masks within each initial segment
in order, generates the next layer in its own increasing mask
order. All slots at a single cut share this old table, while
each slot uses a separate realized-key bitmap. Subtract
the old-key bitmap before counting the new keys. Replacing an
upper-bound layer with this exact cardinality only lowers the
total upper bound and cannot discard ties incorrectly.

## Replay

Requirements: Python 3 without optimization, C++20, and the
two verified predecessor directories. From this directory in
the repository layout:

    python3 -B replay.py ledger
    (ulimit -v 1720000; timeout 180s python3 -B replay.py bounds)

Both commands support --paired and --scored for alternative paths
to the paired-shadow and finite-scope predecessor directories.
The first rederives all layered caps and checks all 1,056 addresses
against the merged ledgers. The second regenerates all seven
bounded exact comparisons. It invokes the compiler once and
runs exactly five old cuts in sequence (one run per cut, shared
across slots at that cut), with at most 45 seconds per cut.
The core-depth limit 12 and exact seven-address scope are enforced
in the executable; no full profiles or disk-stream score runs
are involved. Temporary disk space is only for the compiled
executable. Measured runtime for the full replay is below a minute
in the reference environment under the 1,720,000 KiB virtual-memory
cap.
