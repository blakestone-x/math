# Row 34: a certified static comparison on 204 low-breadth words

The separate row-34 circular census supplies the six circles of
circular Manhattan breadth below four: edges 11, 12, 13, 14, 25
and 26. This comparison covers precisely their **204 linear seams**,
not all 1,122 eligible words, and does not assume their circular
census determines any linear pattern count.

A feasible score of at least **9,991,928,073** follows from the
preceding endpoint certificate and exact row-33 scores. The static
bounds computed here fall strictly below it for ten words. Four
of the ten were already ruled out by the two endpoint certificates;
these are the six additional strict exclusions:

| Cut / slot | Circular edge | Safe upper bound |
|:--|--:|--:|
| 10 / 2 | 12 | 9,987,327,482 |
| 11 / 1 | 12 | 9,947,822,617 |
| 11 / 2 | 13 | 9,972,446,284 |
| 14 / 31 | 12 | 9,976,628,599 |
| 14 / 32 | 13 | 9,951,262,730 |
| 15 / 31 | 13 | 9,988,465,597 |

Together with the five strict endpoint exclusions this is **eleven
distinct linear words excluded**. The test does not exclude any
whole circle or identify a row-34 maximizer. In particular the
bounds on many other low-breadth words remain substantially above
this feasible lower bound. The underlying bounds are rigorous, but
a broader exclusion cannot be inferred from them at this threshold.

## Safe bound construction

If a child subsequence contains a selected larger label $b$ and
omits a smaller label $a$ with no eligible selected label between
them in value or position, replacing $b$ by $a$ leaves its
standardized pattern unchanged. This lowers its binary mask on
labels. Any new pattern has a least realizing mask with 34
selected. It cannot use a mask admitting such a replacement;
if the replacement removes 34, the pattern already occurs in
the parent. An exclusion cube that would forbid the fixed
selected 34 is ignored as impossible.

Count the union of these cubes by old cardinality through
integer inclusion–exclusion, reducing redundant cubes first.
An intersection with $a$ fixed selected and $b$ fixed excluded
old labels has $\binom{33-a-b}{j-a}$ possibilities at old
cardinality $j$. A fixed exact-visit budget is enforced:
if it binds, the aborted result is discarded and a shorter
list is counted exactly instead. Signed coefficients accumulate
modulo $2^{64}$; the true completed nonnegative counts are
at most $2^{33}$ and hence recovered exactly. Since the number
of canonical masks upper-bounds the number of new patterns,
the unexcluded mask count is a safe novelty cap at each $j$.

Slot $g$ also restricts the number of selected old entries
before the new maximum to an interval with
$\min(j,g)-\max(0,j-(33-g))+1$ possible values. Together with
at most $j!$ standardized old cores, this gives a second
cardinality upper bound. Take their minimum and sum it over
$j$. Adding a verified upper bound on the actual old rotation's
score gives the illustrated upper bound on each child score.

For those old-rotation upper bounds, remove label 33 from
each of the 33 rotations of the exact row-33 winning word.
The label order left is an identifiable rotation of the
certified row-32 parent, and the position of the omitted
label identifies the unique row-33 insertion slot. The
replay checks these addresses and takes the smallest
verified bound from the earlier exact row-33 certificate
chain for each mapped word. Using only the uniform row-33
score bound would give six strict exclusions in the present
204-address scope; the transferred per-rotation bounds
give ten.

## Replay

From this directory with Python 3 (without optimization) and
a C++20 compiler:

    python3 -B replay.py ledger
    (ulimit -v 180000; python3 -B replay.py bounds)

The default sibling directories contain the earlier verified
row-33 ledgers and the two row-34 endpoint certificates;
use the path options if the layout differs. Bounds mode
reproduces all 204 cardinality tables with a 40-second cap
on the symbolic generator, then checks the strict arithmetic.
No dense profiles, full scores, or large scratch disk are used.
