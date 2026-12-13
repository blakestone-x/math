# Off resonance the joint allowance is only linear in the number of trees

Use [2243](../near-third-rank-forest-joint-bound-2243/theorem.md) and [2247](../near-third-rank-forest-rigidity-2247/theorem.md), denoted F and G (repository commits dd0b601b5fe8b6cc866836a5f746b39d2b761426 and f229892e4872331eb14a9c7077169e7488d1e999 respectively). We give a quantitative improvement off the single resonance of G.

Let n distinct planar points have three largest distances D>1>d, after scaling, and D+d≥2. Suppose the diameter graph consists of h≥2 nontrivial trees and arbitrary isolated sites. When h=2 assume at least one tree is not a star, counting one edge as a star. Write μ for unordered multiplicity, p=D²−1, δ=1−d² and

    θ=acos((1+1/D)/2),   R₀=D/(2 cos(θ/2)),
    w(x)=D cos(x/2)−√(1−D² sin²(x/2)).

**Theorem.** Suppose δ/p ≠ 1−w(θ)/R₀. Then

    μ(1)+μ(d) ≤ 2n+112h−f−2Σ_O(k_O−2)₊.                       (1)

Here f≥0 is the number of missing active-to-cut arms, k_O the number of strict inner diameter mates of a pivot O, and x₊=max(x,0), as in F. In particular no dependence on the sizes of the trees is needed, and d=2−D is included by G. No richness hypothesis is used. The result only bounds simultaneous excess; it does not imply two rare distances by itself.

## 1. What a low-cost interval would have to pay

Recall the setup. After suppressing the k_O inner leaves of every pivot, the core paths have t vertices in total. A cut is a unit pair of isolates; C is the set of cut endpoints and H the polygon of the core and C. The q occupied jumps of F each offer four arm positions, f missing in total. The other isolates are E (with unit neighbors) and I (without); write s for the number of E singles with a unique unit support. All counts retain all sites. The terms b_F and z of F count the trees with at least two edges and the core vertices with no unit neighbor among isolates, respectively.

On a core path P₀,…,P_m the tested rows are j=2,…,m−2. Each has two seam neighbors P_{j−2}, P_{j+2} on H, its path neighbors P_{j−1},P_{j+1} being pivots. The bend at a pivot is its full angle between the two path neighbors. A seam junction J_O is the unit intersection of the two neighbor circles towards O, on the angle bisector at distance w(bend) from O; it is selected if actually present. Unit neighbors among isolates at the row are singles or adjacent selected seam junctions J_{j−1},J_{j+1}. In particular a tested vertex has no arm. Use the good and bad rows of G §1, fixing its assignment of mixed E-to-H d-contacts. Put

    B = 2n+t+b_F+15h+12q−f−2Σ_O(k_O−2)₊−μ(1)−μ(d).

We spell out additional slack inside this same allowance. Charge a tested row one for each of the following costs, with multiplicity where indicated:

1. It is one of the z. Charge **another** one if also it is not a middle d-target at any I pin, in the sense of F §4.
2. Each E single supported there.
3. Each of its two oriented mixed slots which remains available but unused. Availability excludes a z row and excludes the actual r transfers of F §2 from singly loaded seams. An r transfer at the slot towards a seam requires one hidden leaf there; it is impossible at a selected seam by G §2.
4. At a non-z row, for each adjacent loaded seam, charge one if the hidden contact position on the row's side is unpaid. Here use exactly the assignment in F §2: a hidden leaf at d from an isolate needs a support at one of the two extremes of its fan. Assign the contact once to an eligible extreme, charging the hidden position there, and count an unpaid position when no contact was so assigned. There is capacity one on each side. Thus to avoid the cost the nearest hidden mate must have a d-pair to an isolate supported at this very row.

Separately charge each turn between successive path pivots one if its first active cell in F (5) is below d. This cell connects the nearest other mate at each pivot to the nearest other mate at the other pivot (nearest in angular order to the common diameter). The mates can be hidden leaves. The cell is a genuine pair since the vertices lie on a three-edge tree path.

The total cost is at most B. Indeed G (4) includes the z, single and unused-slot costs. The extra z cost is actual unused capacity in the middle-active term of F (10), since a middle target there has a unique I pin. The extra hidden cost is unused capacity in F's 2(L₁+L₂)−r₀ bound: the r₀ deductions all belong to z rows, which were excluded in item 4. Even if one junction could serve both extremes in the geometric test, the same contact uses only one position. Finally the empty turn cells are distinct losses in F (5), not second-layer r positions. All of these are additive slack before the final summation. Each bad row costs at least one, and extra cost on a good row can be ignored.

Consider consecutive good rows j and k=j−g on one path, j>k, meaning no good row strictly between them. By G we have g≥2. Count all the row costs strictly inside this gap, and the turn costs with both pivot indices in [k,j]. Distinct gaps have disjoint costs. Let η=1/25 in radians. Call the gap small if all pivot angles in [k,j] are at most η.

**Gap claim.** Each small gap costs at least g.

We prove this by assuming a cost below g. Each interior row then costs exactly one and every indicated first cell is at least d. Write the path locally as

    …, M=P_{j−4}, P=P_{j−3}, X=P_{j−2}, Y=P_{j−1}, Z=P_j,
       R=P_{j+1}, S=P_{j+2}, …

with letters also serving as subscripts for angles and junctions. These sites exist even at the first and last tested rows. By G the angles at Y,Z,R are a,b,a respectively, with 0<a,b≤η, a≠b. The pivots Y,Z,R are unloaded and J_Y,J_R are selected. In particular

    XR=YS=1,    J_Y S=d,    p=Φ(a,b),
    Φ(x,y)=8D² sin(x/2) sin(y/2) cos((x+y)/2),
    p−δ=4D w(a) sin(a/2) sin(a+b).                             (2)

## 2. Small-angle tests

Throughout the small-gap argument

    D²<1.004,  D<1.002,  p<.0033,  d>.998,  .995<δ/p<1,
    .499 < w(x)/p < .501        (0<x≤η).                      (3)

Indeed p/D²≤2η², 0<δ<p by D+d≥2, and w(x)/p is the reciprocal of D cos(x/2)+√(1−D² sin²(x/2)). Now (2) gives (3). We use sin u/u>.998 for 0<u≤.08, and both sin u/u and cos u greater than .999 for 0<u≤.04, by the quadratic Taylor bounds.

No loaded pivot of angle x≤η can have a selected junction. An inner leaf at angular position v between 0 and x would be within d of it (a hidden leaf cannot be a unit support), yet the squared deficit from one equals 4D w(x) sin(v/2) sin((x−v)/2)<δ by (3), as in [2219 fan §2](../connected-four-edge-backbone-with-leaves-2219/fan.md).

For a three-edge chain with successive turns x,y, using the constant signed convention of G §3, its outer squared chord is D²−Φ(x,y). The function Φ increases strictly in each angle below π/3 as shown in G §3. The chord formula also applies if the final extreme mate is replaced by the nearest hidden leaf: the local turns use the actual smaller angles, and the two disjoint diameters still cross. If the chord is unit and the starting pivot has angle v to its other path neighbor, its junction is at d from the far end only if

    p−δ = 4D w(v) sin(y/2) sin(v/2+x+y/2).                     (4)

Indeed set the starting pivot to zero and first step to D. The junction is w(v) exp(−iv/2); the far end is D(1−exp(ix)+exp(i(x+y))). Expand the squared distance and use 2Dw(v)cos(v/2)−w(v)²=p. The reflected coordinates give the same identity. Whenever we apply this test the far end is a nonmate of both junction supports, so a d-tie forces that unit chord by the strict seam height comparison of F §1. This last fact follows also directly from the tree path: the far end is two path edges from the first support, four from the other, including with the final hidden substitution.

**Single test.** Consider a tested unloaded row of bend x with both neighboring pivots in the small gap. Denote by y,z their angular distances from this row to their nearest other mates. Assume that both flanking first cells have length at least d and one is unit. Then the row supports no single.

To see this, at the row, take its two diameter rays at angles 0 and x. The nearest other mate on the first side has vector D(1−exp(−iy)), and the one on the second has vector D exp(ix)(1−exp(iz)), up to reflection. The direction of a unit single must lie strictly between 0 and x: along the first ray the distance to the first mate is already strictly above one (square 1+2D(D−1)(1−cos y)), and it increases going away from the second ray, and similarly at the other side. All rays in question lie in an open semicircle by the diameter disk. Writing its angle as v, the single's distances to both mates are at most d. Thus

    δ ≤ 4D sin(y/2)[sin(y/2+v)−D sin(y/2)] ≤ 4D sin(y/2) v,
    δ ≤ 4D sin(z/2)(x−v).

Consequently v/x ≥ [δ/Φ(x,y)]·2D sin(x/2)cos((x+y)/2)/x, and the reflected estimate applies to (x−v)/x. The last factor is greater than .998 on each side. The two Φ's are p and at most p+δ in some order. The lower bounds therefore sum to more than .99(1+1/2)>1, impossible.

In particular Y supports no single, using the X,Y first cell and XR=1 at Y,Z. In this and later applications a nearest mate in a loaded fan is used even though it is not a vertex of H.

## 3. The neighboring row Y is not a z site

If it were, its cost of one would require Y to be a middle target at an I pin U. The unit witness S to Y forces a diameter mate of S among the two outer targets at U by [1908](../golden-ratio-middle-contact-1908/theorem.md), applicable by F (3).

We first show that this mate must be R. The direction YU lies strictly between YX and YZ: the radius-d step from Y toward X sees the nearest other mate at X strictly farther than d (subtract d² to get 2D(D−d)(1−cos y) in the notation of the single test). The same is true in the other direction. The same angular ordering applies since U is inside all the diameter disks.

Any other mate W of S is beyond R on its row, with YW≤d. Indeed it is in the same color block as Y, and no same-color pair is unit: by the active first cells of [2238](../near-diameter-active-strip-classification-2238/theorem.md), a unit within one tree has a connecting path of three edges. Also ZW≤1. Let U₀ be the radius-d step from Y toward Z. Then UW<U₀W: at Y the rays to R and W are beyond YX on the side away from YZ (the two successive opposite color blocks are ordered Y,R,W and X,Z,S, with other entries allowed), so turning from YZ towards YX strictly decreases the distance to W. All these rays are in the open semicircle of a diameter disk at Y.

If ZW≤d, strict convexity gives U₀W<d. If ZW=1, the angles in the three-edge chord Z,R,S,W are a and a bend having Φ with a equal to p, hence that bend is b. Therefore YW≤YR+RW=4D sin(b/2)<.082, and

    U₀W²−d² = [(D−d)YW²−dp]/D < 0

since D−d≤2(D−1)<p. This proves UR=d.

It follows that U lies on the bisector of YR at height H_d=√(d²−YR²/4) on the same side as Z, whose height is H₁=√(D²−YR²/4); the opposite side would give UZ>d. Let W now be any further d-target of U different from Y,R. It is not Z since

    0<ρ=UZ=(p+δ)/(H₁+H_d)<.004,    ρ>.99p

by (3), YR<.041. If ZW≤d then W has height at least (H₁+H_d)/2>H_d, so

    (YW²+RW²)/2 = 2d²+2H_d(height(W)−H_d) > 2d².

This is impossible even with one diameter: (D²+1)/2<2d², and W cannot be another common diameter mate by acyclicity. Since Z is unloaded we must have ZW=1. No isolate with that support can be a target: there is no arm at Z, and its E arc is strict against U by the endpoint argument in G §1 (it works for doubles as well). Thus W is active. As both sides at Z are seams, it cannot be an active jump corner. By the unit first-cell rule the chord starts from Z through Y or R and ends at the nearest other mate of X or S respectively. Its turns are a,b by Φ, so W lies within .041 of Y or R. This gives cos ∠UZW>.95: the ray ZW has cosine at least 1−.041²/2 with the corresponding mate ray at Z by the cosine law, and ZU differs from that ray by b/2≤.02. Hence

    1−UW² = ρ(2 cos ∠UZW−ρ) > p > δ,

another contradiction. This leaves only two targets at U, excluding the supposed middle contact. The proof works unchanged if S is terminal: in that case it has no mate W beyond R.

## 4. The one-cost forced pattern

We use (4) repeatedly. Denote the **full** angle at X by c. Let P* denote its nearest other mate to Y, so P*=P if X is unloaded and the closest hidden mate otherwise.

A mixed d-contact charged at Y toward the outward target P could come only from J_Z, since J_X itself supports P and there is no single. In fact

    J_Z P* ≠ d.

Otherwise ZP*=1 by projection, the two bends at Y,X would be a,b by (2) and strict increase of Φ, and (4) with v=b gives w(b)sin(b/2)=w(a)sin(a/2), impossible since w increases strictly and a≠b. The same argument applies to P in place of P*: a unit ZP would already force P=P*.

Now Y is non-z by §3. If its Y→P slot is available, it is unused, costing one. If excluded by r, X is singly loaded and the Y-side hidden position must be unpaid: its hidden mate P* cannot tie J_Z, and J_X is absent by the load. This too costs one. The inward slot Y→R is available since Z is unloaded, so it must be spent. The only possibility is J_X R=d. Thus X is unloaded by §2, P*=P, and

    w(c) sin(b/2) sin((c+2a+b)/2)
            = w(a) sin(a/2) sin(a+b).                         (5)

If c=b this forces b=a. If c=a, cancel w(a) and use product-to-sum: cos(3a/2)=cos(a/2+b), again b=a. Hence c differs from both. By G, g=2 would imply c=b and g=3 would imply c=a. We conclude g≥4. The switch PZ at X,Y is paid but not unit, since c≠b. Therefore PZ=d,

    Φ(a,c)=p+δ,     c>b.                                       (6)

Consider now the next interior row X, also of cost one. Its inward slot X→Z is available since Y is unloaded. It cannot be paid by a double: J_Y itself supports Z and J_P Z<PZ=d by projection. In this last comparison Z is within one of X,M, the supports of J_P. There is an actual unit support J_Y, so X is non-z.

Let M* be the nearest mate of P to X other than X, using M when P is unloaded. Neither M* nor M can be a d-contact of J_Y. Such a contact forces Y M*=1 and, if the contact is to M, forces M=M* by the first-cell rule. Write e for the bend at P from X to M*. Then Φ(c,e)=p. The right side of (4), apart from 4D w(a), would require

    sin(e/2) sin(a/2+c+e/2) = sin(a/2) sin(a+b).

But along Φ(c,e)=p the left side strictly decreases with c in this small range. Twice that side equals

    cos(a/2)[p/(2D²)+1−cos e] + sin(a/2)[sin(c+e)−sin c],

by product-to-sum and the formula for Φ. Here e decreases strictly with c, and sin(c+e)−sin c is strictly decreasing in c at fixed e and increasing in e at fixed c, since c+e<π/2. Comparing with c=b,e=a contradicts c>b.

Thus if X supports no single, both directions cost at least one: the inward slot is unused and the outward slot is unused or, if r excludes it, its corresponding hidden position at X is unpaid. In the latter event P is loaded and J_P absent. Therefore X supports exactly one single F₀ and can afford no additional cost. Necessarily

    F₀ Z=F₀ M*=d.

The first is the available inward slot. For the second, if P is unloaded use the outward slot (J_P supports M, J_Y cannot pay); if loaded use the required hidden position with J_P absent. Since Φ(a,c)=p+δ, and the X,P first cell Y M* is at least d, the single test forces Y M*=d. Thus e=a. The mate vectors from X are mirror images across the X bisector since the neighboring nearest bends agree. The common-distance unit single lies on that bisector and in the diameter wedge, as in the single test. Hence

    δ = 4D sin(a/2)[sin((a+c)/2)−D sin(a/2)].                 (7)

## 5. A numerical contradiction with uniform margins

Put ν=b/a and κ=c/b. All quantities are positive. Taking Φ(a,c)/Φ(a,b)=1+δ/p in (6) and replacing the b,c half-angle sines by their arguments gives

    1.995·.999² < κ < 2/.999²,       1.99 < κ < 2.01,

using (3) and the cosines of (a+c)/2 and (a+b)/2 in (.999,1). Next (5) gives

    .99 < ν[2+(1+κ)ν]/[2(1+ν)] < 1.01.

Indeed the ratio in the middle is the ratio of the two sine products with each sine replaced by its argument (all ≤.08); hence it is between (.499/.501)·.998² and the reciprocal. It increases in each variable. At ν=.8, κ=2.01 it is below .99; at ν=.84, κ=1.99 it exceeds 1.01. Thus

    .80 < ν < .84.

Subtract (7) from Φ(a,c)/2=(p+δ)/2, using

    sin(c/2)cos((a+c)/2)+sin(a/2) = sin((a+c)/2)cos(c/2).

Comparing the resulting (p−δ)/2 with (2) and cancelling gives

    2[D cos(c/2)−1] sin((a+c)/2) = w(a) sin(a+b).               (8)

In particular D cos(c/2)−1 must be positive. But D−1=p/(D+1)≤D²ab<1.004ab, whereas 1−cos(c/2)=2sin²(c/4)>.999² c²/8. Thus

    [1−cos(c/2)]/(D−1) > .49ν,

by κ>1.99. As w(a)>D−1, the ratio of the left to the right in (8) is strictly below

    (1−.49·.80)(1+2.01·.84) / [(1+.80)·.998] < .92.

This contradiction proves the gap claim.

## 6. Summation

On each path the sum of the bends is below π. Indeed by crossing of each pair of outer edges in three successive edges, the alternating-sign directions have turns all of one sign, as in G §3. A diameter of another tree strictly crosses every edge, so these adjusted directions all lie in one open semicircle. Thus the argument in G §4 applies to unequal bends as well: the successive turns of magnitude below π/3 are differences on one real interval of width π.

For any nonsmall gap choose a bend above η. If the common good-row angle b exceeds η, choose the starting j in every such gap, with no repetition. Otherwise only interior bends can exceed η and those interiors are disjoint. Consequently there are fewer than 25πh<79h nonsmall gaps. This count needs no assumption that a path has any good rows.

There are at least t−4h tested rows, and at least the number of good rows minus h gaps. Each bad row pays at least one. Each small gap pays at least one **extra** beyond its g−1 bad rows, using only its own disjoint costs. Thus B≥t−4h−h−79h=t−84h. Substitute in §1 and use b_F≤h and q≤h to obtain (1).

The [rational checks](verify.py) cover scalar bounds only. Run python3 -IB verify.py and compare with [replay.txt](replay.txt); the geometric argument does not depend on the diagnostic.
