# The exact global greedy row 31

From the [certified unique row-30 parent](../row-30-global/README.md), the **unique** best linear
word in the next literal [A371822](https://oeis.org/A371822) greedy
step is

    12 25 4 17 30 9 22 14 1 27 6 19 11 24 16 3 29 8 21 13 26 5 18 31 10 23 2 15 28 7 20

It inserts 31 at **old cut 0, slot 23**, between 18 and 10, and
its exact score is **1,594,754,276**. Its 465 distinct length-29
patterns agree with the separately verified row-31 case of
[A371823](https://oeis.org/A371823). Its circle is edge 23,
the unique edge preserving both circular three-deletion equalities
in the preceding structural analysis. This now proves preservation
at the **actual greedy row 31**, not persistence at all sizes.

This is a maximum over the permitted next-step candidates of this
pinned greedy parent; it is not an unrestricted maximum over
all permutations on 31 letters or an all-size proof.

## Scope and exact comparison

There are **930** distinct candidates, one for each pair of a
rotation of the 30-letter old parent and one of its 31 linear
insertion slots. Removing 31 recovers that unique cut and slot.
Equivalently, there are 30 child circles and 31 linear seam
orientations per circle; the replay independently constructs both
sets and checks equality. The edge address of cut $c$ and slot
$g$ is $(c+g)\bmod30$. Slots 0 and 30 at the same old cut
are different words of the same child circle (new maximum first
and new maximum last).

1. A [static score certificate](static-bounds.txt) strictly rejects
   **903** candidates. At this point only 27 candidates remain,
   on edges 12, 13, 22, 23 and 24.
2. Using [exact early-layer counts](depth12-bounds.txt) through
   at most **12 selected older letters**, 23 of those 27 lose.
   The four residual candidates are all rotations of edge 23.
3. One further exact old layer for **just two** candidates gives
   [the following bounds](depth13-bounds.txt):

   | Parent cut / slot | Score or admissible upper bound |
   |---|---:|
   | 0 / 23 | **1,594,754,276 exact** |
   | 12 / 11 | 1,592,061,157 exact |
   | 13 / 10 | at most 1,592,022,119 |
   | 19 / 4 | at most 1,593,042,839 |

The complete exact profiles are [the winner](challenger-0-23.txt)
and [the other fully scored residual](challenger-12-11.txt).
Only these two full profiles are required in this certificate.
The largest upper bound on any other candidate is **1,594,746,008**
at cut 23, slot 19, so the actual winning gap is at least **8,268**.
No assertion identifies the global runner-up: its score lies
between 1,592,061,157 and 1,594,746,008 inclusive.

## Why the caps are admissible

A candidate's score is its old rotation's score plus the number
of genuinely new patterns containing the inserted maximum.
We use the separately certified [old winning circle's rotation
bounds](parent-edge0-shadowed.txt), capped by the pinned exact
row-30 global score. For the old rotations starting at 12 and 10
we use their exact scores 781,538,861 and 781,190,123, respectively.
The old bounds are inherited inputs, not re-estimated from the new row-31 data. [The parent replay](../row-30-edge0/README.md) regenerates them from exact cyclic prefixes and subtracts the whole-word swap-shadow tail. From here, run `(cd ../row-30-edge0 && python3 -B replay.py edge)`, followed by `cmp parent-edge0-shadowed.txt ../row-30-edge0/edge-0-shadowed.txt`.

For values $a<b$, a downward swap preserves the pattern of an
embedding selecting $b$ if it omits $a$ and all values strictly
between $a,b$ in position or value. The lowest numeric subset
representing a genuinely new pattern contains 31 and meets no
such downward swap. Fix 31 as selected. A recognized swap is
therefore a cube of old-value decisions (one required inclusion,
unless it replaces 31, and a set of required omissions).
Remove cubes subsumed by another cube. Exact conflict-pruned
inclusion–exclusion counts the union, or its cardinality
coefficients, modulo $2^{64}$. The actual counts are at most
$2^{30}$, so each result is recovered exactly. Whenever the
traversal reaches its fixed node budget it discards the incomplete
sum, keeps a smaller initial list of cubes, and starts over.
Omitting some swaps only weakens the upper bound.

If $U_j$ is the number of old $j$-subsets outside the accepted
shadow union, there are at most $U_j$ new patterns using $j$ older
values. For the 27 survivors we regenerate [these caps by
cardinality](tail-input.txt). After exact new counts $\nu_j$
through old size $k$, the score is at most
$$
 U_{\rm old}+\sum_{j=0}^{k}\nu_j+\sum_{j=k+1}^{30}U_j .
$$
The [partial scorer](partial.cpp) uses exact integer keys:
the core's standardized pattern, and the rank-position at
which the new maximum is inserted. Each key uniquely determines
the standardization, and keys already realized in the old word
are marked before counting genuinely new ones. The [full
scorer](exact.cpp) applies the same reversible representation
using temporary files for the old subset IDs. It keeps only the
bitsets and rank table for the current layer in memory.

## Replay

From this directory, using Python 3 and a C++20 compiler:

    python3 -B replay.py ledger
    python3 -B replay.py bounds
    (ulimit -v 700000; python3 -B replay.py scores)

Ledger mode rechecks the two independent candidate enumerations,
all coordinates, residual sets, arithmetic, and exact-profile
sums; it does not re-score the records. Bounds mode regenerates
the 930 static bounds, the 27 cardinality caps and partial scores,
and the two depth-13 exclusions. Scores mode recomputes both
full profiles using disk-streamed IDs. The optional shell memory
cap above targets the profile replayer; it needs about 1.3 GB of
temporary storage. Run the bounds without that tighter cap.
The shorthand all mode runs both expensive replays sequentially.

No unrestricted exact sweep is involved.
