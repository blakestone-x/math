# Independent internal referee receipt: neighboring hinges and one shared turn

**PASS**, theorem.md SHA256 f8dc86d5b5614453be00291a8c574a3629ec94d331021342c1c1f9a81b382b02.
Scope: h≥4 nontrivial components all P₂ or P₄, arbitrary isolates and hinge adjacencies, δ≤p. The prohibited event is that both ends of a single shared jump have the stated oriented PV=1, y≥x and left-side Z hypotheses. This is not a count or a two-rare-length theorem.

## Locality and angular scales
I checked the orientation directly against 2094 §1 (d3c781cd…) and 2130 §§1,5 (eda9b6f4…). A diameter disjoint from the hinge crosses all three of its diameter edges, so cannot split either two-site row. The lifted order allows retention of the facing diameter RR′ of the second hinge for the scan at either end. The first nonmate after the block bounds all later distances strictly from above; at R′ the target U follows V in the scan, so UR′≤d even when R′ has another mate in the original set. These comparisons keep the actual thresholds; no restriction needs to realize unit or d. Since both contact lists advance with the oriented supporting normal, the two internal turns per hinge and the h ordinary turns are disjoint even for adjacent hinges. The rough bounds D<1.045 and p<.093 follow from the full half-turn.

The single Z in the statement provides exactly the left-slot geometry required for the 2130 §5 estimate: t>t* follows from PZ>w, and sin(s+t)≤D sin s from δ≤p. Strictness from t>t* gives s>γ, whence y²−y+p>0 and y≥√(p/2)>2p. In particular y>.896, 1−y<1.2p. Direct quadratic and trigonometric bounds give δ>1.8σ and d²−y²<2.54σ. The arcsine Lipschitz bound on [0,1/2] loses at most (2σ+1−y)/(√3 D)<1.3p from π/3 per internal pair. Subtracting both pairs and h−1 remaining ordinary turns leaves ω<π/3−4.8√p, counting the shared turn once.

## Cartesian comparison and the two row cases
Use Q=0, V=(D,0), U=(D cos β,−D sin β). With e=(cos ω,sin ω), write R′−V=g=(−A,B), R=R′−De. Active order gives B>0. The two cross-leg inequalities are exactly A≥(p+|g|²)/(2D) and g·e≥(p+|g|²)/(2D). Thus for A=l sin θ, B=l cos θ the second projection is l sin(ω−θ), so 0<θ<ω. Subtracting the squared lengths UR′ and UV gives l²−(y²/D)A+2DB sin β. If ω≤π/4 this exceeds 2.65σ by the two projections, incompatible with the rough estimate. Hence ω>π/4, giving p<(π/57.6)²<.003. Moreover cot θ>1/√3>tan(β/2), so the increase is strictly greater than l² and l<.062.

There are exactly two facing endpoints to choose as the second V. If it is R, the local short gap from that end is QR, so both gaps are <.062. But |(R′−R)−(V−Q)|=2D sin(ω/2)>.124. If it is R′, the second ordered frame must have Q=R and the outgoing local displacement −g. The new A is therefore g·e, unchanged by any orthogonal change of coordinates. Both angular parameters lie in (0,π/3), so the sine equality gives θ₂=ω−θ₁, not its supplement. At one end θ≤ω/2 and integration of csc² on the interval up to π/6 yields cot θ>√3+9.6√p.

## Final strict inequality
For p<.003 one has w>(2σ−σ²/3)/√3 from w²+√3w=p, and therefore t*>(σ/√3)(1−p/12)(1−p/2) while t*<.35p. Since cos s>√(3−p)/2, the loss in cos(s+t*) relative to √3/2 is less than (.15+.35)p. Integrating only to t* gives δ>(2−4p)σ using the product bound with coefficient sum 1.2+1/12+1/2+1/√3<4. Thus d²−y²<(2+7.8p+.7p²)σ<(2+9p)σ. Conversely in the selected frame A>σ(1−p) and 2D sin β>√3(1−1.2p). Even omitting the nonnegative l², the lower coefficient in the increase is at least 2−5.6p+3.6p² plus a term strictly greater than 16√p. This exceeds 2+9p, a contradiction to UR′≤d. There is no limiting-equality escape at δ=p or y=x.

The independent standard-library diagnostic verifies numerical margins with rational upper/lower bounds and checks 4,788 exact Cartesian two-frame local projections (not purported full configurations). The proof does not depend on the finite sample.

Signed by a nonauthor internal referee, 2026-12-13.
