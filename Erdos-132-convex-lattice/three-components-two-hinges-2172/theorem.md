# Three diameter components including at least two three-edge paths

Let a finite set of n distinct planar points have exactly three nontrivial components of its **whole** diameter graph. Suppose two are paths on four vertices (hinges), and the third is another hinge or a star of any positive number of leaves. Allow arbitrary isolated sites and every order of the components and unit cuts.

**Theorem.** Two distinct realized distances each occur on at most n unordered pairs. More precisely, if the second and third largest lengths are both attained more than n times, the minimum occurs at most n−2 times.

We do not allow extra pendant leaves on a hinge. The proof transfers the local accounts used with [four or more components](../mixed-diameter-hinges-and-stars-2157/theorem.md), with different geometric and numerical gates. In particular we cannot treat the two terminal edges of a hinge as an induced matching.

## 1. Scale, pruning and references

Write D>1>d for the largest three lengths (the third exists by [2134 §1](../three-components-ordinary-matching-four-2134/theorem.md)), m for the minimum, μ for unordered multiplicity, and set

    σ=D−1,    p=D²−1,    δ=1−d²,    w=√(D²−1/4)−√3/2.

Assume μ(1),μ(d)>n. There is an ordinary matching of at least five diameters, so **δ<p** by 2134, which includes the high-deficit equality case. The diameter itself is rare by acyclicity.

Use the following local proofs, **not their final theorems on a smaller configuration**:

* [L: the adjacent hinge account](../adjacent-diameter-hinge-account-2146/theorem.md), [F: the mixed account](../mixed-fork-hinge-account-2154/theorem.md);
* [T: the comparison tilt](../two-separated-hinges-small-minimum-2130/theorem.md), [R: the radial bracket](../two-separated-diameter-hinges-rare-distance-2133/theorem.md), [W: shared turns](../adjacent-hinges-shared-turn-test-2144/theorem.md).

At a star prune all but its two extreme leaves if there are at least three leaves. Write u for the number deleted, z=2 or 3 for the number of hinges and f=0 or 1 for the number of two-edge paths (forks) after pruning. A single edge is called regular. By [2156 §1](../short-sibling-pruning-credit-2156/theorem.md) no unit pair and at most 2u original d-pairs are lost, in fact at most two. The deleted leaves never separated any cut endpoints: every inactive unit pair (cut) crosses every diameter, so all leaves of one star are on the same side of its line. The three components persist and d is still attained since μ(d)>n. No new length is created. We will also use this same reduction with some non-unit isolates removed, checking d again.

At a hinge P–U–Q–V use the frame of T §1:

    Q=(0,0), U=(D,0), P=D(1−cos α,sin α), V=D(cos β,sin β),
    x=PQ=2D sin(α/2), y=UV=2D sin(β/2),
    PV²=D²−2xy cos((α+β)/2).

Here pair names can denote distances; α,β are in (0,π/3). In a projective half-turn the three ordinary jumps between components contribute at least 2√p/D each, and each hinge's two internal turns sum to at least √(2p)/D. Indeed consecutive diameter directions advance in strict polygon order, exchanging heads at a jump of turn ω gives 2D cos(ω/2)≤2, and xy≥p/2 at the hinge. This is T §1's direction count, with any remaining internal turn nonnegative. Therefore

    (6+2√2)√p/D ≤ π,
    D<1.0709, p<.147, d>.923, D<√2 d,                          (1)
    w²+√3 w=p,  1.13σ<w<2σ/√3,  w<.082.

The numerical bounds follow by monotonicity and substitution, using d²>1−p. In particular the geometric bounds D<1.084, p<.172, d>.909 used by L and F apply.

## 2. The local rank account with three components

On a pruned configuration of size N, retaining the three ranks and with μ_N(1)>N, we use

    μ_N(1)+μ_N(d) ≤ 2N+z−ℓ−k.                              (2)

Here ℓ≥0 counts the cut-component excess, defined below; k counts hinges satisfying a saving test of L §5, once per hinge. One may forgo savings. We give the transfer details, in particular which vertices can be kept together, since a transversal of just three edges would not on its own supply the earlier geometry.

**Active geometry.** The diameter endpoints are the active sites. The six nonempty cyclic blocks are opposite in pairs three apart; a hinge contributes the blocks P,Q and U,V. In a fork the leaf pair opposes its pivot. By the separation and short-chord arguments of 2134 §1 (the first two bullets, independent of high deficit), on the actual polygon all sides and all within-row chords are strictly below d, and two-step chords are at most d. Indeed in either direction between ends of a diameter or active unit there are at least two intervening vertices: the only possible units are the two ordinary legs per jump or the hinge diagonal PV, and any three consecutive blocks contain a hinge row of size two. For the strict within-row scan the other two components intervene before the opposite mate block. These arguments apply also after the pruning; there are still at least two hinges.

For a local comparison keep a given component and the facing edge in **each** of the two different neighboring components. No two choices conflict. All four cross distances between the two chosen neighbor edges are at most d. In fact at least one neighbor is a hinge, and any candidate unit between these two neighbors would have to use the other terminal edge of that hinge, at the third jump. Its endpoints are disjoint from the chosen edge. Between the fixed component and either neighbor only the legs on that particular jump can be unit. In particular, with the spelling

    … T P Q R … T′ U V R′ … ,    TT′=RR′=D,

we have x,y<d, TQ,PR,T′Q,UR,TV,PR′≤d, QR′,VR≤1 and UR′≤d. At a regular component both neighboring edges can be retained simultaneously with all four mutual cross bounds ≤d; these are the six active labels for the two-sided comparisons. In these comparisons d is only an upper bound for original subunit lengths. One need not attain it in the local restriction, nor infer that the restriction has four components.

**Arcs, scan and ledger.** Use L §§1–2 and F §§1–2 on the pruned set. For clarity, the arc argument in [2094 §1](../low-deficit-diameter-single-hinge-2094/theorem.md) checks a seam J=J(P,Q) against the fourth hinge site by VJ<UV, and against all other components by their unit bounds to P,Q,U. The same check works at the reflected seam J′=J(U,V); a fork needs only the latter kind of bound to its other components, and a regular site uses its radial step. These strict witnesses give positive ordered arcs with just the two named supports at each transition. The locality tests there use the facing diameters, sides and two-step bounds just checked, the common mate of a seam, and the two supports of an inserted exterior junction. Thus at an ordinary junction any tie to another ordinary site needs a support at the opposite gap; at a seam it needs the pivot. Two open-arc singles can tie only across mate lists or a jump leg. Keeping two adjacent supports preserves their junction. The clipping of a pivot arc by a hinge's extra leaf is below its bisector, not on the outer wing. At a fork [2064, geometry §§1–2](../low-deficit-single-fan-diameter-2064/geometry.md) uses the two leaves, pivot and the same facing inequalities, including the strict central bisector test. These are tests on the original sites of the account, not an assertion that a mark persists under restriction.

In the polygon of active sites and participating cut sites, a cut cannot split any block and belongs to just one opposed pair of ordinary gaps. At a fixed ordinary jump the internal comparison uses just the closed lists between its two facing edges. Any two components meet at only one jump; even a pair of active bounds cannot be internal on two different jumps. The slot scan of L §2 uses D²<1+d², unit visibility and the first subunit rule at both ends. Outside strip internals the table is still XY (diagonal), XZ (leaf seam), XYZ (inward only), ZZ (regular two-slot rule), up to reversal and row exchange: in the row-step notation of L, hinges insert two unlike single steps and forks one, with no longer run. The two-way displacement is at most (2,2); a (2,2) external passage must pass active vertices, not an intervening cut step. No further passage is introduced at the seam of the word: the word is cyclic with the row exchange and there are at least ten active vertices. Both inward assignments cannot use one such passage, as XYZ has only one inward charge. Ordinary-to-polygon uses are on the immediate flank. This is the same scan as F §2, with no intermediate leaves.

Use the symbols of F: o occupied jumps; c participating cut sites; ℓ the sum over occupied jumps of the number of cut components on their participating sites less one per jump; a₀ missing outer unit arms out of four per occupied jump; g,e vacancies with one and zero unit legs. Off the polygon there are s singles, j ordinary junctions, ε seams, and i pins (sites without a diameter or unit partner). Write v,χ for hinge diagonals at one and d. The internal staircase, unit legs and active supports give

    N       = 6+f+2z+c+s+j+ε+i,
    μ_N(1)  = 6+c+o−ℓ−g−2e−a₀+s+2j+2ε+v.                  (3)

**Charges and transfers.** At a pin mark the intermediate d-contacts. There is **no active mark** by [2169](../no-active-third-distance-mark-2169/theorem.md), since (1) holds for these actual sets with three nontrivial components. This replaces in particular the matching barrier at a regular component. The pin and strip tests in L §3 use the span ≤π/2 and the two facing diameters for reciprocal nesting, simultaneous cut-step losses and saturated-strip half payments. A reciprocal crosses all disjoint longer edges; the opposed arms it uses still belong to one jump. Cut endpoints cannot be marked and seams are not tight. The occupied and vacant wing tests for marked singles and junctions in [2064 §2](../low-deficit-single-fan-diameter-2064/theorem.md) use actual support witnesses, opposite side and d-lens inequalities, not a third unrelated edge. Thus the strip, pin and vacancy part uses c−o+a₀+2i+g+2e, with requests and strict-arm credits routed as there.

The only interface types here are hinge–hinge, hinge–fork and hinge–regular. On a hinge–hinge jump use the parallel and opposed rows of L §2. On a hinge–fork jump remove the far leaf of the neighboring hinge as in F §2; no gap is inserted next to the facing supports. The mark tables of L §3 and F §3 assign a marked ordinary junction just once, at a pivot when available and otherwise with unique mates at both leaves. Opposite junction marks are exclusive; competing special requests go to the nonowner. A demand uses a marked sending single with unique-mate support. The two-demand tests of L §4 and F §3 either exclude the two senders or free two distinct vacancy units. For a pivot receipt the other mate of that pivot sees the sending single within d because it is not its support. This includes the case that the other mate has an extra diameter. The comparison needs this distance, not uniqueness of the pivot mate. The two panels at a component are disjoint on the pivot wings.

If there is a regular component, both neighbors are hinges. Assign every incident junction mark to the hinge as in [2122 §2](../sharp-separated-diameter-hinges-2122/theorem.md). The regular account of 2064 §3 uses both neighboring edges simultaneously, with the full active-mark check replaced above. Its occupied, mixed and two-vacancy comparisons need only the local six labels, their two-sided subunit bounds, and the selected positions (including cuts); virtual positions are compared only to those retained lists and bounds. A single mark at that component has a unique-mate support. In the two-receipt case the signs on a common arc are opposite, so the two receiving singles are distinct; the three-tie exclusion there uses these same two local comparisons. No regular-to-regular routing or extra regular junction mark is needed.

Finally the center and saving tests of L §5 apply panel by panel. In particular on the right a before-radial inward Q-single C with PC=d saves one when the center fits and CY<d for each V-position Y and the next polygon site N₀ after Q if VN₀=1. These comparisons use PY≤d by the scan or support order and the ordered rays VP,VQ,VJ′,VY. The facing fork case is exactly F §4. A saving restoring an overrun is never counted again. Two such savings across the same jump use distinct singles, slots and panel allowances. Thus, adding the regular, fork, two-panel hinge, central and separate diagonal allowances of F §4, we obtain

    μ_N(d) ≤ c−o+a₀+2i+g+2e+2(3−f−z)+4f+4z+3z−v−χ+s+χ−k,

which with (3) proves (2).

Apply (2) at N=n−u. Since at most 2u original d-pairs were lost, we get

    k+ℓ ≤ z−2.                                             (4)

At least two hinges must fail to save. We next prove that this forces the original minimum onto the short, strict scale.

## 3. Amended tilt estimates when m>w

Suppose m>w. Even after pruning every separation exceeds w. No actual seam exists (its common mate would be within w by [2106 §1](../minimum-distance-rarity-supported-forests-2106/theorem.md)). At a nonsaving hinge the center test of L §5 now requires PV=1 or d, both inward slots used and no central singles: no inner tie can pay the last unit without a seam or singles. Orient the hinge with x≤y. An inward position C has

    QC=1, PC=d, C=(cos θ,sin θ),    θ>β/2,    θ+α/2<π/2.

This includes the passing case with PV=1 and θ>β. Equality θ=β gives VC=σ, impossible. As in T §2 use

    γ=asin(1/(2D)),      sin t*=w/(2D),    D−cos t*=w cos γ.

For a before-radial position θ<β, C is a single, and a=β−θ satisfies t*<a<β/2≤γ by VC>w. On the unit circle at V use the reference Y* on the C side of VQ, QY*=w, with angles QVY*=t* and VQY*=γ. This is only a comparison point.

**PV=d.** Here x²(1−x²/2)≤p by increasing y cos((α+β)/2) at fixed x and the diagonal identity. Thus x<.4 by (1). Put A=θ+α/2, B=β+α/2. Directly as in T §2,

    sin B−sin A = σ(D+1−x²−δ)/(2Dx)>0,

so θ<β. We need a sharper estimate than the crude bound sin B−sin A≤a. In fact

    sin B−sin A ≤ a cos((A+B)/2),   B ≥ 1.5x/1.071,
    sin A = (x²+δ)/(2x) ≥ 1.5x−x³/2−.147/(2x).

For the last inequality use δ=2xy cos((α+β)/2)−p with y≥x as above. The lower bound increases up to .4. On intervals [l,u₀] below, lower-bound (A+B)/2 by the half-sum of these two bounds at l (use zero on the first interval). Denote this bound by v₀. Upper-bound cos by 1−v₀²/2+v₀⁴/24. In the numerator use D+1−δ≥D+2−D²>2.071−.1471. This gives

    [l,u₀]      [0,.36]    [.36,.38]    [.38,.39]    [.39,.4]
    a/σ above     2.32        2.38         2.34         2.29

By contrast F₀(D)=γ−acos√(D²−1/4) is below 2.26σ. It vanishes at one and its derivative

    D/[√(D²−1/4)√(5/4−D²)] − 1/[2D√(D²−1/4)]

increases up to 1.071 (the first term has positive logarithmic derivative, the negative second term increases). Use its secant: at 1.071 the first angle is <.486 and the subtracted angle >.326. Hence cos(γ−a)>√(D²−1/4)=(p+w²)/(2w), proving CY*²<1−p<d².

**PV=1.** Treat either side that is before radial, not requiring x≤y. T §2 (4) gives δ<2σ−σ² using x>σ. At a=t* the reference distance would be 2 cos t*−D>0, decreasing as a increases to γ. Hence CY*<2−D<d.

**From the reference to all Y.** As in T §3 write ρ=VC and t_C=∠QVC. For the panel targets of §2 we have VY=1, QY≥m>w, so ∠QVY>t*. Up to t_C the comparison CY≤CY* works. For PV=d, cos ∠PVY≥1/(2d)>ρ/(2d)=cos ∠PVC, so this suffices. For PV=1 the same ray order follows for ρ>δ by (1−ρ)(ρ−δ)>0. Otherwise w<ρ≤δ, t_C≥γ since ρ≤δ<p<√p. In the reversed order ∠CVY≤A₁−γ with A₁=acos((1+δ)/2). It suffices that

    2w cos(A₁−γ)>δ+w²,

since ρ≤δ<.147<cos(A₁−γ). The difference decreases in δ up to b₀=2σ−σ²<.14, by the derivative in T §3. At b₀ multiply by 2D; as in T (6) the difference then is

    4Dσ²−(1+σ²)(p+w²)+w√(3−2b₀−b₀²)
    ≥ 4Dσ²−2w²−σ²(p+w²)−(p−w²)(b₀+b₀²)/3 > .53σ³.

Indeed the radical is at least √3(1−b₀/3−b₀²/3) by squaring on [0,.14]. We used w²<(4/3)σ²−.35σ³ from √3w=p−w²<2σ−.27σ², also p+w²<2.17σ, p−w²<2σ, b₀+b₀²≤2σ+3σ².

Thus every tested Y has CY<d. By the panel saving of §2 the only nonsavers have PV=1 and **both** uses strictly past radial.

## 4. Two past-radial hinges are impossible

Again choose x≤y. At the other inward position Z=(D−cos φ,sin φ) we have UZ=1,VZ=d, PZ>w and α<φ<π/2−β/2. Put t=φ−α>t*, s₀=α+β/2. The identities T (7) yield

    2Dy sin s₀=p+y²,   δ=2y sin(s₀+t)−y²,
    sin(s₀+t*)<sin(s₀+t)≤D sin s₀.

It follows that s₀>γ and y²−y+p>0. Since y≥√(p/2) and the quadratic at √(p/2) is 1.5p−√(p/2)<0, substitution at .82 gives y>.82. In particular

    α+β>γ+β/2>1.82/(2·1.071)>.849.

Two nonsavers and the three jumps now force 1.698+6√p/D<π, giving **D<1.032, p<.066**. This restores the local estimates of T §5 at both hinges: y>.896, α+β>7/8, δ>1.8σ and d²−y²<2.54σ. Each charges the ordinary turn ω on the large side by ω>π/4: QR′,VR≤1 give the two projections in T §5, and UR′≤d holds on the actual polygon. If these jumps are distinct their total with the two internal pairs exceeds π.

If the jump is common, use W §§1–3 with **two**, not three, other ordinary turns. Since 1−y<p/y<1.2p, the arcsine estimate of W gives α+β>π/3−1.3p at each hinge. Thus the replacement for W (3) is

    π/4<ω<π/3−4√p/D+2.6p<π/3−3.2√p,   p<.0067.

Rotate so Q=(0,0), V=(D,0), U=(D cos β,−D sin β), and set R′−V=(−A,B), R′−R=D(cos ω,sin ω), l=VR′. Then A=l sin θ, B=l cos θ with 0<θ<ω by the two projections in W §2. Its identity

    UR′²−y²=l²−(y²/D)A+2D B sin β

exceeds l² by cot θ>1/√3>tan(β/2); hence l²<2.54σ<2.54·.00335 and l<.094. If these are different rows we get 2D sin(ω/2)≤VR′+QR<.188, impossible. On the same row the two gap vectors are reversals and the two angles θ sum to ω, by W §2's projections. At one end

    θ≤ω/2<π/6−1.6√p,   cot θ>√3+6.4√p.

W §3 through (6) still gives d²−y²<(2+9p)σ on p<.0067. In detail sin t*>(σ/√3)(1−p/12)(1−p/2), t*<.35p, cos(s₀+t*)>√3/2−.5p, hence δ>(2−4p)σ by integration up to t*. Use 1/y<1+1.4p in d²−y²<p(1+1/y)−δ. But the displayed identity with A≥p/(2D)>σ(1−p) and 2D sin β>y√3 now gives

    UR′²−y² > σ(1−p)[(1−1.2p)√3(√3+6.4√p)−1]
             > σ(2−5.6p+10√p) > (2+9p)σ,

contrary to UR′≤d. This proves **m≤w**, including when the third component has a fork turn.

## 5. The strict test on the original minimum

Suppose δ/m+m≤√3. Then δ≤√3m−m²≤p−2w². With x≤y and X(θ)=(cos θ,sin θ) the radial bracket R §2 gives on [0,β]

    1−X(θ)J′² ≥ (p−σw²)/D > p−2w² ≥ δ,

using w>σ. In particular JJ′<d at the geometric endpoints, so monotonicity rules out an inner tie. This again forces PV∈{1,d}, both slots used and no central singles at any nonsaver, allowing actual seams. Take C as in §3. For PV=d the sine comparison already forces θ<β. For PV=1 assume θ≥β. As in R §3, with B=β+α/2,

    x²<p,    δ≥σ(D+1−x²)/D,   x²≥2Dw²/σ−p>.482σ.

Thus x<.384, and since x(1−x) increases up to .5,

    x(1−x)>√(.482σ)−.482σ>2.071σ>p.

Here .482>(2.071+.482)²·.071. It follows that sin B=(p+x²)/(2Dx)<1/(2D), so B<γ. As in R §3, sin(B+t*)>D sin B≥sin(θ+α/2) gives θ−β<t*, VC<w and ∠QVC≤γ. Also ∠QVP<π/6 since it is acute with sine ≤x/D. Both rays on the same closed side of VQ force ∠PVC<π/6. This contradicts

    cos ∠PVC=(ρ²+δ)/(2ρ)≤√3/2,

since ρ=VC≥m and δ≤√3ρ−ρ² on [m,1] by concavity and δ<.147. This includes θ=β. Consequently θ<β and C is a before-radial single.

For every tested Y up to the ray VC, CY≤CJ′<d by the bracket; this always applies for PV=d by the cosine test of §3. Beyond that ray for PV=1 the last displayed cosine bound and cos ∠PVY≥(1+δ)/2>1/2 give ∠CVY<π/6≤∠PVC, so CY<CP=d as well. This is R §4's strict comparison and uses only the lower bound m on surviving separations. By L §5 each hinge saves, impossible by (4). On the **original** set, therefore,

    m≤w<.082,                   δ/m+m>√3.                 (5)

## 6. Removal budget and the minimum count

Use the original classes A of active sites, B of other sites having a unit partner anywhere, I of all remaining sites. Write a,b,i for the sizes. In I distinguish original d-degrees zero, one and at least two, with counts i₀,i₁,i₂. Let J_B count sites of B with at least two unit partners anywhere. Star pruning leaves B,I and all unit incidences unchanged.

From (3) at N=n−u we get

    J_B≥i+f+z+u+1.                                          (6)

Indeed μ_N(1)≥N+u+1 gives j+ε≥i+f+2z+u+1−v−o+ℓ+g+2e+a₀. In addition at least 2o−a₀ cut endpoints have a unit partner among the active bounds (one per list retaining an arm), and v≤z. This uses distinct sites off and on the cut polygon.

Prune the same leaves and **also** delete the original i₀+i₁ sites with d-degree at most one in I. No unit pair is lost; at most 2u+i₁ original d-pairs are lost. At least one d-pair remains, since the actual pruning loss alone was at most two, and n−i₁≥10. Thus (2) applies at the same literal ranks; its marks and savings are computed anew. Forgo k and ℓ. We obtain

    2n+2−2u−i₁ ≤ 2(n−u−i₀−i₁)+z,
    2i₀+i₁ ≤ z−2 ≤ 1.                                    (7)

In particular i₀=0. The following counts of minimum pairs all refer to the undeleted set.

* By [2106 §1](../minimum-distance-rarity-supported-forests-2106/theorem.md), its no-common-mate and three-edge-path tests give separation >w for all nonsiblings in A. A hinge has no sibling leaves. At the possible star only consecutive leaves in its short arc can be at m, giving at most u+1 pairs. Every inactive minimum neighbor of an active site is unit from all its mates since D−d>m by (5) and σ/w>√3/2. There is at most one per active site by the cosine (p+m²)/(2Dm)≥√(1−1/(4D²))>√3/2. All pairs touching A thus cost at most a+u+1.
* Pairs inside B cost at most b−J_B. Here is the local comparison of [2150 §3](../sibling-minimum-overload-payment-2150/theorem.md). Incomparable unit-support sets would separate two supports by at least δ/m>√3−m>D by projection on the minimum edge. For strict containment a common and an exclusive support P,T would have PT²≥1−√3m/2>d² by the angle bounds π/6 and acos(m/2) at the end with both supports. Thus PT≥1. Their two unit disks and that of this end intersect in a set of diameter at most one by [2120 §1](../sqrt-three-mixed-minimum-edge-threshold-2120/theorem.md). The end is inactive and P,T meet at most two components, so a diameter from the third contradicts this. Equal multisupport sets are impossible by the unit-circle intersection separation √(4−D²)>D. Only coincident single-support lists remain, with degree at most two on each circle.
* For B–I pairs use [2120 §2](../sqrt-three-mixed-minimum-edge-threshold-2120/theorem.md), explicitly valid at three components under (5): every d-partner of the I end is a unit support of the B end. For one such partner the two circles at radii m and one give at most two choices. For two such partners the two unit circles allow at most one by intersection separation. This costs at most 2i₁+i₂.
* Inside I every site has a d-witness by (7), covering I with a disk of radius d. The supported layer proof of 2106 §2 applies since m<d/5 and d²+(d−m)²+d(d−m)>2d²≥D². This costs at most i.

Adding and using (6)–(7),

    μ(m) ≤ n+u+1−J_B+2i₁+i₂ ≤ n+i₁−z−f ≤ n−2.

No ownership of minimum edges is transferred from a pruned set. The minimum is strictly below d by (1),(5); together with the diameter this proves the claim. The proof is analytic. The accompanying [rational guards](verify.py) check the numerical changes only; run `python3 -IB verify.py` and compare with [replay](replay.txt).
