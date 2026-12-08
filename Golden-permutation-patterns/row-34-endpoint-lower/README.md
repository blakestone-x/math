# Row 34: an append-seam feasible score of at least 13,166,277,450

At cut **0** / slot **33**, append 34 to the independently
certified unique row-33 linear winner. This is an eligible
[A371822](https://oeis.org/A371822) candidate on edge 0, and
its score is **at least 13,166,277,450**. This is a feasible
lower bound, not the exact score of this candidate and not
a row-34 maximizing-circle or seam claim. It improves the
preceding feasible lower bound by **3,174,349,377**.

Only this one seam is analyzed for a lower bound. No
new pattern profile is evaluated, and no new static caps
or dense subset scores are computed.

## Calculate a bound on endpoint overlap

Let $P$ be the row-33 winner, with exact
$C(P)=6{,}617{,}973{,}188$ distinct nonempty linear standardized
subsequence patterns. Let $Q$ be its underlying word after
deleting 33. The predecessor exact result gives the full
old-minus-33 profile of this *specific rotation*. Its exact
source is the previously independently replayed
exact-20-12.txt, byte SHA-256
113c3b29fc181ad50a8bbbb34f4cafdf6c224d9c748905738d968eadadea040e.
The 32 extracted profile fields, canonically space-separated
with one newline, form old-minus-33-profile.txt, SHA-256
a992bfa2360eb0b158ee2c431dba21a3dddcc5084714815d7959e1d6e748c709.

Appending 34 produces one distinct extension of every old
pattern, including the empty pattern: add a new largest rank
at the end. Deleting it recovers the source pattern, so the
extension map is injective and gives exactly $C(P)+1$ patterns
using the new last label. An extension already in $P$ is
precisely a pattern whose maximum is last. If the pivot
entry (the matching maximum) is $P_i$, its continuation can
use only earlier entries smaller than $P_i$. Thus the possible
continuation patterns are the union of the pattern families of
the low-prefix subwords
\[
 R_i=(P_t:t<i,\ P_t<P_i).
\]
Every source subword is a subword of $Q$: label 33 cannot be
earlier and smaller than any pivot.

Among these 33 labeled sets, all are contained in one of
three maximal sets (positions zero-based):

| Pivot position | Pivot label | Source size | Mask |
|---:|---:|---:|:--|
| 25 | 32 | 24 | 0x6f6f7b7b |
| 30 | 29 | 26 | 0x0fefff7f |
| 32 | 21 | 20 | 0x000fffff |

These sets are enumerated independently as literal label sets
and as running-prefix masks. Since all subwords inherit the
same fixed linear order, containment of these label sets is
genuine containment of the permitted continuations. Write
$A,B,D$ for their sets. The overlap families each use only
subsets of a source; there may be multiple labeled subsets with
the same standardized pattern. Counting the *union* of
labeled subsets gives an upper bound, not an equality claim
about the old patterns.

| Source-set intersection | Size | Signed contribution to union of subset masks |
|:--|---:|---:|
| $A$ | 24 | 16,777,216 |
| $B$ | 26 | 67,108,864 |
| $A\cap B$ | 22 | −4,194,304 |
| $D$ | 20 | 1,048,576 |
| $A\cap D$ | 16 | −65,536 |
| $B\cap D$ | 19 | −524,288 |
| $A\cap B\cap D$ | 16 | 65,536 |

The sum is **80,216,064** labeled subsets. At size $j$,
each term of size $r$ instead contributes
$\pm\binom rj$. Minimize that union count separately at each
size with the exact corresponding count for $Q$, counting
the empty continuation once. This bounds the endpoint overlap
by **69,668,927**. Adding the old patterns to the extension
family, then subtracting at most that overlap, proves

\[
 C(P\,34)\ \ge\ 2C(P)+1-69{,}668{,}927
       =13{,}166{,}277{,}450 .
\]

## Exact set union of score exclusions from already certified bounds

Apply this lower bound to the *same*, previously verified
204-address symbolic upper-bound table. A strict bound
below 13,166,277,450 excludes an address irrespective of the
eventual exact append score. There are **196** such linear
addresses. All **11** earlier known endpoint and static
exclusions already occur among those 196; the exact set
union is therefore **196**, not 207, giving **185 new**
strict exclusions by this stronger threshold alone.

Only eight addresses in the earlier 204-word low-breadth scope
remain unexcluded, listed in retained-eight.tsv. None of the
six low-breadth circles was eliminated in full. No claim is
made about the bounds of addresses outside that earlier
scope; in total **926 of the 1,122 eligible linear words**
are not excluded by this chain. Ties would be retained.

## Replay

From this directory, with Python 3 without optimization:

    python3 -B replay.py

The command rechecks the source-profile and static-table hashes,
the maximal continuations in two elementary ways, all seven
intersection terms, the pointwise cardinality bounds, and the
strict set union. The path options --scored, --lowk, --endpoints
and --static select the appropriate previously verified
certificate directories. No code compilation, dense profiles,
score runs, or large scratch files are required.
