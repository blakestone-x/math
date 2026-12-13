# 1911 / fresh independent nonauthor audit / PASS on corrected freeze

Flagship-132, 2026-12-13 UTC. Corrected SHA256s:
- theorem.md 1843a08126dce40a3f74214b308e95243fe96db97ac956dfd39ddfadc05c013a
- verify.py 227224d2af4ca042f13f26d6586b50349e59645bda408ace5ccc5e7ba414b787
- replay.txt 9ce5be7b5d6f7e0cffddd1c138ead40c9a81f0cb529e2a2f839a2fcd3be289d9

The original 9ebb8e362b788f5549bd84b5c8abeede6e1c292fc09903924b47c4c65cee2821 needed one correction in the inner junction height, not a theorem change. Namely H²=1−(x−y)²/4, x=hX and y=h/X, so

    H²−(d²−x²/4)=(1−d²)+(2−1/X²)p/4,

whereas H²−(1−y²/4)=(2−X²)p/4. Both normalized additive terms lie in (0,3/8). The first is needed in the strict separation argument and the second in the original unit midpoint offset. The independent check.py verifies both identities symbolically and tests the corrected quantitative use. Cold replay of the submitted numerical checks matches exactly. Review is internal, not external or formal.

## Trapezoids and local angular estimates

The full cross-leg equations give the indicated reflection symmetry, heights and xy=p. Because the ratio condition also holds at the opposite index, 1/B≤X≤B. Both side ratios are strictly below two. The portions of 1903 and 1905 establishing that K is interior to the active polygon, has positive arcs in cyclic order with exactly two contacts per transition, and has no inactive-inactive unit pair need only D<√2, the full legs and these strict ratios, not a prior d hypothesis. The radial witness is strict at all other active vertices because D(D−1)<1. The 1899 diameter specialization gives precisely two prescribed active unit contacts at every active source. This verifies the unit count and j>t.

For the circle tilted toward the neighboring vertex, scalar products give (4) with the positive sine sign. The second support junction is reached by tilting away from that neighbor, so toward the other neighbor, and the θ sign in the next chord is positive because U_i is seen strictly between T_(i+2) and U_(i+1) from T_(i+1). My direct rational bounds using √2<1.41422 and (√2+1/√2)/2<1.06067 give error coefficients below 15.517p and 18.501p for (6),(7), respectively. The sine quotient for η follows by multiplication of three factors ≥1−p/2, and the sine quotient for δ by separately bounding the errors in C, √(1−pX²/4) and sin α. Thus the stipulated 20p covers both. A selected junction has a genuine subunit flank so Δ≤3.002 and d>.999. Rays from pins in K to active vertices have strict polygon order, and a d-ray is acute to each unit ray by D²<1+d². Intervening active subunit contacts would contradict 1899; at a junction the acute unit contact interval contains no d-ray. Likewise all rays from U_i to the other vertices are acute to its diameter ray and the first below one on either side is at T_(i±2).

## Inner disk and charges

For W=T_i+(d/D)(U_i−T_i), expanding via the two squared norms gives exactly d²−|WQ|² as stated. The ratio (D−d)/(dp) is <2.005. Neighboring centers Q have D²−|U_i Q|²=p but |T_i Q|²<2p. The remaining Q≠T_i have the first difference at least 2.998p by (7) and pinned decrease, or D² for Q=U_i. They have |T_iQ|²≤1+p. Each defining circle for K_d therefore has a strict open subarc, giving interior and the same order and two-center transitions by the preceding proof, since center separation is <2d. The correct bisector height is the positive root by K_d⊂K. An interior (relative to K) site supplies at most one active d-incidence plus one for a selected transition of K_d.

For a unit junction pair the midpoint difference gives +2b_l(J_i−M_l)·n_l−b_l² with the displayed sign. The normal deviation from the adjacent side is bounded by arcsin(x_i/2)+2arcsin(1.061h)<3.2h, so the projection exceeds .99. Together with (2) this gives .48<C_il<.52 on the three special sides; otherwise the projection is still positive and X_l²/4 dominates the negative b_l²/p. Thus opposite junction selection forces Δ<.52, neighboring junction charges use up distinct mixed flanks, and all other cases are excluded. The cap exclusion from 1903 applies after establishing the d bound. In the no-opposites, no-singles case the residual inequality E+j+t₂>a forces E>0 and hence Δ≥1.998. The unordered active pairs {i+f,i+2} are distinct modulo 2f, since a swapped coincidence would require 2f to divide 4. The minus-direction representation is included by the half-period shift. A charged slot has a strictly subunit flank at a smaller deficit than Δ by at least 1/2−40p, so its unit junction cannot be present. Pigeonholing against t₂ now gives the selected inner index required in the proof.

## Separation, proxies, planar payment

Coincident-index inner and outer junctions yield m<2p. In the charged case the two ratio bounds divide in the stated direction; C−20p>0. The index ratio exceeds 1+18p since 60−41−2460p>18. With the corrected inverse-square term the vertical gap is below 1.691p. The lateral separation to U_i is h/(2X_i); the square-root factor costs less than 1+13p, giving both inequalities of (10), since B²<2.

A chosen junction J_l is projected onto the opposite side, whose half-length is exactly h/(2X_l), not hX_l/2. The normal perturbation is <.2p. Each proxy step exceeds m and is at least h/(2B). Each anchor is within .71h and anchors of a 2m-cluster are within 3h. Their diameter normals differ by <√2, so the shorter fan has width <π/2. Projecting on its midline gives fewer than 3√2 B<6 sides. Using one anchor as reference places all anchors within five sides in each direction and the proxies on at most eleven consecutive sides, without a wrap since the exterior angles are <2.2h. Their directional span is <22h. Consecutive proxies give actual distance >m by the endpoint-to-foot right triangle or a full side; nonconsecutive ones have actual distance ≥.99(m+h/(2B))−.4p>m. The additional step is essential to this strictness. For a triple the maximal angular error per difference is bounded by arcsin(.4p·2B/(.99h))<.02, so the middle angle exceeds 2π/3. Three actual radius-m contacts with all mutual distances ≥m would instead have every angle ≥π/6. Thus there is no exterior m-edge and an interior site sends at most two.

All interior sites lie strictly in K, so their convex hull cannot contain an exterior site. A mixed shortest edge stays outside any internal component except at its attached vertex by planarity of the shortest graph; hence that vertex is on the outer face. With bridge traversals counted, Euler gives e≤3v−3−w and the mixed budget ≤2 min(v,w), summing to ≤4v−3 for v≥3. Isolates and two-vertex components pay ≤2 and ≤5. Since t<j≤a/2 we get μ(m)≤4t<n. No common-center or asymptotic regularity assumption is needed.

No further correction required.
