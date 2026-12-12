# Exact global greedy row 33 for A371822

From the certified unique row-32 parent, the **unique** best
linear word at the next literal [A371822](https://oeis.org/A371822)
greedy step is

    13 26 5 18 31 10 23 2 15 28 7 20 33 12 25 4 17 30 9 22 14 1 27 6 19 32 11 24 16 3 29 8 21

This is **cut 20 / insertion slot 12** in zero-based
coordinates; on the circle it inserts 33 between 20 and 12.
It has exactly **6,617,973,188** distinct nonempty linear
standardized subsequences. This proves the unique next word
among the **1,056 permitted words** from the pinned parent,
not a claim about the unrestricted optimum over all
permutations and not an all-size conclusion for
[A371823](https://oeis.org/A371823).

The pinned independently replayed full incumbent profile is
from the earlier finite-scope certificate in
[batch 224](https://github.com/blakestone-x/math/commit/670e8d15f1d5bc998fc5e628b7bbfc4382be4668),
SHA-256
113c3b29fc181ad50a8bbbb34f4cafdf6c224d9c748905738d968eadadea040e.
The earlier work also fully scored one inferior candidate.
No further full profile is computed in this last comparison.

## Coverage and strict separation

| Certified stage | Possible maximizing addresses left |
|:--|--:|
| Insertion/rotation coverage | 1,056 |
| Circular breadth and literal deletion certificate | 660 |
| Score and single-swap / cardinality comparison | 42 |
| Paired-swap certificate | 28 |
| All off-edge-0 addresses strictly ruled out | 21 |
| Depth 11 and transferred-old bound | 11 |
| Depth 12 | 4 |
| Depth 13 and inherited exact-prefix splice | 2 |
| This final symbolic three-swap bound | 1 |

Removing 33 from a child uniquely recovers its old cut and
insertion slot. The coverage check also independently generates
all 33 seams of each of the 32 child circles and identifies its
edge as $(c+g)\bmod32$. It then checks the full chain of strict
exclusions against the exact incumbent for all 1,056 addresses.
The maximum safe upper bound on any other candidate is
**6,617,926,075**, at cut 19 / slot 14 from the earlier
off-edge comparison. Thus the certified global winning
margin is **at least 47,113**. This is not a claim of knowing
the exact runner-up or its score.

## Last remaining comparison

After the [depth-13 certificate](../row-33-seam-depth13/README.md) only cut 21 / slot 11 might
challenge the exact incumbent. Its exact early novelty sum
through old cardinality 13 is **296,293,820**. The valid
parent-score cap from the earlier exact-prefix/paired-tail
splice is **3,243,954,766**. The old novelty tail upper bound
of 3,078,053,707 leaves the competitor 329,105 too high to
exclude.

A new symbolic union on this address alone reduces the tail
upper bound by **733,309**, to **3,077,320,398**. Thus

$$
  3{,}243{,}954{,}766+296{,}293{,}820+3{,}077{,}320{,}398
  =6{,}617{,}568{,}984<6{,}617{,}973{,}188.
$$

That last competitor is strictly beaten by 404,204 in the
certified comparison. No depth-14 attempt or further full
scoring is used.

## Why the three-swap upper bound is safe

For each novel pattern, select the least binary label mask
which gives it in the child. This mask must include the
inserted label 33. Fix disjoint donor and receiver triples
$D$ and $R$, with the largest label in $D\cup R$ in $D$.
Pair the two triples in their left-to-right order and require
the same internal *value* order in the two triples. A cube
requires that all donor labels be present and that the
receiver labels be absent. It also forbids any unchanged
label whose position or value falls strictly between some
donor and its receiver. Donor labels themselves are removed
from that last forbidden set, since they are not unchanged.

Replacing the donor triple by its paired receiver triple
preserves the position and value comparisons between unchanged
labels, within the triples, and between the two parts. Hence
the standardized pattern agrees. The binary mask strictly
decreases because its largest changed label was removed. The
original mask therefore cannot be the chosen representative of
a novel pattern. Project the cubes onto old labels with 33
permanently selected: omit a requirement of 33 and discard an
impossible cube forbidding 33. If a replacement removes 33,
the original pattern was in the old word, also safe to discard.

Enumerate the admissible one-, two-, and three-swap cubes for
this **single** address, with at most 15 fixed old-label literals
in the multiple-swap cubes. Precisely count their union by
cardinality with integer inclusion–exclusion. A compatible cube
intersection with $a$ required and $b$ forbidden old labels
contains $\binom{32-a-b}{j-a}$ old subsets of size $j$.
Because the true completed count is nonnegative and at most
$2^{32}$, it is represented exactly by its residue from
unsigned 64-bit arithmetic. If the 8,000,000 visit limit binds,
discard the interrupted computation and count a shorter cube
list from scratch. Dropping conditions can only weaken an upper
bound, never create an unsafe exclusion. Intersect these
cardinality upper bounds with the prior tail bounds only for
$j>13$; retain the exact earlier novelty counts unchanged.

## Replay

From this directory, with Python 3 (without optimization) and
a C++20 compiler:

    python3 -B replay.py ledger
    python3 -B replay.py bounds

The input directories are the previously verified finite-scope,
paired-shadow, unique-circle, depth-11, depth-12, and depth-13
certificates. Set --scored, --paired, --unique, --d11, --d12 or
--d13 to their paths if the layout differs. Ledger mode validates
the exact incumbent's pinned bytes, the last strict comparison,
and all previous 1,056-address coverage. Bounds mode additionally
recompiles the singleton generator and reproduces the final
cardinality table byte for byte. It uses only ordinary temporary
space for the executable, a 12-second ceiling for the symbolic
generator, and no dense subset-ID arrays or score files.
