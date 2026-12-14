# Two occupied jumps at retained surplus minus one (2621)

Let \(n\) distinct planar sites have, apart from isolates, a diameter graph consisting of a bare path \(P_1,\ldots,P_t\) on \(t\ge5\) vertices and a separate edge \(AB\). Normalize the two largest distances to \(D>1\) and one. Write \(d\) for the third-largest distance, \(m\) for the minimum and \(\mu\) for unordered multiplicity. A cut is a unit pair of diameter isolates. The two jumps are the two opposed pairs of gaps between the path and the edge in the sorted diameter-cell order. Assume **both** jumps are occupied by cuts. A selected seam is an inactive site unit to both diameter mates of a common path pivot; let \(j_s\) count them. A pin has neither a diameter nor a unit partner. Put
\[
 p=D^2-1,\quad \delta=1-d^2,\quad s=\delta/m,\quad
 w=\sqrt{D^2-1/4}-\sqrt3/2,\quad \lambda=\mu(1)-n .
\]

**Theorem.** Suppose there is a pin and \(\lambda=j_s-1>0\). If \(s+m\le\sqrt3\), then \(\mu(d)\le n\). If \(s+m>\sqrt3\), then \(\mu(m)\le n\). Thus the diameter and a second distinct length are rare. The statement covers both singleton and arbitrarily long cut shores, without a palette, order, or hull-size bound. It does not assert third-distance rarity in the high-ratio branch or apply to a different retained deficit.

## 1. Original geometry and the exact deficit

Use the cut order and mark rules of [1960 §§1–2][ledger]. Each occupied jump has opposed closed lists of the form \((W,G,N)\) and \((R,L,S)\), where \(WR=NS=D\); one of those diameters is a terminal edge of the path (reverse its direction at the other end) and the other is \(AB\). The nonempty cut lists \(G,L\) are monotone, and the only possible arms are \(WL_1,RG_1,NL_e,SG_e\). The cut interval of every cut site is consecutive; at a simultaneous step one index on each list advances, starting a new cut component. The four cross pairs between the terminal path diameter and the separate edge comprise the two nondiameter pairs **between** the closed lists and the two ordinary sides **along** the lists. The former are not unit legs at an occupied jump, and the latter lie in one row of the cut opening and are below one. Equivalently, all four cross lengths between the two terminal diameter edges of this jump are at most \(d\). This can be checked by the side and mark order in [2579 §1][one] at either jump; no assumption that the other jump is vacant enters this local part. The path's same-row two-step chords are also below one, so \(d\) exists. There are no cross-component active unit marks because both jumps are occupied.

The angle and head-exchange proof of [2597 §1][seam] gives \(D\le2/\sqrt3\) from the induced matching \(P_1P_2,P_{t-1}P_t,AB\). The cross lengths at either occupied jump give \(D\le\sqrt2d\) by their sum of squares around the two diameter midpoints. The seam height is strictly less than \(w\) at any selected seam, whose mate chord span is below one. These statements use only the original sites. Consequently
\[
              d^2\ge D^2/2>1/2,\qquad 0<m<w<9/50 .
 \tag{1}
\]
The last inequality follows from \(w^2+\sqrt3 w=p\le1/3\), since \((9/50)^2+(17/10)(9/50)>1/3\).

The active polygon \(H_0\) has two rows of path vertices with the separate-edge ends included. There are no fan mates. The tight active-unit arcs are consecutive and have no triple intersection, by the same [2255 §2][arcs] application as [2597 §1][seam]. A supported noncut isolate has one or two active supports, and a double must be a seam here: both ordinary jumps are occupied, and their two opposite active endpoints cannot both support a noncut double by strict crossing at an actual cut. A seam is not a cut endpoint and has exactly two unit partners by [2597 §1][seam]. A pin remains a pin after deleting all seams. As every seam loses exactly two unit pairs and each deletion loses one site, the retained surplus is \(\lambda-j_s=-1\).

Let \(c,e,i\) count cut sites, noncut singles, and pins, respectively; let \(g\) count cut components on the cut sites, \(k_a\) count missing arms and \(k_b\) missing switches; put \(k=k_a+k_b\). With \(n'=n-j_s=t+2+c+e+i\), the retained unit counts are
\[
 \mu_{\rm ret}(1)=(c-g)+(8-k_a)+(t-3-k_b)+e,\qquad
 \lambda-j_s=3-g-i-k .
\]
There are no vacant legs, no ordinary doubles, and all eight arms are distinct slots (the two jumps have separate cut endpoints). Thus
\[
                    g+i+k=4,\qquad g\ge2,\ i\ge1 .
 \tag{2}
\]
The possible rows are \((i,g,k)=(1,2,1),(1,3,0),(2,2,0)\). When \(g=2\) both staircases are connected, one in each jump. When \(g=3\) there is just one simultaneous step over both jumps. No classification assumes a shore is singleton.

## 2. Low ratio: only original scale, then restore

Assume \(s+m\le\sqrt3\). With \(m<w\) as in (1), the scale in [2597 §1][seam] gives
\[
      \delta\le p-2w^2<p-2(D-1)^2,\quad D+d>2 .
 \tag{3}
\]
For any active vertex its original unit-neighbor set has diameter strictly below one, as in [2597 §1][seam]: active neighbors are on the opposite row; a mixed unit pair would give an inactive vertex two consecutive active supports at distance one; and two cut partners opposite that active vertex cannot themselves form a cut. If \(UT=v\in[m,1]\), any two unit neighbors of \(U\) tied at \(d\) from \(T\) would be separated by at least one, since for the circle-intersection angle \(2\cos\theta=\delta/v+v\le\sqrt3\). This holds on the full interval by \(\delta\le m(\sqrt3-m)\) and \(\delta\le1/3<\sqrt3-1\). Every original \(d\)-neighbor of a selected seam is unit to its pivot, by the height and visible-flank argument in [2597 §1][seam], applied before any vacancy or inherited-surplus split. In particular each seam restores at most one original \(d\)-pair. If \(d\) disappears under deletion the theorem already follows since \(j_s<n\). We therefore count contacts at the original \(d\) in the retained set, with \(D,1,d\) still its leading ranks. Denote the strict polygon of actives and cut sites by \(H\).

### Contact slots with the allowed defects

At every vertex of \(H\) use its unit witness: a radial unit step toward the separate-edge mate, a cut partner, or the geometric seam junction at a path vertex. The last is valid also when virtual: the seam lens makes every isolate closer to that junction than to the pivot. The usual same-height side comparison, or [1963 comparison (1)][exterior] for two different inner partners, rules out a contact from a noncut single exterior to a side to either endpoint of that side. Across a simultaneous cut step use the two actual opposite cut partners, rather than a nonexistent common partner; no marked arm is needed for these exterior comparisons. These are the local visibility and angular inputs in [2579 §2][one], [2566 §2][short] and [2278 §3][long]; they require only the strict rows and \(D^2<1+d^2\), supplied by (1).

At an active path vertex the high targets in the opposite row are its mates at offsets one and its marked offsets three, extended by its arm if at the appropriate terminal end. Missing switches remove only extreme marks. At either separate-edge end the high block consists of its mate plus its arms on either side as present; at a cut site use its unit cut interval extended by any end arms. A noncut single starts with its own sole support. The mutual immediate-flank rule for \(H\)-pairs (or one flank for a noncut single), and the capacity-one slot \(U\to N\) for the two \(H\)-neighbors \(N\) of an active \(U\), then follow by acute scan and the cosine rule. Removing an end arm only shortens an interval and makes its formerly high endpoint a subunit blocker. In particular it does not open a farther flank.

Within an occupied strip the two flanks give at most \(c_g-1+k_{a,g}\) contacts for its \(c_g\) cut sites. One allows each unmarked arm once. If there are \(z_1>0\) single and \(z_2\) simultaneous steps, then \(c_g=2+z_1+2z_2\): charge at most \(z_1-1\) turns, two sides per simultaneous step, and one extra at each end. The two possible extras at a given end require incompatible initial steps (or incompatible final steps on reversal). If \(z_1=0\) there is no end extra. A crossed active leg requires both shores singleton, by the first subunit intervening site beyond an arm. A missing arm blocks its associated leg. With all arms marked at singleton shores, the two crossed legs cannot both contact: this is the local exact comparison of [2597 §2][seam], which contradicts the bound \(p-\delta<4p^2/9\) from a putative two-leg unit-junction trapezoid, since (3) gives \(p-\delta\ge2p^2/(w+\sqrt3)^2>p^2/2\). Thus there is no singleton bonus. Summing the nonoverlapping contacts of both strips gives at most \(c-2+k_a\).

The external \(H\)-pairs and mixed pairs from supported singles cost at most \(t+2+e+k_b\). Here are the exact assignments, adapting [2566 §4][short] at \(t=5\) and [2278 §4][long] at \(t\ge6\). A cut exit must pass a **marked** arm, and its only external target is the immediate \(H\)-neighbor beyond that arm. At the path end it uses one of the four inward slots \(P_1\to P_3,P_2\to P_4,P_{t-1}\to P_{t-3},P_t\to P_{t-2}\). At the separate edge it is a contact between cut sites at the adjoining ends of the two jump lists: it passes an arm at \(A\) and an arm at \(B\), hence costs two of their combined four slots. To verify the double reading, reverse the contact direction; the opposite jump has the same component edge \(AB\), and the next opposite-list vertex beyond that arm is just the original cut site. If the reversing arm is missing a low endpoint intervenes, so there is no such contact, not a one-slot alternative. A noncut single at \(U\) uses one of \(U\)'s two slots. Each path column costs at most \(1+e_U\) with \(e_U\) its number of singles: without any single it has at most one such exterior assignment, and otherwise the two slots suffice. For the separate edge, if \(x\) external pairs and \(y\) mixed pairs use its slots, \(2x+y\le4\) and \(y\le2(e_A+e_B)\), hence \(x+y\le2+e_A+e_B\).

No further external active-active pair occurs except the \(k_b\) missing switch cells, one each. An active-to-separate-edge flank must go past the cut list and is a leg of that strip; a longer list or missing arm stops it. Within the path, same-row pairs are not immediate mutual flanks; the only other opposite-row possibility is a five-step chord, with both enclosing outer switches marked. Those two unit chords are the crossing diagonals in the four-index order, contrary to the strict diagonal sum \(2>D+d\) by (3). In detail for \(P_rP_{r+5}\), the two units are \(P_rP_{r+3},P_{r+2}P_{r+5}\), and the other side is the diameter \(P_{r+2}P_{r+3}\); the four sites' row order is \(P_r,P_{r+2},P_{r+3},P_{r+5}\). Either missing outer switch would be a subunit blocker. Farther opposite-row pairs skip a low visible site. This verifies the precise external budget for the allowed single mark defect and simultaneous step.

### Supported-to-supported and pin contacts

The short unit arc of singles at a support has the usual two brackets, as in [2579 §4][one]. A bracketing seam point is strictly within \(d\) of any other single not supported at its pivot, by the lens height comparison. A marked arm can replace the ordinary bracket (beyond all other singles toward that side) and is within \(d\) of every noncut single or pin. For a missing ordinary bracket use the virtual comparison (7) of [2594 §4][many]: a single not supported on the opposite ordinary side is strictly within \(d\) of the geometric junction. This is purely local: the active polygon has every two-step chord at most one (parity in the path rows, other-component cross pairs at most one, and \(AB\) not a two-step chord). The junction lies in the active unit intersection, each active has a unit witness there, and exterior insertion has the two strict ordinary-side witnesses and the ordinary quartet's crossing diameters. The proof applies before any number-of-components or vacancy accounting in that source. The clipping fact used in each case is that a radius-\(d\) disk clips a unit circle in a single arc shorter than a semicircle, strictly inside between distinct admitted endpoints.

If a single-single contact used bad seam bounds on both sides, its supports would be adjacent genuine path pivots, excluded by [2579 §4, test 1][one] (opposite other mates at most \(d\), \(D<6/5,\delta\le p\)). Consequently a possible supported tie needs the one missing arm in row \((1,2,1)\); one missing switch alone cannot create it. If the missing arm is at \(A\) or \(B\), the other separate-edge support has two actual brackets and any opposite-component path support with intact arm has its other seam bracket good. Thus there is no such tie. If the missing arm is at the path end, the virtual ordinary comparison requires a partner supported on the opposite closed-list end of that same jump. At the separate edge both arms of a possible partner are intact; only the matched path leaf/pivot supports can therefore tie. The missing arm must be at the pivot (the leaf's other bracket is its seam pivot, the pivot's other bracket has a different pivot and is strictly good against the leaf single). At most one pair of this type occurs: the pivot has one possible extreme and that extreme sees at most one of the leaf's unit neighbors at \(d\), by the original unit-neighborhood test above.

This one contact costs a deficit of one in its pivot's column, disjoint from the strip and pin charges. The inward preset at that pivot requires the missing arm and is absent. If the column were saturated with a tied single, it would have exactly one single and use both its slots. Its cut-side slot would give a pair at \(d\) from that single to the same-shore cut neighbor. That cut neighbor is unit to the leaf by its intact arm. The tied leaf-single also is unit to the leaf. Two such ties are impossible by the original unit-neighborhood test at the leaf. Reflection gives the same payment at the far end.

A pin has at most two \(H\)-contacts. Use the **local** proof [2579 §5][one], with \(D\le\sqrt2d,\delta\le p\), actual cut partners, and no cross-component unit marks (in particular their graph is a matching). The proof excludes an intervening cut target by its actual mate and an intervening active target by the three-disk cap and the other component's diameter. It needs neither an assumed vacancy nor the number of pins in the separate theorem.

A pin cannot tie a supported single. This is immediate from the two brackets when that single's arms are intact (seam brackets are strictly good against a pin). Otherwise, a pin's radius-\(d\) disk strictly exposes its supported target \(X\); its active insertion gap is at an occupied jump, opposite an end supporting \(X\), by [1960 §2][ledger]. For example, for insertion beyond ordinary side \(WN\) with support \(R\), crossing every cut puts \(X\) before the first endpoint \(G_1\) on its shore. In order \(W,X,G_1,L_1\), \(XL_1\) crosses \(WG_1\). If the blocker arm \(WL_1\) were intact, \(O=L_1\) would satisfy \(OW=OG_1=1,\ OX\le1\). Put \(O=0\) and write \(X=b_1W+b_2G_1\) from the proper crossing, where \(b_1,b_2>0\) and \(b_1+b_2>1\). For the pin \(Y\),
\[
 2Y\cdot W,\ 2Y\cdot G_1\ge |Y|^2+1-d^2>0
 \quad\Longrightarrow\quad |YX|^2<|X|^2-1+d^2\le d^2 ,
\]
a contradiction. Thus this blocker arm must be missing. It belongs to a different support than \(X\)'s own, so \(X\) cannot itself have a missing bracket too. The other incidences follow by reversing a list or exchanging the two shores. This argument treats the two occurrences of the separate edge independently and does not assume the global distinct-jump hypothesis of [2594][many].

There is no pin–pin contact. Only the row \(i=2,g=2,k=0\) needs the check. A pair of pins at \(d\) has every other site in its common radius-\(d\) lens, and either closed half on one side of its chord has diameter \(d\). For instance after scaling to centers 0,1 the upper arcs may be parametrized as \((1-\cos u,\sin u),(\cos v,\sin v)\), \(u,v\in[0,\pi/3]\); their cross squared separation is \(3-2(\cos u+\cos v)+2\cos(u+v)\le1\). Same-arc and interior points follow by the chord bound and convexity. Hence their chord crosses every unit pair and diameter. Each pin is strictly exposed by the other's disk. The two gaps of its chord are those of the same jump by the sorted diameter-cell (cut-opening) order of [1960 §1][ledger]; this order uses crossing all diameters, not the chord having unit length. At that jump the initial and terminal arms on each shore force its pin strictly between the first and last cut sites: otherwise the corresponding end arm would not cross the chord. Thus there is an interior threshold on each list. Crossed cut cells have both indices before their thresholds or both after. The connected staircase of single steps from first-first to last-last cannot cross both thresholds at once. This applies to **either** occupied jump, including immediate exclusion if a threshold shore is singleton.

Combining the internal, external and pin budgets and the paid supported tie,
\[
 \mu_{\rm ret}(d)\le(c-2+k_a)+(t+2+e+k_b)+2i
     =n'+i+k-2\le n',
\]
where (2) gives \(i+k=4-g\le2\). Restoring the seams gives \(\mu(d)\le n\).

## 3. High ratio: count the original minimum

Here \(s+m>\sqrt3\). Work on the original sites, with classes \(\mathcal A,\mathcal B,\mathcal I\) of actives, supported inactive sites and pins of sizes \(t+2,b',i\), respectively. No minimum pair is within \(\mathcal A\), and every active has at most one minimum neighbor, by [2106 Theorem 1 and §1][min] (no sibling leaves, \(D<5/4,m\le w\)). The identity
\[
 \frac{D-1}{w}=\frac{\sqrt{D^2-1/4}+\sqrt3/2}{D+1}\ge\sqrt3/2
\]
gives \((D-d)/m>\sqrt3-m/2>1\) by the high ratio. Every minimum neighbor of an active therefore sees all its diameter mates at one, as it is inactive and its distances to them are greater than \(d\). There are no active-to-pin minimum edges, and an interior active-to-supported minimum neighbor is a selected seam at that pivot. Each seam supports only one such pivot (its mate pair is unique). The four active leaves contribute at most four, so \(e_m(\mathcal A,\mathcal B)\le j_s+4\).

A minimum pair \(X,Z\in\mathcal B\) shares a unit support. Otherwise choose respective supports \(U,V\); then \(UZ,VX\le d\), and subtraction with \(X=0,Z=m e\) forces \(U\cdot e\ge(m+s)/2,\ V\cdot e\le(m-s)/2\). Thus \(|UV|\ge s>D\), impossible by (1). At a seam the two supports are on the same path row and at most \(d\) apart. At a cut site all units go to the opposite list's cut endpoints and possible active ends. No two such sites have a diameter or a unit pair between them: cuts and arms go to opposite lists, and the two active ends are an ordinary side below one. Thus any two different supports of a multiply supported inactive site have span \(x\le d\).

Such a site \(X\) is isolated in the minimum graph on \(\mathcal B\). For a putative minimum neighbor \(Z\), choose a common support \(U\) and a second support \(V\) of \(X\). Unit intersections at \(U,V\) are farther apart than \(m\), so \(VZ\le d\). In coordinates \(U=(-x/2,0),V=(x/2,0),X=(0,\sqrt{1-x^2/4})\), solving \(UZ=1,\ Z=X+m e\) gives \(e_x\le\sqrt{1-x^2/4}\sqrt{1-m^2/4}-mx/4\). Since \(1-VZ^2=2xm e_x\), it follows that
\[
 s\le \sqrt{4x^2-x^4}-mx^2/2
   \le\sqrt{4d^2-d^4}-md^2/2
   \le\sqrt3-sm/\sqrt3-md^2/2<\sqrt3-m .
\]
The expression is increasing as a function of \(x^2\in[0,1]\) (derivative at least \(1/\sqrt3-m/2>0\)). The next inequality is the concave tangent at \(x^2=1\). The last is strict because \(s/\sqrt3+d^2/2>1-m/\sqrt3+1/4>1\). This contradicts the high ratio.

All other supported minimum edges are within singleton groups of the same unit support. The sites of any such group lie on its support's unit circle inside the unit disk of any distinct site, hence on an arc shorter than a semicircle. Minimum edges join just consecutive members in its linear angular order, costing at most the group size minus one. Thus a singleton group gives one debit and a multiply supported site gives one individual isolation debit. Each seam gives its own debit. Choose one actual cut from **each** occupied jump. Their four endpoints are distinct (each cut vertex lies on its own jump gap), none a seam. For each endpoint use isolation if multiply supported or its group debit if singly supported. No two of these debits coincide: individual and group types are separate, and singleton group keys are the endpoints' respective mates in the two chosen disjoint cut pairs, all different. Therefore \(e_m(\mathcal B,\mathcal B)\le b'-j_s-4\).

Each pin \(Y\) has at most three supported minimum neighbors. Choose one support \(R\) of each such neighbor and put \(P=R-Y\). Then \(1-m\le |P|\le d\), and the vectors \(P\) differ by at most \(D<\sqrt2(1-m)\), since \(4/3<2(41/50)^2\). Their directions have smaller pairwise angular gaps \(<\pi/2\) and hence lie in a common arc shorter than \(\pi/2\) (lift around one ray, then compare extremes). For the minimum neighbor \(X=Y+m e\), the unit relation \(|P-m e|=1\) gives
\[
 e\cdot(-P/|P|)\ge(s-m)/(2d)>1/\sqrt2 ,
\]
since \(s>\sqrt3-m>38/25\) and \((s-m)^2-2d^2=s^2+m^2-2>0\). Thus the contact rays fit in an arc less than \(\pi\); their spacing is at least \(\pi/3\) by minimality, so at most three fit. These exact margins include \(D=2/\sqrt3\) and all \(m<w\). This branch does not import any result about a third diameter component or a sibling minimum. The projection and support-debit mechanism is related to [2619][highone] for one occupied jump, but the proof above directly accounts for both disjoint cut pairs and does not invoke its theorem.

By (2) there are at most two pins, and at most one pair between them. Consequently in the original set
\[
       \mu(m)\le (j_s+4)+(b'-j_s-4)+3i+\binom{i}{2}
            =b'+3i+\binom{i}{2}\le(t+2)+b'+i=n .
\]
Here \(2i+\binom{i}{2}\le5<t+2\) for \(i=1,2\). The diameter multiplicity is \(t<n\) in both ratio branches. The equality \(s+m=\sqrt3\) belongs to the low-ratio branch, not to the strict high-ratio estimates.

[ledger]: https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[exterior]: https://github.com/blakestone-x/math/blob/542c9be2be40b6f5cb42617bd7848077d201d89b/Erdos-132-convex-lattice/matching-junction-locality-1963/theorem.md
[arcs]: https://github.com/blakestone-x/math/blob/542c9be2be40b6f5cb42617bd7848077d201d89b/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[min]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md
[long]: https://github.com/blakestone-x/math/blob/22b88bc1b307f3b0c278f74b4e44386e116f38ee/Erdos-132-convex-lattice/two-components-long-diameter-path-edge-weak-gap-both-jumps-2278/theorem.md
[short]: https://github.com/blakestone-x/math/blob/8f8e9fd7b26a0de8159f43e8d7b2c5ec3fc615af/Erdos-132-convex-lattice/five-vertex-path-edge-weak-gap-both-jumps-2566/theorem.md
[one]: https://github.com/blakestone-x/math/blob/56a2da17afb82989e9ee5ea1c0fc913a432a8159/Erdos-132-convex-lattice/bare-path-edge-one-occupied-all-orders-2579/theorem.md
[many]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/many-multiedge-trees-arbitrary-cuts-no-seam-2594/theorem.md
[seam]: https://github.com/blakestone-x/math/blob/16272f5fbd0f0cc9cb2674e95f70a389c41fad43/Erdos-132-convex-lattice/seam-deletion-zero-surplus-2597/theorem.md
[highone]: https://github.com/blakestone-x/math/blob/d07f63b0a7256cf1cd27b1017f08220943ad2d96/Erdos-132-convex-lattice/bare-path-edge-high-ratio-minimum-rarity-2619/theorem.md

## Reproduction

Run \(\texttt{python3 -IB verify.py}\) and compare stdout to \(\texttt{replay.txt}\). The checks cover the exact nonnegative incidence choices, distinct directed slot and cut-debit roles, and strict rational scale margins. Geometry and exhaustion of geometric contact types are proved above; no finite search classifies realizability.
