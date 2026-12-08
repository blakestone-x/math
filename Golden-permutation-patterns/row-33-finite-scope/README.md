# Scoped exact row-33 challengers and a finite candidate sieve

Start with the independently certified unique row-32 parent and the
row-33 structural certificate from batch 185, Git commit
4cb0b3de5f56e59f6c37f0b1ab10e8ff5ba1d49c. The objective is the number of
distinct nonempty **linear** standardized subsequences, summed over
all lengths, under the insertion-and-rotation rule of
[A371822](https://oeis.org/A371822).

Cut and slot are zero-based. Cut $c$ rotates the 32-letter parent to
start at the entry formerly indexed $c$; slot $g$ inserts 33 after
exactly $g$ old entries. Its circular edge address is $(c+g)\bmod32$.
There are exactly 1,056 eligible words. Batch 185 rules out all 396
words of circular Manhattan breadth less than five; the current
sieve considers the remaining 660 words. This certificate does not
identify the global winner or settle any all-size conjecture.

## Exact cut 0 / slot 20: 6,573,980,328

This word inserts 33 between 21 and 13, on circular edge 20.
Child lengths 1 through 23 come from the verified batch-185
[immutable prefix](https://github.com/blakestone-x/math/blob/4cb0b3de5f56e59f6c37f0b1ab10e8ff5ba1d49c/Golden-permutation-patterns/row-33-structural/challenger-prefix.txt).
Its Git blob hash is a544a6601d1c13b04632bcd5f3fa34dbf2c0ef41 and its
byte SHA-256 is
7be36031ec7b0bf34c13a39f854556de781f220f1fe390378819adf550f59b61.

The input records **child** lengths $j+1$ through old-core cardinality
$j=22$; therefore length 23 is included and is **92,349,698**.
The original prefix proof uses an exact old-core ID/rank bitmap.
An independent implementation in literal-length-23.cpp directly
standardizes all 92,561,040 deletion masks for length 23, packs each
order injectively into two machine words, sorts exact keys, and
reproduces that number. Its result file's SHA-256 is
d6002e3e1e7cf246d48eae00e0e4f025d9386a5247e7cc2cf9205f536df49a02.

The length 1–23 profile fields sum to **6,515,901,531**. The
stored lower=6530930229 is *not* that profile sum: it also
counts 15,028,698 known old patterns of lengths 24–32.
Independent literal enumeration gives the following child counts:

| Child length | Exact count |
|---:|---:|
| 24 | 38,534,567 |
| 25 | 13,880,594 |
| 26 | 4,271,802 |
| 27 | 1,107,560 |
| 28 | 237,336 |
| 29 | 40,920 |
| 30 | 5,456 |
| 31 | 528 |
| 32 | 33 |
| 33 | 1 |

Their sum is **58,078,797**. Add it to the length 1–23 profile sum,
for **6,573,980,328**, rather than double-counting the old tail.
The exact pattern keys use three 64-bit words with five bits per
zero-based rank on lengths 24–32; length 33 has one possible
embedding. Sorting and comparing the full keys counts distinct
patterns, with no hashing or approximation.

## Exact cut 20 / slot 12: 6,617,973,188

This word begins at old index 20 and inserts 33 between 20 and 12,
on the unique preserving circular edge 0. Its 33 exact child counts
sum to **6,617,973,188**. The accompanying passed old-rotation
profile sums to **3,244,018,303**, and the exact added novelty is
**3,373,954,885**. It beats the other exactly scored word by
**43,992,860**. Its archived result has byte SHA-256
113c3b29fc181ad50a8bbbb34f4cafdf6c224d9c748905738d968eadadea040e.

This separate full computation uses a dense ID for each standardized
old core; the insertion rank and old core ID determine the lengthened
pattern uniquely. Mark the keys already achieved by an old largest
label and the keys achieved with 33, then count the exact set
difference. The old rank bitmap, read via exact checkpoint ranks,
also determines the next length's dense core IDs. Enumerating old-label
subset masks increasingly ensures masks usable before a specified
largest label occupy a prefix of the ID table. Only this one declared
candidate is reachable by the executable.

## Safe candidate bounds with no additional complete scores

For each old cut the row-32 certificate bounds that rotation's
score; deleting 32 recovers its original row-32 cut and slot
and checks the address directly. Thus the current old rotation
caps follow from valid earlier certificates, not from assuming
rotations preserve the number of linear patterns.

For every length $j+1$, let $B_j$ count the old $j$-subsets
surviving the one-swap exclusions. This is an upper bound for new
patterns: a new pattern is realized by a word containing 33;
retaining the least mask realizing it avoids all counted shadows.
Each individual shadow replaces a larger selected label by a
smaller absent one, with no selected position or value between
the two, so standardization is unchanged. Exact inclusion–exclusion
counts the excluded union by cardinality. If its fixed visit
budget is reached, a strictly shorter union is counted from
scratch, and the interrupted count is not used. Unsigned
64-bit arithmetic recovers the exact nonnegative union count
as a residue smaller than $2^{64}$.

A second upper bound uses only the insertion position. The rank
of the position of 33 within an embedding, as the number $r$ of
selected old entries to its left, must satisfy
$\max(0,j-(32-g))\le r\le \min(j,g)$.
Each such $r$, and each of at most $j!$ standard core orders,
determine at most one new pattern. Therefore novelty is bounded
by $\min(B_j,(\min(j,g)-\max(0,j-(32-g))+1)j!)$.
Sum these bounds and add the valid old rotation cap. Exclude only
on a **strict** score inequality, leaving possible ties intact.

The full score processes are strictly limited to cut 0 / slot 20
and cut 20 / slot 12. All other candidates are unscored except
for safe upper bounds from the cited certificates. The exact
challenger score used as the threshold is a lower bound on the
row optimum; it is never advertised as a comparison against
every remaining address.

## Remaining scope

Of 1,056 eligible words, 396 were ruled out previously by the
batch-185 structural theorem, 617 additional words have strict
static bounds below the new lower bound, and the other exactly
scored word is strictly worse than it. The remaining 42 addresses
(including cut 20 / slot 12) are precisely the entries of
remaining.tsv. Its last column is an exact score only for
cut 20 / slot 12, and a safe upper bound for each of the other
41. The remaining edges have these address counts:

| Edge | Addresses not excluded |
|---:|---:|
| 0 | 26 |
| 1 | 7 |
| 20 | 2 |
| 31 | 7 |

Every eligible candidate with 33 literally first or last is
excluded: among the 660 static-sieve words its upper bound
is at most 6,570,335,175, and among the other 396 words the
earlier structural theorem already excludes it. The edge-0
incumbent remains the best *scored* word only. Neither global
uniqueness, exact runner-up, nor persistence of the two circular
equalities at the actual greedy maximum is claimed.

## Replay

Use Python 3 without optimization and a C++20 compiler. From this
directory, run the ledger and regenerate the cheap static bounds:

    python3 -B replay.py ledger
    python3 -B replay.py static --prior ../row-32-global --preprior ../row-31-global

The inputs are the previously verified row-32 and row-31 global
certificate directories. Change the paths if they are checked out
with different directory names. Their own archive proofs are the
premises; the new replayer derives all old cut upper bounds
from them instead of using independent scores for rotations.

To regenerate the 0/20 direct counting cross-check and high
lengths (no scratch files; under 1,650,000 KiB virtual memory):

    (ulimit -v 1650000; python3 -B replay.py literal)

The original literal length-23 run took 26.9 s; lengths 24–33 took
16.55 s. Replay of the earlier old-core prefix is available in the
pinned batch-185 artifact, independently of this calculation.


To regenerate the independent exact cut 20 / slot 12 score
with at least 5 GiB free disk (not tmpfs), and under 1,500,000 KiB
virtual memory:

    (ulimit -v 1500000; python3 -B replay.py score --scratch /path/to/disk)

The disk-stream run exited successfully in 7m31.671s under a
660-second wall limit; use --timeout 800 on slower hosts.
