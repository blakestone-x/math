# A diameter hinge and a star with both jumps occupied

Let the whole diameter graph of a set of n distinct planar sites consist of the path P–U–Q–V, a disjoint star with t≥1 edges, and arbitrary isolated vertices. Normalize the three largest distinct lengths to D>1>d. Write μ for multiplicity on unordered pairs and put

    δ=1−d²,     p=D²−1,     u=max(0,t−2).

A cut is a unit pair between diameter isolates. Assume both opposed pairs of gaps between the components (the two jumps of §1) have cuts. Let ℓ count the connected components of the cut graph on its own endpoints, minus two.

**Theorem.** If δ≤p and μ(1)>n then

    μ(1)+μ(d) ≤ 2n+1−ℓ−2max(0,u−1),
    μ(d) ≤ n−ℓ−2max(0,u−1).

In particular two lengths are rare (multiplicity at most n), since D is rare. For this diameter graph with both jumps occupied, two rare lengths follow at **all** deficits using [2160](../all-high-deficit-diameter-forests-2160/theorem.md) for δ>p; no joint bound at δ>p is asserted here. This result does not treat a vacant jump.

We adapt the local comparisons of [2094, the hinge](../low-deficit-diameter-single-hinge-2094/theorem.md), [2064, the fork](../low-deficit-single-fan-diameter-2064/theorem.md) and its [geometry](../low-deficit-single-fan-diameter-2064/geometry.md), and [2200, the two occupied stars](../two-diameter-stars-both-jumps-2200/theorem.md). None of their global counts is applied to this graph. In particular the two neighboring components of the hinge coincide here. We work at the original thresholds throughout.

## 1. Polygon, lists and small defect

Call diameter endpoints active. Keep just the two extreme leaves if t≥2. By [2156 §1](../short-sibling-pruning-credit-2156/theorem.md) this costs no unit pairs and at most 2min(1,u) original d-pairs; it leaves the isolates and cuts unchanged. In particular the three original thresholds can be used whether or not d survives. That same sibling separation argument gives PQ,UV<1 even without pruning, so a third length exists.

Write b=[t≥2]. The actives and cut endpoints in the reduced set give a strict polygon H. By the [1960 cut ledger](../unit-cut-diameter-component-ledger-1960/theorem.md), disjoint diameters cross, and a cut crosses every diameter and every disjoint unit pair. Thus the blocks of each component are opposite, the leaves of a common star are never split by a cut, and the three possible orders are

    P Q [X] A   [Z] U V [Y] B   [T]     AB,
    P Q [X] A   [Z] U V [Y] B F [T]     AB, AF,
    P Q [X] A C [Z] U V [Y] B   [T]     AB, BC.

The last column gives the star diameters. The bracketed lists are nonempty cut lists in forward order. With L=C if present and A otherwise, and R=F if present and B otherwise, the two jumps have closed opposing lists

    Q [X] A ; V [Y] B,           L [Z] U ; R [T] P.

For either jump write the lists as r [G] s ; l [K] m, so rl=sm=D (pair names also denote distances). The cut cells between G,K advance from first-first to last-last by steps (1,0),(0,1),(1,1); exactly ℓ steps in total are simultaneous. Subscripts f,e mean first and last, possibly the same. The only possible unit arms are

    rK_f,   sK_e,   lG_f,   mG_e.

Call rm,sl the legs. By 1960 every active nondiameter pair is subunit except possibly PV, the one switch corner: the two jumps are occupied. Write v=[PV=1], χ=[PV=d]. On either jump the four cross distances between the two diameters are therefore at most d. The midpoint identity gives

    2D² ≤ 4d²,       p+2δ≤1,       D²<1+d².                    (1)

Also D<6/5 by the three-direction test of [2131 §1](../two-component-induced-two-diameter-rarity-2131/theorem.md), independent of the deficit. Indeed for the unoriented directions PU,QV,AB, regrouping the sum of two vectors as two cross vectors bounds 2D cos(g/2) for a gap g by 2 for either gap at AB, by D+1 for the third. At D≥6/5 the three lower bounds on g sum to more than π since cos(2 acos(5/6))=7/18<√23/12=sin(acos(11/12)).

Let c count the cut endpoints and f₀ the missing arms. Write E for unit-supported sites outside the vertex set of H and I for the i sites with neither unit nor diameter. E sites have only active supports. Fix a cut of each jump. The four active blocks have distinct pairs of side signs against their lines. All supports of one E site must have the same signs by crossing; hence there are s₀ singles and j doubles, the latter only at the seams PQ,UV and BF or AC when present, at most one per seam (§2).

There are c−2−ℓ cuts, so

    n = 6+b+c+s₀+j+i+u,
    μ(1) = 6+c−ℓ−f₀+s₀+2j+v,
    (2+b−j)+ℓ+f₀+i+u ≤ 1+v ≤ 2.                              (2)

The last inequality uses μ(1)>n. In particular with a pin in I there is at most one further defect.

## 2. Visibility, slots and ordinary endpoints

Let K₁ be the intersection of unit disks at the retained actives. At a seam TS with common mate O use coordinates

    T=(−w/2,0), S=(w/2,0), O=(0,H₁), J_TS=(0,H₀),
    w=TS,   H₁=√(D²−w²/4), H₀=√(1−w²/4).

Only J_TS can be a site at one from T,S; the other intersection misses O's disk. For W within one of both T,S its height is at most H₀, hence WJ_TS<WO. Thus J_TS sees every isolate and every point of K₁ within one. For the actives this comparison works except at T,S,O (direct) and the possible other diameter mate of S in the hinge, checked next.

Use the frame of 2094 §1:

    Q=(0,0), U=(D,0), P=D(1−cos α,sin α), V=D(cos β,sin β),
    x=PQ=2D sin(α/2), y=UV=2D sin(β/2), ω=acos(D/2),
    X(θ)=(cos θ,sin θ), Z(φ)=(D−cos φ,sin φ).

Here the functions X,Z are distinct from the cut lists. Write J=J_PQ=X(θ₀), J′=J_UV=Z(φ₀), where θ₀=asin(x/2)−α/2, φ₀=asin(y/2)−β/2. The local inequalities there hold also at this scale:

    0<α,β<ω<π/3,   0<θ₀<β/2,   0<φ₀<α/2,   VJ<y,   PJ′<x.       (3)

Indeed D√(2−D)>1 and x,y<1 give the first angular bounds. We have θ₀<(D−1)/√3 by the mean-value theorem, so 2θ₀<ω. The expression PV²=D²+x²−2Dx sin(β+α/2) decreases up to β=ω and at β=2θ₀ is D²−2x²(D cos θ₀−1)>1. This proves the strict room at θ₀. With λ=(α+β)/2 and h=UJ=p/(H₁+H₀) in the PQ frame,

    PV²=D²−2xy cos λ,     VJ²=y²+h²−2yh sin λ,
    x/(H₁+H₀) ≤ tan((α+θ₀)/2) < tan λ

by convexity of cot at α/2, α/2+θ₀. Thus h<2y sin λ. Reflect for the remaining assertions.

Consequently every seam junction is in K₁, tight at just its two supports, and supplies their unit-scale visibility even against virtual points of K₁. At a simple edge or a pivot the unit step toward a terminal mate is strict in every other disk by convexity on the diameter, except possibly the other mate, where the squared distance is at most (D−1)²+1/D<1. This step is also within one of K₁. The seam crossings are transverse, so every active circle contributes a positive arc. These arcs are connected (each disk clips to a short arc), in active order, with no triple contacts as in 2064 geometry §1: the intersection is strictly convex with interior, and at transitions the outer normals turn in the order of the supporting centers. On the Q arc the disks at P,U give θ₀≤θ≤ω; X(β) is the strict radial step. Reflect at U.

Every H vertex is now visible at scale one for the reduced set (a cut partner witnesses a cut endpoint). Every H side is subunit. For an E or I point in the closed exterior half-plane of a side, both endpoint distances are strictly less than that side length. Use the common witness at a seam or at consecutive cut sites with a common cut partner, as in 2200 §2. Otherwise apply [1963 comparison (1)](../matching-junction-locality-1963/theorem.md): at an active-to-cut side the witnesses are the facing mate and adjacent opposite cut endpoint; across a simultaneous step use the two opposite cut partners. They are on the inner side, at least one from their own ends and within one of each other, the opposite ends and the tested point.

At each H vertex its H targets at D or one are consecutive: the mate block, possibly PV and arms, or a cut interval possibly extended by arms. At E the high targets are its support block. Every d-target in H must **immediately flank** that block. Indeed start at a diameter if active, a unit otherwise. The acute scan of [1899](../exposed-targets-pinned-distance-degree-1899/theorem.md) excludes an intervening subunit vertex by visibility and (1). For exterior pins the outer-side tests put all targets at least d on the ordered far chain; the angular interval between two such rays at acute separation follows a contiguous polygon chain, as in 1963. Apply the flank test both ways for H pairs.

A slot W→N at an active W and its immediate H neighbor N can pay ZN=d with WZ=1. It has capacity one: the rays WZ lie in the polygon angle by order or the exterior test, and the cosine law fixes their angle from WN. All E-to-H pairs use slots, taking the bordering support at a seam.

We need an endpoint comparison only for **disjoint supports**, not the two-step estimate for longer component cycles. Let a,b be ordinary consecutive active centers of one jump, g,h the opposite ends with ag=bh=D, and W their virtual junction on K₁ supported by a,b. For a single Y supported outside {a,b,g,h}, YW<d. If W lies in their convex quadrilateral all four centers see Y within d, so this is strict by convexity. Otherwise W inserts between g,h: all four centers remain strictly exposed by their mates, and Wa,Wb cross bh,ag respectively by strict diagonal sums. Since gh is an active side, W is exterior also to the full active polygon and inserts there. In this polygon every original side is ≤d; on ordinary sides use the opposite mates in 1963 (1), on seams the common mate. Thus Wg,Wh<gh. On the new sides use b,a and a,b as the respective witnesses as in 1963. All these tests apply to Y. If YW≥d, the deviation from Y's unit ray is acute since its support sees W within one. Either g or h intervenes on the far chain and is within d of Y, contradicting the 1899 scan; the active witnesses above cover W. This proves the comparison.

We repeatedly use that two positions on a short unit-circle arc within d of a point put every strictly intermediate position strictly within d, by the cosine law and d<1. Also each E-pair at d crosses every cut: both endpoints are within d of both ends of a cut, and in either closed half-plane of the cut the same-side calculation of 1960 §1 gives strict separation <d. Thus E-pairs at d require opposite support blocks of the same component by the two side signs.

## 3. Pins, and the internal polygon charge

Here is a useful angular observation. From a pin Y, targets at d of mutual distances at most D fit on an arc of width ≤π/2 by (1) (take signed deviations about any one target and compare the extremes). If each has a unit witness that is a site within one of the entire target list, there are at most two, provided the witnesses differ from Y. Otherwise at a middle target its witness achieves a maximum. On the d-circle the direction opposite the witness must then lie strictly between the extremes, by angular monotonicity. So every target is strictly farther than d from the witness. Since all these distances are ≤1, all are therefore at one, impossible for three intersections of two distinct circles. We use only this site version.

If i>0, each H vertex has an inactive unit witness: a cut partner, an arm or a selected seam. A terminal with just one possible arm has the seam as backup, a simple endpoint or fork pivot has two arms, and each hinge pivot has one arm and one seam. By (2) at most one such resource is missing. The observation pays at most two H contacts for each I pin Y.

In fact Y has no d-contact with another I or E site. First note that any such target W is exposed, since every site is within d of Y. It must be strictly outside H. Across a seam with common mate O it is impossible: translating O to zero, with endpoints B,C we would have

    W=λB+ηC,   λ,η>0,   λ+η>1,
    2Y·B, 2Y·C ≥ |Y|²+D²−d².

The coefficients follow by exteriority and projection inside BC (the common-witness test). Thus YW²<OW²−D²+d²<d². The identical calculation for a common cut partner O at one from both ends gives YW²<OW²−1+d²≤d². These tests cover every H side if i=2, since all arms are present and there are no simultaneous steps.

For E targets we have a second test. A present unit arm at a support W₁ bounds its singles away from its adjacent cut neighbor N: the arm endpoint sees N at one, the singles see N within d, so their rays at W₁ are strictly closer to W₁N. A seam junction gives the analogous bound using the sibling. These rays are in the polygon angle, including the virtual seam ray (it points into the triangle of the seam and its mate). Two intact bounds thus put each single strictly between them. Both bounds are within d of Y even for an unselected seam, by the strict mate comparison; a seam itself cannot be tight. Thus if i=1 and every arm is present no E target is possible, even with a simultaneous step. If just one arm is missing, say rK_f, there is no simultaneous step and all seams are selected. Only singles supported at r can lack a bound; the only side not already excluded by the common-witness calculation is rG_f. But insertion there rules out support at r by the exterior test. This proves the pin charge ≤2i.

Call an H pair internal if it joins the closed lists of a single jump. Let τ count saturated jumps: both lists of cut endpoints singleton, all arms present and both legs d. The internal d-pair charge is

    ≤ c−2+f₀+τ.                                                (4)

Here is the count of 2200 §3 allowing also two simultaneous steps. By the two flank tests, nonunit cut cells at d are vacant corners of turns or at most two bridge corners per simultaneous step. Beyond missing arms the active-to-cut charge is at most one extra at each end: rK₂ needs G₁K₂ unit, lG₂ needs G₂K₁ unit, incompatible initial steps; reflect at the other end. For g components with h total unit cells let z count one-cell components and z₁,z₂ indicate whether the first and last component have one cell. A run with k cells has at most max(0,k−2) turns; an extra end charge needs ≥2 cells there. Thus the charge beyond missing arms, excluding legs, is at most

    h−2g+z + 2(g−1) + 2−z₁−z₂ ≤ h+g−1,

the number of cut vertices of the jump minus one. A leg at d needs both lists singleton and the two passing arms present, by both flank tests. In that case there are no turns, bridges or extra end charges, so allow one leg or two only in saturation. This gives (4).

## 4. External polygon pairs and the simple star edge

The only noninternal H candidates from the two flank tests are

    all rows:  PV, QZ_e, UX_f, and when v=1 also PY_f, VT_e;
    AB:        X_e T_f, Y_e Z_f;
    AB,AF:     BZ_f, FX_e;
    AB,BC:     AT_f, CY_e.                                     (5)

Indeed an external cut contact must pass a bounding arm. From X this gives U past V or F (else T_f) past B; from Y, P past Q or C (else Z_f) past A; from Z, B if F present (else Y_e) past R or Q past P; from T, A if C present (else X_e) past L or V past U. Intersect the reverse flanks, including the case of coincident list ends. For example X_e T_f needs both B and A as the passed sites, so neither extra leaf is present. For active pairs the mate blocks and arms give only the legs and PV: a scan toward an occupied list can pass at most one arm before stopping. We pay PV separately at χ. Attach QZ_e to P→Q, UX_f to V→U, and PY_f, VT_e only to the inward slots Q→P, U→V respectively, not to any terminal outward slot. The fork pairs attach to F→B, B→F or C→A, A→C respectively.

For the simple edge AB, X_e T_f consumes two slots B→T_f and A→X_e; likewise Y_e Z_f consumes A→Z_f and B→Y_e. Write h₀ for the number of these pairs, k for mixed E-to-H charges through A,B and r₀ for E-pairs on this component at d. Thus 2h₀+k≤4. At an A- or B-single, every mixed target is a cut site, and any E target is inactive too. Each such target has a unit witness (cut partner or active support) within one of the entire target list and different from the single. The angular observation of §3 therefore gives k+2r₀≤2s_AB where s_AB counts singles at A,B. This component costs ≤2+s_AB.

## 5. Outer panels and the two saturation payments

Use local letters (T₀,O,S,M,N): terminal, pivot, its other mate, the cut neighbor of the terminal and the corresponding cut neighbor of the pivot. In this section abbreviate T₀ to T, not the cut list. The panels are

    right hinge     V Q U Y_f X_f
    left hinge      P U Q T_e Z_e
    fork AB,AF      B A F Y_e X_e       F A B T_f Z_f
    fork AB,BC      A B C X_e Y_e       C B A Z_f T_f.

Thus MN=1; the arms are OM,TN. At O the rays are ON,OS,OT,OM in order up to reflection. In the seam frame of §2 write L₀=J_TS, W₀=(0,H₁−1), the unit bisector step from O. This step is on the pivot arc by the radial steps in a fork or by (3) in the hinge. As in 2064 geometry §2, if BO≤d, BT,BS≤1 and at least one of BT,BS is ≤d, then BW₀<d:

    H₁(BW₀²−d²)=(H₁−1)BO²+(BT²+BS²)/2−D²+H₁δ.

For H₁≥1 the right side is at most D−D²+p/2<0; otherwise at most −p+(H₁−1/2)δ<0. This applies to N since SN≤d by the arm list. Hence an O→N use needs an outer O-single, strictly on the T side of the bisector: distance to N is strictly increasing in ray order from ON, and the possible hinge seam supported at O is strictly nearer N than S is.

Take the T singles and the outer O-singles in this panel, of counts m₁,m₂. Include L₀ if selected on the T list, but not in m₁. The two halves for a fork pivot are disjoint; a single exactly at the bisector pays at most its own seam contact, with no mixed charges. The remaining hinge singles at Q,U are central.

To check E-pairs, a terminal single sees W₀ strictly within d. It also sees the remote endpoint of the O arc strictly within d. In the fork this is the ordinary endpoint opposite the other terminal's side, disjoint from T in the four-center test of §2. At V this is J, strictly closer than U, and at P it is J′. Thus only outer singles can tie it on the O arc. For a selected L₀, distance on this arc increases strictly away from W₀ in either direction, since OL₀ is the bisector ray. A seam can tie an E site only if that site is supported by the pivot, by the strict comparison. On the hinge, V- and P-singles cannot tie: a V-single sees both J and the other endpoint of the P arc (supported by R,P opposite L,U in §1 notation) strictly within d by §2. A U-single sees X(β/2) and the outer endpoint of the Q arc (supported by Q,A opposite V,B) strictly within d; reflect at Q. This places U-to-Q single ties only in the center. Together with the two-cut side signs, the only E-pairs left besides panel ties and the simple edge are therefore ties between the two central lists, with J,J′ included there.

For one panel the charges are

    L₁: MY=d, TY=1,     S₀: SY=d, TY=1,
    L₂: NW=d, OW=1,     r: d-ties of the T list to outer O-singles.

Each of the first three is a slot, with Y on the T list except that S₀ may use Y=N when TN=1, and W an outer O-single. This includes exactly the assigned passing possibilities of (5), not the separate inward charges. Every tie counted by r uses the same W, the outermost single: for T-singles use strict interpolation from W₀ to any later position, and for L₀ use the strict increase. Hence r≤2 by the two circles at T,W.

If OM=1 then r=0. Indeed W lies strictly between W₀ and M since NW≤d<NM, and all T-singles see M within d and W₀ strictly within d. For L₀ use ML₀≤d and strict increase. Thus L₂+r≤m₂ and L₁+S₀≤2.

If OM<1, then ML₀<MO≤d, so L₁≤m₁ and L₁+S₀≤m₁+1. In this case L₂+r≤m₂+1. Only m₂=1, L₂=1 and r=2 needs checking. Put y₀=TN, w₀=TW≤d. If y₀=1, N is a third intersection of the T-unit and W-radius-d circles. Otherwise y₀≤d and the two tying Y both satisfy

    cos ∠NTW = (y₀²+w₀²−d²)/(2y₀w₀)
             < (y₀²+1−d²)/(2y₀) ≤ cos ∠NTY,

using NY≤d and strict increase in w₀. But TW must bisect the two TY rays, which it cannot do with both deviations from TN smaller. All these rays are in the open semicircle about TO by the diameter and unit bounds.

Thus each panel costs ≤2+m₁+m₂. For a saturated jump we save a **full unit** at its hinge panel. Here are the hypotheses for the local contradiction in 2200 §4, including the nonterminal sibling. The saturated lists are singleton with MN=OM=TN=1, SN≤d and both legs d. The two parallel bases of the facing active trapezoid are subunit. As there, equal diagonals D and equal legs d give an isosceles trapezoid by subtracting squares, and the two cut sites are opposite exterior unit junctions on the common normal through the base midpoints. With base lengths 2 sin a, 2 sin b₀, where 0<a,b₀<π/6, we have

    x₀=TM=2sin(a/2),  y₀=ON=2sin(b₀/2),   0<x₀,y₀<.52,
    p=2x₀y₀ cos((a−b₀)/2),   δ=2x₀y₀ cos((a+b₀)/2),
    p−δ=x₀²y₀².

Indeed the base separation is cos a+cos b₀−1 by MN=1. Thus δ>√3 x₀y₀≥√3 p/2 and (1) gives D<1.17. If ML₀=d, its height h above TS in the seam frame satisfies

    0<h=(p−δ)(H₁+H₀)/(2p)<2.17p/6<.37p,
    h<2.17·.52 x₀/(2√3)<.33x₀.

The ray TN points into the first quadrant since N is above TS and SN<TN. Hence TM points left: otherwise its elevation is <π/6 while the turn from TM to TN is clockwise of size acos(x₀/2)>π/3 in the order M,T,S,…,N. But then OM²≥D²−2H₁h>1, impossible. This argument needs no unique mate at S. Thus L₁≤m₁ here and, since OM=1, the panel costs ≤1+m₁+m₂. One saturation is paid at V→Y_f and the other at P→T_e, distinct terminal slots with disjoint single lists. No saturation payment is needed at the star.

## 6. Center and the sum

The two remaining central lists are

    X(θ), θ₀≤θ≤β/2,       Z(φ), φ₀≤φ≤α/2,

using true singles and J,J′ if selected. Write m for their single count. Besides PV paid separately at χ the center owes Q→P and U→V, including any inward passes in (5), and the ties between the lists. There is at most one tie. As in 2094 §4, the direction QZ(φ) starts at angle β/2, has derivative of sign D cos φ−1, and ends at angle ω when extended to φ=ω. Thus distance to X(θ) decreases strictly over this θ interval; reflect for φ. Only the two first selected positions can tie.

The allowance 3−v−χ+m suffices unless v+χ=1, both inward slots are used, m=0, J,J′ are selected and JJ′=d. We verify the two local tests of 2094 §§3–4 at the present constants.

* If PV=1, reflect J′ across QV to L′. In the UV frame with heights H₁,H₀, we get

      VL′=VP=1,      UL′²=1+2p y² H₁/[D²(H₁+H₀)]<D².

  Indeed the added term is four times the product of the heights yH₁/D and py/[2D(H₁+H₀)] above QV; use y<1 and D²H₀>H₁ by squaring. The rays VL′,VP are on the same side of VQ opposite VU and all are acute to VQ. Since UP=D>UL′ we get ∠QVP>∠QVJ′. Therefore PX(β)>J′X(β)>J′J=d, the second inequality by the bisector and 0<θ₀<β/2. Any Q→P use must be beyond QV: for a single use strict decrease of PX(θ) up to β; for the cut Y_f use polygon order. Its distance to J′ is strictly larger than J′X(β) by ray order (the cut ray too is acute to QV), impossible.

* If PV=d, a Q→P use is by a single C₀=X(θ) with β/2<θ<β. Indeed a passing use needs PV=1, m=0 excludes a central single, and PX(β)<d by strict convexity along QV. Subtraction gives

      sin(β+α/2)−sin(θ+α/2)=(D−1)(D+1−x²−δ)/(2Dx).

  Since x≤d gives D+1>2x²+δ, and cos(θ+α/2)<√(1−x²/4), we get β−θ>(D−1)x/(2D√(1−x²/4))≥θ₀ by the mean-value theorem. Thus C₀J′<JJ′=d by the bisector.

  This single can be spared from the right panel. If a later outer Q-single exists, C₀ pays neither L₂ nor r by strict monotonicity and the outermost rule. Omit it in the panel inequalities. Otherwise it is the sole outer single, since any earlier one has P-distance strictly between d and one. For every V-position Y on its list, and for N=X_f if VN=1, we have PY≤d (for N by the arms). The rays VP,VQ,VJ′,VY are ordered, allowing the last two equal: VY=1 and UY≤1 clip at VJ′ since ∠UVQ=acos(y/(2D))>acos(y/2). The ray VC₀ is on the VJ′ side of VQ since θ<β. All rays are acute to VQ. With ρ=VC₀<1, PC₀=PV=d give

      cos ∠PVY ≥ 1/(2d) > ρ/(2d) = cos ∠PVC₀.

  Hence VC₀ is beyond every such VY and C₀Y≤C₀J′<d. If VN≤d then N sees Q,U,V within d by the arm list and hence both radial unit steps on QU,QV strictly within d, so NC₀<d as well. Thus L₂=r=0. This again spares the single, even with the separate hinge saturation payment.

Finally the two hinge outer panels contribute 4−τ plus their singles. The star contributes 2+2b plus its singles, including the possible bisector single. The center including PV costs 3−v plus its singles, with any required spare already justified. Add (4), the pin charge and the pruned edges:

    μ(d) ≤ c−2+f₀+τ + 2i + 4−τ + 2+2b + 3−v + s₀ + 2min(1,u).

Adding μ(1) from (2) proves the joint bound. No size cutoff or finite classification is needed.

Run **python3 -IB verify.py** and compare with [replay.txt](replay.txt). The finite diagnostics test the polygon scans, leg and slot requirements for short cut words, the rational guards and the defect sums. The argument at arbitrary lengths is analytic, not an extrapolation from these checks.
