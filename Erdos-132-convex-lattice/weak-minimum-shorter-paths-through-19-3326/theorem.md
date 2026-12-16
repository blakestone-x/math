# Three shorter-path families for weak-minimum Erdős #132

**Theorem.** Let S be a set of n≤19 distinct planar sites whose three largest attained distances are normalized to D>1>d, and whose minimum is at least sqrt(D²−1/4)−sqrt(3)/2. Suppose its diameter graph is a forest with h nontrivial components and, after suppressing the strictly intermediate leaves of every diameter fan, it has a retained path with at least R vertices. Any one of the following pairs of lower bounds suffices for two distinct distances to occur on at most n unordered pairs each: (h,R)≥(5,7), (6,6), or (7,5), where the comparison is coordinatewise. No original hidden leaf, cut, pin, or mark restriction is imposed. This is not unrestricted Erdős #132.

Use the actual order R of a chosen retained path meeting one of these thresholds. Write μ for multiplicity, ρ=μ(1)−n and p=D²−1, δ=1−d², σ=D−1. The diameter is rare by the forest property. Suppose that both other top lengths have multiplicity at least n+1.

The local weak-minimum test of [3200][3200] excludes selected seams. Six genuine induced diameter edges certify D≤sec(π/12)<26/25: when h≥6 choose one per component in six distinct components; for h=5 choose v1v2 and v4v5 on the retained path, and one in each of the other four components. The two chosen path edges are induced in the original graph too (suppression simply removes intermediate leaves). As in the local comparison of [3282][3282], one angular gap of their projective directions is at most π/6. Orient the two edges making that acute gap; exchanging heads uses two distinct original cross lengths at most one, and the triangle inequality gives 2D cos(π/12)≤2. All local middle-band visibility inequalities of the cited packets now hold, in particular D²<2d²<1+d² when δ<p. For δ≥p use the original arbitrary-forest theorem [2081][2081], including equality.

## Original population and the low band

Write a for the number of active sites, t=a−u for the number retained, u for the number of hidden leaves, c for the number of cut endpoints, q for occupied jumps and g for cut components. Write B for the bare components, and T=h−B−1 for other nonbare components besides the chosen long component. Write a★ for nonbare stars, β=h−B, and s,b,w for missing true switches, vacant crossed legs and occupied arms, respectively; put M=s+b+w. The original residual set F consists of i pins and e+j supported isolates (e singles, j ordinary doubles). Write c=2q+x, with x≥0 and x=0 if q=0. There is no selected seam. In particular a★≤β−1, t≥R+2(h−1)+T, n=a+c+e+j+i.

At δ≤2p/3 the original inequalities (4) and (5) of [3202][3202] combine to
    μ(d)−n ≤ (n−a−c)+u+q−g−β−2h+a★−ρ−L−Δ
             ≤ n−t−c−2h−2 ≤ n−R−4h ≤ 0.
Here L,Δ≥0, g≥q and ρ≥1. These are the original charges with hidden leaves permitted. No bound on the number of ordinary doubles per vacancy is used in this step.

Now 2p/3<δ<p. Use the original [3202][3202] §3 at-most-one-double per vacancy, none at an occupied jump, so f=h−q−j≥0. Its original identity (5) is
    ρ = B−f−(g−q)−M−i−u.
Combine f≤B−M−i−u−1 with a≥R+2(h−1)+T+u, c≥2q, and n=a+c+j+e+i:
    n ≥ R+2h+2u+M+2T+q+e+2i.                      (1)
Since R+2h≥17, a middle-band failure with u>0 forces precisely n=19,h=5,R=7,u=1 and M=T=q=e=i=0. Then a=16, c=0, and j=3, f=2. We handle this row last.

## No hidden leaves: strict lower middle

Let 2p/3<δ<p−2σ². In this range D+d>2. Sum the local strip charge c−q+w from [3293][3293], the nonpin exterior charge a+e−(2h−a★+R−4)+3(s+b)+w, the pin-to-polygon cap 2i from [3307][3307], and the internal F diameter count |F|. These are local estimates, not the order-25/26 conclusions of those papers. In particular the R−4 rebate uses the genuine four-edge window about each of v3 through v[R−2]; any missing switch can destroy at most two marked rebates because its only relevant centers are the two middle vertices of its actual three-edge window. The terminal pivot and bare tests use adjacent actual terminal cells or actual arms and remain disjoint from these strict interiors even when R=5. The six-edge cap and all real distance/mark hypotheses have been reverified above. The pin estimate rules out an interior contact ray to an active or a cut site using only h≥3, δ≤p, D²<2d² and the actual cut mate, as detailed in 3307.

Using a≥R+3h−3−B, a★≤h−B−1, f+M+i≤B−1≤h−2, the sum gives
    μ(d)−n ≤ n−2R−5h+6−c+f+3(s+b)+2w+i
             ≤ n−2R−2h−c−2i ≤ 0.
The last inequality holds for all three pairs of lower bounds.

## No hidden leaves: upper middle

Let p−2σ²≤δ<p. Set N=n−R−2h. The three depth/size ranges give N≤2, ≤1, ≤0 respectively. By (1), s≤M≤N, and e+M+2i+2T+q≤N. If w>0 then q>0, so here w=1 and T=0 (in fact there is just one missing mark or arm). The combined strip and any occupied mixed-word exception costs at most c+w by the local actual-arm rules of [3319][3319]: a deficient jump saves at least one strip pair from c_J+w_J, and each actually passed unit mixed word charges its own missing arm at most once. Intact strips cost at most c. The actual direct vacancies and switch/direct-or-outer exceptions cost at most b+s by [3297][3297], [3306][3306] and the multiple-mark local use in [3323][3323]. Each tested passage requires its actual bounding units, so shortening the path cannot manufacture a passage, even at R=5.

The remaining standard nonpin exterior count is at most a−(R−4)+r+k as in the local slot argument of [3323][3323]. Here r counts populated strict interior columns restoring one allowed debit, and k counts additional full columns; any full column needs an actual single, hence k≤e. Real ordinary-double/exit and XZ/XYZ charges have terminal owners; strict interior columns are in true seam windows, so empty strict centers on the chosen path save a site each. A single at any true strict center needs both adjacent near switch marks missing by the five-vertex local lemma [3321][3321]. Thus r=0 if s≤1; if s=2 at most one strict center can have both missing switches (the common middle center of the successive switch windows). There is no need for the larger-order graph bound: pay |F| for internal F and at most 2i for pin exterior as above. Summing yields
    μ(d)−n ≤ r+k+M+2i−(R−4) ≤ r+N−(R−4).
For (5,7), the last expression is at most 1+2−3=0. For (6,6), r=0 and it is at most 1−2. For (7,5), r=0 and it is at most 0−1.

## The only middle-band hidden-leaf row

At n=19,h=5,R=7 there is exactly one hidden leaf H in the unique nonbare component, which otherwise is the retained path, all original marks are unit, and there are three ordinary doubles and no other inactive sites. There are no cuts or pins. As in [3325][3325], the [1899][1899] pinned diameter bound allows at most two active d-neighbors of H. The short-arc and two-circle arguments of 3325 give at most one double target per extreme of H's original fan, and that target must be unit to the extreme. Each ordinary double is supported at an endpoint of a terminal diameter; on this R=7 path the eligible positions are 1,2,6,7. The two extremes of the fan differ by two in path index, so at most one can be eligible. At most three d-pairs are lost when deleting H.

Delete only H. The top three ranks, weak minimum, all ordinary terminals/doubles and cuts/arms/legs are preserved as in 3325, while at most two original switch tests change. This follows directly by contracting a two-step same-direction diameter run; both real bounding turns remain and only their tested diagonals may change. Let S' denote the resulting order-18 set, with at most two missing switches. We do not assume that μ'(1)>18.

In the strict lower-middle band use the same raw no-hidden strip+exterior+internal bound before the richness budget enters. With h=5,R=7,f=2,c=w=i=0 and s'+b'≤2, it gives μ'(d)−18≤18−14−25+6+2+6=−7. Adding the three incident pairs is harmless.

In the upper band the same raw no-hidden exterior count gives at most a'−3+2 pairs: there is no cut, pin or single, so r=k=0. Internally the three actual ordinary doubles have at most two d-pairs. Indeed the local opposite-shore comparison of [3298][3298] says that two doubles at different jumps can tie only when the jumps are consecutive around a common bare component (each needs two true shared terminal endpoints). This test uses only the original actual unit-lens junction and four terminal cells, not an order or path-length assumption. At most one double is in each vacancy, so their d-graph is a subgraph of the induced graph of three vertices of the cyclic five-jump graph; such a graph has at most two edges. Thus μ'(d)≤a'−3+2+2=16 (a'=15), and μ(d)≤19 after restoring H.

Together these bounds rule out both μ(1)>n and μ(d)>n in every stated case, with the original weak minimum and forest conditions still required.

## Immutable references

[1899]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/exposed-targets-pinned-distance-degree-1899/theorem.md
[2081]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/high-deficit-arbitrary-diameter-forests-2081/theorem.md
[3200]: https://github.com/blakestone-x/math/blob/41d24f55552971f4358527d16a55f9ca24ae2e69/Erdos-132-convex-lattice/weak-long-retained-path-population-3200/theorem.md
[3202]: https://github.com/blakestone-x/math/blob/b507504edcc0303cd21f00f89fc274e2890ed5db/Erdos-132-convex-lattice/small-outside-population-third-rank-3202/theorem.md
[3282]: https://github.com/blakestone-x/math/blob/04ee6b38f79589e605b91c6020a2273564886fe5/Erdos-132-convex-lattice/one-bare-middle-deficit-3282/theorem.md
[3293]: https://github.com/blakestone-x/math/blob/bd45f811e28e93e24f6814e47fe9cde4da6d8b61/Erdos-132-convex-lattice/lower-middle-original-missing-mark-arm-rebate-3293/theorem.md
[3297]: https://github.com/blakestone-x/math/blob/d263eb833810a0e4854989ad37f4347cc06fc3b2/Erdos-132-convex-lattice/upper-middle-missing-vacant-legs-3297/theorem.md
[3298]: https://github.com/blakestone-x/math/blob/82f9d6ea60ab37ab9ccfc06b0d4643fc46c19bbc/Erdos-132-convex-lattice/upper-vacant-leg-forest-rebate-3298/theorem.md
[3306]: https://github.com/blakestone-x/math/blob/818113bb49443cb7db46a6206d34c7f66371a22e/Erdos-132-convex-lattice/upper-one-original-switch-3306/theorem.md
[3307]: https://github.com/blakestone-x/math/blob/9b2b326eef2e5c7ca51b4967256e438a108e6b13/Erdos-132-convex-lattice/strict-lower-middle-original-pins-3307/theorem.md
[3319]: https://github.com/blakestone-x/math/blob/2883ba292f0b1da3fa8c5fe58a3c3bf506381980/Erdos-132-convex-lattice/upper-three-or-more-occupied-arms-3319/theorem.md
[3321]: https://github.com/blakestone-x/math/blob/54eee8177952e8190496e4e4b16f917764b21138/Erdos-132-convex-lattice/one-good-mark-single-switch-3321/theorem.md
[3323]: https://github.com/blakestone-x/math/blob/fccb1069fd5903816790712b26cb63782e88f4ed/Erdos-132-convex-lattice/all-deficits-long-path-arbitrary-switches-3323/theorem.md
[3325]: https://github.com/blakestone-x/math/blob/e434385f0faa906ede706da75751dfba21456d41/Erdos-132-convex-lattice/nineteen-weak-minimum-long-path-hidden-leaves-3325/theorem.md
