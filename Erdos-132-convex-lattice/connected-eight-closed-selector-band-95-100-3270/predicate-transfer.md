# Connected retained P8: displacement transfer, original pins and a selector matching

Independent scope and predicate audit, Erdős–Pach #132, orders 25 and 26 only. PASS for the implications and necessary tests below. This is not a native low-band replay, code-byte audit of a new implementation, or an exclusion of the P8 case. Read the pinned theorem texts below, and 3194 verify.cpp. Use the existing published interval covers as antecedents; no new interval search or repository changes.

## Scope and transfer

Let there be a failure with one edge-bearing diameter component and exactly eight vertices on its extreme-mate retained path. Every site, every contact and all rank multiplicities remain original. By 2199 the graph is a forest; the diameter is rare and all other distances occur at least n+1 times. Seven genuine diameter edges imply that thirteen distances would need at least 7+12·26=319>300 or 7+12·27=331>325 pairs. By 3162 (or 3103 item 2) at least twelve distances are needed. Thus it is exactly twelve, with the richness and third-distance conditions of the published radial argument.

The order-free 3054 §1 gives a selection for r≥6 with no palette, minimum or cut premise. By 2946 §1 each actual selector's unit disk covers the full original fan; its two tight mates are the two actual extremes, hence are precisely the retained neighbors of its pivot. Thus every actual seam, not merely some one chosen seam, supplies the selected eight-path of 3103. For the second-largest distance normalized to 1 let q be the pivot-to-selector distance, M=1/q. Each of these actual marked paths faces the following local exclusions:
* 3183 §1 and 3185 §1 eliminate M≥33.5; 3185 §§2–3 cover [19,33.5]; 3189 §1 [17,19]; 3190 §1 [15,16] and [16,17].
* 3191 covers [14,15]; 3193 §1 [12.9,13] and [13,14]; the local 3194 native argument [12.5,12.9]; the three 3196 local native bands [10.8,11], [11,12], [12,12.5].
* 3192 §1 records why the local tests transfer from n=25 to n=26: the minima of 23 radial sites outside U,Y and 21 signed slots outside U,Y,L,R remain necessary at 24 and 22 respectively. All original 26 sites remain present. The 3194 use of a second component and 3196 use of ten path vertices concern only the separate angular lower bounds on M in their final deductions; neither is used here. The local tests have no lower bound on retained order beyond the original marked eight-path.

Consequently all q>5/54>1/13. Independently, 3191's marked-turn row c=1, r=8 gives M>6.85; a subsequent native chart could cover the closed superset [6.85,10.8]. Rounding a compile-time floor upward to 6.9 would leave a gap unless another argument supplied that floor; 6.8 is safe for an integer-tenths checker. An order-8 conclusion cannot use the 3190 order-10 angular row.

## Displacement dichotomy

Use the geometric theorem of 2946, not its exact-ten corollary. Its hypotheses now all hold. Write D₀ for the true diameter before scaling by q, σ=D₀−1, w=√(D₀²−1/4)−√3/2 and m for the original minimum. Every true selector displacement q′ lies in (σ,w), by 2946 (2), and is m or at least √2 m. Also w<2σ/√3: the derivative of √(t²−1/4) for t>1 is strictly below 2/√3. No cut restriction is involved.

In the native source qi is the exact rank of q, numbered from zero. If qi=0, then m=q>σ. Every q′<2σ/√3<√2 m, so all actual selections have the same displacement q and the same mate span by strict monotonicity. This gives no unconditional five-pin requirement. If qi>0, then m<q and
m≤q/√2<w/√2<√(2/3) σ<σ.
Hence every q′>σ>m, has strictly positive rank and satisfies q′≥√2 m. This split is independent of the marked pivot. With q scaled to 1 and S=65,536, clipping b[0].hi to 46,341 is outward since 46,340²=2,147,395,600 < S²/2=2,147,483,648 < 46,341²=2,147,488,281. Do this only for qi>0, on the length not its square. Retain equality in q≥√2 m.

By 2956 (1), strict m<σ in a failure at r=8 forces 2i>8, hence at least five pins i among original isolates without any unit partner. By 2946 §1, with u omitted true leaves, b selected pivots and δ the cut indicator,
5≤i≤i+u+δ≤b≤6.
Indeed the cut case gives b≥i+u+1 before the weaker displayed (1) there. Thus at least five of the six retained internal pivots are actually selected; if a cut or omission occurs, all six are. Also i=6 forces u=δ=0; u+δ≤1 always in this branch. By 2946 §1 all selected isolates are distinct (at most two active supports per isolate, and distinct pivots cannot share a pair of diameter mates in a forest). All claims concern actual sites, not optional slots.

## LOW pin necessity in the 3194 frame

The scaled palette is strictly increasing in truth even if enclosing intervals overlap. UI=10 is unit, DI=11 is diameter, LOW=(1<<UI)−1. Every original pin has all its distances to distinct original sites in LOW. None of U,L,R are isolates, and Y is supported, so all pins lie among the signed slots. Physical sites inject into signed slots via their two exact radial ranks and signed circle intersection; a zero-height site still needs only one sign. The graph's true clique of size n−4≥21 survives peeling, including the pins. For each pin u, require site[u].i and .j below UI and each of .lm,.rm intersecting LOW (mixed masks are allowed). Require at least 20 distinct surviving neighbors v with A[u][v]&LOW; the diagonal is zero. The five pins are a clique in the graph on these qualifying slots with edges when A[u][v]&LOW is nonzero. If greedy first-fit on all qualifying slots completes a proper coloring with at most four colors, reject. In the one-hot scheme (used+1)&~used, a bit ≥16 is merely inconclusive; never reject on using five colors. Fewer than five qualifying slots rejects. These tests only concern qi>0.

## Safe selector matching in sequence(shape), qi>0

Number the eight path positions 0 through 7. In the source seq[shape−1], path[h]=−1,−2,−3 denote actual L,U,R respectively; all other entries t≥0 refer to picked[t]. The marked internal position j=shape has path[j]=−2. Consider the five demand positions h in {1,…,6} other than j. For each surviving signed slot v not equal by index to any of the five picked path slots, define the actual-distance possibility mask to position k:
* path[k]=−1: site[v].lm; −2: 1<<site[v].i; −3: site[v].rm;
* path[k]=t≥0: A[v][picked[t]].
The radial graph excludes U,Y,L,R by construction; in particular L,R have unit rank to Y, whereas the graph uses .j<UI. Exclude used path indices, not an entire radial key whose opposite sign can represent a different site.

Allow v to serve h only if the masks to h−1 and h+1 both contain 1<<UI, and the mask to h permits some displacement rank d∈{1,…,9} satisfying the interval test below for some possible mate-span rank c in row[h−1][h+1] (intersect good or use the current exact chosen span c in spans()). Optionally also require each remaining path position to have a LOW option: an actual selector is an isolate, has precisely those two active unit supports by 2946 §1, and the other path vertices are all active. v.j<UI already includes compatibility with Y. Do not demand that a support mask equal its unit bit or a LOW mask be pure. For a simpler test allowing only the two support bits and the displacement range, ignore the extra non-support conditions safely.

The bipartite graph must have a matching of size at least four among these five positions; size five only if a cut or omission is independently known, or i=6 independently established. This follows from the at least b−1 distinct other selecting isolates in the true clique, none on the path and none Y. Each true assignment has all the indicated bits, and its actual span survives row filtering. A possible implementation is a 32-state Boolean subset DP, initially only mask zero reachable. Process each eligible slot once, in each step either keep the current mask or add one unmatched permitted demand bit to a previously reachable mask. Traverse old masks in descending integer order or use a fresh array, so no slot serves twice. Reject only when no reachable mask has sufficient popcount. If using masks before individual span choices, independent possible spans, displacement ranks and slots enlarge the feasible set; a successful matching need not correspond to a geometry. If recomputing in a spans() leaf, use that very leaf's tested six spans and reject the leaf only, not unexplored siblings.

Optional symmetry economy: for a failure-excluding chart one may choose a central selected pivot since at most one of positions 3,4 is unselected. Reverse as needed to shape 3. This is sufficient for existential coverage of a failure, not for excluding each arbitrarily rooted chart. Keep all three shapes if claiming an all-rooted exclusion. In particular never apply this reduction to qi=0 without another selection count.

## Outward displacement interval for a candidate span

In the 3194 scaled variables put D=D₀/q, M=1/q, C the candidate scaled true mate span. Then
Q=q′/q = √(D²−C²/4)−√(M²−C²/4) = (D²−M²)/(√(D²−C²/4)+√(M²−C²/4)).
The existing p interval computed from the marked span encloses D²−M², and DS encloses D². For rank c use V=bs[c].over(4), a=DS−V, f=bs[UI]−V. Negative upper endpoint of either radicand rules out this c, else let den=a.rt()+f.rt() (rt lower clamps negative to zero). With den.lo>0 the interval {dn(p.lo*S,den.hi),up(p.hi*S,den.lo)} encloses Q in length-grid units. If the denominator lower bound is not positive, skip this tightening; do not divide by zero or reject because the outward box is loose. An independent constant enclosure is [floor(866 S/1000),ceil(1155 S/1000)] since √3/2<Q<2/√3 from the common (σ,w) bound, with 4·866²<3·1000² and 3·1155²>4·1000². Intersect the two if desired. Check b[d].hit(Qinterval), not bs[d] against a length; using masks(Qinterval.sq(),TI) with the LOW and positive-rank masks also encloses. Furthermore c<xi, c=xi, c>xi require d<qi, d=qi, d>qi respectively by strict increase in span. All true edges survive even when closing other assignments requires conflicting rank choices. All scaled quantities stay well within signed 64-bit arithmetic for these formulas at M≤10.8.

## Six full turns

For each true retained span rank c, the full turn in radians is 2 asin(C/(2D)). Let z=min(S/2,max(0,dn(S*b[c].lo,2*D.hi))) using length bounds. A lower bound in S units is 2*z+floor(z³/(3*S²)) by the nonnegative arcsine series. With a signed 64-bit z and S, z³≤2^45. The inherited gamma is an outward lower bound for the same 2ψ wrap used in 2946 §2 and 3190 §2, since ρ²=(D−M)/D and 2ψ≥2.828ρ(1+ρ²/12). Add gamma once to this turn sum; do not also add debits for the same turns. Reject when strictly greater than up(22*S,7), including at a partial turn assignment because future terms are nonnegative. Count all six full turns, not subturns of omitted leaves. This holds with or without cuts.

## Literal read-only GitHub pins

Each entry names a commit and directory in blakestone-x/math under Erdos-132-convex-lattice, file theorem.md; also read 3194 verify.cpp.

2199 4df776da700270b0108db5d22b6b0566b7bccdf4 only-low-deficit-diameter-forests-2199
2946 2a082ee200de011904d69098308e9e36b9e30ad5 all-order-connected-selected-minimum-transfer-2946
2956 0a953cb285ab3647033e753c3e7b9f6d476abc9c connected-half-path-pin-threshold-2956
3054 2f183159a2c7598284c3d441f597c1f4474eee47 eleven-label-long-connected-path-3054
3103 410e8658dd1a345a186b3604a8040128b1267856 eleven-label-eight-path-obstruction-3103
3162 61e5f7e533238873670924465d281bde234b220f eleven-label-connected-all-retained-orders-3162
3183 a44022c73fd3ffd240feab0c5ee583863b66abed selected-eight-twelve-radial-quotas-3183
3185 162d2e61a3bfafa53eee13eb4e0fbe031f0a0827 selected-eight-twelve-high-scale-3185
3189 b6b1d48561126a81e32581e18f6f8fbc219e919d selected-eight-17-and-long-retained-3189
3190 9515d1b84b313efcd56e7f491539256ba01ba77e selected-eight-15-angular-atlas-3190
3191 c1ee4268fde7caed9cd197b1d7153c8adb6026f7 selected-eight-14-marked-turns-3191
3192 273d843e0c18a95e4f6db9ab5955dead7cc7123b order26-connected-monotone-transfer-3192
3193 cfd6497cf7dae9fb906f04532c96f8644662baf9 connected-eleven-order25-and26-3193
3194 4744fd44cfe3f0d00b843439ed2b039df4e3a297 disconnected-actual-selected-eight-orders25-and26-3194
3196 8108ce354ee00705b1e644ea3fadd38210dcce71 connected-ten-order25-and26-3196
