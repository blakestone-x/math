# The exact global greedy row 30

Starting at the [pinned exact row-29 winner](https://github.com/blakestone-x/math/blob/a51be32f81f76705ea09768b00d0631257b7f600/Golden-permutation-patterns/row-29.md), the unique best linear word for the literal [A371822](https://oeis.org/A371822) greedy step is

    12 25 4 17 30 9 22 14 1 27 6 19 11 24 16 3 29 8 21 13 26 5 18 10 23 2 15 28 7 20

It has **781,538,861** distinct nonempty patterns. In the convention of the pinned parent, it uses **cut 25, slot 4**, both zero-based. The first old value is 12 and 30 is inserted between 17 and 9, on circular edge 0. Its complete exact [length profile](score-25-4.txt) has 435 distinct length-28 patterns. This establishes the exact greedy row and advances the finite check of [A371823](https://oeis.org/A371823); it is not an all-size result or a maximum over every permutation on 30 labels.

## Coverage and score comparison

There are exactly **870** allowed candidates: the **29 cuts of the old circle** with the **30 linear insertion slots** at each cut. Equivalently, there are 29 circular insertion edges with 30 cuts of each new child circle. Number insertion slots by the number of old entries before 30. Then edge index is $(c+g)\bmod29$ for cut $c$ and slot $g$. At $c=e$ the two slots $g=0$ and $g=29$ give **different** linear seams of edge $e$: one starts with 30 and one ends with 30. Each candidate removes to a unique old cut when 30 is removed, and that removed letter also determines its unique slot; therefore no word is counted twice. These are exactly the extensions of the pinned greedy parent, rather than a larger unrestricted search.

The [bound records](bounds/) cover every candidate. Exactly two bounds remain at or above the certified score. The independent exact single-word scorer then gives:

| Parent cut / slot | Exact score | Disposition |
|---|---:|---|
| 25 / 4 | 781,538,861 | unique global winner |
| 18 / 11 | 781,190,123 | strictly below the winner |

The largest of the other recorded upper bounds is **781,527,011**, at cut 21, slot 22. Thus these 868 candidates have strict upper bounds, and the proven gap between the winner and every other candidate is at least **11,850**. This lower bound on the winning gap is not a claim about the actual runner-up score.

No tie-breaking rule is needed at row 30. The exact winning circle preserves the two particular circular three-deletion collisions documented in the pinned shift-defect work: deleting $\{1,2,5\}$ versus $\{3,29,30\}$, and deleting $\{1,2,18\}$ versus $\{16,29,30\}$. This is a finite fact about row 30, not an assurance of later persistence.

## Why the bounds are valid

One cut of the old word has an exact parent score $S$ inherited from the pinned all-cuts replay. In a candidate child, write $\nu_j$ for the number of genuinely new length-$(j+1)$ patterns that require the new maximum 30. Hence the score is $S+\sum_{j=0}^{29}\nu_j$.

For each genuinely new pattern, choose its embedding with the smallest numeric value-bitmask. It includes 30 because the old word could not represent the pattern. Two types of pattern-preserving downward moves rule out some masks as such embeddings:

- A pair swap replaces a selected $b$ with an omitted smaller $a$ when no selected value lies between them in position or value. The selected positional and value ranks agree, so this gives a smaller embedding of the same pattern.
- A downward translation on a domain preserving the order of positions also preserves value ranks. Applying it to every selected value in that domain gives a smaller embedding. If 30 is kept fixed, we additionally require each paired old value to stay on the same side of 30; the one-letter pattern is old regardless.

The Boolean union of these forbidden configurations is counted by cardinality using a binary decision diagram. Its complement gives a cap $U_j$ for $\nu_j$; omitting admissible shadow moves weakens the bound but cannot invalidate it. Once the exact layers through some $k$ have been counted, the remaining upper bound is
$$
 S+\sum_{j=0}^k\nu_j+\sum_{j=k+1}^{29}U_j.
$$
For $k=-1$, no exact new layer has been counted. The recorded maximum $k$ is 17.

The simultaneous scorer represents each candidate extension pattern by the old selected core pattern and the insertion rank of the maximum in that core. Removing the maximum recovers the core and its insertion rank, so this is an exact key, not a hash. The keys already represented in the parent are marked before counting genuinely new keys. To score all active gaps together, singleton core IDs need only interval-difference counts of which gaps produce a parent-occupied rank. Repeated core IDs require explicit unions of gap masks. The exact single-word scorer for the two undecided candidates uses a different construction: insert the rightmost selected position and record its value rank, then exact-rank the resulting integer keys. The two exact profiles in this directory use that program.

The nearest exclusion has a short independent check. At cut 21, slot 22, the four pair shadows require/omit the following older values (30 is fixed as selected):

| Required | Omitted |
|---|---|
| none | 8, 21, 29 |
| none | 13, 26, 27, 28, 29 |
| 17 | 9, 14, 15, 16, 22 |
| 19 | 11, 16, 17, 18, 24 |

Plain inclusion–exclusion shows that 66,525,388 masks with at least 12 older selected values trigger the union. The tail cap is therefore 399,228,678. The frozen byte-batched scorer independently gives the exact increment through 11 selected old letters 9,456,762. Adding the pinned parent score 372,841,571 yields 781,527,011. No floating arithmetic or heuristic comparison enters the exclusion.

## Replay

From this directory in the repository, use the sibling [two-deletion audit](../row-30-two-deletion/) for the pinned parent scores and shadow routines, and the [compact exact scorer](../row-30-circular/score_compact.cpp) for the two exact profiles. Run:

    python3 -B replay.py
    python3 -B replay.py --audit
    python3 -B replay.py --replay

The first checks the saved records' coverage, arithmetic, and addressing, but does not recompute their exact first-layer increments. The second checks the optimized split scorer and translation-plus-swap bound against thousands of literal small cases and independently recomputes the tight cut-21/slot-22 bound. The third regenerates the two full profiles and the exact partial computations underlying every recorded bound. It deliberately does **not** compute 870 full profiles. A machine with sufficient memory can add --jobs 2; to reproduce a subset of recorded cuts, pass, for example, --cuts 0 21 25.

The recorded seed passes for cuts 0, 7, 18 and 25 used the earlier exact challenger 774,645,161 as their stopping target. Their numeric upper bounds remain valid when compared to the stronger exact winner. The other cuts were run against 781,538,861.
