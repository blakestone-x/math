# A quantitative full-law upper tail for six-mark joint Haar generators

December 19, 2026. Independently internally audited. In the ordered four independent uniform interior weights (plus endpoints 0 and 1) and normalized Haar-lattice model of 3835/3880, let G be the first homogeneous binomial generator count. Then for N≥2,
\[
 \Pr(G\ge N)\ll N^{-2}\log^6(2N).
\]
This is a quantitative upper refinement of [3929's existing unrestricted limiting-law moment cutoff](../six-mark-sharp-joint-haar-moments-3929/theorem.md), not the first proof of that cutoff. The compact balanced patch construction of 3912 already gives P(G≥N)≫N^-2. No matching logarithmic power, finite-degree moment bound, or priority claim.

Write 7/4≤q<2, ε=2−q, a=q/2, b=1−a=ε/2. We prove the uniform bound E G^q≪ε^-6. All constants not displayed as depending on ε are absolute. Use normalized charts (i₀,t), where t is dyadic, as in 3880. For either support split the proof covers candidates using finitely many strip/support/sign labels; sums over these labels use a dimensional factor uniform for q≤2. The chart's normalized Haar lattice is the image of the original lattice under the fixed linear lift, diagonal stretch, and covolume scalar determined by W and the chart labels (i₀,t), not by an individual candidate. Radius shells refer to this chart lattice, not to individual inward-ellipsoid shape distortions. At a fixed weight and chart, the chosen shortest primitive dual (use any deterministic tie rule) belongs to exactly one dyadic R shell and all candidates of that chart share that shell. Thus the qth powers of a chart's shell counts add exactly, with no Minkowski loss in the shell index. For R bounded the per-chart count is uniformly bounded and the total chart number M(W)≪1+log(1/η) for minimum adjacent gap η; E M²<∞ by P(η<x)≪x. These bounded shells may be removed at once.

## Balanced case: treat sign maxima as large coordinates

For an eligible difference take i₀ the largest positive unscaled coordinate and j₀ one largest opposite coordinate. Its common unscaled endpoint height H satisfies both original magnitudes ≥H/6 and |W_{i₀}−W_{j₀}|≤6t. From 3880 the normalized difference z has ||z||₂≤13√6 H, and normalization only enlarges the absolute coordinate relative to H before the common Haar scalar. Hence BOTH sign maxima satisfy |z_j|≥c||z||₂. The two candidate-specific pivots furnishing a robust column minor also have this same size property for a sufficiently small fixed c>0. Call a selected narrow coordinate large whenever it meets that bound. Fix the j₀ role by a finite union/partition if needed. We split a chart's balanced candidates according to whether either of its two selected strips uses a large coordinate; this split covers all candidates and can be made whenever such a coordinate occurs, regardless of whether that coordinate belonged to the robust-minor pair.

If a selected coordinate is large, 3929's balanced case 1 ball+strip proof applies using its size only. In particular a selected sign maximum qualifies. Retain 3929 notation b_J,b_K for the two triple exterior volumes, A_J,A_K for padded normalized widths and K_R=R^(4/3). Up to sign exchange, the count on a shell is O(A_J² A_K). Conditional Pareto-3 domination for the two widths is as in 3916, by joint tail ≤ minimum of marginal tails and layer-cake, no independence assumption. The angular projections on the disjoint support unit circuits have joint bounded density. For p=q or 2q,
\[
 \int_{-1}^{1}\min(K_R,C(d|x|)^{-2/3}y)^p\,dx
 \ll K_R^{p-3/2} y^{3/2}/d,
\]
uniformly here because splitting at (Cy/K_R)^{3/2}/d gives denominator 2p/3−1≥1/6; if split exceeds 1 the crude bound suffices. Multiply the two integrals and integrate common Pareto Y: its third moment truncated at K_R costs O(log(2R)), and Y>K_R costs O(K_R^-3) using the two crude cap powers. Unfolding the marked dual mass O(R^-4) yields qth-moment contribution
\[
 \ll R^{4q-8}\log(2R)/(b_J b_K)
\]
before weight integration. This uses only fixed-dimensional bounds and no divergent ε constant.

If neither selected coordinate is large, both robust-minor pivots and both sign maxima lie among the four unselected labels. Hence the full row wedge a₀ of the two selected coordinates is uniformly bounded below by complement Plücker, and BOTH unselected pairs contain their support's designated maximum at distance ≤6t from the anchor. The far-pair case of 3929 is unnecessary in this split. Use its balanced case 2 double-strip bound. To track q uniformity, the conditional squared width exponent 2q is at least 7/2: integrating the Pareto-3 tail up to K_R supplies
\[
 \mathbb E[A(D,3)^{2q}\mid\nu]\ll K_R^{2q-3}\min(D^{-2},K_R^3),
\]
with denominator 2q−3≥1/2. Cauchy and the projected row wedge yield the shell qth moment with factor R^(4q−8) and angular integral of κ^-q min(D_J^-1,R²) min(D_K^-1,R²); κ is distance of ν from the chosen row span. The omitted factor a₀^-q is bounded. The 3929 Gaussian disintegration on the two circuit coordinates has bounded product density after the radial annulus restriction. Conditional on these two scalar coordinates, the other two-dimensional projected Gaussian has axes σ₁≥σ₂, product comparable to c_J c_K and larger one comparable to max(c_J,c_K), where c_S is the absolute circuit coefficient at its selected index. This follows from the complementary-block singular-value identity in 3929's balanced case 2. For any mean shift its small-ball probability is ≪min(1,r/σ₁)min(1,r/σ₂). Integration of q r^(-q-1) against this bound over [0,σ₂], [σ₂,σ₁], [σ₁,∞) supplies constants O(1/(2−q)), O(1/(q−1)), O(1), respectively, times σ₁^-1 σ₂^(1−q). Consequently its negative qth moment is ≪ε^-1(c_J c_K)^(-q/2). The inequality follows by ordering c_J,c_K and using q/2≤1. Each capped Gaussian reciprocal costs O(log(2R)), with independent first two scalar projections, and b_S^-1 factors are extracted exactly as in 3929 (bounded b_S upper). The circuit coefficient identity c_S=δ_S/(b_S times the full Plücker norm), with δ_S the unselected pair minor, gives the shell qth moment contribution
\[
 \ll \varepsilon^{-1} R^{4q-8}\log^2(2R)
  (\delta_J\delta_K)^{-a}(b_J b_K)^{-b}.
\]
All other constants in the projection and cap steps are chart-dimensional and uniform in q since a₀≥c, q≤2 and the Gaussian transformations used here are measured by the displayed axes.

## Balanced chart occupancy integrates with a factor t

In either split each support S contains a designated near maximum at distance ≤6t from the anchor. Its triple exterior volume satisfies b_S^-1≪1+t/diam(S): choose a partner at distance at least half the span and use the exact minor formula, with that near column having t+d_j≪t. In the no-large case its unselected pair contains that maximum, hence δ_S^-a≪1+(t/gap_S)^a by the same minor formula. For t≤2 the factors after these substitutions are dominated, with absolute constants uniform in q, by a product over the two supports of
\[
 F_S=1+\operatorname{diam}(S)^{-1}\quad\text{(large case)},\qquad
 F_S\ll \operatorname{gap}_S^{-a}\operatorname{diam}(S)^{-b}\quad\text{(no-large)}.
\]
Here the latter notation denotes any upper factor used for that support; the latter dominates the product of the two parentheses above once all gaps/spans lie in (0,1]. Temporarily drop ordering, summing over at most 4! permutations to put the four free uniforms in fixed labels; support variables are then independent, with 0 and 1 fixed.

For a triple with all three coordinates free, conditioning on any designated variable x gives a uniform conditional bound O(1) in the large case and O(ε^-1) in the no-large case. For inverse diameter, diameter dominates the larger of the two absolute differences to x, whose reciprocal is integrable over a bounded square. For the no-large factor, take u equal to the pair difference and v equal to the difference of one pair member from the remaining vertex. With x fixed this is a determinant ±1 affine coordinate change in the two remaining variables, whether or not x belongs to the pair, and diam≥|v|. Thus integration of |u|^-a |v|^-b costs at most C/((1−a)(1−b))≪ε^-1 on a fixed bounded box. An unconditional triple with one fixed endpoint obeys the same bound by treating the fixed coordinate as conditioned. A triple with both endpoints has diam=1 and a single uniform, whose gap power has integral O(ε^-1). Finally, for a triple with exactly one fixed endpoint, if its designated value x has distance ≥1/4 from that endpoint, it must be free and diam≥1/4. Conditioning on x, the pair gap is either bounded below by 1/4 (if it equals the x-endpoint gap) or is the distance of the only other free coordinate to a fixed point, giving O(ε^-1) in the no-large case by an elementary one-dimensional gap integral. The large case is bounded.

If both endpoints fall in the same support, the other support has three free variables; integrate its designated maximum first over the interval of length at most 12t centered at the opposite maximum using the uniform conditional bound just proved. Then integrate the other support unconditionally. If endpoints split, for t≤1/24 and |x_J−x_K|≤6t, at least one designated maximum has distance ≥1/4 from its own endpoint (two distances <1/4 would make the gap >1/2). Split according to this choice. Its designated value is free and fits the same interval length at most 12t, with the away-from-endpoint conditional estimate; integrate the other triple unconditionally. For t>1/24 the unconditional product bounds suffice, with a factor 24 to retain t. Therefore the integrated product restricted to chart occupancy is O(t) and O(ε^-2 t), respectively. Fixed endpoints, signs, and the two choices of conditioning only change dimensional constants.

Combining the two balanced branches gives for every fixed chart scale t and anchor,
\[
 \mathbb E[G_{t,i_0,R}^{q}]\ll t\,\varepsilon^{-3}R^{-4\varepsilon}\log^2(2R),
\]
with any finite sign/strip decompositions absorbed in the constant. For each chart add the qth powers across unique radial shells: Σ_R R^-4ε log²(2R)≪ε^-3 by dyadic geometric summation with quadratic index weight. Thus E G_{t,i₀}^q≪t ε^-6. Take the L^q triangle inequality over anchors and all dyadic t≤2; Σ_t t^(1/q) is bounded uniformly for q≤2. This gives E G_bal^q≪ε^-6 without a chart count logarithm or a tiny-gap split for balanced candidates.

## Unbalanced case

Singleton supports contribute O(1) by 3916. For 2+4, use the improved antichain area and shell bound in 3929 unbalanced. Its conditional Pareto-3 envelope contributes E[Y^(q+1)]≪ε^-1, by integrating the t^-3 tail (or exact Pareto). The circle factor ∫min(1,z/|cos φ|)^q dφ≤C q/(q−1) min(1,z) is uniformly bounded by C min(1,z) on our q interval; the d₀ density gives ∫₀¹ d₀^-q/3 dd₀≤3. Remaining fixed-dimensional operations and a₀^(1−q/3) (a₀ a bounded row wedge) cost uniformly, so the qth-moment of a marked chart shell after angular/shape integration but before weights is
\[
 \ll \varepsilon^{-1}R^{-8\varepsilon/3}/b_0,
\]
where b_0 is the exterior volume of the complementary triple. The pinned 3929 inverse-span calculation integrates 1/b_0 in a fixed chart under occupancy at cost O(log(2+1/t)), independently of q. Specifically b_0≳t diam(T) and E[1/diam(T); gap(P)≤6t]≪t log(2+1/t), by bounding the diameter below by the maximum of two coordinate differences when the pair lies in the triple, or integrating a free outside coordinate or conditioning on the one involved inner coordinate otherwise. This integral has no q-dependent factor.

For the sum use the fixed-weight chart convexity G_unbal^q≤M(W)^(q-1) Σ_chart G_chart^q (finite other choices absorbed). Now partition each chart exactly into its unique radial shells before applying estimates. On η≥R^-8, M^(q−1)≪log(2R) and t≥η/6≳R^-8. Sum the fixed-scale inverse-volume bound over dyadic t in this range: Σ_t log(2+1/t)≪log²(2R). The resulting good-shell total is O(ε^-1 R^-8ε/3 log³(2R)). On η<R^-8, the deterministic chart count O(R^4) and marked shell mass O(R^-4) give summed contribution O(R^(4q−4) E[M^q;η<R^-8])≪R^(4q−12)log²(2R), uniformly since P(η<x)≪x and q≤2 (dyadic sum over smaller gaps). This is summable uniformly. Summing the good-shell bound yields ε^-1·O(ε^-4)=O(ε^-5).

Together the two cases imply E G^q≪ε^-6. For large N choose ε=1/log N≤1/4; Markov gives N^-2 e ε^-6. Enlarge the constant on bounded N. This proves the full joint tail, not a new moment cutoff or convergence rate in arithmetic samples.

## Verification and scope

An independent internal reconstruction checked the large-coordinate split, conditional support integration, uniform moment constants, and the exact partition by each fixed chart's shortest-dual shell. This is a quantitative theorem for all random weights in the limiting law. The finite-degree arithmetic counterpart and the necessary logarithmic factor, if any, are not determined.
