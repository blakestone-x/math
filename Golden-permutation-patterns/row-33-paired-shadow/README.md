# Row 33: simultaneous two-swap shadows reduce 42 candidates to 28

This is a bounded refinement of the preceding row-33 certificate,
which left 42 of 1,056 zero-based (parent cut, insertion slot)
addresses. The certified exact incumbent is still **cut 20 / slot
12** with score **6,617,973,188**. This computation strictly
excludes **14** more words. The remaining **28** addresses are
the exact incumbent plus **27 unscored words**. No new full
profile is computed and this is not a greedy-winner claim.

| Circular edge | Addresses remaining |
|--:|--:|
| 0 | 21 |
| 1 | 3 |
| 20 | 2 |
| 31 | 2 |

The only circle that can preserve the two tracked circular
equalities remains edge 0. Seven other-edge words still survive,
so persistence at the actual optimum does not follow.

## Simultaneous replacement lemma

Represent a selected label subset by its binary mask, using
bit $x-1$ for label $x$. For a pattern that was not in the parent,
choose the smallest mask giving that pattern in the child.
This mask contains the child maximum 33. Any replacement giving
the same pattern at a smaller mask rules out the original mask
as that chosen representative.

Let $D$ and $R$ be disjoint two-element donor and receiver label
sets, respectively. Require that the largest label in $D\cup R$
belongs to $D$. Pair $d_1,d_2$ and $r_1,r_2$ according to their
left-to-right positions; require that their internal *value*
comparisons agree:
$(d_1<d_2)\iff(r_1<r_2)$.
The two-swap cube requires all donors and forbids the receivers
and any other label whose position or value is strictly between
$d_i$ and $r_i$ for at least one $i$. The donors themselves are
removed from the forbidden set because they are handled by the
separate internal comparison test, not kept as unchanged labels.
In the cube, the map fixing every unchanged selected label and
sending $d_i$ to $r_i$ preserves both pairwise positions and
pairwise value orders. So the pattern is identical, and the mask
strictly decreases because its largest changed label was removed.

When counting old-label masks with 33 permanently selected, a
cube that requires 33 omits that requirement, and a cube that
forbids 33 is impossible. If the two-swap replacement itself
removes 33, the original pattern was in the parent after all,
so it is still safe to exclude that embedding. This yields a
previously unused exact family of canonically discardable masks.

### A two-swap genuinely not covered by a one-swap

In candidate **cut 6 / slot 25**, start with the pattern formed
after deleting old labels
$\{2,3,6,11,12,13,16,19,24,27,32\}$.
Switching the selected pair $\{1,14\}$ to the absent pair
$\{3,11\}$ gives the same standardized pattern; the new deletion
set is $\{1,2,6,12,13,14,16,19,24,27,32\}$.
The replay independently checks the literal standardized
patterns and verifies that **every** single replacement by a
smaller label changes the pattern. This example cannot be
discarded by any of the preceding single-swap cubes.

## Counting and scope

Use all admissible single-swap cubes, add simultaneous two-swap
cubes with at most 15 fixed old-label literals, remove absorbed
cubes, and count the resulting union by the same exact bounded
inclusion–exclusion. In a merged cube with $a$ required and $b$
forbidden old labels, there are $\binom{32-a-b}{j-a}$ masks at
old cardinality $j$. Signed arithmetic is accumulated modulo
$2^{64}$; the final nonnegative union size is at most $2^{32}$
and hence is recovered exactly. If the 2,200,000 compatible
intersection cap binds, discard the interrupted computation
and recount a strictly shorter prefix of the cube list.

For every remaining count $B_j$, intersect its cardinality cap
with the previous position/factorial cap
$(\min(j,g)-\max(0,j-(32-g))+1)j!$.
Sum over $j$ and add the earlier valid old-rotation score cap.
Finally take the minimum of that upper bound and the previous
candidate bound. Using only strict comparison with the certified
score preserves possible ties. In the checked frontier all 41
unscored-address bounds decrease, while the incumbent's exact
score is retained. Every other original row-33 candidate remains
excluded by the inherited certificate, not by a new full score.

## Replay

From this directory, with Python 3 and a C++20 compiler:

    python3 -B replay.py ledger --prior ../row-33-finite-scope
    python3 -B replay.py bounds --prior ../row-33-finite-scope

Use the path to the archived 42-address predecessor in place of
the example if needed. The first command validates the inherited
inputs, integer bounds and concrete literal witness. The second
also reproduces all 42 new cardinality tables from enumerated
cubes, in seconds, with no large scratch disk or dense profiles.
The tables excluded-14.tsv and remaining-28.tsv give zero-based
cut, slot, circular edge and final upper bound, except that the
listed score at cut 20 / slot 12 is exact.

If continuing toward the structural persistence question, the
smallest exhaustive outside-edge-0 scope is the **seven** words
with address pairs (1,19), (19,14), (20,11), (20,13), (21,10),
(21,12), and (31,21). A natural next capped comparison would use
only these five parent cuts and no more than old cardinality 12
initially, with old-core IDs shared across slots at each cut.
That computation is not part of this certificate.
