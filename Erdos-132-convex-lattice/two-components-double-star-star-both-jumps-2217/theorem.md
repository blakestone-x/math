# A true double star and a star with both jumps occupied

Consider a finite set of n distinct planar sites. Suppose the nontrivial components of its diameter graph are exactly

* a double star: adjacent pivots U,Q, each with at least one pendant neighbor and with at least **three** pendants in all;
* a star of t≥1 edges (possibly a single edge).

Allow arbitrary isolates. Normalize the three largest distinct lengths to D>1>d, put p=D²−1, δ=1−d², and count unordered pairs by μ. A cut is a unit edge joining diameter isolates. Assume both jumps between components have cuts, as made explicit in §1. Write ℓ for the number of components of the cut graph on its endpoints minus two.

**Theorem.** If δ≤p and μ(1)>n then

    μ(1)+μ(d) ≤ 2n+1−ℓ,       μ(d) ≤ n−ℓ.

Thus two distinct lengths occur at most n times each, since D is rare. For δ>p the two-witness conclusion follows from [2160](../all-high-deficit-diameter-forests-2160/theorem.md), without this joint estimate. Neither vacant-jump case is treated here.

The argument extends [2206](../two-components-hinge-star-both-jumps-2206/theorem.md), here called Hinge. The principal issue is that pruning an inner leaf of the double star can lose the unit switch, and two opposite prunings can expose two new d-pairs at that switch. We use the **original** three thresholds at every stage.

## 1. The blocks and the actual switch

Diameter endpoints are active. By [1960](../unit-cut-diameter-component-ledger-1960/theorem.md) the actives and cut endpoints form a strict polygon; disjoint diameters cross, and every cut crosses every diameter and every disjoint unit pair. Consequently each nontrivial component occupies two opposite active blocks given by its bipartition: cut at a diameter of the other component to see the two classes separated, or read the two components in the monotone diameter word of 1960. In the double star the two blocks in cyclic order are

    P K₁ … K_k Q,           U L₁ … L_f V,

with P,K_i all the pendant mates of U, and L_j,V all the pendant mates of Q. Here k,f≥0 and h=k+f≥1. Indeed the P-side pendants must precede Q when the opposite mates start at U, since every pendant spoke from U crosses every pendant spoke from Q. The two blocks of the other star intervene, one on each side. A cut can only join gaps between components, since it separates all opposite classes. We require cuts of both types, i.e. both pairs of opposite gaps occupied.

First prune the t-edge star to its two extreme leaves when t≥3. This removes w=max(0,t−2) sites at cost zero unit edges and at most 2w original d-edges by [2156 §1](../short-sibling-pruning-credit-2156/theorem.md). The sibling separation there also applies to all mates of U or Q (use an edge of the other component), so all distances within each displayed block are strictly below one. This in particular ensures a third length.

Now delete the K_i,L_j, retaining P,U,Q,V. Call the resulting configuration the core, of order n′=n−u with u=h+w. We compute the effect on units before counting d.

Use the frame of Hinge §2,

    Q=(0,0), U=(D,0), P(a)=D(1−cos a,sin a), V(b)=D(cos b,sin b).

The retained terminals P,V have parameters α,β; the K_i have decreasing angles strictly between α and 0, the L_j increasing angles strictly between 0 and β. This follows from cyclic order on their diameter circles: the active vertices between P and Q are on the same short arc about U, and similarly on the other side. In particular all the pendant rays are on the same side of UQ. We have D<6/5 by the three-direction argument of Hinge §1 on PU,QV and a star diameter (the cross legs there are ≤1 except UQ). Both α,β are below acos(D/2)<π/3 since PQ,UV<1 and D√(2−D)>1. For parameters 0<a≤α, 0<b≤β,

    |P(a)−V(b)|²=D²−2xy cos((a+b)/2),
    x=2D sin(a/2),     y=2D sin(b/2).                          (1)

This is strictly decreasing in each parameter: the derivative of x cos((a+b)/2) in a is D cos(a+b/2)>0 and the other is symmetric. Thus among the pairs between pendant lists only the **inner switch**, the pair of smallest positive parameters (allow P or V for an empty extra list), can be unit. Write v=1 if that switch is unit, 0 otherwise. Since h≥1 the retained PV is strictly below one.

For a K_i and any remaining site Y other than U and the opposite pendants L_j,V, both PY,QY≤1. On the short diameter arc from P to Q the squared distance to Y is strictly convex in angle: the entire arc is acute about UY by the diameter bound at its ends, as in 2156 §1. Thus K_iY<1. Reflect for L_j. Hence exactly v units are lost. In particular the isolates, their unit supports, and all cuts are unchanged: each retained active still has a diameter. The retained two gaps per side of the core are those of Hinge §1, with the same cut lists.

## 2. Core budget, including its panel reserve

Write μ′ for counts on the core. Then μ′(1)=μ(1)−v>n′ since v≤1≤u. In particular Hinge applies directly when the original d survives. We detail the budget because one case will need a spare from one specific panel.

Use b=[t≥2] (no longer an angle), c for the cut endpoints, F for the number of missing arms from the eight outer cut-list slots of Hinge §1, s for the number of noncut singly unit-supported isolates, j for the double supports, and i for the unsupported isolates. Here double supports are only selected seam junctions at PQ,UV and, if present, the star seam: each cut forces supports into the same side, and the seam has at most one junction by Hinge §2. The cut count is c−2−ℓ. The only core active unit could be PV, already excluded. Thus

    n′=6+b+c+s+j+i,       μ′(1)=6+c−ℓ−F+s+2j,
    (2+b−j)+ℓ+F+i+u ≤ 1+v.                                   (2)

The inequality uses original unit richness. In particular u≤2, and the total core defect (left side without u) is at most one, as required by Hinge with its switch indicator zero. If h=2 then v=1, w=0, all arms and all seam junctions are present.

The core joint budget is

    μ′(1)+μ′(d) ≤ 2n′+1−ℓ.                                    (3)

Indeed if d is absent this follows immediately from the counts above, even with one extra unit of slack. Otherwise we recall the charges of Hinge §§3–6 in this notation:

* Unsupported pins cost ≤2i by §3: whenever one exists every arm and seam is present and there are no simultaneous steps, by (2). Each polygon target then has an inactive unit witness, and the common-witness side test excludes d-contacts to other isolates off the polygon.
* Inside the two occupied jumps the charge is at most c−2+F+τ, with τ the number of singleton-list jumps having all arms and both legs d. These are the strip turn and end counts (4) of Hinge.
* The star contributes at most 2+2b plus its singles, using §4 for the simple edge and §5 for a fork. The hinge outer panels use at most 4−τ plus their singles. Each saturated jump saves one on the panel of its terminal leaf.
* The center, including PV if at d, uses at most three plus its central singles. The only potential shortfall of this estimate needing an outer single spared by §6 is PV=d with both inward slots, both seam junctions present and tying each other, and no central singles.

These sum to c+7+F+2i+2b+s, giving (3). We will need the following specific strengthening when the seam junction at PQ is **absent** and all arms are present. If a P-single exists, (3) saves one unless the left panel at P already pays for saturation. Indeed in Hinge §5 notation that panel has

    T=P, O=U, S=Q, M=T_e, N=Z_e,

where the subscripted names are cut-list ends in Hinge §1. Since OM=1, its L₂ and opposite ties cost at most the number of its outer U-singles. The two other slots L₁ and S₀ cost at most two, leaving any P-single spare against a nonsaturated panel allowance of two plus its singles. If S₀ is unused there is instead already one spare, even with no P-single: at most L₁ remains among those two slots. No center spare is needed since the seam junction is absent. Here and below a slot is used only for an actual d-pair. The S₀ slot is QY=d with PY=1, Y a P-single or the cut neighbor N. No other P-unit positions occur in the absence of the seam junction, since PV<1.

## 3. Restoring a single extra hinge leaf

We count restoration after the initial star pruning. First consider pairs from a K_i to a site Y other than the opposed pendants or U. Strict convexity on the diameter arc as in §1 forces an immediate neighbor of K_i on that arc to be farther from Y if K_iY=d. It must be P with PY=1 or Q with QY=1, since inner positions are strictly subunit to Y (if Y itself is a listed position the same distance comparison applies). Consequently there are at most two such d-pairs on this side: K₁ at a P-unit and K_k at a Q-unit.

Here is the uniqueness and ordering in this argument. In the core polygon angle at P, rays to P-unit positions lie between PQ and the other polygon side at P, including the cut ray if present, by the closed-exterior tests of Hinge §2. In the scan from the successor ray toward the predecessor ray, the original polygon puts PK₁ just before PQ, with the whole interval still within the original strict polygon angle. Thus on the P-unit rays distances to K₁ and to Q increase strictly together away from PQ, so at most one unit position can realize the given distance to K₁. At Q the reflected statement uses K_k and P. All P-unit and Q-unit rays in this nonopposite count are to core unit neighbors. Every such Y is retained: a deleted same-side site cannot be unit to P or Q, and opposite pendants are excluded in this count. The same argument works for the other block.

For k=1 write K=K₁. If J=J(PQ) is selected, it is the extremal P-unit position farthest from Q (it alone has Q-distance one, all other P-units have Q-distance at most d), and symmetrically the extremal Q-unit farthest from P. Therefore JK≤d implies that only JK can be restored in these two counts, **once** even if both tests find it. In particular a strict JK<d leaves no pair to restore.

Now take h=1, with K the sole extra leaf after reflection. Suppose J is absent. By (2) all arms are present and v=1. We need an extra spare in (3) only if both restorations occur; in that case let Y be the P-unit with YK=d. If the S₀ slot of §2 is used, it must use this same Y: both the Q-distance and K-distance of every P-unit are at most d and increase strictly together. Hence YQ=YK=d. We show that Y is a P-single.

Write κ for K's parameter; the ray UY is the internal bisector between UQ and UK by equality of the distances, with angle κ/2 from UQ. The external direction is excluded by acuteness to UQ. Set ρ=UY≤1 (Y is an isolate by the arm and seam lists). With φ=α−κ/2<acos(D/2), PY=1 gives

    G(ρ)=0,    G(t)=t²−2Dt cos φ+p.
    G(1)=D(D−2cos φ)<0,        G(p)=pG(1)<0.

Thus ρ<p<.44. The chord KQ is at distance D cos(κ/2)>√3/2 from U, so Y lies strictly inside triangle UKQ. It cannot be a cut site: an inactive cut mate would see all three vertices within one and hence Y strictly below one by convexity. Its active supports must lie in the retained P,Q block by the two cuts, and QY=d. This proves it is a single.

In applying the spare there is one detail: on a saturated panel the reduction of one slot might already have been spent. If S₀ is unused, the absent J gives L₁ at most the number of P-singles (only they can pay it), so there is a spare even after saturation. If S₀ is used with both restorations, saturation is impossible. Indeed direct subtraction on the U-circle gives

    δ=PY²−QY²=(ρ/D)·PQ·PK < p d²=p(1−δ),

using PQ,PK<1, hence ≤d. But saturation in Hinge §5 gives δ>√3p/2 and p−δ≤p²/3 from the two singleton heights (there p−δ=x₀²y₀² and √3x₀y₀≤p). This contradicts p−δ>pδ. Thus §2 saves one whenever both restorations occur.

The only remaining lost pair for h=1 is the switch itself, costing at most 1−v at d. The retained PV is already paid in (3). The net cost above (3) at d, after using the possible spare, is at most 2−v.

## 4. Two extra hinge leaves

Now h=2, so v=1 and all seam junctions are selected. If both extras are on the same side, §3 allows two nonopposite restorations. The inner switch is unit; at most its immediate neighbor can be d among the other pendant pairs by strict decrease in (1). Thus the additional d-cost is ≤3.

Suppose there is one extra on each side, K on the P side and L on the V side. By the selected-junction test of §3, the nonopposite restorations cost at most one on each side, at JK and J′L where J=J(PQ), J′=J(UV). Between pendant lists KL=1, PV is retained and only PL, KV might add d-pairs. We exclude simultaneous JK=PL=d on the side with shorter inner chord, allowing equality in the choice of side. Reflect to write

    z=QK≤y=UL,      K=P(κ), L=V(ν),       κ≤ν.

By (1), KL=1 implies

    p=2zy cos((κ+ν)/2) ≥ 2z² cos κ = 2z²−z⁴/D².

Indeed the function 2D sin(b/2) cos((κ+b)/2) increases on [κ,ν] since κ/2+b<π/2. The polynomial 2s−s²/D² increases for 0≤s<D² and takes value p at D²−D. Thus z²≤D²−D<.24 since D<6/5. Hence κ<π/6 by z=2D sin(κ/2) and 4 sin²(π/12)=2−√3>.24.

If PL=d, subtracting squares in (1) gives

    δ/p = (PK/z) · cos((α+κ+ν)/2) / cos((κ+ν)/2) > (PK/z)/4.

Indeed the difference of the factors 2D sin(a/2) cos((a+ν)/2) at a=α and a=κ equals PK cos((α+κ+ν)/2). The numerator cosine is greater than cos(5π/12)>1/4.

On the other hand J lies on the bisector of UP and UQ at distance p/(H₁+H₀) from U where

    H₁=√(D²−PQ²/4),     H₀=√(1−PQ²/4).

Thus JK=d gives by subtraction

    δ=JQ²−JK²=UJ · z · PK / D,
    δ/p = (PK/z) · z²/[D(H₁+H₀)] < (PK/z)/4,

since H₁+H₀>√3. This is impossible. The net additional d-cost is therefore at most three in both cases, as required.

## 5. Sum

Relative to (3), the hinge deletions cost v units and at most 2h−v at d **net of the proven core spare**. Star pruning costs at most 2w original d-pairs. The cut graph and ℓ are identical throughout. Since n=n′+h+w, the total bound is

    μ(1)+μ(d) ≤ 2n′+1−ℓ + v + (2h−v) + 2w = 2n+1−ℓ.

Unit richness gives the stated third-rank bound. All comparisons were at original ranks, including δ=p.

The proof is analytic. Run **python3 -IB verify.py** and compare with [replay.txt](replay.txt) for finite diagnostics of the signed trigonometric identities, scalar guards and restoration budgets.
