# The unique greedy permutation at row 34

1 January 2027 · Blake Stone math repository · AI-assisted research with Codex

**Theorem (computer-assisted).** Starting from the [certified row 33](../row-33-final-shadow/README.md), the unique maximizer in the next [A371822](https://oeis.org/A371822) step is

    13 26 5 18 31 10 23 2 15 28 7 20 33 12 25 4 17 30 9 22
    34 14 1 27 6 19 32 11 24 16 3 29 8 21

Insert 34 between 22 and 14 and keep the same starting position. Its score is **13,331,594,081** distinct nonempty patterns. Its nearest competitor has **13,320,361,848**, a gap of **11,232,233**. There is no tie to resolve.

The [length profile](profile.tsv) gives $T(34,32)=561=\binom{34}{2}$ for [A371823](https://oeis.org/A371823). Direct standardization of all pairs of deletions gives the same count. The minimum of circular position distance plus value difference is 7. For example, 13 in position 1 and 8 in position 33 have circular position distance 2 and value difference 5.

The [Left to Solve density step](https://lefttosolve.com/p/oeis-a371823.R2.H2) counts the empty pattern too. Here

$$ 13{,}331{,}594{,}082 - 2\cdot6{,}617{,}973{,}189 = 95{,}647{,}704. $$

Thus the claimed doubling is true for $m=33$. This calculation does not establish doubling at all later sizes or prove the full two-deletion conjecture. It uses the prior row as input and checks its successors from scratch. The programs are external to Lean.

## Candidates and scores

Let $C(w)$ count distinct nonempty standardized subsequences, with no contiguity requirement. Rotate the parent left by $c\in\{0,\ldots,32\}$ and insert 34 after $g\in\{0,\ldots,33\}$ letters. Erasing 34 and noting its position recovers both parameters. Conversely every such word arises by inserting first in the corresponding circular gap, then choosing the cut. [replay.py](replay.py) checks equality of the two literal sets, including endpoint cases. The 1,156 insertion-then-rotation choices give **1,122** distinct words.

Let $U(w)$ count patterns in $w$ that disappear on erasing its largest value. With $w_{\le n}$ the restriction to labels at most $n$,

$$ C(w) = \sum_{n=1}^{|w|} U(w_{\le n}). $$

At each level $n\le33$ the restrictions of rotations are just the $n$ rotations of the restriction. The first label identifies the rotation. [levels.tsv](levels.tsv) records the $1+\cdots+33=561$ exact contributions. Their sums give all 33 parent scores. The last contribution, for label 34, can be bounded above if the candidate is already out of contention.

| Old cut $c$ | Slot $g$ | Parent $C$ | New $U$ | Child $C$ |
|---:|---:|---:|---:|---:|
| 0 | 20 | 6,617,973,188 | 6,713,620,893 | 13,331,594,081 |
| 28 | 5 | 6,541,016,796 | 6,779,345,052 | 13,320,361,848 |
| 17 | 16 | 6,530,553,785 | 6,781,419,118 | 13,311,972,903 |
| 27 | 6 | 6,524,569,319 | 6,780,009,634 | 13,304,578,953 |
| 20 | 13 | 6,526,840,977 | 6,767,237,691 | 13,294,078,668 |
| 19 | 14 | 6,522,736,677 | 6,768,782,918 | 13,291,519,595 |
| 4 | 29 | 6,502,847,488 | 6,784,257,004 | 13,287,104,492 |
| 1 | 19 | 6,579,720,874 | 6,676,530,606 | 13,256,251,480 |

These are the eight entries evaluated exactly in the final certificate. Only the top two ranks are asserted. Among all other 1,114 words the largest certified upper bound is 13,320,315,544 at $(2,31)$, strictly below the second score. The [complete comparison](children.tsv) marks exact entries explicitly. For the remainder it gives a width parameter, an upper bound on $U$ and its sum with the exact parent score.

## How the counts are proved

### Least occurrences and partial maps

Order subsets by the integer mask on labels, with label $i$ occupying bit $i-1$. Each pattern has exactly one least occurrence. Such an occurrence contains the largest label $n$ precisely when the pattern disappears upon erasing $n$. We therefore start with all $2^{n-1}$ masks containing $n$ and strike out exactly those with a smaller occurrence.

We use the repository's [rooted disturbance theorem](../row-34-disturbance-cones/rooted-disturbance.md). Here is the argument with the maximum fixed as selected. Take any partial bijection $f:A\to B$ on the letters that preserves both position and value comparisons and has no fixed pairs. Let $z=\max A$ and require $\max B<z$. For a pair $i\mapsto f(i)$ let $D_i$ consist of the letters in the closed interval between the two values **or** the closed interval between their two positions. Set $D=\bigcup_{i\in A}D_i$.

For every $X$ disjoint from $D$, the identity on $X$ can be added to the map. Hence $A\cup X$ and $B\cup X$ have the same pattern, with the latter strictly smaller. This invalidates a cube of masks. All the bits for $A$ are required and the bits for $D\setminus A$ are forbidden. If the forbidden bits include $n$, this cube is irrelevant. Otherwise omit the always-selected bit $n$ when writing the cube.

Conversely, let $S$ have a smaller occurrence $T$ and match their entries in position order. The match also preserves value order. The largest label of the symmetric difference is some $z\in S$. All higher selected labels are fixed by their common ranks, and $z$ moves down. Begin with that pair alone. Whenever an as yet unmatched member of $S$ lies in the current union of intervals, add its pair from the match. It must move, since no fixed letter can lie inside one of those closed intervals. The process terminates with all remaining members of $S$ outside the union. Thus a map constructed from this one root invalidates $S$.

### Enumeration and bounds

[score.cpp](score.cpp) tries each possible first pair and grows just such maps. Among the unexamined labels in the current union below the root, it branches on the least next donor that is selected. Earlier skipped donors stay absent. On the branch for the original $S$, the match above is always an option. Intersecting the four comparison regions for earlier pairs enforces both total orders and distinct target letters. A cube is emitted also when the current map is not extended further. Consequently the full search misses no nonminimal mask. Overlaps are harmless because the algorithm marks the union of the cubes.

The width is $|D\setminus\{n\}|$. The union only grows, so it is safe to stop a branch above a given width. The remaining masks then give an **upper bound**. The final proof uses width 20 on 1,094 words, 25 on 14, 27 on two and 28 on four. No truncation is used for the two winning scores or any parent contribution.

For an exact count the implementation streams the cubes into a bitmap instead of storing the full list. Each group of 64 masks is updated with one bitwise union. For a width bound, the shorter list is split recursively by coordinates until a small bitmap suffices. Fixing a coordinate to zero keeps exactly the cubes that do not require it. Fixing it to one keeps exactly those that do not forbid it. The two disjoint counts add. Coordinate ordering only affects runtime.

### Independent check of the winning word

[audit.cpp](audit.cpp) counts all nonempty patterns at once by position masks, assigning the highest bit to the first position. It enumerates all increasing pairs of position lists with matching value comparisons and no fixed matched pair. At the first mismatch the source must have the earlier position. Common fixed letters can be reinserted anywhere outside the union of closed intervals. Conversely removing all fixed pairs from a comparison with a smaller occurrence gives exactly such a map. This check uses neither the rooted search nor parent telescoping. Its **6,930,580,970** partial maps reproduce the winning sum and every entry of the length profile. The primary exact search for the final contribution at $(0,20)$ visits 2,009,050,605 maps.

## Reproduction

Use Python 3.10 or later with assertions enabled and a C++20 compiler. Set the environment variable CXX to the compiler executable if necessary.

    python replay.py tables
    python replay.py test
    python replay.py winner
    python replay.py all --jobs 2

The first command checks the tables, the two constructions of the candidate set, the strict inequalities, the breadth and all one-, two- and three-deletion patterns of the winner. The second also compares the programs to direct enumeration on 1,243 contribution tests and 1,113 full profile tests. The third adds the independent full count. The last repeats every score and bound from the literal parent. Full replay is CPU-intensive. The position audit uses a 2 GiB bitmap. Each exact final contribution uses a 1 GiB bitmap. Allow additional memory for lists of cubes and reduce the job count on smaller machines.

## Prior work and the next doubling step

The [previous comparison](../row-34-ancestor-endpoints-904/README.md) had an attained score of 13,184,901,083 and 244 words still in contention. The present proof raises the attained value by 146,692,998. It uses the prior partial-map idea with exact streaming counts, shared rotation scores and a second enumeration. A first search emphasizing insertions on the circle between 21 and 13 found the runner-up. Restricting the search to this circle would have missed the winner.

For $m=34$ it suffices to exhibit one child with at least 26,663,188,164 patterns including the empty one. Insert 35 immediately after 23 in the winning word above, without rotating. Compile score.cpp as score and run

    ./score exact 13 26 5 18 31 10 23 35 2 15 28 7 20 33 12 25 4 17 30 9 22 34 14 1 27 6 19 32 11 24 16 3 29 8 21

This gives $U=13{,}478{,}204{,}327$ in 3,666,811,751 visits, using a 2 GiB bitmap. Adding the unrotated parent and the empty pattern yields 26,809,798,409, above the target by 146,610,245. This proves the next doubling inequality as well. Finding the actual maximizing child needs a new comparison.
