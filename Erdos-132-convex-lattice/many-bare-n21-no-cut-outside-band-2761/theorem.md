# Six or more bare diameter edges in the weak cut-free outside band at 21 sites (2761)

Let \(S\) consist of 21 distinct planar sites. Normalize the three largest distinct distances to \(D>1>d\). Let its diameter graph be a forest with at least six bare components, each consisting of a single diameter edge. Assume the minimum \(m\) satisfies
\[
 m\ge w_*=\sqrt{D^2-1/4}-\sqrt3/2,
\]
and assume no two diameter isolates are at unit distance (no cut). Put \(p=D^2-1\) and \(\delta=1-d^2\).

**Theorem.** If \(\delta>2p/3\), then at least two different realized distances each occur on at most 21 unordered pairs. No ratio condition \(\delta/m+m\), palette or successive-gap condition, or sign condition on \(D+d-2\) is needed. This does not treat at most five bare components, cuts, \(m<w_*\), \(\delta\le2p/3\), or unrestricted order 21.

The weak cut case already lies in [2381][cuts]. The weak no-cut ten-length theorem [2363][few] treats three components or at most two bare components. The no-cut all-run result [2391][eleven] is at least 23 sites with exactly eleven actual lengths. The [2705][saturated] high-ratio result requires one selection at every vacant jump; the nontrivial cases here have empty jumps and need not have high ratio. [2674][small] has a small original deficit \(\delta\le2p/3\). We use none of their global conclusions outside the stated scope.

## 1. Original population reduces to one retained nonstar

Assume failure. The diameter is rare by acyclicity, all other lengths are rich, and [2199][forest] gives \(\delta<p\). Put \(k\) for the number of nontrivial original diameter components and \(\beta\ge6\) for the number of bare ones. Orient the original diameter cells with a half-period exchange of the two rows [1964][word]. Each component is a block of single-coordinate advances, and the \(k\) jumps advancing both coordinates are the distinct successive unordered component pairs. Suppress strictly intermediate diameter mates only to **record** the retained paths. Let \(t\) be the retained active population, \(u\) the original hidden mates, \(i\) the isolates without unit partner (pins), and \(e\) the single-support isolates. Jumps here are all vacant, meaning no cut. An ordinary double is an isolate unit to the two centers of a selected ordinary side of its original jump. Let \(j\) be their actual number. Let \(b=b_L+b_S\) count missing original crossed legs and original switch marks, respectively.

There are no selected seams by the original weak threshold with equality [2717 v2 §1][base]. The two-selection estimate of [2602 §2][fan] is local and needs no full legs; it forces \(\delta<p/\sqrt3\) when both ordinary selections are present at the same vacancy. Thus \(j=k-z\) where \(z\) is the number of empty jumps. With \(a\) the number of retained \(P_3\)'s and \(l_1,\ldots,l_R\ge4\) the retained orders of the nonstars, the original unit identity [2678 §2][transfer] and original population give
\[
 \mu(1)-21=\beta-(z+b+u+i)>0,\qquad
 21=t+e+j+u+i,\qquad
 t+k=3\beta+4a+\sum_{\nu=1}^{R}(l_\nu+1).
\]
In particular
\[
        e+b+2u+2i\le20-2\beta-4a-\sum_{\nu=1}^{R}(l_\nu+1).       \tag{1}
\]
All stars and forests of stars plus genuine \(P_4\)'s are covered by [2086][stars] and [2157][hinges], respectively. This latter dispatch includes stars with hidden mates but not a nonstar \(P_4\) to which a hidden mate is attached. Otherwise \(R\ge1\). Each \(l_\nu+1\ge5\), so (1) implies \(\beta=6,7,\ R=1,\ a=0\). Write \(l\) for the sole retained nonstar order. Then \(k=\beta+1,\ t=2\beta+l\), \(4\le l\le7\) if \(\beta=6\), and \(4\le l\le5\) if \(\beta=7\). The case \(l=4,u=0\) was dispatched.

The population also gives \(z\ge t+k-21\ge2\); unit richness gives \(z\le\beta-1\) and hence \(j\ge2\). From (1), \(u,i\le1\), and \(i=1\) implies \(b\le1\). If both \(u=1\) and \(b>0\), the only possibility is
\[
 (\beta,l,k,t,z,b,u,i,e,j)=(6,4,7,16,3,1,1,0,0,4).             \tag{2}
\]
Indeed \(b+2u\ge3\) requires \(l=4,\beta=6\), and equality in (1) forces the rest. All other marked damage with \(u=1\) has \(b=0\).

## 2. A direct bound on the original \(d\)-pairs

Choose one diameter from each of three different components. Two have projective gap at most \(\pi/3\); exchanging their corresponding endpoints gives two cross lengths at most one and implies \(D\le2/\sqrt3\). With \(\delta<p\), this gives \(D^2<2d^2<1+d^2\). We use the original active high blocks and the retained active polygon for the corresponding two local acute comparisons [2594 §2][flanks], [2702 §§1–3][shoulder]. Only their geometry is used, not their global summations or a low-ratio support cap. [2672 §1][bare] explicitly checks these original active/retained flank comparisons from the acute inequality and the actual visibility witnesses beyond the smaller deficit scale. For the retained polygon the witnesses are the virtual seam junction or a unit step toward a diameter mate, as in [2678 §2][transfer]; for original active targets use their actual exposing diameter-scale witnesses. An original active vertex has at most two \(d\) contacts to original actives, one at each flank of its consecutive high block (diameter mates with the possible unit extension at either end). We use this crude flank count only at the hidden vertex. The remaining ordinary and supported contacts are bounded as follows.

**Among the supported isolates.** Two singles cost at most \(\binom e2\). For a single and a double to tie, the single's own actual support must be an end on the opposite shore of that double's jump, by the local ordinary-bracket comparison [2678 §4][transfer]. This opposition uses the unit-circle and two-step visibility, not the common-support angle cap. A fixed actual center occurs at at most two original jumps; a hidden leaf supports no isolate. There is at most one double at each jump. Hence these pairs cost at most \(2e\). For two doubles the two ordinary opposition readings require distinct shared terminal centers, which can only be the two ends of a common bare component [2678 §4][transfer]. Thus only two neighboring jumps in the cyclic jump order can pay this pair. Distinct jumps share at most one component because their unordered component pairs are distinct on the simple cycle; the same pair cannot be referred at two different bare centers or components. They also cannot both come from one jump. Since at least one jump is empty, the graph induced by the selected jumps in this simple cycle is a disjoint union of paths, with at most \(j-1\) edges. This pays all such pairs. The sum in this category is at most
\[
                     \binom e2+2e+j-1.                         \tag{3}
\]

**Supported isolates to retained actives.** A single can charge only the two true neighbor slots of its one retained support; a double charges a support toward its flank opposite the other support, hence also at most twice. This is the local original support-side scan [2594 §3][flanks], [2702 §2][shoulder] with the retained center order. No numerical two-source or common-support cap is used. This costs \(2(e+j)\). An isolate–hidden pair has not been counted here.

**Retained active pairs.** If both original inward high flanks are diameters, the pair corresponds to one actual missing mark and costs at most \(b\) in total. Otherwise there is an original actual unit mark \(XU\) and a flank target \(Y\); each applicable mate \(V\) satisfies \(YV+1>D+d\). In particular \(YV>d\). The ordinary leaf fallback across the leaf's sibling side can use each of the two true retained terminal leaves of the sole nonstar at most once; the other components are bare. When \(D+d>2\) the same comparison forces \(YV=D\), so the original active fallback really is a leaf fallback (two common mates would make a cycle). If its owner is hidden, it goes to the separate hidden account. Thus the high-sum retained bound is already \(b+2\).

For \(D+d\le2\), the additional original possibilities are the active five-step interior reading and the bare or nonstar terminal cross-gap shortcuts, as in [2702 §3][shoulder] and [2723 v2 §§1–3][marks]. A genuine interior candidate demands both actual outer unit switches by the same diagonal comparison. If all three switches are marked, [2680 §2][low] excludes it; otherwise its middle missing switch determines just that one five-step pair, contributing at most \(b_S\) extra. No low-ratio input occurs in that marked five-vector calculation. At a terminal end the full two legs and actual first unit switch give the strict [2680 §2][low] terminal reading. If that switch itself is missing it would have to exceed \(d\) to admit the shortcut, also impossible. At a bare the full two-vacancy trapezoid calculation [2672 §2][bare] excludes both row readings. Hence any additional recognized shortcut requires a lost crossed leg. Each missing leg affects just its two opposite-shore mate columns, with at most one such candidate in each: if a shortcut can be read from the unit source on either side, choose its reading at the affected mate column, with the other true flank the target. A proposed reading toward the faulty flank would require its actual low mate leg above \(d\). This is the active-mark reassignment of [2723 v2 §2][marks]; it depends only on the two actual jumps in a bare reading, or the marked terminal switch and the actual crossed pair in a longer-path reading. More missing legs remove required units, not add a new source. If both visited vacancies are faulty, choose one valid affected reading. We never count one actual pair twice. These shortcuts add at most \(2b_L\).

If there is a single hidden mate and \(b=0\), the original cells may shift switches but this is not a missing mark. The retained–retained five-step test from [2730 v2 §2][hidden] uses the **actual** two outer switches: shifting its middle necessarily shifts one outer, precluding that candidate. Remaining original full terminal readings use the actual fourth site, not its retained replacement, just as in that local argument. No other defect here can change those legs or switches: \(b=0\), no cut, and an empty vacancy does not remove an active unit mark. This use of 2730 takes only its original active local proof, not its population or two-bare conclusion.

It remains to check simultaneous damage (2). The sole nonstar has retained order four; a single hidden mate \(H\) is at one terminal pivot. Up to reversing the original order its actual cells are \((A,U),(H,U),(B,U),(B,P)\), so \(HP\) is its only possible original internal switch. The old retained \(AP\) is low and never a mark. There is no interior five-step on this original tree. A full-leg terminal reading through \(H\) uses \(P,B,U,H\), not \(P,B,U,A\). If it fails due to the missing leg and actually ties, its target \(H\) is paid as a hidden endpoint below, not an extra retained shortcut. A proposed retained replacement \(A\) in this reading would force its actual absent \(AP\) to be unit by the original diagonal. The opposite full-leg reading at the own end also needs its actual fourth-site switch, not the surrogate \(AP\). A missing actual switch cannot create a terminal reading demanding it. The ordinary true leaf slots, bare shortcuts at the only faulty leg if present, and one possible original missing-mark pair therefore give the same retained bound. The one charge owned by \(H\) itself, possibly between two retained vertices, is accounted below and never included as an additional retained shortcut. Consequently the retained-active bound in either sum band is at most
\[
                  2+b+b_S+2b_L\le2+3b.                         \tag{4}
\]

**Hidden endpoint and owner, and pins.** For each actual hidden leaf its original active endpoint contacts by the two acute flanks cost at most two. Separately it has at most one active owner charge in each of its two possible original unit extensions (only a nonleaf extreme can furnish that extension). These are charges to the actual neighbor flank when the hidden site is the active owner, not an assertion that its pair is incident to it. An isolate–hidden \(d\)-pair must be supported by one of the extremes of its fan, and at most one comes from each extreme by the original short-arc clipping and strict-side angular comparison [2602 §3][fan]. So all extra hidden charges are at most six per hidden leaf, without using population again. In order-four retained geometry there is only one nonleaf extreme at this terminal fan, hence just one possible original owner charge (from \(HP\) when present), reducing six to **five** independently of the other mark. In (2) an exterior shortcut to \(H\) at the opposite terminal is already amongst its two original endpoint flanks; if an active pair admits another owner reading, it is not a second pair. This proves the five bound for the borderline, not just by rounding a generic six.

There is at most one pin. [2678 §5][transfer]'s actual pin-to-active bound needs \(D^2<2d^2\), not a ratio restriction. Its radial ordinary insertion argument proves directly that a pin's \(E\)-target at \(d\) in a vacant jump requires two distinct missing actual legs: either full leg supplies an inward circle witness which excludes that insertion. Its proof uses the pin's all-distance \(d\)-disk, actual leg and circle geometry, not \(\delta/m+m\). Since \(b\le1\) whenever \(i=1\), there is no such pin \(E\)-pair or pin–pin pair. We may count at most \(2i\) pin contacts (overlaps with hidden endpoint charges only enlarge the bound).

Adding (3), \(2(e+j)\), (4) and the last bounds gives
\[
  \mu(d)\le
  1+4e+3b+\eta u+2i+3j+\binom e2,\qquad
  \eta=\begin{cases}5&l=4,\\6&l\ge5.\end{cases}                 \tag{5}
\]

## 3. Exact integer closure

All rosters follow from (1), \(4\le l\le19-2\beta\), and the original population with integer coordinates \(z,b,u,i,e,j\ge0\). Here the explicit upper \(l\) is equivalently \(20-2\beta-1\) from (1), so \(l\le7\) for \(\beta=6\) and \(l\le5\) for \(\beta=7\). The following table is just the complete evaluation of the nonnegative bounds, dropping the genuine \(l=4,u=0\) hinge cases as above. It can be checked for each \(l\) by looping over \(e,b,u,i\) of total weighted cost \(e+b+2u+2i\le19-2\beta-l\), setting \(j=21-2\beta-l-e-u-i\), and taking \(z=\beta+1-j\).

| \(\beta,l\) | Admissible numerical rosters | Maximum in (5) |
|---|---:|---:|
| \(6,4\) | 3 | 21 |
| \(6,5\) | 8 | 19 |
| \(6,6\) | 3 | 13 |
| \(6,7\) | 1 | 7 |
| \(7,5\) | 1 | 7 |

The unique roster attaining 21 is exactly (2). The \((7,4)\) row requires \(u=0\) and was dispatched. Thus diameter and \(d\) are rare in every nondispatched case. No upper bound on the number of distances or factor-two palette hypothesis was used.

## Reproduction

Run \(\texttt{sha256sum -c 2761.sha256}\), then \(\texttt{python3 -IB verify.py}\) and compare \(\texttt{replay.txt}\). The checker independently builds population states from the original unit-rich and population identities, compares the weighted table, tests the induced selected-jump path count and unique bare references, and checks that the actual single-hidden \(P_4\) word has only one original switch that could be a hidden owner. The geometry and the all-ratio assertions are analytical; those diagnostics do not replace them. Public prior-proof pins are listed in [antecedents.tsv](antecedents.tsv).

[word]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[base]: https://github.com/blakestone-x/math/blob/af2118ff2a5d67416403d3ea6bb61d2c6cf7b711/Erdos-132-convex-lattice/weak-two-bare-low-ratio-single-defect-sum-split-2717/theorem.md
[fan]: https://github.com/blakestone-x/math/blob/a396ac9b32f22a9c0dfcaeff4039136c0118790d/Erdos-132-convex-lattice/multiedge-forest-seam-transfer-zero-surplus-2602/theorem.md
[transfer]: https://github.com/blakestone-x/math/blob/62f47d71736a980df0a1ae035ad81b367b474cce/Erdos-132-convex-lattice/arbitrary-cuts-pins-bare-hidden-seam-transfer-2678/theorem.md
[forest]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[stars]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/diameter-star-forests-all-deficits-2086/theorem.md
[hinges]: https://github.com/blakestone-x/math/blob/9734c335a79aefbf5816e050a2e60e42f6da9ca7/Erdos-132-convex-lattice/mixed-diameter-hinges-and-stars-2157/theorem.md
[flanks]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/many-multiedge-trees-arbitrary-cuts-no-seam-2594/theorem.md
[shoulder]: https://github.com/blakestone-x/math/blob/8da44738e98e404e23e7244da3e284a3a081e55f/Erdos-132-convex-lattice/saturated-path-forests-low-sum-low-ratio-cut-2702/theorem.md
[low]: https://github.com/blakestone-x/math/blob/7cbfdcfc5ed5a9086603866eb9c4156825648fc3/Erdos-132-convex-lattice/arbitrary-path-low-ratio-shoulder-2680/theorem.md
[bare]: https://github.com/blakestone-x/math/blob/7bda4a2ebe292763bb625b18d3de2240b859cac0b/Erdos-132-convex-lattice/low-ratio-p3-one-edge-shoulder-2672/theorem.md
[marks]: https://github.com/blakestone-x/math/blob/2f02345590ba5a0f0b2421f58ea7f20c303a3e9d/Erdos-132-convex-lattice/weak-two-bare-low-sum-empty-leg-switch-2723/theorem.md
[hidden]: https://github.com/blakestone-x/math/blob/58de4740f28d948b11a001ca09ab796cb9b98fad/Erdos-132-convex-lattice/weak-two-bare-low-sum-sole-hidden-2730/theorem.md
[cuts]: https://github.com/blakestone-x/math/blob/22144b2857b54a3453b49d3fcd01830919480780/Erdos-132-convex-lattice/ten-label-weak-cuts-three-or-more-diameter-components-2381/theorem.md
[few]: https://github.com/blakestone-x/math/blob/22144b2857b54a3453b49d3fcd01830919480780/Erdos-132-convex-lattice/ten-label-no-cut-three-and-few-edges-2363/theorem.md
[eleven]: https://github.com/blakestone-x/math/blob/22144b2857b54a3453b49d3fcd01830919480780/Erdos-132-convex-lattice/eleven-length-weak-no-cut-forests-arbitrary-single-edge-runs-2391/theorem.md
[saturated]: https://github.com/blakestone-x/math/blob/519444f425b0315635e2b50d4cfa835f3abbd793/Erdos-132-convex-lattice/closed-high-ratio-minimum-saturated-path-forests-2705/theorem.md
[small]: https://github.com/blakestone-x/math/blob/22144b2857b54a3453b49d3fcd01830919480780/Erdos-132-convex-lattice/no-cut-arbitrary-bare-edges-pins-seam-transfer-2674/theorem.md
