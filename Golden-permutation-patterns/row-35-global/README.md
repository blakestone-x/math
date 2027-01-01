# The unique greedy permutation at row 35

1 January 2027 · Blake Stone math repository · AI-assisted research with Codex

**Theorem (computer-assisted).** From [row 34](../row-34-global/README.md), the next [A371822](https://oeis.org/A371822) step has the unique winner

    16 3 29 8 21 35 13 26 5 18 31 10 23 2 15 28 7 20
    33 12 25 4 17 30 9 22 34 14 1 27 6 19 32 11 24

Its score is **26,966,286,343** distinct nonempty standardized subsequences. The second score is 26,935,793,964. The difference is **30,492,379**. Both choose the circular gap between 21 and 13. The winner begins at 16 and the runner-up one letter earlier at 24.

With the empty pattern counted, the [Left to Solve doubling test](https://lefttosolve.com/p/oeis-a371823.R2.H2) gives

$$
26{,}966{,}286{,}344-2\cdot13{,}331{,}594{,}082=303{,}098{,}180.
$$

The [row 34 note](../row-34-global/README.md) already supplies one witness for this inequality. This proof finds the exact optimum and the next parent. The all-row statements remain open.

## All pairs of deletions are different

For [A371823](https://oeis.org/A371823) the new entry is $T(35,33)=595=\binom{35}{2}$. The [length profile](profile.tsv) and a separate direct enumeration give the following counts.

| Deleted entries | Choices | Distinct patterns |
|---:|---:|---:|
| 1 | 35 | 35 |
| 2 | 595 | 595 |
| 3 | 6,545 | 6,545 |
| 4 | 52,360 | 52,360 |
| 5 | 324,632 | 324,632 |
| 6 | 1,623,160 | 1,623,157 |

Here are all three collisions at six deletions, written as **sets of labels**. The two sets in each row produce equal standardized words. Different rows give different words.

| First deletion set | Second deletion set |
|---|---|
| 3, 4, 5, 6, 7, 29 | 4, 5, 6, 7, 8, 29 |
| 9, 22, 30, 31, 32, 33 | 9, 22, 31, 32, 33, 34 |
| 1, 2, 3, 4, 5, 27 | 2, 3, 4, 5, 6, 27 |

For example, after removing 4 through 7 and 29 the letters 3 and 8 are consecutive in position and rank. Either can be removed next with the same effect on the pattern. The same argument uses 30 and 34 in the second row and 1 and 6 in the third. These three losses exhaust the computed deficit.

Both ordinary and circular minimum position distance plus absolute label difference are 7. The [prolific permutation criterion of Bevan, Homberger and Tenner](https://arxiv.org/abs/1608.06931) thus also predicts injectivity through five deletions. The statement about all collisions at the next level uses the counts. Simply counting pairs at minimum distance is unreliable for general permutations. For example the word $2,4,1,5,3$ has four pairs at distance 3 but only five distinct patterns among ten choices deleting two entries.

## The complete comparison

Rotate row 34 left by $c$ and insert 35 after $g$ letters. This gives $34\cdot35=1,190$ candidates, the same set as inserting first and then rotating. The parameters are recovered by removing 35 and reading its old position. [verify.py](verify.py) constructs the sets in both orders and checks their equality.

Let $C$ count nonempty patterns and let $U$ count those lost if the largest letter is erased. Thus $C(w)$ is the sum of $U(w_{\le j})$ over $1\le j\le |w|$, with the restriction taken on labels. For each of the 34 rotations, every restricted word is a rotation of the corresponding prefix in **label** order and is specified by its first label. The [595 level counts](levels.tsv) therefore suffice for all parent scores.

| Cut $c$ | Slot $g$ | Parent $C$ | New $U$ | Child $C$ |
|---:|---:|---:|---:|---:|
| 29 | 5 | 13,169,588,856 | 13,796,697,487 | 26,966,286,343 |
| 28 | 6 | 13,139,679,027 | 13,796,114,937 | 26,935,793,964 |

The [full comparison](children.tsv) gives 11 exact child scores and 1,179 upper bounds. The largest upper bound among the latter is 26,934,005,417 at $(15,19)$, strictly below second place. Widths 20, 25, 27 and 28 cover 1,163, 10, 4 and 2 candidates respectively. The [machine-readable result](result.json) records the literal parent, winner, top two scores, gain and checks.

We use the [proved counting algorithms and sources from row 34](../row-34-global/README.md). In brief, a standardized pattern has one least mask of selected labels. It contributes to $U$ exactly when that mask contains the largest label. A partial matching decreasing the highest changed label and preserving both total orders invalidates every mask obtained by including its donors and freely adding fixed entries outside its closed position and label intervals. Starting at the highest change and repeatedly matching selected entries in the intervals suffices to witness every nonminimal mask. The exact search marks all such masks. Limiting the union of intervals to a prescribed width can only reduce the marked set, giving the upper bounds.

The [primary counter](../row-34-global/score.cpp) visits 2,611,071,444 maps for the winning final contribution. The [independent counter](../row-34-global/audit.cpp) uses reversed position masks and enumerates matching pairs of position lists with no fixed pairs. Its 9,505,829,022 maps give the same full score and the counts at every length, without parent telescoping.

## Replay

Keep the sibling directory `row-34-global` alongside this one. From this directory use Python 3.10+ with assertions enabled. Set `CXX` to a C++20 compiler executable if the default `c++` is unavailable.

    python -B verify.py tables
    python -B verify.py deletions
    python -B verify.py test
    python -B verify.py winner
    python -B verify.py all --jobs 1

Tables mode checks all candidate arithmetic, direct deletions through three and the displayed collisions. Deletions mode independently standardizes all choices through six deletions. Test mode adds direct small-input comparisons for both programs. Winner mode also recomputes the independent full score and profile. All mode performs the complete replay including all 1,785 score and bound entries. The position audit requires a 4 GiB bitmap. Each exact final contribution needs 2 GiB. Allow extra space for other data and the operating system. Full replay is CPU-intensive.

The check is external to Lean. The next question is whether the new row has a child with at least 53,932,572,688 patterns including the empty one, and which insertion and cut maximize the count.
