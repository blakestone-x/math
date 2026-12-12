# Exact greedy row 32 for A371822

From the certified unique row-31 parent, the unique optimal linear word
in the next literal [A371822](https://oeis.org/A371822) greedy step is

    12 25 4 17 30 9 22 14 1 27 6 19 32 11 24 16 3 29 8 21 13 26 5 18 31 10 23 2 15 28 7 20

It inserts 32 at old cut 0, slot 12, between 19 and 11. The score is
**3,253,746,652** distinct nonempty standardized subsequences. Its
score profile has 496 distinct subsequences of length 30, agreeing
with the independently established winner-independent row-32 theorem
for [A371823](https://oeis.org/A371823). Its circular edge is 12, the only
edge preserving both tracked circular three-deletion equalities.
This verifies actual greedy preservation at this row only.

The maximum is over all 992 permitted words from the pinned parent,
not over all 32-permutations. Numbering cuts/slots from zero, there
are 31 parent cuts and 32 insertion slots per cut. Independently
there are 31 child circles and 32 linear seams per circle. Deleting
32 recovers a candidate's parent cut and slot; the insertion edge
is $(c+g)\bmod 31$. This gives both a coverage proof and the
tested enumeration equivalence.

* The whole-cardinality one-swap bound rejects 954 words. The 38
  survivors occur on edges 0, 11, 12, 13, 14 with counts 5, 2,
  19, 11, 1 respectively.
* Exact novel-pattern counting through old-cardinality at most 12 with
  the remaining shadow tails rejects 33 more, leaving the challenger
  and four competitors, all on edges 12 and 13.
* The four competitors are rejected by exact extensions through
  old-cardinality at most 15. Only the challenger needs a full score.

The winning profile also has all $\binom{32}{j}$ length-$32-j$
patterns for every $j=0,\ldots,5$. At six deletions, the count is
$\binom{32}{6}-11=906{,}181$ rather than the binomial maximum.
These are finite consequences of the computed exact length profile.

## Replay

Requires Python 3, a C++20 compiler, and the independently certified
row-31 files named below. Running Python without optimization is
required because assertions enforce certificate conditions.

- `python3 -B replay.py ledger --prior ../row-31-global`:
  verify address coverage and link the integer ledgers.
- `(ulimit -v 3050000; python3 -B replay.py bounds --prior ../row-31-global)`:
  compile and regenerate the 992 static bounds, 38 shadow tails,
  38 depth-12 records, and four deeper bounds. Run sequentially;
  highest-memory stage is near the 3,050,000 KiB virtual-memory cap.
  Allow several minutes.
- The exact positive score is independently replayable with the
  disk-streamed routine below. Use an **empty dedicated workspace
  directory on disk with at least 3 GiB free**, not a memory-backed
  `/tmp`. The prior test took about 3.5 minutes under a 760,000 KiB
  virtual-memory cap.

```sh
set -o pipefail
g++ -O3 -march=native -std=c++20 challenger.cpp -o /tmp/row32-challenger
scratch="$(mktemp -d "$PWD/row32-work.XXXXXX")"
(ulimit -v 760000; /tmp/row32-challenger 12 31 "$scratch") | diff -u challenger-0-12.txt -
rmdir "$scratch"
```

The row-31 input directory is the [prior global certificate](../row-31-global/README.md), not the
row-31 structural-only package. It provides `static-bounds.txt`,
`depth12-bounds.txt`, and `depth13-bounds.txt`; these are known valid
theorem inputs and can be regenerated using that certificate's own
replayer. The two prior exact scores are fixed at their audited
addresses in the row-32 replay. The row-32 proof does not use any
unverified later gain or score.

## Final exclusions

| Cut / slot | Last exact old cardinality | Final upper bound |
|:--|--:|--:|
| 0 / 13 | 15 | 3,252,345,731 |
| 19 / 24 | 14 | 3,250,560,507 |
| 19 / 25 | 13 | 3,247,558,768 |
| 20 / 23 | 13 | 3,245,632,096 |

The largest valid upper bound on any other candidate is
**3,253,639,203**, at cut 1, slot 11, so the certified winning
margin is **at least 107,449**. This is not an exact runner-up score.

## Why the bounds are safe

Write $P$ for the old word after the prescribed cut, and $Q$
for the child word after insertion. With $C(P)$ counting its nonempty
distinct standardized subsequences, we have the exact decomposition
$C(Q)=C(P)+\sum_{j=0}^{31}\nu_j$, where $\nu_j$ counts new patterns
of length $j+1$ that do not occur in $P$. Every new pattern has an
embedding containing 32, encoded by its subset of $j$ old
labels. The archived row-31 bounds give $C(P)\le U_c$ for every
old cut $c$: delete the 31 from that rotation, recover the unique
row-31 candidate address, and take the minimum of the valid
global, static and partial upper bounds there or the archived exact
value if one was computed. The replay checks these addresses against the
literal words rather than importing a guessed alignment.

For two child labels $a<b$, if $b$ is selected, $a$ is not,
and no selected label lies strictly between the two in value or
position, replacing $b$ by $a$ preserves standardization. The
new mask is smaller, with bit $x-1$ representing label $x$.
Each substitution condition therefore excludes that mask from being
the least embedding of a new pattern. For masks already containing 32
one can omit the required bit for $b=32$; if 32 is among the
excluded labels the condition is impossible. The count of masks of
size $j$ satisfying a compatible merged condition with $u$ fixed
selected old labels and $v$ fixed excluded ones is
$\binom{31-u-v}{j-u}$, with out-of-range binomials zero. Count the
union by signed inclusion–exclusion. In the bounded implementation,
if the recursion budget binds, a shorter list is counted afresh;
the interrupted count is discarded, and fewer exclusion conditions
can only enlarge the bound. Unsigned 64-bit arithmetic accumulates
the signed counts modulo $2^{64}$; the true completed union sizes
are at most $2^{31}$, so their unique nonnegative residues give
the exact values. Thus the remaining counts $B_j$ satisfy
$\nu_j\le B_j$.

The sharper recurrence gives every old length-$j$ standardized core
an exact dense ID. The pair (core ID, number of core entries before the
new maximum) uniquely encodes the length-$j+1$ standardized pattern.
Mark all such keys realized by taking the largest used label from
the old word. Then mark keys obtained with 32 in the proposed slot.
Exactly the set difference is $\nu_j$. The old-key bitmap is rank
compressed to the next dense ID table. Old subset enumeration is by
increasing binary masks: those strictly below the chosen maximum bit
are precisely a prefix of the previous ID table, so writing one such
prefix for each successive possible maximum gives the next table
in the same order. Each reject is by the strict, integer bound
$U_c+\sum_{j\le d}\nu_j+\sum_{j>d}B_j<3{,}253{,}746{,}652$.
There is no numerical approximation.

The full positive challenger uses the same injective key coding with
disk-streamed old subset ID layers and no unvisited tails. Its
length profile is archived independently of the inequality ledger.
