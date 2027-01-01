# How many missing peaks can coexist?

1 January 2027 · Blake Stone math repository · AI-assisted research with Codex

**Result.** The finite missing-pattern bound in the [A371823 reduction by snowmanonice](https://github.com/lefttosolve2/open-math-agents/pull/413246) holds. At total length 10 the best constant is **996**, below the requested 1,024. At length 11 the analogous bound fails by at least 41. This is a computer-assisted proof of [this specific step](https://lefttosolve.com/p/oeis-a371823.R2.H2.R2.H2.R1.H1.R1.H2). The programs below use exact integer and finite-set calculations outside Lean.

## Statement

Use zero-based positions and ranks. Two sequences of distinct numbers have the same pattern when they have the same length and the same relative order. A pattern occurs if it is realized by a subsequence, with gaps permitted. Fix

    z = 13 26 5 18 31 10 23 2 15 28 7 20 33 12 25 4 17
        30  9 22 14 1 27  6 19 32 11 24 16 3 29 8 21

This is the word used in the [row 33 calculation](../row-33-final-shadow/README.md). Here we only need the displayed word. Write $z_j$ for its left rotation by $0\le j<33$. Let $s,t$ be positive with $s+t=N$, and let $a,b$ be permutations of $0,\ldots,s-1$ and $0,\ldots,t-1$ respectively.

A member of a family $V$ is a pair $(w,i)$ with $w$ a permutation of $0,\ldots,k-1$, $k\le N$ and $0\le i\le k$. Write

$$ d(w,i)=w[0:i]\, k\, w[i:k]. $$

Require the following of each member.

1. Its prefix of length $i$ occurs as a pattern in $a$ and its suffix of length $k-i$ occurs in $b$.
2. The peak word $d(w,i)$ does not occur as a pattern in $z_j$.
3. The same peak word does not occur as a pattern in any bottom word $w'$ of any member of $V$.

The maximum over all $s,t,a,b,j,V$ at each fixed $N\le10$ is as follows. A string of digits represents one permutation.

| $N$ | Maximum using 1 and 2 | Maximum with all three | Required upper bound | One maximizing $(a,b,j)$ |
|---:|---:|---:|---:|---|
| 2 through 6 | 0 | 0 | $2^N$ | Any valid choice |
| 7 | 5 | 5 | 128 | (0, 543210, 29) |
| 8 | 49 | 48 | 256 | (102, 43210, 21) |
| 9 | 253 | 243 | 512 | (1302, 43210, 21) |
| 10 | 1,144 | 996 | 1,024 | (31402, 43210, 21) |

The two maxima in a row can occur for different choices. In particular, using condition 2 alone after the two side tests does not suffice at 10. There are eleven cases above 1,024 before using condition 3.

## Proof

Deleting the largest entry of a peak word recovers the bottom word and the location of the deletion recovers the cut. Thus it suffices to count distinct peaks. Both enumerations check that every rotation contains every pattern of lengths 1 through 7. This immediately settles $N\le6$, including the empty bottom word, and leaves only $7\le k\le10$ for the other cases.

For each $j$ group the absent permutations of lengths 8 through 11 by the two patterns on either side of their maximum. If the side patterns are $p,q$ of lengths $i,h$, the group has at most $\binom{i+h}{i}\le252$ members. Choosing the $i$ left-side values determines both sides uniquely. Let $M_j(p,q)$ be the group size. Let $D(a)$ be the set of distinct subpatterns of $a$, including the empty one. The number satisfying 1 and 2 is exactly

$$ R=\sum_{p\in D(a),\ q\in D(b),\ |p|+|q|\ge7}M_j(p,q). $$

Each peak has exactly one group and repeated realizations of a side pattern contribute only once. Because the two sides omit at most three positions in total, it suffices to generate each side by up to three deletions. The number of choices at a given split is $33s!t!$. The two programs cover **37,252,512** choices in total for $7\le N\le10$.

### Disjoint pairs give the upper bounds

At 7 the raw maximum is 5. At each larger total, retain every case whose raw count exceeds the proposed sharp maximum. There are 1, 2 and 16 such cases at 8, 9 and 10. Reconstruct the entire set of candidate peaks in each case. Visit them in decreasing length and lexicographic order within a length. When both $d$ and the word obtained by erasing its maximum are still available, pair them and take both out of further consideration.

Indeed the shorter peak is the entire bottom word of the longer one. Condition 3 forbids using both. If there are $P$ disjoint pairs then $|V|\le R-P$. The [first log](check.txt) gives the candidate count, pair count and resulting upper bound for each retained case. For example, at $(31402,43210,21)$ there are 1,068 candidates and 72 disjoint pairs. At $(20314,43210,21)$ the raw maximum of 1,144 drops to an upper bound of 766 via 378 pairs. Every bound meets its stated target.

### Verification of sharpness

The [Python verifier](verify.py) independently reconstructs the retained cases. It chooses each subset of left-side values and tests embedding directly by placing the peak entries from left to right. At each placement, earlier entries with the nearest lower and higher ranks bound the next value. Enough intervening integers must be left for all intermediate ranks. These conditions only discard impossible embeddings.

Make a directed edge from $d$ to $e$ if $e$ occurs in the bottom word of $d$. The verifier enumerates all edges by standardizing subsequences. A path is a chain of incompatible choices, because the bottom word of $e$ is itself a subsequence of $e$. A bipartite matching produces a chain partition, and alternating paths give a candidate family with one member per chain. The program checks the conclusion directly. Every two vertices on a chain conflict, the chains partition the candidate set, and the selected family has no internal edge and has size equal to the number of chains. The [width log](widths.txt) records the resulting chain lengths and family sizes.

## Failure at the next length

Take $a=20314$, $b=523140$, $j=21$. Keep **only** the bottom words of length 10 with cuts satisfying 1 and 2. This defines the family without choosing a matching. There are 1,021 pairs with cut 4 and 1,068 with cut 5. No other cut is possible. Each peak has length 11 and therefore cannot occur in a bottom word of length 10. The family has $2,089>2^{11}$ members.

This refutes the extension using arbitrary side permutations at 11. The original finite step stops at 10. No claim about larger greedy rows follows from the example. To go further it may help to use the restrictions on side patterns arising from actual cuts of the same row, which the finite step drops.

## Reproduce

Use a C++20 compiler and Python 3.10 or newer with assertions enabled, in this directory.

    c++ -std=c++20 -O3 check.cpp -o check
    c++ -std=c++20 -O3 audit.cpp -o audit
    ./check > primary.log
    ./audit > secondary.log
    python verify.py primary.log secondary.log

[check.cpp](check.cpp) enumerates subsets of values in decreasing order and ranks their positions. It visits all possible peak words lexicographically and generates side patterns by recursive deletions. [audit.cpp](audit.cpp) enumerates subsets of positions in increasing order, appends the rank of each next value among those seen, and propagates both side ranks through the recursion. It takes all deletion masks with at most three bits set. Its [log](audit.txt) is compared by split, including counts, maxima, sums, sums of squares and the full list of retained cases. In both mixed-radix encodings the next symbol has exactly $m$ possible ranks at length $m$. The digits recover the order by successive insertion. This is an exact index with no hash collisions.

The second program's 16-bit totals are safe. Before deduplication a pair of side subsequences using $k$ positions has at most $2^k$ assignments of left and right values. Summing over all subsets gives at most $3^N\le59,049$. The boundary test at 11 uses an ordinary integer for the single layer. Both programs separately count the 2,089 boundary pairs. The Python check uses neither ranking scheme.

The broader [OEIS conjecture](https://oeis.org/A371823) concerns deletion patterns of [greedy permutations](https://oeis.org/A371822) at every size above 6. It remains open here.
