# 1730 internal independent referee: exactly five diameter endpoints at nine strict hull vertices

**PASS as scoped.** The hypothesis is a nineteen-point counterexample to Erdős–Pach #132 with exactly nine distinct distances and nine strict hull vertices. This excludes five diameter endpoints there. It assumes neither full support of nonvertices nor a nonvertex contact at every active vertex; it is not an exclusion at other endpoint counts or a complete n=19 proof.

Frozen SHA-256:
* theorem.md c3cf76dd2174ae9306ed12a4cdc8b4398385678b1e6b08621c625bc667bbab9b
* cover.py 3c6e4b9a66738f1e7fb2eb81986a002001fe3de52229c4440c8c6efb62a1efad
* bounds.hpp 1b5e188538923d89d0aee5c4d4a3a30b24e218e320b2361eb223fc2b545fa95c
* path.cpp 06b73588dd636df5da074e71b7c9a82d3d7b8707407dfbc455cf5311d5c14f53
* kite.cpp 52e2ee1682046ca5ad1c28cc6e23d5020e4b1e53e21e52779ae2b62307ed8b0e
* wing.cpp 040177b760fd6cebbb92335f4c3bad5dc9303d2a02135388a1761663ca017546
* replay.txt 62d3bd26a592a7b3eb8f7b5fba1c9ca45e2463a84c066c115511586e9b1f6de3

I inspected 1726 theorem 88d0d72725a49b9fe20ef30e6becbec02e22115bec041c7cea379076998e87f8 and used its strict-gap/full-support exclusion as a dependency. Its mask generator 548237b216aad8d2bfc398e8b31a831ec50512392051cc951d0db8025e70ddb1 matches the version invoked by cover.py. Direct Python cover rerun matched the first 26 lines of 1730. My independent checker uses only the two printed receipts; run python3 -IB independent.py /path/to/1726/replay.txt /path/to/1730/replay.txt. The separate production cold C++ replay is the coordinator's check, not a second execution claimed here.

## Coverage

I independently enumerated from all four inactive hull letters rather than requiring 0 active. The two disjoint inactive chords must be the crossing matching of those four; use it alone or add a single side. Pick three or four spanning diameters crossing all inactive chords, enforce strict diagonal sums on all remaining high pairs, and extend admissible mark cliques with inactive degree restrictions. The 1,494 oriented assignments at e+|S|≥10 give 88 dihedral classes. Applying e+|K|≥10 or e+|S|≥11 leaves the exact printed 25 classes, including the prescribed slot sets after relabeling. I used the shared-partner test to remove weak-gap flanks and checked the actual reduced slot pairs. The stars do not survive.

For every actual subset J of possible doubles and every t from 0 to 10−|J|, necessary conditions are e+10−t+|J|≥20 and either t>0 or J⊆K. These give 61 combinations: 20 with t=0, 37 with t=1, four with t=2. There are 55 different (row,J) choices; repetitions in t do not change the chart. I checked the exact high pairs on every retained subset, including those after reflection, not merely aggregate graph degrees. The result agrees row by row:
* Path 15: mode 0 twice, 5 seven times plus two reflected, 6 twice, 7 twice.
* Wing 38: modes 0 and 1 four each, 4 eight, 5 eighteen, 6 four.
* Kite two: J empty and J={01}, both covered without using that slot.

The supported nonvertices and all four inactive hull letters are exposed in their own set by a unit disk containing that set, since each inactive letter has an inactive unit neighbor. Their diameter is one. The perimeter bound gives m²≤(π/12)²<.07, and <1/16 for the kite (t≤1). Thus the slightly downward-rounded 1/12 in the two other tests is safe.

## Path

The involution i↦2−i exchanges 0,2 and 5,6 and preserves the diameter list. It acts on the entire support set before the mode choice; it sends 36 to 58 and gives 04,06,48,58 in both reflected rows. Core marks are 06 alone in mode zero and 06,25 otherwise. The angular conventions follow by taking increasing labels clockwise. In units D the vector from 0 to 6 is q−E+r; expanding the norm gives 1−2xy(c(x)c(y)−xy/4). The analogous formula for 25 uses z. The bound s<7/16 follows directly from D<4/3. When 25 is marked the distances to 5,6 exchange under perpendicular-bisector reflection, and 0 and 2 are on the same side of 56, so the image is indeed 2; 1 is fixed and z=y. This symmetry is not used for low 25.

Each retained double joins the prescribed pair of partners of the diameter pivot. The near distance equals the difference of the radius-D and unit bisector heights; the sum exceeds one. Normalizing the sums of the two flank directions gives exactly the three bisectors used, including the sign on the rotated q term for slot 12. The pivot distance is low because neither it nor another nonpartner can be a third unit contact. The loops omit actual contacts but not any unlicensed high length. In mode 0 the integer zero is not an omitted support: indices for doubles are 5,6,7 only, and the loops over hull index 0 explicitly retain it where required.

The 4 extension uses the positive turn about 0 from 05 and the right intersection of 4→5 for 8. The second extension in mode 7 is the negative turn at 2 and left intersection of 7→6 for 3. Its loops use 7-to-8 and 3-to-4 low, and require only one of 38,47 to meet one. Directly checking each retained label shows no other unaccounted high pair in these loops.

## Wing

In the core order BP FQ, Ptolemy gives D²≤ab+PF≤ab+1. When PF=1 the two points F,Q exchange their distances to B,P and lie on the same side of BP; they are mirror images and form a cyclic isosceles trapezoid (including the rectangular case). Hence u=1 only in the full modes; the low PF modes retain u as free. The P,F coordinates follow by subtracting the unit-base triangle equations. For the BP intersection let d=a/2, i=d−ub/2, f=√(1−i²), c=√(1−d²). The angle sum alternative puts QX>1. For the difference, t=(d+i)/(c+f), one has QX²=(d−i)²+(c−f)²=(d−i)²(1+t²) and sin δ=df−ic=(d−i)(c+dt). This reproduces ang exactly. Reflect and swap a,b for the FQ intersection, independent of X.

Mode 1 reverses the order of the core; both swaps restore the original hull indices without changing either supporting pair. The turn to 0 from 1 at 5 is negative except there. The extension to 7,3 uses 27,36,37 and a positive turn plus left intersection of 6→7, reversed in mode 1. Mode 4 instead uses 04,48,58 with negative turn and right intersection of 5→4. Mode 5 omits BP and mode 6 omits FQ, including in all later loops. Only necessary occupied slots are imposed. All distance tests to nonpartners are legitimate strict lows.

## Kite and arithmetic

With 2,8 on the horizontal axis the clockwise order puts 5 above, then uses the negative turn at 2 for 6 and positive turn at 8 for 4. The right intersections of 6→8 and 2→4 give 3,7. Squared-distance subtraction along i→5 gives f=(z²−p)/(2z) with signs minus and plus for 0 and 1. Three primary and twenty further lows exhaust the 23 low pairs after three diameters and ten marks. Seven disjoint closed intervals containing low values force one value per interval and identify all seven ranks. The inactive vertices 2,8 give the two squared distances of every nonvertex in that palette. Both signs are enclosed and the nonvertex can be at unit distance only to active vertices; overlap of boxes or duplication at zero height can only overcount. If all surviving boxes have squared diameter below the first rank lower bound they can each carry at most one site. Thus rejecting fewer than ten is sound.

For all charts I checked the rank recurrence: an interval starting above a rank's upper bound must carry a later rank, and the next squared rank grows by at most four. Each upper-bound update retains this implication. The 2^-34 directed interval operations enclose with 128-bit products and integer-corrected square roots, positive denominators, and closed child halves. Magnitudes of ordinarily formed endpoints below 2^61 leave room for sums and products. The kite box-width calculation is also safe: a≥1/128 and the two squared measurements in [0,1] keep each x coordinate below 129 in absolute value and each y below 2. Extension suffixes are rewritten, while clipping inherited squared low intervals to the same common fixed palette range introduces no cross-branch restrictions. The reported totals are 74,426 path, 4,620,494 wing and 1,685,874 kite, or 6,380,794 terminal primary boxes, zero open. No material gap found.
