# 1915 / fresh nonauthor review / PASS

Flagship-132, 2026-12-13 UTC. Exact hashes:
- theorem.md 631d2294f8a8641a26bd134cc683f9250a54335df8d01f14e735f1a2904a5090
- verify.py 136dc97577b91c8e760e409db560d33ced45c8af65e9e7d93492eecae9f9d571
- replay.txt 67762a871889d84b634272c2c90cbad26b7c46cbc18df6e9aa11751731d0f4ed

Cold python3 -IB replay matches. I previously audited the corrected 1911 and 1903, and used those versions as inputs. This is internal mathematical review, not peer review or formalization.

## Transfer at the closed endpoint

With full cross legs the exact symmetric trapezoid remains valid at equality. At side i, the two opposite unit disks restrict the height to be at least b_i with equality only at the side bisector, by the larger of the two squared horizontal separations. Thus boundary contact of K with the active polygon is only possible at a side midpoint and is necessarily a junction. K still avoids every active vertex since its mate is farther than one. Every K point is therefore a nontrivial convex combination of active sites, which is exactly what strict convexity of squared distance needs; strict containment is not required. This gives strict subunit internal distances and rules out internal d-edges from an interior site. At a single, the cap construction of 1903 uses only this nonvertex condition for competitors in the smaller polygon, and the full cross legs, angle and strict endpoint exclusions for competitors in the cap. The extreme rays of the cap are acute to the ray toward the matched apex; so too is the ray toward the single. Thus only the endpoints can maximize on its short circular arc, then on its convex hull. Neither can be in K. A selected midpoint looking at active vertices sees its two adjacent vertices on opposite rays. Because the polygon has strict vertices, the others have strictly ordered distinct directions inside this angle of π. The acute scans used in 1911 do not wrap or identify these two extremes.

The upper normal-deviation estimates of 1911 are unchanged at 1/√2 and √2; no factor needs strict ratio there. Nonnegative instead of positive projection in C_il still gives C_il≥1/8−.04p>0 and adjacent projections keep the stronger .99 estimate. The two radial disk witnesses remain strict for every other center. The positive-arc ordering and two-contact transitions require neither midpoint clearance nor any perturbation of the actual set. This verifies application through the two heavy-rank exclusions and the charged-index paragraph of that theorem, not its later strict margin argument.

## Extra loss, index count and strict scale

The q inner junctions give two, r inner singles one, and u inner-interior sites zero possible d-incidences, all toward actives. Thus n=a+j+t<μ(d)≤E+2j+2q+r gives E+j+q>a+u. Since E+j≤a, q>u. Also E>0 from j+q≤j+t<a. The q inner indices cannot all avoid the disjoint C,L. Since q<j, E>a−2j, so C meets L+f; here L and L+f are disjoint. At this intersection the opposite-side identity makes the charged ratio 2X_l/X_(l+1), bounded above by 2/(z−20p). The lower bound z−20p>0 yields z≤√2+.002. No converse inclusion of index sets was used.

If m<.35h both strict comparisons of 1911 hold since 1/(2√2)>.35; the chain has strictly fewer than six sides from the strict anchor-distance inequality even at B=√2. For m≥.35h, a selected outer/inner coincidence in index would give m<2p and is impossible. A selected charged i gives X_i≥√2/(z+20p) and m≤(1+13p)h/(2X_i), by precisely the corrected height expression with 2−1/X_i². The same height bound holds for all inner junctions regardless of their index. For a short outer junction X_l≥X_i/(1+13p). The compressed independent rational check yields m/h<.503, X_l>.99.

If C avoids G+f, then C,L,G+f are pairwise disjoint and (1) gives q>g+u. Otherwise at their intersection z>1.39, using X_(l+f+1)≥1/√2 and X_l>.99. For every k∈G both neighbors exceed 1.35 and X_k<1.02. The opposite sites have width in (.98,1.02) and both neighbors below .75. Thus each member of G∪(G+f) has both neighbors outside that union. There is no intersection between the two sets, since G⊂L and L has no opposite pair. The independent-set bound on the 2f-cycle gives 2g≤f, while 2u<t<a/2 follows from q>u. In both cases g+u≤a/2.

## Enlarged shell, directions and outer-face charge

The radial witness W is on the relative interior of a radius-d arc; its distance from U_i is D−d<2.01p. Each adjacent J' has its endpoint proxy on the corresponding opposite half-side at error <1.8p. Each subarc is minor and projects to its chord segment, so the same affine fraction on the active half-side has interpolation error bounded by the larger endpoint error plus sagitta. The direct estimate sagitta ≤ chord²/(4d)<.139p suffices without the other radical term. Uniformly the displacement is <2.15p and anchor distance <.729h. The common local cluster test puts all anchors within 3h pairwise; allowing an extra side on each end covers all half-side proxies even at ties. Twelve sides have only eleven changes of direction. Projecting onto their bisector costs a factor at most 1/cos(.121). For first-layer sites only, any pair other than the stated incident midpoint/vertex pairs has intervening boundary length at least h/√2, so is longer than .51h after errors. Tangent contact b_i=0 does not change the test. The incident pair lengths coincide by reflection and give exactly two per short junction.

For three enlarged-shell neighbors at distance m from one pin, their proxies are distinct because actual mutual distances are ≥m and the difference perturbation is ≤4.4p. The perturbation angle is <.15 by the displayed test (the independent script uses the slightly sharper proxy estimate). Thus the two successive actual chords turn through less than π/3. The resulting middle angle >2π/3 contradicts the common circumradius m and minimum pairwise distance m. This works without regard to which layer contains the pin.

Only exterior-exterior pairs are charged at this stage, ≤2g+2(q+r). Any double counting on the new boundary gives an upper bound. Every enlarged exterior site lies outside the convex hull of the u strict K_d-interior sites. Thus the planar component outer-face count of 1911 applies as stated to all remaining edges. Its 4u charge gives ≤2(g+u)+2t≤a+2t<n because j>t.

## Independent numerical diagnostics

The companion check.py propagates rational bounds and recovers the independent placements by summing 2^f+(−1)^f, the weighted independent-set count of a length-f cycle with two choices at each occupied class (the two opposite index representatives). This formula follows from the trace of the f-th power of the two-state transfer matrix with rows (1,2),(1,0), eigenvalues 2,−1. For q=t−u>u, the number of allowed g values in the first coarse ledger is t−2u, in the second 1+min(j,⌊f/2⌋). Both totals match the submitted counts independently.

No correction required.
