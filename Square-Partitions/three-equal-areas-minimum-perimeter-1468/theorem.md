# Least length to partition a square into three equal areas

**Theorem.** Partition the open unit square Q, modulo null sets, into three measurable sets of area 1/3. The minimum internal length, counted once as L=½∑ᵢP(Eᵢ;Q), is

    L* = 2/3 + π/6 + √3/4 = 1.623278144157… .

Equivalently the minimum of the sum of the planar perimeters is 4+2L*. The regions need not be connected. The lower bound assumes neither symmetry nor that the interfaces are circular arcs.

**Prior candidate.** This is the geometric interpretation claimed in Zhao Hui Du's [OEIS A307234](https://oeis.org/A307234) (2019), not a new constant or configuration. Dania El-Khechen's [2009 thesis](https://spectrum.library.concordia.ca/id/eprint/976664/1/NR63446.pdf#page=111), Figure 44, reports the numerical candidate in an experimental study. Michel Lafond, [« Le plus court chemin », Feuille de Vigne 115](https://bibnum.publimath.fr/IDI/IDI10022.pdf#page=26) (2010), Figure 7 and the accompanying discussion, gives the arc calculation and explicitly distinguishes it from a proof of global optimality. The argument below is an independent proof for the square, not an assertion about publication priority or OEIS editorial status.

## 1. The Y that attains the bound

Let

    h = 2/3 − π/6 + √3/4.

Join (1/2,0) vertically to (1/2,h). On the left take the graph

    v = h + √(1−u²) − √3/2,        0≤u≤1/2,

and reflect it across the vertical midline on the right. Since 0<h<h+1−√3/2<1 this is an embedded Y. The area under the left arm is h/2+π/12−√3/8=1/3; reflection gives the other third. Each arc has unit radius and angle π/6, so the network has length h+π/3=L*.

## 2. Repairing an arbitrary finite competitor

Use first a finite embedded network with degree-three interior junctions, arbitrary bends and distinct degree-one tips on open sides, as in the [finite network setup](../four-equal-areas-minimum-perimeter-1453/connected.md), here with three labels. Closed curves are allowed. The labels on the two sides of each interface differ, and a label can occupy multiple open faces. Assume L≤L*<1.624.

For each label keep one largest face and call the rest satellites. Write δᵢ for the total satellite area of label i, δ=∑δᵢ. We claim δ<1/40. Use the [sharp relative isoperimetric inequality of Brezis and Bruckstein](https://www.numdam.org/item/CRMATH_2021__359_9_1191_0/): at area v the relative perimeter is at least min(1,√(πv),√(π(1−v))). Each label costs at least one. Its total relative perimeter equals the sum over its faces since edges separate different labels. If all its faces have area at most 1/6 their total perimeter is at least √(6π)/3, using √v≥√6 v. Together with two other labels this exceeds 2L. Thus δᵢ<1/6 for each i.

For a label with satellite area d≤1/6, the perimeter is at least 1+f(d), where

    f(d)=min(1,√(π(1/3−d)))+√(πd)−1.

This follows by separately bounding the largest face and summing the satellite bounds. The function f is concave, has f(0)=0 and is increasing on [0,1/6]: both choices in the minimum after adding √(πd)−1 have these concavity and monotonicity properties. If δ≥1/40, reduce some δᵢ to give total 1/40. By concavity and f(0)=0 their f-values then sum to at least f(1/40)>0.248, contradicting 2L<3.248.

Use the [satellite repair](../four-equal-areas-minimum-perimeter-1453/disconnected.md) with three cores. Group satellites by edge adjacency, regardless of label. Each group shares positive interface length with at least one core by connectivity of the dual graph. Assign the whole group to a core sharing the greatest total length with it. The resulting chambers are connected, and after suppressing bends the network retains the permitted form. The deleted interfaces include at least a third of the relative perimeter of the satellite union. Thus the repaired length L' satisfies

    L ≥ L' + √(πδ)/3,

using δ<1/40. The identity repair applies if δ=0. Each repaired area lies between 1/3−δᵢ and 1/3+δ. In particular the relative perimeter of each is at least p=√(π(1/3−1/40))>0.98.

## 3. Only a Y with tips on three distinct sides remains

An off-wall chamber costs at least 2p by planar isoperimetry, giving 2L'≥4p>3.248. Thus there is no cycle in the graph of internal interfaces: it would enclose an off-wall chamber. A tree with k wall tips cuts the square into k faces, and the numbers k−1 sum to two by Euler's formula after adding the square boundary. Two trees would therefore be simple cuts, each isolating one of the three whole repaired chambers from the other two, and L'≥2p>1.624. A single tree has three tips and one junction.

As all three chambers meet the wall, each has one boundary interval. If any interval contains no corner, reflection across its wall and planar isoperimetry give that chamber relative perimeter at least √2 p. Thus 2L'≥(2+√2)p>3.248. Each interval consequently contains a corner, so the three tips are on distinct sides. Choose coordinates so the tips are on the left, right and bottom walls. The two bottom corner chambers each contain one corner, and the upper chamber contains two.

## 4. A calibration that adapts to an off-center junction

Orient all three arms from wall to junction (x,y). Write U,V,T for the left, right and bottom arms and A,B for the left and right bottom areas. Reflect horizontally if needed so x≤1/2. Set

    d=1/2−x,     k=min(2d,1/2),     α=1+k,     β=1−k,     γ=2k.

The purpose of these three field parameters is to compensate for unequal horizontal spans without assuming a centered junction.

Use (u,v) as running coordinates, and w=1−u as the right-hand local coordinate. Since the arm lengths dominate x,1−x,y respectively, y≤L'−1<0.624. The left arm has length at most L'−(1−x)−y. If uₘₐₓ is its greatest horizontal coordinate then its length is at least 2uₘₐₓ−x by horizontal variation. Consequently

    αuₘₐₓ ≤ (1+2d)(0.812−d) < 1,

the quadratic having maximum below 0.861. This check matters because α can exceed 1. We also have β,γ≤1.

For z≥0 with λz≤1 and λ≥0 put G_λ(z)=∫₀ᶻ√(1−λ²s²) ds. Take the dot product of each oriented unit tangent with the following unit fields in the indicated coordinates:

    U in (u,v):  (√(1−α²u²), −αu),
    V in (w,v):  (√(1−β²w²), −βw),
    T in (u,v):  (−γv, √(1−γ²v²)).

The integrals of these dot products are lower bounds on the arm lengths. To see the area terms explicitly, Green's formula gives

    A=∫_U v du − ∫_T v du,       B=∫_V v dw − ∫_T v dw.

Integrating by parts, the three lower bounds are respectively

    G_α(x)+αA−α∫_T u dv,
    G_β(1−x)+βB−β∫_T (1−u) dv,
    G_γ(y)−γxy+γ∫_T u dv.

The trunk integrals cancel except for −βy, since α−β=γ. Hence

    L' ≥ αA+βB + G_α(x)+G_β(1−x) + G_γ(y)−(1−2kd)y.             (1)

No arm has been presumed to be a graph.

By the choice of k, both αx and β(1−x) are ≤1/2. Indeed if k=2d both products are 1/2−2d²; otherwise x≤1/4, α=3/2 and β=1/2. Since G_λ(z)/z=∫₀¹√(1−(λzt)²) dt decreases with λz, the two horizontal terms together are at least 2G₁(1/2)=π/6+√3/4. For the remaining terms,

    G_γ(y) ≥ y−γ²y³/3 ≥ (1−2kd)y,

using √(1−v)≥1−v on [0,1], k≤2d and (4/3)(0.624)²<1. Finally α+β=2 and both coefficients are at most 3/2, so αA+βB≥2/3−(3/2)δ. By (1) and the repair savings,

    L ≥ L* + √(πδ)/3 − (3/2)δ ≥ L*,

strictly if 0<δ<1/40. This proves the finite-network bound.

## 5. Arbitrary partitions

The [exact-area density bridge](../four-equal-areas-minimum-perimeter-1453/density.md) applies verbatim with three positive target areas of 1/3: the finite-label polyhedral density theorem, donor-to-recipient area repairs, local vertex resolutions and spanning-tree corrections require no special number of labels. Thus the bound passes to every finite-perimeter partition; infinite perimeter is immediate. The sum of planar perimeters includes four units of external wall by the boundary trace formula.

The numerical inequalities are checked using rational enclosures by `python3 check.py`; compare `replay.txt`. No numerical minimization is part of the proof.

See also the [companion provenance note](prior-art.md) for the earlier D447 and Baumann sources for this candidate and its exact cut length.
