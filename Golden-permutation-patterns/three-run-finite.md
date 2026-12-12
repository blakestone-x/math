# Finite certificate for the entire three-run optimizer classification

The [six-phase proof](three-run-phases.md) and the [eventual-cycle theorem](fixed-run-cyclic-optima.md) give the exact optimizer classification for \(n\ge21\). The [finite checker](verify_three_run_finite.js) settles every \(1\le n\le20\). Together they give a complete classification in the class of permutations with at most three maximal contiguous increasing runs.

## The all-size description

For every \(n\ge12\), the winning color words are the length-\(n\) prefixes of the cycles **321** if \(n\equiv0\pmod3\), **231** if \(n\equiv1\), and **213** and **321** (a tie) if \(n\equiv2\). Read these as *color words in numeric-value order*: the ordinary permutation is the list of values colored 1, then those colored 2, then those colored 3, each list increasing. These large-size optimizers have three nonempty maximal runs, so the displayed color encodings are unique.

For \(8\le n\le11\), the optimal color words (with three maximal runs) are:

| \(n\) | Best score | Winning color words |
|---:|---:|:---|
| 8 | 109 | 31231231 |
| 9 | 215 | 321321321 |
| 10 | 419 | 2312312312, 2312321321, 3213212312 |
| 11 | 815 | 31231231231 |

The last two length-10 color words are not cyclic. For \(n\le7\), potentially different ternary encodings can represent the same permutation, because one may use empty blocks or split an increasing run. The following lists **distinct permutations**, not encodings:

| \(n\) | Best score | All optimizing permutations |
|---:|---:|:---|
| 1 | 1 | 1 |
| 2 | 2 | 12, 21 |
| 3 | 4 | 132, 213, 231, 312 |
| 4 | 8 | 2413, 3142 |
| 5 | 15 | 25314, 41352 |
| 6 | 28 | 253614, 351462, 361425, 513624 |
| 7 | 55 | 3614725, 3624715, 3714625 |

For reference the scores from length 12 through 20 are:
~~~text
1616 3054 5836 11215 20907 39323 74026 137075 255175
~~~

## Why the finite search is exhaustive

For a color prefix, maintain the three counts of distinct nonempty subsequences ending in each color. Updating the smallest sorted component dominates updating any other, so repeated minimum updates give an upper bound \(D_{\max}\) on the number of distinct subsequences including empty after any specified continuation length. A full color word can represent at most \(D-1\) nonempty permutation patterns. The search starts with the best known cycling score at that length; if a prefix has \(D_{\max}\) at most the current best score, it can neither improve nor tie it and is pruned. Every surviving full word is scored exactly via the [deterministic fixed-run pattern DP](https://github.com/blakestone-x/math/blob/a51be32f81f76705ea09768b00d0631257b7f600/Golden-permutation-patterns/fixed-runs.md).

Relabeling the three colors does not change the prefix-bound calculation. Therefore the search visits each prefix only with symbols ordered by their first appearances and restores all six color permutations at a surviving leaf before exact scoring. This avoids redundant branches without assuming such relabeling preserves the permutation score. Deduplicating the resulting ordinary permutations yields the early inventory above. The largest scan used 2,748 distinct exact word scores (length 10); at length 20 only 18 were needed.
