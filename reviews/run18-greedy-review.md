# Review of the sharp onset for two-copy counts

**PASS · 13 December 2026 · Internal adversarial review**

I found no blocking error in the [onset package](../Greedy-Bh/tenth/cost/density/onset/README.md). The first permanent order is **53,324**. At 53,323 the actual count exceeds its eventual polynomial evaluation by **1,077**. The [correction table](../Greedy-Bh/tenth/cost/density/onset/corrections.txt) and the 30 last-failure entries on page 1 of the [paper](../Greedy-Bh/tenth/cost/density/onset/proof.pdf) passed the checks below.

## Reproduction and dependencies

I compared the staged package against the full working checkout, copied that checkout independently, and ran the supplied replay. All five files matched byte for byte, including the stress and damage transcripts. I rebuilt the eight-page PDF and compared the extracted text to the submitted document. The calculator also returned the counts below.

| Order | Actual count |
|---:|---:|
| 23,324 | 295,556,237,330,272,200 |
| 53,323 | 477,194,836,193,535,036,466 |
| 53,324 | 478,917,317,059,843,499,594 |
| 56,323 | 783,109,357,765,615,185,933 |

The review uses the earlier [tenth-term theorem](../Greedy-Bh/tenth/tail/proof.pdf) for the weights, the affine relation data, the accepted endpoint from 23,324 and its equation (5) for arbitrary integral digits. I checked the upper range and special classes against that theorem. I used the [maximum-cost classification](../Greedy-Bh/tenth/cost/README.md) for the eventual zero classes below 23,324. The [density result](../Greedy-Bh/tenth/cost/density/README.md) supplies the eventual polynomial table and its least period. I checked the period translations at every limiting vertex in both dimensions. This review does not repeat the earlier minimality searches, all the earlier one-copy covers or the least-period obstruction proof.

## Collision geometry and real cover

The signed budgets follow by separating the signs of a cancelled collision, then padding with zero. Adjoining the coordinate $m-\sum v_i$ gives full positive cost $\max(P(v),m+N(v))$. This permits the permutations that move zero. The old relation columns generate the full integer kernel by elimination with successive unit pivots. For the primary implications the crucial preimage is $\pi_1^{-1}(y-B\delta)$. Adding the old shift with coefficients $U(z+\delta)$ yields the preimage of $y+Bz$. This checks both the sign of the translation and the constants in the old inequalities. I tested the translation on all four models, verified unimodularity and checked kernel membership at sample orders. I regenerated the right sides for all 30,000 starts directly from the prior relation columns, accepted digits, permutations, column operations and facet labels. The 2,500 maxima for the scaled top errors agree with the regenerated cover input.

The diagonal error and the seven earlier terms together cost less than $200+7(h+200)4/h<240$ in a weight ratio. The wrap reduction can use the third slope column first and then the first two unit columns. Its perturbation costs at most $264G/23324$, within the stated margins, including the original fourth-coordinate error. For the upper positive cost the top entry can be replaced by $Q-z_8$ since $Q>10$. For the upper negative cost including the one-copy charge, $1+\max(0,z_8-q)\le\max(1,z_8)$. Both estimates remain valid for a shift giving a negative actual top coordinate.

For each sharper corner bound the coordinates included in the combined error have fixed weak sign at that corner for every class. Subtracting the separately charged errors and replacing them by the worst aggregate is valid on the same set of classes as the top charge. A contraction using an improved budget requires a saving throughout the error interval. The opposite endpoint suffices for an unimproved envelope. Each cut preserves the dividing plane, and discarding a shift alone never closes a region. The negative support test without fixed signs is valid because the full negative cost dominates its partial linear form. Secondary and primary leaves certify their respective systems on the same coordinate representative.

The submitted cover closed 9,480,359 boxes with 4,116 shifts. I changed the tie on longest edges to the last coordinate and enabled joint error bounds after depth 40 instead of 43. With signed-overflow instrumentation this second subdivision closed 9,426,215 boxes, including 10,093 primary, 108,369 secondary and 138,814 direct correlated closures. It uses the same geometric estimates.

The dual bounds remain valid when the corresponding limiting vertex is infeasible, since only the nonnegative row combination is required. With the cap changed to $-Q$, the scaled bound lies between its initial value and limit on each progression. A separate triangular enumeration with explicit coefficient clipping recovered 28 candidates for the first enlargement and 14 for the second. The latter are the thirteen facet shifts and the stated spare. The spare margin 3,818 exceeds $200G/23324$, and the two-copy corner costs 247,366 and 283,578 are both below $G-202G/23324$. At $y_9=Q$ the seventh-coordinate deficit dominates all smaller terms when $y_8=R_*$. A difference of at least one in coordinate eight overrides the deficit in the other cases. The inclusive upper cut is correct. Applying the inverse bound to two equal-value representatives of width below $h/20$ forces the difference shift to have integer norm below one.

## Infinite continuation and the independent count

I enumerated all row subsets again using integer Bareiss determinants. For nonsingular subsets I used rounded candidate inverse numerators verified by exact integer matrix multiplication. I generated every outside-row slack without grouping equivalent circuits and checked its sign at all 30,000 starts and at the next order of each progression. Besides the supplied perturbation I used the row order $2,5,8,11,0,3,6,9,12,1,4,7,10,13$ with indices starting at zero. An integral zero slack changes sign according to the first nonzero coefficient in this ordering. A sufficiently small outward perturbation preserves every lattice inequality and every tangent-cone lattice set. The positive row dependencies on a full-rank subset rule out recession directions in both dimensions.

| Dimension | Nonsingular bases | Primitive tests | Limiting vertices | Changed starts, original | Changed starts, alternate |
|---:|---:|---:|---:|---:|---:|
| 9 | 1,667 | 468 | 100 | 3,087 | 3,273 |
| 8 | 2,436 | 825 | 122 | 4,865 | 4,920 |

All slack slopes are nonzero. At step one every surviving basis is limiting and has improving slacks. Every excluded basis has an already failing slack with negative slope. This stronger check rules out a temporary appearance at any later step. The affine step is 36,000, so the first-order block is exhaustive from 23,324.

I independently evaluated the needed cone coefficients with the reversed character $(31^{n-1},\ldots,31,1)$. I grouped finite nonnegative slack residues by their image modulo the determinant and entered the coordinates in order of increasing column order. I formed the product of $(1-\exp(q_i t))/t$ directly and divided the numerator series coefficient by coefficient over the rationals. This avoids the supplied Bernoulli series and cone evaluator. All character factors used were nonzero. The local rescaling by the determinant preserves the constant Laurent coefficient. Integral apex translations make the limiting expression polynomial on each period class even before its bases become feasible.

Both perturbations reproduced **every byte** of the correction table, with SHA-256 `10183c5b34159b877cf07fce017ec7802cef991040fe48ad58e911b51c528ec8`. There are 2,514 nonzero bulk changes and 2,989 nonzero layer changes. Exactly 2,989 totals differ, 2,871 positively and 118 negatively. I independently summed all actual and limiting cones at the four orders in the first table. At 53,323 the original perturbation gains ten bulk cones and loses eight, giving zero change. The layer gains twelve and loses thirteen. Under my changed order the layer gains 37 and loses 23. Both give the same exact counts.

| Part at 53,323 | Formal | Actual |
|---|---:|---:|
| Bulk | 464,292,468,718,674,183,038 | 464,292,468,718,674,183,038 |
| Layer | 12,902,367,474,860,852,351 | 12,902,367,474,860,853,428 |
| Total | 477,194,836,193,535,035,389 | 477,194,836,193,535,036,466 |

At 56,323 the four added layer cones and five removed layer cones have equal rational sums. The actual and formal layer counts are both 20,030,584,911,871,887,364. Thus a test based only on the last change of bases gives too late an onset.

I parsed the manuscript table and checked all 25 ordinary last failures and signed differences against the regenerated counts. The last failures in classes 8, 23 and 26 really do have difference $-1$. For the five zero classes I found the last exceptions in the earlier ledger at 421, 245, 371, 315 and 291 in residue order. Independently iterating the full signed coefficient ranges with a remainder bound confirmed the supplied points are strictly in their gaps and admit two copies but no one-copy collision. Later absence in these progressions uses the earlier classification. On any common refinement two polynomial tables agreeing eventually agree identically. The final discrepancy proves sharpness against every possible period.

## Negative controls and scope

The replay rejected all five damaged correction tables and six malformed cover inputs and enforced the lower domain bound. A separate mutation from 600 to 601 in the first digit increment of the standalone cover stream left its box counts unchanged. The cover only needs the top increment for its estimates. The same change in the defining geometry data failed the primary consistency check before emission. The full replay, which regenerates the inputs from the checked formulas, is the relevant verification path. I found no defect requiring a repair.

This is internal review of an AI-assisted and computer-assisted proof proposal. External review, formal verification, priority and the full population below 23,324 remain outside the result.
