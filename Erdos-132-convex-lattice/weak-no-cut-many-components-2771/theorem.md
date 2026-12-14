# Weak cut-free diameter forests and at most ten distances: whole bare runs (2771)

Let \(S\) consist of \(n\ge21\) distinct planar sites, with diameter \(D>1\) and second-largest length normalized to one. Let \(k\) be the number of nontrivial components of the original diameter graph. Assume it is a forest, \(k\ge4\), no unit pair joins two diameter isolates (no cut), and the original minimum satisfies
\[
              m\ge w_*=\sqrt{D^2-1/4}-\sqrt3/2 .
\]
A realized distance is **rare** if it occurs on at most \(n\) unordered pairs.

**Theorem.** If at most ten different distances occur, then two distinct realized distances are rare. At \(n=21\) the palette assumption can be dropped. No restriction is made on the number of bare (single-edge) components, whether they are consecutive, the third-rank deficit, or its ratio to the minimum.

This is the eight-low, original population-at-least-21 counterpart to [2391][eleven], which treats exactly eleven actual labels at order at least 23. The previously proved at-most-ten cases of [2363][few] have three components or at most two bare components. In particular, together with 2363 the new cut-free conclusion has \(k\ge3\). The assertion is not one for a smaller original minimum, actual cuts, one or two components, or unrestricted Erdős–Pach #132.

## 1. Original score and its half-period

Assume failure. The diameter is rare by acyclicity; all other realized distances are rich (more than \(n\) pairs). The all-star case is excluded by [2086][stars]. Set \(p=D^2-1\), and let \(d\) denote the third-largest distance. Then \(d^2>1-p\) by [2199][deficit]. By [1319][gap], after the actual minimum the next ratio is at most \(\sqrt{2+\sqrt3}\), and all successive ratios through one are at most two. Consequently \(m\ge1/256\) when at most eight actual lengths are below one. At \(n=21\), having ten or more nondiameter distances would already use at least \(10\cdot22>210\) pairs, giving the needed original palette automatically.

Take one actual diameter from each of four distinct original components. Their projective direction gaps sum to \(\pi\); exchanging heads in the pair defining a gap \(\theta\) gives exchanged edges between distinct components, both of length at most one. Thus each of the four gaps is at least \(2\arccos(1/D)\), and \(p\le\tan^2(\pi/8)=3-2\sqrt2<.172\). Only four actual components are used, even when \(k\) is larger.

Use the original rolling diameter word of [1964][word] as in [2363 §1][few]. Its \(k\) jumps advance both coordinates and separate the original nontrivial components. Each pair of successive components occurs at only one jump. In the original cells \((W,R)\to(N,S)\) at a jump, \(WR=NS=D\), and the strictly convex cyclic order is \(W,N,R,S\) up to reflection. The low ordinary sides are \(WN,RS\); the only possible crossed unit **legs** are \(WS,NR\). The remaining original active unit marks arise exactly at changes between single-coordinate advances inside original blocks. The actual switch uses the actual three-edge path and may include an intermediate mate.

For the support description only, suppress strictly intermediate original fan mates. They are actual original leaves. An isolate within one of the two extreme mates is strictly within one of each intermediate mate: its unit disk cuts a short arc on the diameter circle about their common pivot, containing both extremes. The unit-disk intersection of the retained active centers has positive boundary arcs in the retained center order and only two tight supports at any junction [2363 §1][few]. Every selected twice-supported isolate is a junction of consecutive retained centers. If its common supportive chord is a seam of span \(z<1\), the near intersection has displacement
\(\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}<w_*\) from the actual pivot; the other intersection misses its unit disk. Hence no seam is selected. A double is therefore always on an ordinary side, with at most one per side. No isolate can be unit to any other isolate.

Let \(u\) count original hidden mates, \(b\) missing actual internal unit marks, \(i\) pins, and \(h\) the number of components with at least two diameter edges. For the jump \(J\), let \(j_J\in\{0,1,2\}\) count its actual double selections, \(b_J\in\{0,1,2\}\) its missing legs, and \(S_J=j_J-b_J\). The exact original unit count of [2363 §1][few] reads
\[
                \mu(1)-n=\sum_J S_J-h-u-b-i .
\]
Indeed the maximum original active mark count is the active population minus \(h+u\), corrected by the missing marks, and counting supported isolates adds one each and one more per selected side. Thus richness requires \(\sum_J S_J\ge h+1+u+b+i\). Write \(F_j,A_j,B_j\) for zero, one or two missing legs respectively and \(j\) selections. The positive cases are just \(F_2\) (score two), \(F_1,A_2\) (score one).

Each jump with ordinary lengths \(x,y\) costs at least \(2\sqrt p\) in \(D\) times the change of direction, even when no leg is marked. Indeed \(xy\ge p\) by Ptolemy and the norm of the difference of the two oriented diameters is at least \(\sqrt{x^2+y^2+2p}\), since the crossed legs have lengths at most one. A single advance costs at least its actual moving-end chord length in the same account. The original nonstar supplies at least two independent single advances of length at least \(m\). The whole half-period has at most \(\pi D\) in this angular account.

## 2. Paying high scores beside a bare edge

A fully marked double-selected jump \(F_2\) cannot touch any multiedge block. Orient that block to leave at the original cells \((Z,R),(W,R),(N,S)\). The five actives \(W,N,R,S,Z\) are strictly convex in this cyclic order up to reflection; the actual common-mate chord \(WZ\) is low, and \(ZN,ZS\) are low since these original blocks have one shared jump and these are not its legs. The actual two selected isolates on \(WN,RS\) have just their listed supports. This is the exact local theorem [2341][multif2], since at least 14 other sites are low to both selected isolates. This use does not require a bound on the number of bare blocks.

For either \(F_2\) or \(A_2\), suppose its adjacent block on the chosen side is bare, and look at the **other** jump of that bare component. If it has a marked leg, its actual endpoint in the new component is unit to exactly one of the bare endpoints and is low to the other three base actives: the new component is nonadjacent to the other base component, since \(k\ge4\). It also has low distances to both selected isolates, which have only their two listed supports each. If the other jump instead has a selected double, that actual isolate has exactly one support at a base end, with its other support in the new component, and is low to the two base doubles by no cuts. Thus in either case there is a seventh site unit to exactly one base end and low to the other five base sites. Local [2359][extra] excludes it: if one leg is absent and the widths differ, its stronger asymmetric clause catches the 15 further sites including the seventh; for equal widths in that case or both legs marked, its seventh-site clause uses the 14 other witnesses. Both apply since every witness except the four known supports is at low distance from both doubles. For the strictly increasing allowed palettes of 2341 and 2359, add virtual labels **below** the actual minimum by successive halvings if needed. Their separation hypothesis uses the actual minimum, so it is unchanged, and the padded successive ratios remain at most two. This external use of padding is different from the internal allowed slots in §4.

Consequently on a bare side an \(F_2\) or \(A_2\) is followed across that bare edge by a \(B_0\) of score \(-2\), in either orientation.

## 3. The full singly selected jump and the six local charts

Orient the bare component \(WR\) in the middle of original consecutive terminal cells \((Z,T),(W,R),(N,S)\), with \(F_1\) at the latter jump and the actual \(X\) selected on \(WN\). The three active components are distinct; the two outer ones are nonadjacent. Thus the original actives \(Z,T\) are low to the original actives \(N,S\). The cyclic order is \(W,N,T,R,S,Z\) up to reflection. If the other jump has nonnegative score, its options are \(F_j,A_1,A_2,B_2\). \(A_2\) has already been ruled out in reverse by §2. We exclude the other three options with exactly [2391 §4][eleven]'s Cases 4–9, but with the eight-low and \(n\ge21\) certificate in §4 below. These are all actual roles; no virtual end is counted as a physical auxiliary.

Write \(F(v)=\sqrt{1-v^2/4}\), \(J\) for a positive quarter-turn, \(x=WN,y=RS,p=xy\), \(H=F(x-y),f=F(x)\). In the full marked trapezoid the actual base points are
\[
 W=(-x/2,0),\quad N=(x/2,0),\quad R=(y/2,H),\quad S=(-y/2,H),\quad X=(0,f).
\]
This follows by subtracting squared distances to \(W,N\), then taking the inward unit junction. The actual selected points are always low from all other sites except their stated unit supports.

* **Case 4: other jump \(F_j\).** Ignore its selections and use the genuine full trapezoid \(Z,T,W,R\). Set \(z=WZ,v=RT=p/z\) and
\[
 a=\frac{z+v}{2D^2}(R-W)+\frac{F(z-v)}{D^2}J(R-W),\quad Z=W+za,\quad T=R-va.
\]
The direction is inward with the indicated sign by the original three-point order \(W,R,Z\). Use the seven original anchors \(X,Z,W,N,R,S,T\). Two measured full jumps pay \(x+y+z+v\) and two other jumps pay \(4\sqrt p\), plus the at least two original single advances. Thus \((x+y+z+v+4\sqrt p+2m)/D\le\pi\).
* **Cases 5–6: other jump \(A_1\), same new active used for the leg and selected side.** If \(RZ=1\) and \(ZW\) is selected, use the preceding formula for \(Z\) only, now with \(v=p/z\) a lower bound for the unmeasured actual \(RT\), and the actual selected \(Y=W+za/2-F(z)Ja\). If \(WT=1\) and \(TR\) is selected, use the \(T\) formula only with \(v=RT\) free and \(z=p/v\) a lower bound for actual \(WZ\), and select \(Y=R-va/2+F(v)Ja\). This is the marked triangle computation, with its actual exterior orientation. Neither virtual other end enters the seven measured anchors. Since the actual opposing lengths dominate the two used values, the incomplete jump costs at least \(\sqrt{z^2+v^2+2p}=z+v\); the pressure test from Case 4 remains valid.
* **Cases 7–8: other jump \(A_1\), different new actives.** Let \((A,C)=(W,R)\) or \((R,W)\), exchanging names \(Z,T\) in the latter reading so \(CZ=1,AT<1\), and \(TC\) is selected. Let \(z=AZ,v=CT\), both at least \(p\). Use
\[
\begin{aligned}
 a&=\frac{z+p/z}{2D^2}(C-A)+\frac{F(z-p/z)}{D^2}J(C-A),&
 Z&=A+za,\\
 \ell&=\frac{v-p/v}{2}(Z-C)+F(v-p/v)J(Z-C),&
 T&=C+v\ell,\qquad Y=C+v\ell/2-F(v)J\ell .
\end{aligned}
\]
The marked triangle gives \(a\), and \(\ell\) is the actual unit direction \(CT\) by \(ZT=D\) and \(CZ=1\), using the observed positive cyclic side. Use all eight measured sites. The incomplete jump pressure is at least \(\sqrt{z^2+v^2+2p}\), replacing \(z+v\) in the scale check.
* **Case 9: other jump \(B_2\).** Let \(Y,U\) be the ordinary selected doubles on \(ZW,TR\), respectively. Both preceding crossed legs are low. Use seven primary anchors \(X,Y,W,N,R,S,U\), \(c=XY,v=NU\), and recover
\[
 Y=W+(1-c^2/2)(X-W)-cF(c)J(X-W),\qquad
 U=R+(1-v^2/2)(N-R)-vF(v)J(N-R).
\]
These are the original [2391 §4][eleven] signs: at \(W\) the ray \(WY\) is clockwise from \(WX\) by \(NY<1\); at \(R\) the ray \(RU\) is clockwise from \(RN\) by the actual \(RT\) sector and \(TN<1\). The exact expanded squared comparisons of that section are used by the checker for narrower bounds, including \(SY=\rho F(c)+cF(\rho)>c\) with \(\rho=XR=XS\). Thus the closed interval from \(c^2\) to \(SY^2\) must contain **two different actual** ranks. The four-block pressure used here is \(x+y+6\sqrt p+2m\le\pi D\).

  In Case 9 the two actual hidden-from-measurement actives (not suppressed diameter mates) must exist as well. For \((B,V,M)=(W,Y,Z)\) or \((R,U,T)\), if \(a=BM\), then
\[
             M=B+(a^2/2)(V-B)+aF(a)J(V-B).
\]
The oriented side \(MB\) and its inward selection \(V\) give this sector, independently for each. Enforce \(a\ge p\) and \(a+6\sqrt p+2m\le\pi D\), and the other six low distances from \(M\) to primary anchors. The one-variable search starts at primary depth seven with the closed interval \(a\in[1/256,1]\), to primary depth plus two. It rejects only if at least one required actual witness has no surviving box. The two independent witness boxes need not be mutually compatible. Both required sites are distinct from each other and the seven primary sites, so at least twelve other sites remain.

All orientation and point formulas above are the five seven/eight-site F1 readings and one seven-plus-two-site B2 reading of [2391 §4][eleven]. Their roles depend only on the original mark, unit circle and three-block order, not on eleven lengths. The new upper packing pressure uses four blocks and therefore does not transfer an \(n\ge23\) population assumption.

## 4. The eight-slot exact certificate

Use original labels even when there are fewer than eight lows. For the bounded-state calculation **repeat the actual minimum** as a permitted entry until there are eight low slots, keeping the actual distinct ranks in descending order from the largest. These duplicates are **not** additional realized values or multiplicity obligations. They satisfy the nondecreasing order, the factor-two bounds and the first sharper gap bound (the sharp transition is the actual first transition if there is no padding; if there is padding the first transition is equality). The largest low slot is always the actual \(d^2\). All slots are at least the actual minimum, so they respect the outward minimum-square and weak-gap floors.

All primary inputs \(x,y,z,v,c,a\) that are actual low lengths start in \([1/256,1]\); the exact grid \(2^{-34}\) widens boundaries. Use \(p\le.172\), the original angular lower inequalities with \(9818/3125>\pi\), and the lower endpoint of \(w_*^2\) or \(1/65536\) as appropriate. Known low distances are the squared lengths of every unlisted primary pair (in Case 9 only distances between its seven measured sites), with identical values combined and an additional actual top-low demand \([1-p,1]\). Original diameters, unit marks and supports are not entered as low.

The forward stab algorithm processes intervals by increasing upper endpoint, adding the next maximally allowed slot value only when the recent one or two positions could not meet the current demand. A real marked two-rank demand supplies two different values, hence two positions even in the padded model; letting equal slots loosely meet such a demand cannot exclude any actual realization. For a new forward slot \(j\), if fewer than the requisite number of the first \(j-1\) possible actual positions reach the interval lower endpoint, some position at index at least \(j\) must lie below its upper endpoint. Thus the next numerical upper bound is the lesser of that endpoint and the applicable ratio cap times the previous upper bound. The reverse rule is the order dual with directed-down ratio divisions. These proofs need only nondecreasing indices, not strict rank gaps. The factors in squared units are \(3.7321>2+\sqrt3\) for the first transition and four thereafter. Forcing nine positions or failing the necessary top-low cap rejects. Greedy disjoint slots improve the lower minimum bound by the number of **possible predecessor indices**; duplicate virtual entries enlarge those possibilities. No step requires a duplicate entry to occur in \(S\).

Auxiliary minima are tested from primary depth seven onward by covering \([-2,2]^2\) with interval squares: the diameter cap and the measured base anchor make this box sufficient. A square must allow the required low distances to all primary selected isolates (\(X\) in Case 4, \(X,Y\) in Cases 5–8, \(X,Y,U\) in Case 9), and allow any original rank at other measured anchors. The central bare endpoints \(W,R\) cannot have unwanted diameters, so at most one in length is allowed there. Reject only where a square cannot supply these distances or the common-palette stab constraints. Merge a group only when its entire enclosing rectangle has squared diameter strictly less than the certified lower actual minimum square; hence each group covers at most one original site. A successful cover with too few groups eliminates the chart. Budgets cause the search to return possible, never an exclusion. The needs are at least \(21-7=14\) in Cases 4–6, \(21-8=13\) in Cases 7–8, and \(21-7-2=12\) in Case 9. These are lower bounds on the count of actual sites; no upper population assumption is imported from the eleven-label verifier.

Only when eight pairwise disjoint primary low intervals force **eight DISTINCT actual lows** do we activate the exact-eight circle-slot and fourth-diameter checks. In that case no virtual slot remains. Two radii to the two ends of the actual unit leg \(WS\), with both signed intersections, cover all candidate sites; at tangency retaining both signs only overestimates. The candidate has to allow its required distances to all measured anchors. When searching a fourth block's diameter, it is low to both central bare endpoints and the selected isolates, and at most unit to all other measured anchors, because the fourth block is outside the three displayed blocks. This produces a necessary candidate pair well outside any population or equality-pad issue. The optional sharing-of-bins relaxation uses at most the unforced allowed positions, permitting repeated bins, so it cannot turn padded positions into required distinct values. The stored replay has no rejection from this latter filter.

The verifier is the exact integer and interval method of [2391][eleven], with the narrower eight-low slots, the 21-site lower auxiliary capacities, and only the six chart cases above. Multiplication uses signed wide integers, square roots use an initial guess followed by checked integer bracketing, and unsolved boundary boxes never count as rejections. The immutable source ledger and [derivative note](derivation.md) record the retained premises and changes.

## 5. Close each cyclic run

Cut the sequence of jumps into the \(h\ge1\) segments from each multiedge block to the next; when \(h=1\), use the full circuit cut at that block. A segment's interior consists only of bare blocks. Every positive jump except the final position can be assigned to its immediate successor across a bare: \(F_2\) or \(A_2\) requires the successor \(B_0\) by §2, and \(F_1\) requires strictly negative score by the cases of §§3–4. Every receiving score is at most the negative of the assigned positive score; no recipient is positive. The map to immediate successors is injective even around the chosen seam. A last position cannot be \(F_2\) because it touches a multiedge block, so it contributes at most one. Every segment therefore contributes at most one. Hence \(\sum_J S_J\le h\), contradicting original rich unit. This is a contradiction to the assumed failure, proving the theorem without requiring the unit always to be the second witness.

## Reproduction

Run \(\texttt{sha256sum -c 2771.sha256}\), then compile \(\texttt{verify.cpp}\) with C++20, assertions enabled, e.g. \(\texttt{g++ -std=c++20 -O3 -pipe verify.cpp -o verify}\). Run \(\texttt{./verify}\) or each of cases 4 through 9 in order and compare \(\texttt{replay.txt}\). All six original chart modes close with zero open boxes. Each mode uses closed subdivisions, the listed monotone rank covers, and genuine actual pair requirements. No unrestricted rare-distance conjecture, novelty priority, or external peer review is claimed.

[word]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[stars]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/diameter-star-forests-all-deficits-2086/theorem.md
[deficit]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[gap]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[few]: https://github.com/blakestone-x/math/blob/22144b2857b54a3453b49d3fcd01830919480780/Erdos-132-convex-lattice/ten-label-no-cut-three-and-few-edges-2363/theorem.md
[multif2]: https://github.com/blakestone-x/math/blob/22144b2857b54a3453b49d3fcd01830919480780/Erdos-132-convex-lattice/ten-label-full-diameter-jump-obstruction-2341/theorem.md
[extra]: https://github.com/blakestone-x/math/blob/6ae3beb91a275bf4639ca803d295f9f058bd1909/Erdos-132-convex-lattice/ten-label-double-selection-order-and-shared-palette-2359/theorem.md
[eleven]: https://github.com/blakestone-x/math/blob/22144b2857b54a3453b49d3fcd01830919480780/Erdos-132-convex-lattice/eleven-length-weak-no-cut-forests-arbitrary-single-edge-runs-2391/theorem.md
[ancestral-code]: https://github.com/blakestone-x/math/blob/22144b2857b54a3453b49d3fcd01830919480780/Erdos-132-convex-lattice/eleven-length-weak-no-cut-forests-arbitrary-single-edge-runs-2391/verify.cpp
