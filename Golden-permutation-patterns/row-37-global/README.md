# Row 37 of the greedy permutation sequence

1 January 2027 · Blake Stone math repository · AI-assisted research with Codex

**Theorem (computer-assisted).** Insert 37 between 24 and 16 on the circle of [row 36](../row-36-global/README.md) and start at 9. The unique next row of [A371822](https://oeis.org/A371822) is

    9 22 34 14 1 27 6 19 32 11 24 37 16 3 29 8 21 35 13
    26 5 18 31 10 23 2 36 15 28 7 20 33 12 25 4 17 30

Its **109,992,025,398** distinct nonempty patterns beat the next word by **1,046,922**. Deleting any two letters gives 666 different patterns in all. Thus $T(37,35)=\binom{37}2=666$ in [A371823](https://oeis.org/A371823). Including the empty pattern gives the case $m=36$ of [the doubling question](https://lefttosolve.com/p/oeis-a371823.R2.H2), with excess

$$109{,}992{,}025{,}399-2\cdot54{,}452{,}365{,}148=1{,}087{,}295{,}103.$$

The universal doubling assertion and [the full problem](https://lefttosolve.com/p/oeis-a371823) remain open.

## The decisive comparison

A pattern is the standardization of a subsequence, preserving both position order and value order. Let $C(w)$ count the distinct nonempty patterns and $U(w)$ count those that disappear on erasing the largest letter. Rotate the parent left by $c$ letters, then insert 37 after $g$ letters. Erasing 37 recovers the rotated parent and the position recovers $g$. Every circular gap and cut is attainable this way, including both cuts at the new letter. The [verifier](verify.py) checks the equality of this set of $36\cdot37=1,332$ words with the set obtained from the $37^2$ literal insertion-then-rotation choices.

| Cut $c$ | Slot $g$ | Parent $C$ | Added $U$ | Child $C$ |
|---:|---:|---:|---:|---:|
| 25 | 11 | 54,329,105,535 | 55,662,919,863 | 109,992,025,398 |
| 19 | 17 | 54,318,538,876 | 55,672,439,600 | 109,990,978,476 |

Both use the same circular gap. The first parent leads by 10,566,659. The second cut makes up 9,519,737 on inserting 37, leaving the stated margin. The largest remaining upper bound is 109,988,338,123 at $(5,31)$. The largest upper bound for **any other gap** is 109,953,215,833 at $(33,26)$, at least 38,809,565 behind the winner.

For a rotation $v$ the parent score telescopes as $\sum_{j=1}^{36} U(v_{\le j})$, where the restriction retains just the letters at most $j$. Each restriction is a rotation specified by its first letter. Of the [666 contributions](levels.tsv), 646 are exact and 20 use upper bounds. The [child table](children.tsv) uses three exact final contributions and bounds of widths 20, 25, 29, 32 and 34 on 1,299, 12, 6, 11 and 1 words respectively. Every term used in the top two scores is exact. The other totals certify exclusion and need not give the true order of the lower ranks.

## Counting with one extra prescribed bit

The [row 34 argument](../row-34-global/README.md) uses the least label mask for each pattern. A mask containing the largest label $n$ contributes to $U$ precisely when it is least. To invalidate a mask, [score.cpp](score.cpp) constructs a partial matching preserving both orders with the highest changed label decreasing. For each matched pair forbid fixed points in the closed interval between the labels and the closed interval between their positions. Write $D$ for the union of all such forbidden letters and $S$ for the set of sources of the moving pairs.

The matching rules out every mask consisting of $S$ and an arbitrary set of letters outside $D$, since those additional letters can all be fixed. Conversely, match a nonminimal occurrence to a smaller one and start with the largest changed letter. Repeatedly match selected letters that enter $D$. They must move. When none are left, the resulting partial matching rules out the original mask. This also proves the validity of the upper bounds. Stopping whenever $|D\setminus\{n\}|$ exceeds a prescribed width can only leave extra masks unmarked.

At $n=37$, [slice.cpp](slice.cpp) splits the bitmap according to whether 36 is selected. In the absent part it excludes 36 as a source, allowing it as a target. In the present part, if 36 first enters $D$, it must be a source and the recursion adds it immediately unless it already is one. A root below 36 cannot move a selected 36. These rules preserve the matching argument on each part and reduce the bitmap from 8 to 4 GiB.

| Word | Added patterns without 36 in least mask | With 36 | Matching visits |
|---|---:|---:|---:|
| First | 27,126,623,381 | 28,536,296,482 | 8,678,637,083 |
| Second | 27,033,546,634 | 28,638,892,966 | 8,785,126,289 |

## A second count by positions

The [independent counter](prefix.cpp) uses a mask of positions with the **first** position most significant. It counts the full score in one enumeration per word, with no telescoping. In an occurrence matched to a smaller one, remove all fixed pairs. The first remaining source is earlier than its target. Conversely any list of moving pairs with this property, increasing in both position lists and preserving all value comparisons, certifies a smaller occurrence after extending by arbitrary fixed letters outside the two sets of intervals.

The program enumerates these lists by source and target positions. It fixes a prefix of the source mask and marks only the compatible families. A required position already swept into the forbidden set must be a moving source. If the increasing list has passed it, that branch is impossible. This permits two prefix bits for the winner and three for second place.


The independent enumeration visits 35,172,559,036 partial maps for the winner and 38,314,203,123 for its nearest rival, counting prefixes separately. Both totals agree exactly with the first method. The [two length profiles](profile.tsv) explain the narrow margin.

| Pattern lengths | First score minus second score |
|---|---:|
| 1–11 | +11,193 |
| 12–17 | −28,690,001 |
| 18–31 | +29,725,730 |
| 32–37 | 0 |

The first cut loses at **each** length from 12 through 17 and wins at **each** length from 18 through 31.

## Deletions

The minimum of position distance plus absolute label difference is 7, also with circular position distance. Direct standardization after deleting one through six letters gives 37, 666, 7,770, 66,045, 435,897 and 2,324,782 distinct patterns respectively. Only the last count has a deficit. There are exactly two collisions at six deletions, described by the following label choices.

| Delete these five labels | Then delete either |
|---|---|
| 2, 3, 4, 5, 27 | 1 or 6 |
| 4, 5, 6, 7, 29 | 3 or 8 |

In each case the alternatives have become adjacent in position and rank. The two resulting patterns are distinct, accounting for the full deficit of two. At seven deletions the profile has deficit 94.

## Reproduction

The [result record](result.json) supplies the parent and the two winning parameter pairs. Keep this directory intact. Use ordinary Python 3 with assertions enabled and set `CXX` to a C++20 compiler if `c++` is unavailable.

    python -B verify.py tables
    python -B verify.py deletions
    python -B verify.py test
    python -B verify.py profiles
    python -B verify.py scores

Tables mode checks the two descriptions of the candidate set, all sums, strict inequalities, both profile totals and direct deletions through three. Deletions mode extends the direct checks through six. Test mode also builds the three programs and runs their small comparisons. Profiles mode replays both position counts. Scores mode recomputes all 1,998 entries of the level and child tables. Use `all` for a combined replay. The large runs require hours of CPU time and memory for a 4 GiB bitmap plus overhead. These are external computations, with no claim of Lean verification.
