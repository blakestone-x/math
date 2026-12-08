# Row 30: every maximizing circle has circular breadth at least four

**Finite structural result, conditional only on the pinned row-29
parent and its exact rotation scores.** Every circle supporting a
maximizing linear rotation at the next A371822 greedy step has
circular Manhattan breadth at least four. In particular, **every
rotation** of every maximizing circle has 435 distinct linear
two-deletion patterns, not just its most highly scoring rotation.

This supplements, and does not change, the preceding row-30 proof.
It does not identify the globally maximizing circular edge or seam.

## Eight additional upper bounds

As before, choose one of the 29 rotations of the pinned old word and
insert 30 in one of 30 slots. There are 180 candidates whose circular
breadth is below four. Of these, 172 already had ordinary breadth below
four and are excluded by the frozen linear proof. The remaining eight
are exactly these zero-based coordinates:

| Parent cut | Insertion slot | Admissible score upper bound |
|---:|---:|---:|
| 10 | 29 | 756,617,104 |
| 11 | 28 | 762,197,776 |
| 11 | 29 | 761,210,525 |
| 12 | 0 | 762,075,324 |
| 12 | 1 | 767,455,996 |
| 13 | 0 | 764,683,537 |
| 22 | 29 | 765,738,426 |
| 23 | 0 | 767,512,528 |

The stronger exact challenger is parent cut 0, insertion slot 18.
It places 30 between 18 and 10 and has **774,645,161** distinct
nonempty patterns. The unchanged exact rightmost-position program
reproduces all of its [profile entries](challenger-0-18.txt).
Every bound in the table is strict against it; the closest margin
is **7,132,633**. No exact layer beyond 14 selected old values is
needed. Ordinary position distance is at least circular position
distance, so a circle of circular breadth at least four retains
ordinary breadth at least four after any cut. Equivalently here,
all of those cuts were literally checked in the preceding proof to
have 435 distinct two-deletions.

## New admissible shadows and two counting implementations

The one-swap shadow bound from the earlier proof still applies.
For an optional additional family of shadows, fix a downward
translation $v\mapsto v-d$ with $d>0$ and restrict it to a domain
on which the source positions and image positions have the same
order. On every selected subset of that domain, translation preserves
both positions relative to one another and value ranks. If the domain
contains 30, it takes each such embedding containing 30 to a parent
embedding. Alternatively one may fix 30 and translate only old
values, provided a source value and its image lie on the same side
of 30. The old values stay below 30 and each moved old value
decreases. Any nonempty old subset then produces a smaller same-pattern
mask, so it cannot be the minimum embedding. For an empty old subset
the one-letter pattern already occurs in the parent. The program
generates some such domains by longest increasing subsequences of
image positions; neither maximizing the number of rejected masks nor
enumerating all possible translated domains is needed for validity.

The tails are the cardinality coefficients of the complement of the
union of the swap and translation shadows. For the counted lower
layers we group the extension pattern by the old core pattern and
the new maximum's insertion rank, excluding keys already occupied
in the parent. Two implementations give byte-identical bound records:

- [batch.cpp](batch.cpp) stores parent-occupied keys in a bitset and
  monitors new-key support in eight-gap byte batches.
- [split.cpp](split.cpp) separates singleton and repeated old core
  patterns. For a singleton core, each gap already contributes one
  prospective key and old occupied ranks are subtracted by interval
  difference counts. Only repeated core IDs need explicit unions
  of gap masks.

For reproducibility put this directory beside the frozen directory
named row-30-two-deletion, then run:

    python3 -B replay.py

This verifies candidate coverage, independently recomputes the
stronger challenger's whole profile, and regenerates the same eight
[circular-exclusion records](circular-exclusions.txt) with both
counting implementations. It relies on the earlier replay for the
other 172 exclusions and the same pinned row-29 scores; it neither
replaces nor reruns that frozen proof.
