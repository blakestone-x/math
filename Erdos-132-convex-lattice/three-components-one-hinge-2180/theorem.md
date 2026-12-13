# Three diameter components: one hinge and two arbitrary stars

Consider a finite set of n distinct planar sites. Suppose its **whole** diameter graph has exactly three nontrivial components: one path on four vertices (a hinge) and two stars of any positive orders (numbers of leaves). Isolates are unrestricted. Do not attach additional leaves to the hinge.

**Theorem.** If the second-largest distance occurs more than n times then the third-largest occurs at most n times, counting unordered pairs. Thus two distinct distances occur at most n times each: the diameter, by acyclicity, and at least one of ranks two and three.

We give a local-account transfer, not an application of a four-component theorem to three components. The obstacles are the comparison across the third jump and the numerical range at a single hinge. In particular we cannot assume the diameter bound for an induced matching of four.

## 1. Reduction and scale

Normalize the largest three distinct lengths as D>1>d. Write μ for unordered multiplicity and put

    σ=D−1,   p=D²−1,   δ=1−d²,   k=δ/p.

There is an ordinary matching of four by using both terminal edges of the hinge and one edge of each star. Thus d exists and the case δ≥p, including equality, is settled by [2134](../three-components-ordinary-matching-four-2134/theorem.md). Assume δ<p and, for a contradiction, μ(1),μ(d)>n.

At each star of at least three leaves prune all but the two extreme leaves in its short arc. By [2156 §1](../short-sibling-pruning-credit-2156/theorem.md), if u leaves are deleted, all units and all but at most 2u original d-pairs remain. The loss is at most **four** regardless of u, so d is still present. D also persists. Work on this pruned set of N=n−u sites with multiplicities μ₀; all lengths and deficit parameters retain their original meanings. Each star is now either a regular edge or a fork (a two-edge path), with f forks in all.

The active sites are the diameter endpoints. Use the two opposite blocks of each component on the strict active polygon. In their six-block cyclic order the mates are three blocks apart: this follows by the crossing of disjoint diameters, as in [2146 §1](../adjacent-diameter-hinge-account-2146/theorem.md). Within-block gaps are seams; an ordinary jump comprises the two opposed gaps between consecutive components. Each jump has two facing diameters, with two cross lengths called legs. By the first two bullets of 2134 §1, independent of the sign of δ−p:

* Active sides and chords within a single row block are strictly below d, and two-step chords are at most d.
* The only active unit candidates are legs and the hinge diagonal PV in the spelling P–U–Q–V.

In fact even for the short side of a leg, the three relevant consecutive blocks include a hinge block of size two and therefore leave at least two intervening sites. The scan on a side or within a row passes two intervening sites from the mate block before the target. This is a check on the **actual polygon**, not on an arbitrary transversal obtained by deleting one hinge edge.

Use [2130 §1](../two-separated-hinges-small-minimum-2130/theorem.md) for the hinge frame and the projective order of diameter directions. In that frame

    Q=(0,0), U=(D,0), P=D(1−cos α,sin α), V=D(cos β,sin β),
    x=PQ=2D sin(α/2), y=UV=2D sin(β/2),
    PV²=D²−2xy cos((α+β)/2) ≤ 1,

where α,β are the two internal turns, each below π/3, and pair names may denote distances. At fixed sum the product xy is maximized at α=β. Thus with t=(α+β)/2,

    1 ≥ PV² ≥ D²(2 cos t−1)²,   t≥acos((1+1/D)/2).

At an ordinary turn ω, exchanging the heads of the two directed diameters and using the triangle inequality gives

    2D cos(ω/2) ≤ sum of leg lengths.

The three ordinary turns, the two hinge turns and any fork turns total π. Hence

    6 acos(1/D)+2 acos((1+1/D)/2) ≤ π,
    p<.205,   D<1.098,   d>.891,   D<√2 d,   d²>p.             (1)

Indeed at p=.205 the two angles exceed .425 and .299 respectively; use d²>1−p.

**Conditional strengthening.** A missing leg means a leg of length below one, thus ≤d. If p≥.172 **and at least two ordinary legs are missing in total**, then

    k<.63,   δ<σ(√3−σ),   D+d>2,   δ<p/D.                    (2)

Otherwise at k≥.63 we have D>1.08258, d<.94427. The lower bound for t exceeds .277 and the ordinary half-turns exceed .393, .455, .511 with zero, one, two missing legs respectively. Either

    2(.277+2·.393+.511)>π    or    2(.277+.393+2·.455)>π

bounds the turn sum from below, impossible. The remaining comparisons in (2) use .63(D+1)<√3−σ<2−σ and .63D<1. A jump occupied by even a single cut below has **both** its legs missing. Thus (2), at large p, covers any occupied jump, any completely empty-leg vacancy, or two singly deficient vacancies. We do not presume (2) for full jumps with at most one missing leg overall.

## 2. Local references and access to the comparisons

We use the following accounts at the level of their individual proofs:

* [H: hinge geometry and center](../low-deficit-diameter-single-hinge-2094/theorem.md), [L: hinge panels](../adjacent-diameter-hinge-account-2146/theorem.md), [M: mixed panels](../mixed-fork-hinge-account-2154/theorem.md);
* [A: one fork](../low-deficit-single-fan-diameter-2064/theorem.md), [G: its geometry](../low-deficit-single-fan-diameter-2064/geometry.md), [B: adjacent forks](../low-deficit-adjacent-diameter-forks-2083/theorem.md), [P: pivot test](../low-deficit-separated-diameter-forks-2076/theorem.md).

At a regular edge or fork keep the whole component and the facing diameter in each neighbor simultaneously. The neighbors are different, and one is the hinge. **All four** cross distances between the two chosen neighboring edges are at most d: the only jump between their components is the third jump and would require the other terminal hinge edge, disjoint from the chosen one. In particular both neighboring comparisons are available on the same six active labels at a regular edge.

At the hinge this last cross bound need not hold. In the cyclic spelling

    … T P Q R … T′ U V R′ … ,   TT′=RR′=D,

we have x,y<d, TQ,PR,T′Q,UR,TV,PR′,UR′≤d by the active order and leg list, and the four ordinary legs TU,T′P,QR′,VR are at most one. These are the facing bounds in H §§1–4. The center uses only the hinge and the individual inward slots from the two panels. The outer panel tests use **one jump at a time**: on the right, omitting P leaves the facing fork V–Q–U, with pivot Q, and the facing neighbor at R,R′; on the left reflect. In particular the four-charge obstruction on the right uses V,Q,U and that right neighbor, not the other neighbor. No short bound on the legs of the third jump is supplied in these tests.

Here are details of the access and scan used with those bounds.

1. Work in the full intersection of the active unit disks. As in H §1, the seam junction J of P,Q is strict at V by VJ<UV, and strict at unrelated centers by comparing with U; reflect for J′ at U,V. A fork seam needs only the unrelated-center comparison. The pivot radial step comparison of G §1 still holds since σ²+1/D<1, and the hinge uses the radial step toward the outer leaf as in H. Thus the unit arcs are positive, connected and ordered, with just the two named supports at a transition. Retaining consecutive supports preserves their junction. G §1 and H §1 use the above side and two-step bounds to delete a cap at the supports of an actual position, or insert a virtual junction across its opposite gap, with witnesses the two facing diameters or a common mate at a seam. Consequently a tie at d to an ordinary junction requires support at the opposite gap, a seam tie requires its pivot, and ties between open-arc singles require mates or a leg. These are comparisons to the original sites, not new incidences in a smaller set.
2. A cut is a unit pair of inactive sites. It crosses every diameter, so cannot split a seam and uses one ordinary jump. In the strict polygon of active and cut sites, the ordered lists of each such jump have the staircase of [2040 §§1–2](../pure-matching-all-cut-pairs-2040/theorem.md). Occupation excludes ordinary junctions at the jump and both active unit legs. Internal uses on distinct jumps cannot coincide, since even a pair of active bounds belongs to only one jump. Retain the actual cut lists in all comparisons.
3. The slot scan of L §2, M §2 and B §2 uses unit visibility, D²<1+d² and the first subunit rule at either end. In the row word a hinge has two unlike single steps X,Y and a fork just one single step between simultaneous jumps Z. Thus outside internal uses the same displacement scan through (2,2) leaves XY for a diagonal, XZ for a one-slot leaf use, XYZ inward only, and ZZ for the regular two-slot rule, up to reversal and exchange. There is no long single-step run and the cyclic scan has at least eight active vertices. No passage can use the inward slot twice. Ordinary-to-polygon pairs use an immediate flank slot, with at most one use per direction by strict order.
4. On the right hinge panel the Q-arc is clipped by J below its bisector, not on its outer half. The V-list retains its two endpoints. For two singly supported positions across a leg, a tie at a pivot requires its outer wing: the other single sees the pivot and its two mates within d and the remote junction strictly within d. These are the radial strictness and locality checks of L §2 and M §2. At a fork the two halves and separate bisector credit of G §2 see the corresponding two neighbors, with a polygon flank seeing the facing mate within one and the other within d by scan or crossing. Thus the sole possible ordinary tie at the bisector itself is with its seam. At a mixed jump use the parallel or opposed rows of M §2: removing the far hinge leaf does not insert a gap at the facing supports. The two actual half-lists, not enlarged arcs after removal, are used for payment.

All these comparisons use d as an upper bound on actual subunit lengths. There is no requirement that a local restriction attain d or that marks survive a restriction.

## 3. Numerical transfer at regular edges and jumps

If p<.172 we have D<1.084, d>.909, and d>.916 when D+d>2, as used in A–M. This section and the next supply the replacements for **.172≤p<.205**. We use the same rows as A §§2–3, with no active mark by [2169](../no-active-third-distance-mark-2169/theorem.md): for every pin without a diameter or unit partner all active d-neighbors are extreme, since (1) holds and the three components persist.

Write O for an occupied jump and F,S,E for vacancies with two, one, zero unit legs respectively.

* The angular tests (A),(B) of [2029 §3](../low-deficit-no-adjacent-empty-jumps-2029/theorem.md) are used against one another in the doubled SS and ES rows. In these rows (A) is automatic by (2); we do **not** extend its general standalone premise. For (B), r(√3−r) on [σ,1] is minimized at σ and exceeds p/√3 by (1). This handles also the comparison in [1981 §5](../separated-double-missing-jumps-1981/theorem.md). Indeed a full receipt requires δ<p/√3: in the full trapezoid with bases x₁,y₁≤d, x₁y₁=p and x₁≥y₁, the opposite junction tie has d=F₀(x₁)+F₀(y₁)−F₀(x₁−y₁), with F₀(t)=√(1−t²/4). Integrating −F₀″(u−v) on [0,x₁]×[0,y₁] gives 1−d. The u integral is (x₁−v)/(4F₀(x₁−v))+v/(4F₀(v))<x₁/(2√3), proving the bound. In the EF test with both E legs at d, where a marked junction on E does not specify both extremes, A §3's lens comparison gives δ>7p/9 instead of using their identity, since the two E bases are at most d.
* In the estimate after 2029 §5 (D) the small parameter w<p gives q≥d−w>.685, q²>2p≥p+δ. Also D/(2d)<.62, so the bound on the second arccosine slope is 1/(2D·.78)<1/(2w), preserving strict decrease. The corresponding full-flank comparisons in [1942](../alternating-missing-cross-legs-1942/theorem.md), [1972](../one-double-missing-diameter-jump-1972/theorem.md) and [1982](../isolated-empty-jumps-mixed-runs-1982/theorem.md) still have the lower angle bound: in their notation x≥p implies
     
        2 sin(∠PUT/2) = √((x²−σ²)/D) > .80p
     
  since 3/4>.80²·1.098. The upper .72p uses d>1/√2. The small cosine <p in the doubled-end test of [1955](../arbitrary-single-leg-gap-runs-1955/theorem.md) is still below 1/√2.
* At O, (2) gives D+d>2. The saturated strip exception cannot occur: 2040 §1 gives δ>p/D by its singleton identities p−δ=x²y² and √3xy<p, with D(D+1)<3. For the occupied and mixed rows use [2051 §§2–4](../low-deficit-all-cut-arms-2051/theorem.md); the sign test of [2044](../low-deficit-intact-cut-arms-2044/theorem.md) retains (2−D)√(1−σ²/4)>√3/2. Where D+d≤2 there is no O and at most one S, all other jumps F; as in [2055 §2](../near-high-deficit-matching-cut-bridge-2055/theorem.md) the opposite weak tilt signs give separation ≥2−D, with equality only at zero tilts, and full receipts are impossible. In particular no estimate on saturated ends from that radial strip has to be enlarged.
* The EE transfers use [2035 §§1–4](../low-deficit-no-cut-matching-2035/theorem.md) as in A §3, with its extra junction-mark allowance. For the potentially repeated transferred single B₁ on the T-circle at a regular receiver TU=D, the strict tilt test gives γ=∠TUB₁>π/6. If it tied two U-positions, their tilts would have average γ and half-gap τ<π/6. With w=UB₁∈(0,1],
     
        δ=2w cos τ−w²,       p=2Dw cos γ−w².
     
  Thus w<.14, since w(√3−w)>.205 throughout [.14,1]. But δ>p/D−σw²/D>.63p by σ<p/2, contradicting (2) because this is an E transfer. No narrower angle estimate on γ from A §3 is needed.

## 4. The four-charge guard at a pivot

The exceptional simultaneous uses in A §4 and H §3 require G §3. We extend its local implication (†) at the larger p, including a neighboring jump with **both** legs unit. Use G §3's letters locally: P–U–Q is the facing fork, TN=D, TU=1, X the ordinary junction at T,P and J the seam junction at P,Q. Under TJ=XQ=d one needs to exclude

    W on the U-arc,   WX=d,    NP∈{1,d},    NW∈{1,d}.          (†)

Here TQ,UN≤d by §2. This also covers a hinge panel after the stated relabelling, without using any diameter on the far side of Q. The initial angle order and two equations in G §3 give PT=PQ=b: the variable factor sin(2 asin(b/2)+β/2)−sin(β/2) is strictly increasing for 0<b<1, since β=∠XPJ<π/3. Put

    z=p/(2b),  A₁=√(1−b²/4),  H₁=√(D²−b²/4),  θ=∠TPQ.

The seam-frame identities of G are

    cos ∠TPU=(b/2+z)/D,     cos ∠UPQ=b/(2D),
    2H₁ b sinθ=p+b²(1−cosθ),   1−k=2b sinθ/(A₁+H₁).

For b≥.54 the two cosines are below .557,.463 by convexity of b/2+.1025/b on [.54,1] and D>1.0825. Thus cos θ<−.47, so b<.59 by 2b²(1−cosθ)=TQ²<1. Repeating on [.54,.59] gives .434,.273, hence cos θ<−.74 and b<.54, a contradiction. Consequently

    A₁>.962,     H₁>1.048,     H₁(A₁+H₁)>2.10.
    1−k < (.205+2b²)/2.10,    2.10(1−k)<p+d²/2,
    k > (2.10−.5−p)/(2.10−p/2) > .698.

Ptolemy gives D²≤b·UN+PN≤b+1, so z≤1/2. Then θ>π/2 since the two cosines above are at most .77,.27. Since θ=2 acos(b/2)−β, sinθ>b A₁ and 1−k>.91 b² by A₁+H₁<2.098.

Write ν=0 or k according as PN=1 or d. In the coordinates of G, P=(0,0), T=(b,0), X=(b/2,A₁),

    U=(b/2+z,u₁),    N=(b/2−(1+ν)z,v₁),
    u₁=√(1−(b/2−z)²), v₁=√(1−b²/4+(1−ν)bz−(1+ν)²z²).
    l=(z−b)/(A₁+u₁),     r=[(1+ν)z−b(1−ν)/(1+ν)]/(A₁+v₁).

Both roots are positive by order. As (2+ν)z≤UN<1, we have u₁>.866 and v₁>.694. For W=(ξ,y), subtracting WX² from WU² gives ξ=b(1−k)+ly. The quadratic and the NW comparison from G give

    (1+l²)y²−2B₁y+C₁=0,    B₁=A₁+lb(k−1/2),   C₁=δ−b²k(1−k),
    1−k+(l+r)y/b ∈ {ν/(1+ν), (ν+k)/(1+ν)}.                 (‡)

Here |l|<.30, B₁>.881, C₁<.205. The quadratic is negative at one; |WP|≤1 forces the smaller root. The radical exceeds .739. Thus

    −.62 b(1−k) < y/b = k[2z−b(1−k)]/[B₁+√(B₁²−(1+l²)C₁)] < 1.24 z.

For ν=0, l+r has sign z−b and magnitude ≤1.10|z−b|. Any negative correction in (‡) has magnitude bounded by .62·1.10 bz(1−k) or 1.24·1.10 z(b−z)≤.341 b², both below 1−k. A positive correction is bounded by .62·1.10 b²(1−k) or 1.24·1.10 z², both below .342<2k−1. Thus the left side lies strictly in (0,k).

For ν=k, −.68 b<l+r≤1.76z−b/2 by 1/(A₁+u₁)<.55, 1/(A₁+v₁)<.605 and k>.698. A positive correction from negative y is below .62·.68 b²(1−k)<.038. For y≥0 use the positive part of 1.24 z(1.76z−b/2), bounding this convex quadratic at the endpoints of the z interval. The following bounds follow from the two lower bounds for k, z<1/(2+k) and 2bz<.205:

| b | k lower | z upper | correction upper for y≥0 | k/(1+k)−(1−k) lower |
|---|---:|---:|---:|---:|
| [0,.26] | .838 | .353 | .273 | .293 |
| [.26,.30] | .816 | .356 | .220 | .265 |
| [.30,.36] | .778 | .342 | .193 | .215 |
| [.36,.43] | .726 | .285 | .114 | .146 |
| [.43,.54] | .698 | .239 | .061 | .108 |

Thus the left side in (‡) is strictly below k/(1+k). This proves the required obstruction in both cases.

## 5. Simultaneous accounts

Write o,g,e for numbers of O,S,E jumps, c for the number of sites participating in cuts, ℓ≥0 for the sum over O of the number of connected components of the cuts on their own endpoints less one per jump, and a₀ for the number of missing unit arms out of four at each O, summed. Off the polygon of actives and cut endpoints let s,j,ε count respectively open-arc singles with one active unit partner, ordinary junctions with two, and seam junctions. Let i be the number of remaining pins, with no diameter or unit partner. Write v=[PV=1], χ=[PV=d]. The staircase has c−o−ℓ cuts, so

    N       = 8+f+c+s+j+ε+i,
    μ₀(1)   = 6+c+o−ℓ−g−2e−a₀+s+2j+2ε+v.                   (3)

We detail the assembly of M §§2–4 with the local inputs above.

* At each pin, order d-neighbors on their arc of span ≤π/2 and mark the intermediate ones. The two extreme positions give 2i; pin-pin incidences are subtracted once, leaving a surcharge only for reciprocal marks. By 2169 there is no active mark. A §§1–2 and L §3 exclude cut marks and tight seams. A reciprocal crosses every disjoint longer edge, so its placement uses one opposed pair of gaps. The nesting check uses only the bounding diameters and the adjacent cells. In a vacancy it forces E and excludes legs at d and specials. A simultaneous cut step with a reciprocal saves two, and an end reciprocal forces both arms below d. The internal strip account of A §2 starts at c−o+a₀, less these simultaneous savings and the number of arms strictly below d, plus one per saturated strip. Retain the strict-arm credits at their own ends, paying ordinary marks there as in A §5 and L §3; if two marks and an end reciprocal occur, the extra unit comes from the opposite slot blocking on that panel. Reserve half at each end of a saturated strip as in A §§3,5; saturation is possible only in the old numerical range by §3.
* The vacancy budget g+2e pays d-legs first. Use the two baseline readings of A §2 and the assignment of L §3: a common junction pair is counted once, a full receipt uses the opposite junctions, an S request needs the d-leg and a forward special, and on E each special with both legs at d, or one of two with one leg at d, requires assignment. The crossing rule cannot assign a two-single request to a split panel by the strict radial test in §2. For two specials competing for one request at a marked junction use the nonowner of the mark. Opposite junctions cannot both be selected at a marked one by the exterior lens test. These rules allocate strip, pin and vacancy costs up to the stated individual end and list charges.
* Assign a regular-to-regular junction mark forward in the cyclic order and a regular-to-nonregular one to the nonregular end, as in M §3. At a hinge–fork jump use M §3's parallel and opposed table, at a fork–fork jump B §§3–4. A pivot support can pay the pivot charge by exterior suppression; two leaves use their unique mates as extremes. The same payments at a regular neighbor are those of P §1 and [2122 §2](../sharp-separated-diameter-hinges-2122/theorem.md). There is no hinge–hinge jump. Each marked junction has just one owner, each regular edge at most one.
* A demand toward E uses a marked single paying a flank, supported at a unique-mate site (at a split end, the leaf). By A §3, L §4 and M §3 two demands on one jump either are excluded by the acute scan past the other exposed single, or force both legs below d and both specials absent, freeing distinct vacancy units. They cannot use a reciprocal's budget. A remaining transfer through E uses a receiving open-arc single and misses its flank; that end cannot send back. At a receiving leaf use the two-circle test, and at a receiving pivot the wing and cone tests: the sending single sees the other pivot mate within d because it has just its named unit support, even when the other mate has an additional diameter. Thus the pivot repetition and mark exclusions at receipt use only this jump.
* At regular edges the OO, mixed and two-vacancy accounts are A §3 with the §3 replacements above. Their active comparisons are precisely at the simultaneously retained six labels from §2; ordinary and cut comparisons use the incident lists, including the virtual contact test of 2051 §3 only against those bounds and positions. At EE an overrun would take two effective marks, including a single since at most one junction mark is assigned. The sending and receiving tests just described apply; with two receipts the receiving singles are distinct by opposite signs if on one arc, and cannot repeat in the three-tie row. Each regular edge therefore uses two plus its singles.
* Each fork or hinge outer panel takes two plus its singles by A §§4–5, B §§3–5 and H §3, with the four-charge guard of §4 above. At the hinge reserve the two inward uses and at most one inner tie as in L §5, allowing 3−v−χ plus central singles and counting χ separately. The only possible overrun requires PV≥d, both slots used and both seams selected with JJ′=d, no central singles. H §4 excludes PV=1. At PV=d, H §3 and L §5 restore the budget from the before-radial Q-single C with PC=d, CJ′<d. In that trigonometric comparison D+1>2x²+δ follows from x<d. For every tested V-position Y and the next polygon position after Q if at unit distance from V, PY≤d holds by support or scan and the order VP,VQ,VJ′,VY is preserved. Thus cos ∠PVY≥1/(2d)>VC/(2d)=cos ∠PVC, so CY<d. This is exactly the panel spare of L §5; it is used only to restore baseline. No independent saving is required.

The two ends of each component use different jumps. Fork bisectors have their own single credit, the two panels and hinge center have disjoint singles, and no extra unit has been taken for a shared junction. Adding gives

    μ₀(d) ≤ c−o+a₀+2i+g+2e+2(2−f)+4f+4+3−v−χ+s+χ
          = 2N+1−ℓ−μ₀(1).

By (3) and the original pruning loss, μ(1)+μ(d)≤2n+1−ℓ, contradicting joint richness. This proves the theorem.

The proof is analytic. Run `python3 -IB verify.py` and compare with [replay.txt](replay.txt); the [supplementary arithmetic](verify.py) checks the new numerical guards, not enumeration of planar configurations.
