# No single-column rank-one split witness for a five-distinct-deficit diameter pentagon

**Theorem.** Let a planar set determine at most eight distances and have a subcubic diameter graph with a diameter five-cycle, diameter cover at least four, and five distinct trunk deficits. Choose the three consecutive supported sites and their leaves. Their endpoint splits cannot involve exactly one novel distance label. Together with the old-only, mixed rank-one, and rank-two companion exclusions this eliminates the entire five-distinct-deficit C5 sector. This assertion is independent of the number of points and does not require exactly eight ambient distances.

## 1. Which ranks are assigned, including a possible absent novel distance

Angleify distances `d` by `2arcsin(d/2)`, normalize angle units to U=π/3, and call the five distinct old nonunit levels the trunk deficits. The selected three sites are consecutive along the diameter star, so the two unchosen rim sides are nonadjacent in ordinary convex order. Each selected leaf lies inside the small unit arc of its host's two old neighbors; it splits its target angle into two smaller positive angles. In a single-column chart exactly one novel rank appears across the three split equations. The other novel rank is forbidden in the split addends but is otherwise available as a label for measured witness distances, since it can be used elsewhere in the ambient set.

If there are only seven ambient distances including the unit, just one actual novel label exists. Insert an arbitrary distinct positive dummy angle strictly below one to fill the unused novel rank. Such an angle always exists. Do not assign that dummy to any distance incidence of the witness. Inserting it preserves every split equation, all strict rank comparisons of actual distances, every affine condition that involves actual incidences, and every use of the local F identities on actual distances. The checker enumerates all placements of the unused rank, hence this padded instance is represented. The case of fewer than seven distances cannot belong to this chart, because the five old nonunit labels, the unit, and the split-used novel label are all measured. Thus no exactly-eight assumption is needed.

## 2. The exact split and incidence ledger

Use the [rank-two exclusion's local F identity](../c5-five-deficit-rank-two-exclusion/README.md): the old rim has the unique five-rank order `0,3,2,1,4`; each nonsplit leaf-to-trunk distance is the F value of its host-to-comparator old angle and its split angle from the far unit endpoint. The two mutual distances between leaves with adjacent star hosts are F values of the appropriate split angles. The opposite signed turns would give squared distance above one; the third leaf-to-leaf edge only uses angular contraction, not that F formula. Here
```
F(a,b)=3−2cos a−2cos b+2cos(a+b)=1−2ℓ_aℓ_b cos((a+b)/2)
```
on radian angles. The companion proof gives its strict coordinatewise monotonicity, necessary sum-versus-spread linear comparison, and two additional linear cutoffs whenever `F(a,b)=S_c` with c≤a or c≤b.

For the single-column chart enumerate all nonadjacent ordinary-rim pairs of unchosen sides; unlike rank two, the two neighbors of the largest rim side need not be unchosen because the nonsplit novel label might be above the maximum old label. Place the two novel ranks among the seven ordered nonunit levels, and assign at each selected old target an unordered pair of smaller ranks so exactly one novel rank is used. Eliminate the three triangular split equations; the four unsplit angles include the unused novel variable, which does not appear in the old angular sum. Enforce the old sum three by eliminating a root with positive coefficient. The remaining affine inequality cells are tested by exact integer Fourier–Motzkin. For each leaf enumerate both orientations of each split and the two other trunk label incidences, using strict angular contraction as well as the F tests. Finally enumerate the three mutual leaf labels, testing all necessary directed interval inequalities and all F sign/ordering/spread conditions in a **common** angular cell.

| Necessary gate | Single-column profiles |
|---|---:|
| Initial single-column splits on the unique rim rank order | 25,536 |
| Sorted feasible | 5,054 |
| Also strict adjacent rim sums | 2,520 |
| Every leaf separately satisfies the linear and F gates | 98 |
| Joint leaf-to-trunk gates | 56 |
| Also the mutual leaf constraints and sum-versus-spread F gate | **1** |

The exact sole profile (zero-based sorted nonunit ranks) has novel ranks 2 and 4, with rank 2 used in splits. The old rim is `0,5,3,1,6`. Its split targets satisfy
```
θ_3=θ_0+θ_1,   θ_5=θ_0+θ_3,   θ_6=θ_1+θ_2.
```
The leaf label assignments and thirteen required F equalities are emitted by the generator. In particular the surviving profile has some actual witness incidences assigned the unused rank 4; this one profile is already inapplicable to a seven-distance ambient set if rank 4 was only a dummy.

## 3. The sole angular profile is impossible

Write the sorted angles as `(a,b,d,a+b,c,2a+b,b+d)` in units π/3. The old labels are ranks 0,1,3,5,6, with sum `4a+4b+d=3`. Eliminate `d=3−4a−4b`. Since b<d and b+d<1, the other two old free angles satisfy `a<b<1/2`; the unused split label c is in (0,1).

The Node verifier covers the closed box `[0,1/2] × [0,1/2] × [0,1]` for (a,b,c) by outward fixed-point subdivision. It keeps every box potentially satisfying the open rank inequalities and angle aperture. For each labeled F identity it compares enclosures of
```
2cos(angle_k)−1
  = 2ℓ_(angle_i)ℓ_(angle_j)cos((angle_i+angle_j)/2)
```
in radian angles. Machin's identity and alternating Taylor bounds give the trigonometric enclosures. The count is 135 visits with maximum depth 15, 18 rank/order exclusions and 50 F exclusions. No unresolved terminal cell survives. This check uses no N17 ratio premise, coordinate closure, or ambient-point census.

**Replay:** run `python verify.py` for the exact rank ledger, then `python verify.py --json | node verify-angle.js` to feed the generated sole profile directly into the angular certificate. Depth and work caps throw on any unresolved box.
