# Row 30: exact maximum on edge 0 and at fixed parent cut 25

**Two finite conditional maxima.** Relative to the pinned exact row-29
parent, the word at parent cut **25**, insertion slot **4**, has
**781,538,861** distinct nonempty patterns. It is the unique
maximum (i) among the 30 rotations of its circle, obtained by inserting
30 at edge 0 (between 17 and 9); and (ii) among the 30 insertion
slots with parent cut 25 fixed. These are not claims about the
global row-30 maximum over all 870 candidates.

The word starts at old value 12, which identifies the seam.
Its circle preserves both particular circular three-deletion
equalities tracked in the pinned shift-defect work. A direct
circular comparison finds edge 0 is the only edge preserving
both:

- Delete $\{1,2,5\}$ or $\{3,29,30\}$.
- Delete $\{1,2,18\}$ or $\{16,29,30\}$.

The existence of this stronger exact challenger does **not** settle
whether any global row-30 winner preserves the two equalities.
The row-30 linear and circular 2-prolific conclusions established
separately do not depend on the eventual winner.

## Edge 0: exact best and exact second

Orient the edge-0 child circle starting at the new value 30.
Its cuts beginning at 12 and 10 are $(25,4)$ and $(18,11)$
in the old-cut/slot indexing. A full single-word scorer gives,
respectively, **781,538,861** and **781,190,123**.
The other 28 circle cuts have score at most **780,323,377**.
Thus the second seam is also the exact orbit runner-up;
the leading margin over it is **348,738**.

The bound for all cuts uses just the exact linear pattern layers
through length 18, plus a certified cap on lengths 19 through 30.
The [cyclic program](cyclic.cpp) implements the anchored-minimum
circular pattern keys from the earlier all-cuts method, with an
additional singleton simplification. A circular pattern with only
one embedding contributes exactly one linear pattern at each
cut. For repeated circular pattern IDs, the program unions cut
arcs at each possible starting rank, then counts the populated
ranks separately at every cut. Distinct circular IDs cannot
produce the same linear pattern because rotating a linear
standardization to its smallest value recovers its circular ID.
The implementation is checked against 5,039 literal small
rotation profiles, and against both independently computed
18-layer prefixes of the leading large contenders.

For the remaining layers we apply the one-swap lemma to **all**
embeddings of the child, rather than only those selecting the new
maximum. Any subset selecting $b$ but not $a<b$, and omitting
all values strictly between them in position or value, has a
smaller same-pattern mask by swapping $b$ for $a$. A minimum
mask cannot have such a swap. A binary decision diagram counts
the excluded union by cardinality, using only pairs with at
most six required omissions including $a$. Subtracting this
shadow count from the binomial tail gives the recorded upper
bound. Even dropping the maximum-selection condition is safe
here because we are bounding the entire pattern profile, not
the increment over the parent.

## Fixed parent cut 25

The [30-row table](cut-25-bounds.txt) counts initial new-pattern
layers exactly, stopping by old layer 17. It uses the same
singleton/repeated-core split and swap/translation tail bounds
as the fixed cut-0 supplement. Its working threshold was the
older exact challenger 774,645,161; retained upper bounds can
subsequently be compared to the new exact score.
The largest upper bound other than slot 4 is **780,357,380**,
at slot 5. All other slots are therefore strictly below
781,538,861 (margin at least **1,181,481**).

## Replay

The repository places this directory beside the frozen `row-30-two-deletion` audit and the certified `row-30-circular` compact scorer. Run:

    python3 -B replay.py

Optional arguments are edge and cut. The program reproduces
both full profiles with the frozen independently audited scorer;
regenerates the [all-cuts prefixes](edge-0-cyclic.txt) and the
[shadowed bounds](edge-0-shadowed.txt) for the edge result;
and [all 30 fixed-cut records](cut-25-bounds.txt) for the second
conditional result. No step upgrades these conditional maxima
to a global greedy maximum.
