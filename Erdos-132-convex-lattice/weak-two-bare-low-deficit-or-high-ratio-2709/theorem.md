# Two weak-minimum bare-edge sectors: a full-vacancy rebate and a high-ratio one-defect account (2709)

Let \(S\) consist of \(n\ge21\) distinct Euclidean plane sites, with largest three lengths \(D>1>d\) after scaling and minimum \(m\). Use unordered multiplicities \(\mu\). Suppose the diameter graph is a forest with \(k\ge3\) nontrivial components, exactly **two** of them single edges; all other sites are diameter isolates. Assume at most eight realized lengths lie below one and each successive ratio from \(m\) through one is at most two. Put
\[
   p=D^2-1,\qquad \delta=1-d^2,\qquad
   w_*=\sqrt{D^2-1/4}-\sqrt3/2,
\]
and assume the weak minimum \(m\ge w_*\). Call a length rare if its multiplicity is at most \(n\).

**Theorem.** There are two distinct rare distances in either of these regimes:

1. \(\delta\le2p/3\). If the unit length is rich, the third length \(d\) is rare.
2. \(\delta>2p/3\) and \(\delta/m+m\ge\sqrt3\). After the all-star case is removed, if \(\delta\le p\) and the unit is rich, the proof makes the minimum \(m\) rare. The \(\delta>p\) case is already covered by the all-forest high-deficit theorem.

For \(n=21\) the eight-low and ratio assumptions may be dropped in this two-rare conclusion. They are automatic in any failure, because the diameter is rare, there are only \(210\) pairs, and every other length would need \(22\) pairs. A ratio gap from \(r\) to \(s>2r\) would make distance at most \(r\) an equivalence relation by triangle inequality. Its \(r\)-pairs would be diameter pairs inside the classes, with total multiplicity at most 21 by the ordinary planar diameter bound. The proof handles arbitrary cuts, pins and hidden fans when they occur in the stated reduction. It does **not** address \(\delta>2p/3,\ \delta/m+m<\sqrt3\) within the low-deficit regime, more than two bare components, or unrestricted order 21.

## 1. Original budget and marked terminal chart

Use the actual diameter word and cut jumps of [1964][word], [1960][cuts]. A cut is an isolate–isolate unit pair; a pin is an isolate without a unit neighbor. A selected seam is an isolate unit to two diameter mates of a pivot, impossible at \(m\ge w_*\) by [2604 §1][unit] including equality. Call a component with at least two adjacent nonleaves a nonstar, let \(R\) be the number of nonstars, and write \(a\) for the multiedge stars. Thus \(k=2+a+R\). The diameter is rare; assume the unit is rich. For the initial two-rare statement [2199][forest] removes \(\delta>p\) (also equality, although we verify our closed endpoint directly for the nonstar case). The all-star cases \(R=0\) are excluded by [2183][stars3] and [2086][stars4], **which in the low-deficit range are third-rank bounds when unit is rich**, so may be used for the witness assertion in regime 1. In regime 2 those all-star third-rank bounds suffice for the claimed two rare. Thus below we may and do assume at least one nonstar. Preserve all original sites and scales.

Suppress the \(u\) hidden intermediate fan mates in the order only; the retained trees are paths, and a nonstar retains at least four vertices. Let \(q\) count occupied jumps and \(v=k-q\) vacancies. Let \(j\) count the ordinary doubles, one per actual selected side; let \(b\) count all missing original marks (vacant legs and original switches), \(w\) the total missing occupied arms, \(\ell\) the simultaneous cut steps, and \(i\) pins. Write \(r=\mu(1)-n>0\). The exact [2678 §2 (3)][transfer] unit identity without seams is
\[
                 r=2+j-v-b-u-i-w-\ell .                        \tag{1}
\]
Its original switch count is \(t-3k+2\), where \(t\) is the retained active count. The \(2v\) candidate legs contribute \(2v\) minus their defect, the cuts \(c-q-\ell\) for \(c\) cut sites, the arms \(4q-w\), and the supported layer \(e+2j\) for \(e\) noncut singles. Thus (1) does not omit any low-retention site and does not infer a rank in a subset. By [2604 Theorem A][unit], no vacant jump incident to a multiedge component can have both legs marked and both ordinary sides selected. There is at most one bare–bare jump, since \(k\ge3\) and the pair of bare components occurs at most once in this cyclic word.

We also use the following exact local reading of [2629][f1]. A terminal incidence of a nonstar cannot be at a vacancy with both legs and one selected ordinary double if its first two inward original steps are unlike and the corresponding switch is marked. Indeed start the half-period at a jump before the preceding component, undo the half-period endpoint swap if needed, and use cells
\[
             (N,S_0),\ (W,R_0),\ (Z,R_0),\ (Z,V).
\]
Here \(W,R_0\) is the actual terminal diameter, with \(W\) the terminal leaf. A retained path of a nonstar has length at least four vertices and that terminal pivot has another nonleaf extreme mate. **If no hidden mate lies at this terminal pivot \(R_0\)** the first run has one step, so the next actual step is unlike and the displayed cells are legal. The actual \(V\) may itself be a hidden mate at the next pivot; it still is an active site and the fourth corner \(WV\) is the actual original switch. The active sites in reverse cyclic order are \(W,N,V,R_0,S_0,Z\). Their diameters are exactly the four shown, the indicated two legs are unit, and \(WV=1\). Every other measured pair is low: within the run they are two-step pairs of actual mates, and cross-component marks are only the two legs at the unique shared jump. The actual selected double \(X\) is unit to its chosen two ends only; all other active distances are low by the two-tight junction property [2255][vis]. In a third component take any diameter; in this half-period its two coordinates come after those of the two measured components, so its ends lie in the strict gaps \(N\to V\) and \(S_0\to Z\). Both are low from \(X\) since neither is a support. These are exactly the ambient hypotheses and local roles of the F1 exclusion [2629][f1]. The same reading at the other terminal uses reversal and leaves every cut elsewhere untouched.

In particular, with all marks present, each nonstar terminal incidence has to be occupied, belong to an empty vacancy, or have a hidden mate at that terminal pivot, provided the relevant vacant incidence cannot have two doubles. The two terminal pivots of a nonstar are distinct. With a unique nonstar, its two incident jumps are distinct and a hidden mate can spoil at most one of these two tests.

## 2. Low deficit: the bare–bare double rebate

Assume \(\delta\le2p/3\) and suppose the third rank is also rich. Formula (1) of [2678][transfer] in the original geometry, with no selected seams and exactly two bare edges, gives
\[
 1\le \mu(d)-n\le
 4-2r-R-(b-\gamma)-(L-L_{\rm pool})
           -\Delta_*-2\ell-\sum_{\text{occupied }g}|w_g-2|-C_1 .
\]
Every displayed debit is nonnegative (the source has \(2\gamma\le b\)); \(w_g\) is the number of missing arms at jump \(g\). Since \(R\ge1\), this forces \(r=1,\ R=1,\ b=0,\ \ell=0,\ w_g=2\) at every occupied jump and all the remaining debits zero. In particular every vacant leg and original switch is marked. Let \(B\) count doubly selected vacancies and \(Z_0\) empty vacancies. Every doubly selected vacancy must be the unique possible bare–bare jump, by [2604][unit], so \(B\le1\). Since \(j-v=B-Z_0\), (1) gives
\[
                      u+i+2q+Z_0=B+1\le2.
\]
The unique nonstar's two termini must be occupied, empty or have a hidden mate at the terminal pivot by §1, so \(2\le q+Z_0+u\). These inequalities force \(q=i=0,\ B=1,\ u+Z_0=2\). The remaining potentially tight count has no cuts or pins and a real doubly selected bare–bare vacancy.

We now save one pair **inside** the noncut supported layer relative to [2678 §§4–5 (5)][transfer]. This is not a change to any active, hidden or strip allowance. Here its joint pool is empty (no pins, no cut pool, hence no touched bare component). Denote the two actual ordinary doubles at the chosen bare–bare vacancy by \(J_1,J_2\).

* If \(J_1J_2\ne d\), drop the single within-jump allowance for that pair. No cross-jump or bare mate allowance is removed as well.
* If \(J_1J_2=d\), look at one of the two adjacent bare components \(AB\), with \(J_1\) unit to \(A\), \(J_2\) unit to \(B\). If its other jump has at least one actual ordinary selection, it cannot have a cross-double contact charged to this same bare edge: such a contact with \(J_1\) needs a double supported by \(B\), but \(J_1\) already ties \(J_2\) supported by \(B\), and the [2678 §4][transfer] common-support cap excludes two such partners. The same holds with \(A,B\) exchanged. Neither jump then has an empty-vacancy surcharge. If its other jump is empty, a single at either \(A\) or \(B\) cannot tie the opposite \(J\) for exactly the same cap, applied at its own support. Each endpoint has one good selected bracket toward the full jump and just one missing direction, hence there is at most one matched single-single pair, between the actual two nominated extremes. This pays one rather than the two nominal bare single charges of the empty jump, eliminating its one surplus in the table of [2678 §4][transfer]. Other cross-component pairs remain allowed and are not refunded.

Thus in either case one genuinely separate part of the \(E\)-only allowance is refunded. It lowers the only possible bound \(n+1\) from the transfer to \(n\), contradicting richness of \(d\).

## 3. High original ratio: one defect, including a hidden leaf or a pin

Suppose \(2p/3<\delta\le p\) and \(\delta/m+m\ge\sqrt3\). If a vacancy had two selected ordinary sides, the local two-junction comparison of [2640 §1][scale] and [2602 §2][fullpair] gives \(d\ge1-p/(2\sqrt3)\), hence \(\delta<p/\sqrt3\). This uses the actual two ordinary junctions, both diagonal lengths \(D\), low bases and crossed legs at most one; an actual leg mark is not required. It contradicts this band. Thus \(j\le v\). Put \(z=v-j\), counting the empty vacancies. The original identity (1) and \(r\ge1\) give
\[
                         z+b+u+i+w+\ell\le1.                   \tag{2}
\]
We check the precise transfer of [2705][high], including its originally excluded defects. The three-component bound \(D\le2/\sqrt3\) follows from exchanging the heads of two diameters in different components as in that source. Put \(s=\delta/m\). Its closed-ratio scalar inequalities apply on the original set:
\[
          m<1/4,\qquad s\ge\sqrt3-m>D,\qquad
          \delta>m^2,\qquad m<p/D,\qquad D-d>m.                 \tag{3}
\]

**Inactive sites with support.** Among the diameter isolates other than the possible one pin, take all **actual** unit neighbor sets. They are nonempty, and the unit neighbors of one isolate are mutually at most \(d\): for a double they are the ends of its low ordinary side; for a cut they belong to the same closed opposite list (actual cut mates and any present arms). The [2705 §2][high] crossed-projection and tangent show that any minimum pair in this supported isolate set must have one actual unit partner at each end, the same site. Missing unit marks do not affect that test: a crossed length with an isolate not at unit is at most \(d\), and the support chord is low. Grouping by the actual partner gives at most \(e-g+s_c\) such pairs, where \(g\) counts the nonempty noncut single groups at active sites and \(s_c\) counts cut endpoints with just one unit neighbor. Each occupied jump still contributes one nonsimple endpoint on **each** shore: with \(w\le1\) by (2), each shore has at least one of its two incident arms and that endpoint also has a cut partner. Hence \(c-s_c\ge2q\), including when the first and last cut sites of a shore coincide.

**Active minima and hidden leaves.** The pairwise projection and shared-mate calculation of [2705 §1][high] only uses an actual three-edge path if a pair with a common mate is not two leaves. Such a path also exists in an original caterpillar: extend the spoke to the nonleaf neighbor by one of its other actual edges; acyclicity keeps four sites distinct. The needed two-step pair \(UV\) of that path consists of mates of a common pivot and is low even with hidden fan mates. Indeed both spokes cross a diameter from a different component, so their two mate ends are on one side of that diameter; their own segment cannot cross it. If that segment were at least one, the strict diagonal-sum comparison of disjoint segments would force two cross-component lengths to have sum \(>D+1\), though both at most one. Thus \(z_{\rm chord}\le d\), and the angle and scalar argument in [2705 §1][high] excludes the same pairs at \(m\). The only active minima are between consecutive actual leaf mates of a pivot. The fan is a short diameter-circle arc: skipping an intervening leaf would give a strictly shorter chord. At a star with \(u_O\) hidden mates the active allowance is \(1+u_O\). At a nonstar pivot it is at most \(u_O\), since a retained longer path has at most one actual **leaf** mate at that pivot. Consequently active minima cost at most \(a+u\). This reasoning honors both crown and hidden sites in the original count.

Any mixed minimum must use an active leaf \(Y\) and an inactive site unit to its actual mate \(V\), by (3). At a pivot target \(Y\) the same comparison would select a seam, excluded. Each hidden leaf costs at most two such mixed incidences (its \(m\)-circle and its mate's unit circle), counted separately. All retained leaves remain original leaves and their retained mates are original, by the extreme-mate construction.

**Supported/active mixed account when \(m>w_*\).** A retained \(P_3\) pivot is the center of an original multiedge star. If it has no hidden mate, its active/mixed allowance is exactly the one of [2705 §3][high]: at most \(3+2g_i\), with \(g_i\in\{0,1\}\) indicating a nonempty single group. If there is a hidden mate at that star, no inactive site can be at \(m\) from both retained leaves: its \(m\)-disk clips their short diameter-circle arc into a short arc (width \(<\pi\)), and any intervening hidden mate would be strictly closer than \(m\). Thus its mixed debit to the two retained leaves is at most its actual number of supporting sites and at most four, while the original active sibling debit is at most \(1+u_O\). The same \(3+2g_i\) cap holds with an additive \(u_O\). This uses the one sibling/shared extra only once, not once for a retained and once for a hidden phenomenon.

A retained longer path's two terminal pivots still give at most \(2+g_i\) mixed pairs to their retained leaf mates: with empty group a terminal pivot has at most one actual arm or ordinary double at its only jump, with nonempty group it has at most two circle intersections. Its corresponding component allowance \(t_i+1+g_i\) is at least \(5+g_i\), saving at least **three**. At a nonstar pivot any additional original active sibling debit has already been bounded by its hidden count \(u_O\). A bare component's allowance is \(3+g_i\). Without groups its two endpoints together can have at most \(2+r_i\) mixed debits where \(r_i\) of its jumps are occupied: empties and missing arms can only lower the one-double-vacancy, two-arm-occupied maximum. With groups it has at most four, as before. Thus the number \(B_*\) of possible positive \(+1\) overruns is at most \(q\), two occupied incidences for each such bare component. Summing the component allowances, the supported mixed and original active pairs cost at most
\[
                         t+k+g-3R+B_*+3u.
\]
This includes the \(u\) above original active sibling cap and \(2u\) hidden mixed charges exactly once, and not any pin contact.

If \(i=0\), add \(e-g+s_c\) and subtract \(n=t+u+c+e+j\). Using \(v-j=z,\ k=v+q,\ c-s_c\ge2q,\ B_*\le q\) gives
\[
                       \mu(m)-n\le z+2u-3R\le -1 .
\]
In particular a missing mark, arm or simultaneous step does not need a special proof of its own in this high-ratio branch.

If \(i=1\), (2) forces \(z=b=u=w=\ell=0\). Every terminal incidence of any nonstar is occupied by §1; these are two distinct incidences of a non-bare component. Hence the possible bare overruns use at most \(2q-2\) occupied incidences and \(B_*\le q-1\). There is no pin minimum with an active, by (3) (its diameter mate would be a unit partner of the pin). The sole pin has at most five minimum neighbors: all its neighbors would be supported isolates, rays of equal minimum length have pairwise smaller angle at least \(\pi/3\), and six such rays necessarily use exact \(\pi/3\) cyclic gaps. Pick an antipodal pair of neighbors with unit supports \(U,V\); these may be active sites or cut mates. Place the pin at zero and the two neighbors at \(\pm m e_0\). Since the pin has \(|U|,|V|\le d\), subtracting squares yields \(U\cdot e_0\le(m-s)/2\), \(V\cdot e_0\ge(s-m)/2\), so \(UV\ge s-m\ge\sqrt3-2m>D\). Here \(\sqrt3-1/2>2/\sqrt3\ge D\). This is impossible, proving the cap five. Against its own site the pin costs at most four extra, offset by the just established \(q-B_*\ge1\) and \(3R\ge3\). Thus \(\mu(m)\le n\).

**Endpoint \(m=w_*\).** The [2705 §3][high] strict cone remains valid for each original leaf, whether retained or hidden, so at most one mixed supported incidence per original leaf. There are \(2k+u\) original leaves. Including the active \(a+u\) gives \(2k+a+2u\) before adding the supported isolate minima. Since \(t\ge2k+a+2R\), after subtracting \(n=t+u+c+e+j+i\) the net bound is
\[
              \mu(m)-n\le u-2R-j-2q+4i ,
\]
where for the possible pin we used the same five-neighbor bound. This is nonpositive for \(i=0\); for \(i=1\) we just showed both nonstar termini are occupied, so \(q\ge2\). The argument preserves original minimum at equality throughout.

Run **python3 -IB verify.py** and compare [replay.txt](replay.txt). The finite checks reproduce the only tight transition in §2 and the exact original defect budgets in §3; none claims that abstract role words are geometric configurations. The proof uses printed local comparisons with their full original sites, not a cutoff on the number of geometric possibilities. No external peer-review or unrestricted novelty claim is made.

[word]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[cuts]: https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[vis]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[fullpair]: https://github.com/blakestone-x/math/blob/a396ac9b32f22a9c0dfcaeff4039136c0118790d/Erdos-132-convex-lattice/multiedge-forest-seam-transfer-zero-surplus-2602/theorem.md
[unit]: https://github.com/blakestone-x/math/blob/79800928ee8716c3f75046a90ed2e5a04a015760/Erdos-132-convex-lattice/eight-low-full-vacancy-unit-count-2604/theorem.md
[transfer]: https://github.com/blakestone-x/math/blob/62f47d71736a980df0a1ae035ad81b367b474cce/Erdos-132-convex-lattice/arbitrary-cuts-pins-bare-hidden-seam-transfer-2678/theorem.md
[stars3]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/three-diameter-stars-low-deficit-2183/theorem.md
[stars4]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/diameter-star-forests-all-deficits-2086/theorem.md
[f1]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Erdos-132-convex-lattice/eight-low-f1-three-component-2629/theorem.md
[scale]: https://github.com/blakestone-x/math/blob/aec7c6510c9f11794b65b5e963c9415347e423dd/Erdos-132-convex-lattice/saturated-no-cut-one-edge-third-rank-2640/theorem.md
[high]: https://github.com/blakestone-x/math/blob/519444f425b0315635e2b50d4cfa835f3abbd793/Erdos-132-convex-lattice/closed-high-ratio-minimum-saturated-path-forests-2705/theorem.md
[forest]: https://github.com/blakestone-x/math/blob/15df35347889770b84ee129b79f08935beb58a63/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
