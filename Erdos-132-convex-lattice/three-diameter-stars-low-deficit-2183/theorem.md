# Three arbitrary diameter stars: the low-deficit account

Suppose the **whole** diameter graph of n distinct planar sites consists of three nontrivial stars and arbitrary isolates. A single edge counts as a star; the three stars need not have equal orders. Normalize the largest three distinct distances as D>1>d, set p=D²−1, δ=1−d², and let μ count unordered pairs. Put

    b₀ = Σ max(t−3,0)

over the three numbers t of leaves. A cut is a unit pair of inactive sites (sites without a diameter mate). At each occupied jump of §1 count the connected components of the cuts on their own endpoints minus one. Sum these numbers to get ℓ, zero if there are no cuts.

**Low-deficit theorem.** Suppose at least one star has two or more leaves and δ<p. If μ(1)>n then μ(d)≤n. In fact, provided d remains present after pruning in §1,

    μ(1)+μ(d) ≤ 2n−ℓ−2b₀.                                    (1)

**All-deficit corollary.** For three arbitrary stars there are two distinct distances each occurring at most n times. For three edges use [2072](../pure-diameter-matchings-all-orders-2072/theorem.md); for δ≥p, including equality, use [2155](../high-deficit-three-diameter-stars-2155/theorem.md). In the low-deficit theorem the diameter is rare by acyclicity. The other regimes need not have the precise witnesses or sum of (1).

The proof transfers local accounts, not their global four-component statements. The difficulties specific to three components are unit two-step chords, the interaction across the third jump and the wider numerical range. We include the replacements explicitly. All decimal bounds are rational.

## 1. Reduction and geometry

Use [2156 §1](../short-sibling-pruning-credit-2156/theorem.md) at each star with t≥3 leaves: keep the two extremes of its short arc and prune the rest. With u sites pruned at q stars, b₀=u−q. No unit is lost; at most 2q≤6 original d-pairs are lost. If d does not survive, μ(d)≤6≤n. Otherwise denote retained counts by μ₀ and size by N=n−u. We retain the actual three ranks. Each star therefore retains the same two extreme spokes when it had at least two. A retained two-edge component is called a fork; let f≥1 count forks. Each single edge is called regular.

We will use these references:

* [A, the split account](../low-deficit-single-fan-diameter-2064/theorem.md), and [G, its geometry](../low-deficit-single-fan-diameter-2064/geometry.md);
* [P, separated forks](../low-deficit-separated-diameter-forks-2076/theorem.md), [B, adjacent forks](../low-deficit-adjacent-diameter-forks-2083/theorem.md);
* [L, isolated empty jumps](../low-deficit-no-adjacent-empty-jumps-2029/theorem.md), [E, adjacent empties](../low-deficit-no-cut-matching-2035/theorem.md);
* [O, occupied strips](../pure-matching-all-cut-pairs-2040/theorem.md), [M, all arms](../low-deficit-all-cut-arms-2051/theorem.md), [C, radial strip](../near-high-deficit-matching-cut-bridge-2055/theorem.md).

As in [2086, reduction](../diameter-star-forests-all-deficits-2086/theorem.md), disjoint diameters cross, and the active sites (diameter endpoints) in strict polygon order consist of six cyclic blocks, three pairs of opposite blocks. At a fork the leaf pair P,Q opposes its pivot U. The gap PQ is a seam. Each of the three ordinary jumps has two opposite gaps between different components, bounded by two facing diameters; the cross lengths across the two rows, other than those diameters, are called legs. A cut crosses all diameters and cannot split a seam, so it occupies just one ordinary jump. Pruning does not change the classification of any surviving site or the cut partition.

A side of the active polygon is subunit by the strict angular scan of [1899](../exposed-targets-pinned-distance-degree-1899/theorem.md) on the active polygon at scale D: on the six-block order, a leg skips at least one block, and the only possible active units are legs by scanning from a diameter mate to the first nonmate. Two leaves are strictly within one by the half-lens comparison of 2156. In particular a subunit length exists also before pruning. The same side bound ≤d holds on the augmented polygon of actives and cut endpoints; see [2155, filters §1](../high-deficit-three-diameter-stars-2155/filters.md), whose side and immediate-flank arguments use only the order, exposure, actual unit contacts and D²<1+d², not the high-deficit exclusions of junctions or saturation. More explicitly the polygon unit candidates are the vacant legs, the cut staircase and its outer arms; each has an intervening vertex on both sides. At every active site, taking the last mate before the other two components and scanning back to a sibling shows that the sibling chord is strictly below d: at least two other sites intervene before the sibling. For sides between components and **two-step chords** we use only the bounds ≤d and ≤1 respectively. In particular a two-step chord can be unit. A diameter has two complete intervening blocks on either side.

In a projective half-turn of the diameter directions, each of the three ordinary turns ω satisfies

    2D cos(ω/2) ≤ sum of its legs,

by exchanging heads and taking norms of the vector sum. The directed order follows by the supporting normals of the polygon. There is also the positive turn 2 asin(PQ/(2D)) for each fork. Thus

    1<D<2/√3<1.155,   0<δ<p<1/3,   d²>2/3,
    D<√2 d,   D²<1+d²,   d²>p.                               (2)

These give the active-mark exclusion of [2169](../no-active-third-distance-mark-2169/theorem.md) on this actual set with three nontrivial components. No mark barrier for a matching of four will be needed. An ordinary jump is called O if occupied and otherwise F,S,E according as two, one, zero legs are unit. Both legs of an occupied jump are subunit, by the cut order. A **missing** leg means simply a leg ≤d, whether or not its jump is occupied.

## 2. What can still be retained locally

Use K, the intersection of the active unit disks; C_T denotes its arc with center T. The seam at P,Q in G §1 has the common mate U. Its junction J is strictly nearer than U is to every unrelated center and every point of K. At a regular site take the radial unit step toward the mate, at U toward either mate: the remaining mate is at squared distance σ²+PQ²/D<1 from the step, where σ=D−1. Thus all support arcs are positive and ordered, with no triple junction, and consecutive supports retain their junction in restrictions. The visibility witnesses work also against all virtual junctions. These are the G §1 comparisons with the bound (2).

**Junction locality.** For an ordinary gap ab with opposite gap gh and virtual junction W, an actual inactive support-arc position X lacking both g,h as supports satisfies XW<d. We explain the two-step change to G §1 (compare also [2056 §2](../three-diameter-edges-no-cuts-2056/theorem.md)). With W inside the active hull, W belongs to conv{a,b,g,h} by the same two strict diagonal crossings as there. When deleting the one or two supports of X, the removed cap at any deleted support among a,b is in the convex hull of vertices at most **two steps** from it. Each such vertex is within **one**, enough: W is not itself active, so a nontrivial convex combination is strictly inside this unit disk and could not be W. Thus W remains in the hull of active sites within d of X. Strict convexity gives the result. With W outside the active hull, the supporting crossings force insertion across gh. The exterior-side comparisons of G §1 use only active sides ≤d, the common witness for a seam and the ordinary paired witnesses with cross distances ≤1. The two new sides use the crossed witnesses a,b, and visibility remains valid. The same acute far-chain scan from X then passes a g or h within d before W if XW≥d, impossible. At a seam use XJ<XU if X lacks U as support.

Consequently two ordinary singles, each with one active support and no cut, can tie at d only between mates or across a leg: apply the endpoint test of G §1 in both directions. In the latter case the facing blocks are prescribed; two different components meet at just one jump. A junction needs support at its opposite gap and a seam needs the pivot. In G §2's local arc order

    … T P Q R … T′ U V … ,   TT′=PU=QU=RV=D,

the other pivot endpoint J(U,V) has opposite gap QR, disjoint from P,T. At the polygon predecessor L₀ of U, L₀U≤d, L₀P≤1 and L₀Q≤d by the scan past P or by cut order. This supplies the G §2 bisector comparisons. The two neighbors are different even when all three components are forks; the facing diameters at either neighbor can be retained simultaneously for a comparison at a fixed component. At a fork the two parallel or opposed boundary forms are exactly B §§1–3, and the halves at U do not use the same positions. At a regular edge both support arcs and all four incident junctions are unchanged. We neither change the status of an actual site nor require that a smaller set realize d.

**Slots.** A slot from an active site to an immediate polygon neighbor accounts for a d-pair from that neighbor to a unit contact of the active site. It has capacity one. The scan in A §2 and B §2 applies with (2): at a polygon pin or an ordinary supported pin, d requires the first subunit on its side, by the unit witnesses and the exterior comparison on a common-mate side or on a side with the two facing witnesses. At the seam a passing pair L₀Q=d needs L₀P=1 and uses P→Q. There is no further passage there, since L₀Q≤d; the reflected exception uses the other leaf. At two neighboring forks a common leg can supply both passages but they use the two distinct leaf slots. The other noninternal polygon charges use the regular two-slot rule: the two flanking unit steps reverse across the intervening regular diameter. These are precisely B §2's two forms; three jumps still have no shared pair of distinct bounding components. In particular an active side which itself is d is not discarded. On a regular local order P,T,Q,P′,U,V with mates PP′,TU,QV the next chords P′Q,VP use that rule when present and not internal. Here and below names denote the facing endpoints; elsewhere in the polygon further leaves can occur.

## 3. Regular comparison across the third jump

At TU use the local order of §2 and write X₁=J(P,T), X₀=J(T,Q), Z₁=J(P′,U), Z₀=J(U,V). A comparison of both incident vacant jumps cannot assume PQ,P′V≤d: these lengths can equal one. However TP,TQ,UP′,UV≤d and PQ,P′V≤1. The following are the replacements for the regular rows used in A §3. They include reflection and exchange of mates.

* For [1946's mixed control](../two-adjacent-single-leg-gaps-1946/theorem.md), X₁Q=d still excludes a populated opposite ordinary arc. At U, UX₁ must go beyond UQ. When UQ=1 the cosine comparison uses only PQ≤1. For q=UQ≤d, if the tilt of UX₁ (length w) toward Q did not exceed that of UQ, the two rays would differ by at least π/3 as d≥max(q,w). Then TQ²−X₁Q²>(D−w)(D+w−q)>0 as in 1946, impossible. For the full-flank estimates of [1942](../alternating-missing-cross-legs-1942/theorem.md), [1972 §2](../one-double-missing-diameter-jump-1972/theorem.md), [1982 §4](../isolated-empty-jumps-mixed-runs-1982/theorem.md) or the one-arc comparison of [1991 §4](../high-deficit-isolated-empty-jumps-1991/theorem.md), the angle ∠PUQ is acute whenever UP=1 by PQ≤1. The .72p upper estimate on ∠PUT still uses only d>1/√2 and the full trapezoid. The lower 2 sin(∠PUT/2)=√((x²−σ²)/D)>.80p at x=TP≥p follows from 3/4>.80²·1.155. Active mark comparisons are unnecessary, by 2169.
* A T-single X cannot charge both flanks with the opposite list populated and q=UQ≤d. With UP≤d the radial step and monotonicity force opposite tilt signs. If UP=1 use [2056 §4, Bad singles](../three-diameter-edges-no-cuts-2056/theorem.md): XP=XQ=d forces the ray UX past UP away from UQ. For PQ≤d this is the cosine comparison with UX<1; for PQ=1 use U=(0,0), Q=(q,0), P=(q/2,H), H=√(1−q²/4). Then X=(3q/4,H/2)±√(d²−1/4)(H,q/2). The plus sign gives UX>d. At minus, det(P,X)=(1−q²/2)√(d²−1/4)−qH/2>0 since d(2−q²)>1 by (2). All rays lie in the mate semicircle. Hence every ordinary U-position would be at distance greater than d from X, impossible. This proof uses no membership of T's neighbors in regular components.
* In the doubled SS endpoint test of [1955, Either endpoint can pay](../arbitrary-single-leg-gap-runs-1955/theorem.md), at UQ=d and TV=TP′=1 the only changed angle estimate is when X₀Z₁=d. There r=UX₀ has tilt magnitude γ<asin(D/2) and r<p, as there by comparison with Z₁. Now ∠TUQ≤acos(D/(2d)) by TQ≤d. Consequently ∠X₀UQ<π/2 **without** needing ∠PUQ≤π/2. Hence r²>δ and cos ∠X₀UZ₁<r<p<1/3, impossible since that angle is below asin(D/2).
* For a full opposite receipt δ<p/√3 by the trapezoid integral in 2056 §4 (the bases x,y are at most d and xy=p). By contrast a double flank at a good row forces δ≥σ(√3−σ)>p/√3. Indeed the two unit rays at the mate have endpoints separated by at most one, enough for the bisector cosine ≥√3/2, and r(√3−r) on [σ,1] is minimized at σ by (2). This is also L §3 (B) with threshold one in the separation hypothesis. In A §3's EF marked-junction test **with both E legs d**, the lens inequality giving δ>7p/9 uses only the E bases ≤d, not a particular extreme at a fork pivot.

For the derivative test following L §5 (D), where w<p, take the feasible interval max(d−w,D−d)≤q≤d. In the difference

    acos((w²+q²−d²)/(2wq)) − acos((D²+q²−d²)/(2Dq))

the first term has negative derivative of magnitude ≥1/(2w). Where q²≤p+δ the second term is nondecreasing; where q²>p+δ its cosine is increasing and at most D/(2d)≤1/√2, so its slope in magnitude is at most 1/(√2 D)<1/(2w). Thus strict decrease holds by continuity including the endpoints. The rest of (D) is unchanged.

## 4. Forward obstruction when at least two legs are missing

L §3 (A) is needed only for a doubled SS or an ES vertex. We prove it under the global assumption of at least two missing legs. Assume to the contrary

    δ ≥ σ(√3−σ),   TP′=1,   UP=d,
    X′ on C_T,    X′P≥d,   X′Z₁=d.

Then p<.255. Otherwise D>1.12025, d<.898, so ordinary half-turns with zero, one, two missing legs exceed .467,.559,.640 respectively. Both 2·.467+4·.559 and 4·.467+2·.640 exceed π.

Keep the axis and variables x=PT,y=UP′,H,t,a,b,λ of L §3. The equal diagonals and the two legs give

    x²=a²+t²,   y²=b²+t²,   ab−t²=p+δ/2,   t=δ/(4H),
    H>H−t≥√(d²−1/4),      xy cos λ=p+δ/2.

For the last height estimate use (H−t)²=d²−(a−b)²/4 with H>t since H²≥D²−d²>δ. Now x+y≤d+xy/d and δ/(p+δ/2)≤2/3. Hence

    sin λ=t(a+b)/(xy) ≤ (1/d−d/3)/(4√(d²−1/4))=:s,
    xy ≤ R p,     R=(3/2)/√(1−s²).

The tilts α,−β of X′,Z₁ have α,β positive by the radial steps of L §3. With u=sin(α/2), v=sin(β/2), the two step deficits and the distance identity give

    4xu≥σ(D+d²−x²)/D,      4yv≥σ(D+1−y²)/D,
    .268σ > d²−(2−D)²
           = 4σ(u²+v²)+8u²v²+2 sin α sin β.

Thus u²+v²<.067 and cos(α/2)cos(β/2)>.965. Retaining the first summand on the last line, its right side is at least 8(σ+.965)uv. Since x²+y²≤d²+x²y²/d², dividing this lower bound by σ gives at least

    (σ+.965) [1+(1−(Rp/d)²)/D] / [2R(D+1)].                 (3)

Here (D+d²−x²)(D+1−y²)/D²≥1+(1−x²y²/d²)/D follows by expansion. To verify (3) exceeds .268, on [l,h] insert √(1+l)−1 in the first factor, d=√(1−h) in s,R and in Rp/d, p=h there, and D=√(1+h) elsewhere. The bracket stays positive with (Rp/d)²<1. The lower bounds are

| interval | lower bound |
|---|---:|
| [0,.05] | .306 |
| [.05,.10] | .302 |
| [.10,.15] | .295 |
| [.15,.20] | .285 |
| [.20,.23] | .280 |
| [.23,.255] | .272 |

They follow by rounding square roots down to six places (up for the upper D), as in the attached checks. This contradiction proves the forward obstruction precisely where used.

## 5. A repeated transferred tie at EE

Here E on both sides means four missing legs. In the one-receipt EE proof of A §3 use the same signed tilt test of E §3. The transferred single B₁ on the T-circle has w=UB₁≤1, γ=∠TUB₁>π/6. If it tied two U-positions, their positive tilts would have average γ, upper tilt θ<π/3 and half-gap τ<π/6. Then

    δ=2w cos τ−w²,       p=2Dw cos γ−w².

The first gives w<.222 since w(√3−w)>1/3 on [.222,1]. Hence

    δ>p/D−σw²/D>.844p.

Thus p<.20: otherwise D>1.0954 and d<.912, giving two ordinary half-turns above .586 and another above .420, impossible. Now w<.13 by the same quadratic, w<.625δ, δ>.89p, D<1.096, d>.894. As in A §3, comparing the marked sender's equal d-distances to U,B₁ and distance at most d to T gives

    γ ≥ acos(w/(2d))−acos(D/(2d))
      ≥ π/6+(D/d−1)/√3−.562w > π/6+.18p.

Use the arcsine derivative ≤1.003 up to .13/1.788 and D/d−1≥p/2.096+δ/2. But δ≤p yields cos τ≤D cos γ, hence

    tan γ ≤ (D−cos θ)/sin θ.

The quotient increases in θ on [π/6,π/3]. The upper U-position sees T within d, so cos θ≥(1+1.89p)/(2D). Consequently

    tan γ ≤ (1+.11p)/√(3+.22p−1.89²p²)
           ≤ (1+.11p)/√(3−.495p) < (1+.24p)/√3

by squaring on [0,.20] with p positive. This contradicts the lower angle bound. This calculation concerns the one possible repeated participant, without assuming that a marked junction has the same active contacts as a single.

## 6. Occupied ends

Use M §§3–4 when D+d>2. The one numerical change to the mixed contact proof of [2044 §2](../low-deficit-intact-cut-arms-2044/theorem.md), including M's virtual contact case, is

    (2−D)√(1−σ²/4) > √(1−D²/4) ≥ sin β,

where UX=1 and TX≤1 imply cos β≥D/2. Indeed the difference of the squares is 1/4−3σ/2+σ²+σ³/2−σ⁴/4>0. This suffices in the γ<β subcase; the two-unit comparison in 2044 §1 needs just the tilt range, the same-circle comparisons ≤1 and the unit pairs. Any virtual anchor constructed by M §3 uses the facing comparison at this component, in which the center U has just its one mate T. For D+d≤2, use C §3 instead, with its unchanged strict sign test except at the two radial steps. The comparison XQ≤d in these arguments follows from X being a cut endpoint, with no possible arm to the other neighboring component. In either range the repeated-participant and end tests use occupied-side positions only at their own ends.

Here are the stronger checks for a **saturated** jump, a singleton cut XY with all four arms unit and both legs d. Use C §4's letters

    T=(0,0),  U=(D,0),   b₁=TX,  b₂=UY,
    X=((p+b₁²)/(2D),−v₀).

By the trapezoid proof O §1, using just this jump,

    0<b₁,b₂<.52,    √3 b₁b₂<p≤2b₁b₂,    p−δ=b₁²b₂²,
    δ>p/D,           v₀>√5 b₁/3.

Indeed p−δ<p²/3 and D(D+1)<3. Thus p<.25: otherwise D>1.118, d<.886, and 4·.463+2·.655>π under the three ordinary turn bounds with the two missing legs here. For p<.172 the original numerical guards of C §4 apply. We give the remaining estimates for .172≤p<.25.

We have b₁+b₂<.80 by expanding (.52−b₁)(.52−b₂)>0. Put ξ=1/[D(D+1)]<.444. For TW=1 and XW=d with W any actual target, write W=(w,−z). Then w≥D/2 by UW≤1, z>0 by the strict radial comparison as in O §1, and

    2v₀z=δ−p/D+b₁²σ/D+(p+b₁²)(1−w)/D,
    δ−p/D=ξp²−b₁²b₂²≤(ξ−1/4)p²≤ξ b₁b₂ p.

If z≥λp, dividing the right side by b₁z gives at most

    .444·.80/λ+1.56(1−w)/z.

For λ=1 this is <1.49 using (1−w)/z<1/√3; but 2v₀/b₁>1.49. Hence z<p, w>.968. Next take λ=.5 with (1−w)/z<.25/1.968, obtaining z<.5p and w>.992. Finally take λ=.26 with (1−w)/z<.125/1.992, again below 1.49. Thus

    z<.26p,   1−w<.009p,   UW<.6p,   ∠TUW<π/6,

using D−w≥σ=p/(D+1) and .26·2.119<1/√3. The first check of C §4 follows: a simultaneous reflected charge UB=1, YB=d would give distinct opposite-side targets with

    d² < (2−D)² ≤ WB² ≤ (2−D)²+4(.26p)² < 1,

impossible. For the second check suppose UQ≤d on the vacant side, TQ≤d and WQ≥d. The derivative test at the end of §3 with w there replaced by r=UW applies since r<.6p. Thus ∠TUW≥asin(D/(2d))−asin(r/(2d))>π/6, since √3 r/2+d<D by D−d≥2σ. This is again impossible. Therefore C §4's saturated mixed-end payment is unchanged.

At a saturated fork end, in A §5's seam frame, the possible last tie MJ=d still gives

    0<M_y=(p−δ)(H+H₀)/(2p)<.354p,    M_y<.32 b₁

by H+H₀<2.119, b₂<.52 and √3 b₁b₂<p. The clockwise turn from PM toward PN exceeds π/3 as there, so PM points left, and UM²≥D²−2H M_y>1 by H<1.119. This restores the fork spare, including the .172 breakpoint by the same calculation.

## 7. The four-charge guard at a pivot

The exceptional simultaneous uses in A §4 require G §3. Use that section as written for p<.172; assume henceforth p≥.172, so D>1.0825. Write k=δ/p. We extend its local implication (†) at the larger p, including a neighboring jump with **both** legs unit. Use G §3's letters locally: P–U–Q is the facing fork, TN=D, TU=1, X the ordinary junction at T,P and J the seam junction at P,Q. Under TJ=XQ=d one needs to exclude

    W on the U-arc,   WX=d,    NP∈{1,d},    NW∈{1,d}.          (†)

Here TQ,UN≤d by the active scan: TQ cannot be a unit leg since P,Q are siblings and the third component intervenes between Q and N. The initial angle order and two equations in G §3 give PT=PQ=b: the variable factor sin(2 asin(b/2)+β/2)−sin(β/2) is strictly increasing for 0<b<1, since β=∠XPJ<π/3. Put

    z=p/(2b),  A₁=√(1−b²/4),  H₁=√(D²−b²/4),  θ=∠TPQ.

The seam-frame identities of G are

    cos ∠TPU=(b/2+z)/D,     cos ∠UPQ=b/(2D),
    2H₁ b sinθ=p+b²(1−cosθ),   1−k=2b sinθ/(A₁+H₁).

Ptolemy gives D²≤b·UN+PN≤b+1. Thus z≤1/2 and there is **extra fork turn** at least b/D≥p/D. If p≥.28 then the three ordinary turns and this extra turn contribute more than 6·.486+.28/1.132>π since p/D increases and √1.28>1.1313. So p<.28.

For b≥.55 the two cosines are below .592,.462 by convexity of b/2+.14/b on [.55,1] and D>1.0825. Thus cos θ<−.44, so b<.61 by 2b²(1−cosθ)=TQ²<1. Repeating on [.55,.61] gives .494,.282, hence cos θ<−.69 and b<.55, a contradiction. Consequently

    A₁>.961,     H₁>1.047,     H₁(A₁+H₁)>2.10,
    1−k < (.28+2b²)/2.10,    2.10(1−k)<p+d²/2,
    k > (2.10−.5−p)/(2.10−p/2) > .67.

Also θ>π/2 since the two cosines are at most .775,.275. Since θ=2 acos(b/2)−β, sinθ>b A₁ and 1−k>.90 b² by A₁+H₁<2.132.

Write ν=0 or k according as PN=1 or d. In the coordinates of G, P=(0,0), T=(b,0), X=(b/2,A₁),

    U=(b/2+z,u₁),    N=(b/2−(1+ν)z,v₁),
    u₁=√(1−(b/2−z)²), v₁=√(1−b²/4+(1−ν)bz−(1+ν)²z²).
    l=(z−b)/(A₁+u₁),     r=[(1+ν)z−b(1−ν)/(1+ν)]/(A₁+v₁).

Both coordinate square roots have positive sign by order. As (2+ν)z≤UN<1, we have u₁>.866 and v₁>.692. For W=(ξ,y), subtracting WX² from WU² gives ξ=b(1−k)+ly. The quadratic and the NW comparison from G give

    (1+l²)y²−2B₁y+C₁=0,    B₁=A₁+lb(k−1/2),   C₁=δ−b²k(1−k),
    1−k+(l+r)y/b ∈ {ν/(1+ν), (ν+k)/(1+ν)}.                 (‡)

Here |l|<.302, B₁>.877, C₁<.28. The quadratic is negative at one; |WP|≤1 forces the smaller root. The radical exceeds .680. Thus

    −.645 k b(1−k) < y/b = k[2z−b(1−k)]/[B₁+√(B₁²−(1+l²)C₁)] < 1.29 k z.

For ν=0, l+r has sign z−b and magnitude ≤1.10|z−b|. Any negative correction in (‡) has magnitude bounded by .645·1.10 kbz(1−k) or 1.29·1.10 kz(b−z)≤.355 b², both below 1−k. A positive correction is bounded by .645·1.10 kb²(1−k) or 1.29·1.10 kz², both below .355k<2k−1. Thus the left side lies strictly in (0,k).

For ν=k, PN=d is itself missing, so p<.25: otherwise D>1.118, d<.913 and the ordinary turns plus the extra fork turn exceed 4·.463+2·.544+.25/1.119>π. Thus k>.68 and 1−k<(.25+2b²)/2.10 by the same inequalities. Now −.68 b<l+r≤1.76z−b/2 by 1/(A₁+u₁)<.55, 1/(A₁+v₁)<.605. A positive correction from negative y is below .645·.68 kb²(1−k)<.045k. For y≥0 use the positive part of 1.29 kz(1.76z−b/2), bounding this convex quadratic at the endpoints of the z interval.

For completeness on each [l₀,h₀] in the following table set

    κ=max(.68,1−(.25+2h₀²)/2.10),   Z=min(.941/(2+κ),.25/(2l₀))

with the second entry infinite at zero. Then k>κ and z≤Z by UN≤d<.941, 2bz<.25. Since 1/(1+k)−(1−k)/k is increasing, the following rational lower bounds on

    1/(1+κ)−(1−κ)/κ − max(.045,1.29 Z(1.76 Z−l₀/2))

show that the left side of (‡) is strictly below k/(1+k).

| b | lower bound |
|---|---:|
| [0,.25] | .079 |
| [.25,.30] | .096 |
| [.30,.35] | .061 |
| [.35,.375] | .044 |
| [.375,.40] | .034 |
| [.40,.425] | .033 |
| [.425,.45] | .023 |
| [.45,.55] | .030 |

This proves the required obstruction in both cases.

## 8. Simultaneous accounts

Write o,g,e for numbers of O,S,E jumps, c for the number of sites participating in cuts, ℓ≥0 for the sum over O of the number of connected components of the cuts on their own endpoints less one per jump, and a₀ for the number of missing unit arms out of four at each O, summed. Off the polygon of actives and cut endpoints let s,j,ε count respectively open-arc singles with one active unit partner, ordinary junctions with two, and seam junctions. Let i be the number of remaining pins, with no diameter or unit partner. The staircase has c−o−ℓ cuts, so

    N       = 6+f+c+s+j+ε+i,
    μ₀(1)   = 6+c+o−ℓ−g−2e−a₀+s+2j+2ε.                     (4)

We detail the assembly of A, P and B with the local inputs above.

* At each pin, order d-neighbors on their arc of span ≤π/2 and mark the intermediate ones. The two extreme positions give 2i; pin-pin incidences are subtracted once, leaving a surcharge only for reciprocal marks. By 2169 there is no active mark. A §§1–2 and the cut capping argument of O §2 exclude cut marks and tight seams. A reciprocal crosses every disjoint longer edge, so its placement uses one opposed pair of gaps. The nesting check uses only the bounding diameters and the adjacent cells. In a vacancy it forces E and excludes legs at d and specials. A simultaneous cut step with a reciprocal saves two, and an end reciprocal forces both arms below d. The internal strip account of A §2 starts at c−o+a₀, less these simultaneous savings and the number of arms strictly below d, plus one per saturated strip. Retain the strict-arm credits at their own ends, paying ordinary marks there as in A §5 and L §3; if two marks and an end reciprocal occur, the extra unit comes from the opposite slot blocking on that panel. Reserve half at each end of a saturated strip as in A §§3,5; the mixed- and fork-end guarantees are in §6.
* The vacancy budget g+2e pays d-legs first. Use the two baseline readings of A §2 and the assignment of L §3: a common junction pair is counted once, a full receipt uses the opposite junctions, an S request needs the d-leg and a forward special, and on E each special with both legs at d, or one of two with one leg at d, requires assignment. The crossing rule cannot assign a two-single request to a split panel by the strict radial test in §2. For two specials competing for one request at a marked junction use the nonowner of the mark. Opposite junctions cannot both be selected at a marked one by the exterior lens test. These rules allocate strip, pin and vacancy costs up to the stated individual end and list charges.
* Assign a regular-to-regular junction mark forward in the cyclic order and a regular-to-nonregular one to the nonregular end, as in P §3. At a fork–fork jump use B §§3–4. A pivot support can pay the pivot charge by exterior suppression; two leaves use their unique mates as extremes. The same payments at a regular neighbor are those of P §§1,3. Each marked junction has just one owner, each regular edge at most one.
* A demand toward E uses a marked single paying a flank, supported at a unique-mate site (at a split end, the leaf). By A §3, L §4 and B §4 two demands on one jump either are excluded by the acute scan past the other exposed single, or force both legs below d and both specials absent, freeing distinct vacancy units. They cannot use a reciprocal's budget. A remaining transfer through E uses a receiving open-arc single and misses its flank; that end cannot send back. At a receiving leaf use the two-circle test, and at a receiving pivot the wing and cone tests: the sending single sees the other pivot mate within d because it has just its named unit support, also on a fork–fork jump. Thus the pivot repetition and mark exclusions at receipt use only this jump.
* At regular edges the OO, mixed and two-vacancy accounts are A §3 with the §§3–6 replacements above. Their active comparisons are precisely at the simultaneously retained six labels from §2; ordinary and cut comparisons use the incident lists, including the virtual contact test of 2051 §3 only against those bounds and positions. At EE an overrun would take two effective marks, including a single since at most one junction mark is assigned. The sending and receiving tests just described apply; with two receipts the receiving singles are distinct by opposite signs if on one arc, and cannot repeat in the three-tie row. Each regular edge therefore uses two plus its singles.
* Each fork panel takes two plus its singles by A §§4–5, P §§3–4 and B §§3–5, with the four-charge guard of §7 above. In particular a crossing request between two singles cannot be assigned here: the leaf is clipped by its sibling, and a pivot-single tie to the neighbor's single lies strictly beyond the corresponding radial step on that wing. The only transferable row at the fork is the marked leaf single; receiving on its other panel does not reuse any credit.

These allocations concern sites, not just formal arc positions. The two ends of each component use different jumps. Fork bisectors have their own single credit, the two panels have disjoint singles and slots, and no extra unit has been taken for a shared junction. With exactly three jumps, any pair of components still has a unique common jump, and the two neighbors of any one component are distinct. Adding gives

    μ₀(d) ≤ c−o+a₀+2i+g+2e+2(3−f)+4f+s
          = 2N−ℓ−μ₀(1).

By (4) and the original pruning loss, μ(1)+μ(d)≤2n−ℓ−2b₀, as claimed.

The proof is analytic. Run `python3 -IB verify.py` and compare with [replay.txt](replay.txt); the [supplementary arithmetic](verify.py) checks the new numerical guards, not an enumeration of planar configurations.
