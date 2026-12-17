# A nonpersistent three-edge wetting chain is dry near its common tip

December 17, 2026. This is not the general three-edge nonpersistent theorem.

## Ray statement

Let 0,1,2,3 be the ordered labels on a planar outgoing graph ray, with ordered Lipschitz interface thresholds u_1≤u_2≤u_3. The actual interfaces are the jumps over each maximal coincident block of thresholds. Assume u_i=o(x) and ess sup over (0,r) of |u_i'| tends to zero as r→0. Assume the local pressure-adjusted minimality inequality with residual at most C(Σ_i∫|v_i−u_i|)^2 for compact ordered graph edits staying in the cone. Suppose the pressures are all equal (so there is no linear pressure term), and the positive analytic metric tensions are functions of x only, with
σ_{01}=λ_1 s, σ_{12}=λ_2 s, σ_{23}=λ_3 s,
σ_{02}=(λ_1+λ_2)s−d_1, σ_{13}=(λ_2+λ_3)s−d_2,
where the λ_i are positive constants, s(x)>0, and d_1(x),d_2(x)≥0 with d_1(0)=d_2(0)=0. The analytic σ_{03}(x) is only subject to the metric inequalities and is additive at the tip, hence the frozen chain genuinely permits a three-edge route. Multiplying all tensions by a common positive analytic function of x is already allowed. Arbitrary positive analytic area density is harmless in the usual quadratic repair bound.

Then, after shrinking the ray, each of the two consecutive gaps is identically zero or strictly positive. Consequently the interface network consists of finitely many analytic graphs up to the tip along this ray, with no accumulating curve tips or contact switches. In fact the distinct branches here are horizontal. The statement is local to an outgoing ordered ray; wherever the cone and ray extraction for planar partitions (3540 and 3518 as used by 3557) holds and these hypotheses are satisfied in ray coordinates, it gives local analytic finiteness there.

## Proof

Write S(p)=√(1+p²), p_i=u_i' almost everywhere. When graphs coincide their derivatives coincide almost everywhere on the coincidence set. Given a smooth compactly supported common height translation of all three graphs by tφ(x), the coincidence pattern is unchanged, and for both signs of sufficiently small t this remains an ordered competitor. The quadratic remainder is O(t²). Differentiating at t=0 gives distributionally P'=0, where the total vertical momentum P is the sum over actual jumps of σ times p/S(p) on its graph. The differentiation is valid by bounded derivatives and the unchanged contact partition; no assumption of already locally finite switches is made. The small-slope limit implies the constant is zero. Thus P=0 almost everywhere.

Let h_1=u_2−u_1 and h_2=u_3−u_2. The analytic difference d_1−d_2 is identically zero or has a fixed sign on a sufficiently small right ray. By reflecting vertical coordinate and reversing the chain if necessary, assume d_1≥d_2 there. Suppose J=(a,b), with 0<a<b near the tip, is a component of h_1>0 of length ℓ, with both endpoints interior to the ray. Define w=(λ_1u_1+λ_2u_2)/(λ_1+λ_2) on J. Replace u_1,u_2 by w and keep u_3, leaving all graphs unchanged off J. This is ordered and Lipschitz; both endpoints fit because h_1(a)=h_1(b)=0. The endpoints are positive, so the edit is compactly supported in the ray. The graphs remain in the cone since heights are convex combinations in the given cone. The image gap w<u_3 is strictly positive throughout J since u_1<u_2≤u_3 there.

At a point of h_2>0 the old energy minus the new energy per horizontal length is
s[λ_1 S(p_1)+λ_2 S(p_2)−(λ_1+λ_2)S(w')]+d_1 S(w').
It is at least c_0|p_1−p_2|² uniformly (d_1≥0). Here c_0>0 comes from strong convexity of S on the uniform bounded-slope range, the fixed positive λ_i, and the positive lower bound of s near zero.

At a point of h_2=0 in J the old jumps are the singleton first graph and the merged upper pair. The post-edit jumps are the merged lower pair and singleton third graph. As p_3=p_2 almost everywhere there, the exact difference is now
s[λ_1 S(p_1)+λ_2 S(p_2)−(λ_1+λ_2)S(w')]+(d_1−d_2)S(w')+d_2[S(w')−S(p_2)].
Since P=0, at these points
λ_1 s p_1/S(p_1)+[(λ_2+λ_3)s−d_2] p_2/S(p_2)=0.
Both coefficients are strictly positive, so p_1 and p_2 have opposite signs unless both zero. In particular max(|p_1|,|p_2|)≤|p_1−p_2|. As w' lies between p_1 and p_2 and |S'(p)|≤|p|, the absolute value of the last difference of S is ≤|p_1−p_2|². At sufficiently small x, d_2≤c_0/2, and the term (d_1−d_2)S(w') is nonnegative. The energy gain is again at least (c_0/2)|p_1−p_2|². This is why the larger-discount gap is pooled first.

The total energy gain is at least (c_0/2)∫_J |h_1'|². The L¹ graph change is exactly ∫_J h_1 (the displacements of the first two graphs add to h_1), and its square is at most C ℓ³∫_J |h_1'|² by Cauchy–Schwarz and Poincaré with zero endpoint traces. For small ℓ, the strict gain exceeds the quadratic remainder, a contradiction since h_1 is positive on J and cannot have derivative zero almost everywhere. No such bounded component occurs arbitrarily near the tip. It follows that h_1 is permanently zero or permanently positive on a smaller ray.

If h_1 is permanently positive, bounded h_2 components can be pooled by the λ_2,λ_3 weighted mean without crossing u_1; throughout the interior both gaps were open and loss is bounded below by strict Jensen plus d_2, so there is no contact-swap term. This again excludes bounded components of h_2 near zero.

If h_1 is permanently zero, write l=u_1=u_2 and g=u_3. The effective two elementary tensions are a_1=(λ_1+λ_2)s−d_1 and a_2=λ_3s, and the dry tension is σ_03≤a_1+a_2. On any bounded component J of g−l>0, set p=l', q=g', α=a_1(0), β=a_2(0), and use the dry competitor v=(αl+βg)/(α+β), which preserves the endpoint data and the cone. The zero total momentum on J gives a_1 p/S(p)+a_2 q/S(q)=0. In particular pq≤0 and |p|,|q|≤|p−q|. Uniformly near the tip, αp+βq=o(1)|p−q|: replace α,β by a_1,a_2 at a cost o(1)(|p|+|q|), and replace p,q by p/S(p),q/S(q) at the same type of cost by the uniform small-slope limit. Thus v'=o(1)|p−q|. Pointwise,

a_1 S(p)+a_2 S(q)−σ_03 S(v') ≥ (a_1+a_2−σ_03)+c(p²+q²)−C|v'|² ≥ c'|p−q|²

for all sufficiently small x (decrease c'>0 if needed). We used positive lower bounds on the two tensions and S(t)−1 bounded above and below by constant multiples of t² on the slope range. The L¹ change of the three original thresholds is bounded by C∫_J(g−l), so the same quadratic repair loses at most Cℓ³∫_J |p−q|². This excludes any bounded excursion here as well. Therefore on a sufficiently small ray each gap is either always closed or always open.

On that ray the final blocks are isolated. Translate any one block vertically by a small smooth compactly supported test variation, permissible for both signs since its two adjacent distinct gaps are positive on the compact support. Its momentum is separately constant by the same first-variation argument (with the tension of its actual jump). By the tip slope limit the constant is zero, so each block has zero slope almost everywhere. Accordingly each branch is horizontal, and extends analytically to the tip. With the stated common tip heights, this further implies that distinct positive gaps on the final ray are impossible: all thresholds tending to the same zero height and constant must coincide. In that common-height setting the ray is therefore completely dry near the tip.

## Examples, prior scope, limits

For four ordered labels take any κ>0 and σ_ij=(j−i)−κ(j−i−1)x², i<j, symmetrically. Near x=0 all tensions are positive, ordered triangle defects are κx², and nonordered triangles have strict slack at zero, hence locally. This corresponds to λ_i=1, s=1, d_1=d_2=κx². It is nonpersistent for every nonzero x despite the full three-edge frozen route, so this is neither the 3550 two-edge theorem nor the 3557 additive-persistent theorem. Varying s and replacing σ_{03} by a metric-compatible analytic function keeps the scope. Taking d any nonnegative analytic germ at zero allows arbitrary even order vanishing, including d identically zero; unequal discounts are allowed by the proof. There is no claim for unequal pressures, y-dependent prices, multi-branch frozen intervals, or m>3: for a longer chain collapsing an interior pair may split two adjacent contact groups, increasing the count of active jumps.

The comparison is not a branch-force transfer. Its key device is local weighted pooling with a controlled change of contact type: the analytic ordering of discounts and zero total vertical momentum prevent a leading slope-linear error even when collapsing one gap opens a previously closed neighbor. [3550](https://github.com/blakestone-x/math/tree/5a9d54b6e6219897f90e7f84db7b85e1f7e3e170/Square-Partitions/analytic-nonpersistent-two-edge-wetting-3550) and [3557](https://github.com/blakestone-x/math/tree/8b8b15b57e8b2a63df4a33ec28b21746e42395c2/Square-Partitions/persistent-chain-analytic-wetting-3557) supply context, not this proof. Related sources are the ordered [multiple membrane problem of Savin and Yu](https://arxiv.org/abs/1801.05523) and their [planar free-boundary regularity theorem](https://arxiv.org/abs/2109.10182); those are different membrane energies. No historical priority claim is made.
