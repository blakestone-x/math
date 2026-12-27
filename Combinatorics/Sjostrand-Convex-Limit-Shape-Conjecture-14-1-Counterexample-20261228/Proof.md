# Sjöstrand's universal convex Young-diagram limit-shape conjecture is false: four-square N-poset and exact downward curvature jump

Two independent cold mathematical/source audits passed on the exact frozen proof. No external verification or first-priority claim. No consequence asserted for the unresolved diamond conjecture.

## 1. Source and scope

Jonas Sjöstrand, *Monotone subsequences in locally uniform random permutations*, Ann. Probab. 51 (2023), DOI https://doi.org/10.1214/23-AOP1624; current primary https://arxiv.org/abs/2207.11505 and https://arxiv.org/pdf/2207.11505. Current 49-page arXiv v2 §14, PDF p.48, Conjecture 14.1 states that the limiting profile F'_max from Corollary 10.3 is always convex. Proposition 14.2 shows it would imply the triangular diamond conjecture, Conjecture 3.5. The counterexample here disproves the universal convexity conjecture only, leaving the diamond conjecture open. Definition 3.8 and preceding paragraph allow any open finite-measure domain and nonnegative integrable density. Theorem 10.2(b), Corollary 10.3 identify integrated limit and limiting column profile. Numbered pinpoints refer to current arXiv v2, not assumed identical journal numbering. Later author paper *Continuity of limit surfaces of locally uniform random permutations*, Adv. Appl. Math. 154 (2024) 102636, https://www.sciencedirect.com/science/article/pii/S0196885823001549, proves existence of a continuous maximizing surface for bounded density and support and refers to diamond Conj.3.5 as conjectural; it does not supply the convexity counterexample.

**Theorem.** There exists a compactly supported bounded probability density on four disjoint equal axis-parallel squares, constant on each, whose limiting integrated decreasing-subsequence count F_max(r) is C¹ in a neighborhood of some r₀>0, smooth on both punctured sides, with F''_max(r₀+) < F''_max(r₀−). Both one-sided second derivatives are finite negative numbers. Thus F'_max is not convex. Moreover there exist smooth compactly supported probability densities positive throughout the interior of a rectangular support for which F'_max is not convex, by finite-difference stability.

We use the classical Logan–Shepp–Vershik–Kerov limit for uniform permutations, a finite block-chain quota identity and the direct source theorem identifying F_max. No dependence on the conjectured diamond law. Exact live repository code searches 2207.11505, Sjostrand (ASCII), Sjöstrand monotone subsequences returned no matches; broad term locally uniform random permutations returned unrelated paths. Indexed WRS, certXiv, AIProofWatch, aiXiv, Hexagon and exact counterexample searches did not surface a matching result. Direct Left to Solve https://lefttosolve.com/p/arxiv-2207.11505 indexes this source, noting earlier elementary Mirsky-type work is not the diamond claim. Later 2024 author paper directly checked above. These checks are not a guarantee of priority.

## 2. Uniform-square input and exact finite comparability model

Define R(θ)=(2/π)(sin θ−θ cos θ), S(θ)=R(θ)+2cos θ, for 0≤θ≤π. The classical Logan–Shepp–Vershik–Kerov limit in row/column coordinates gives marginal scaled column length H for a uniform permutation by H(R(θ))=S(θ). R strictly increases from 0 to 2, H decreases from 2 to 0, and H(x)=0 for x≥2. This is the classical formula discussed also in source Eq.(37), there recovered conditionally on its own conjecture; our use is of the independently established classical theorem. Transposition symmetry of uniform permutation shapes gives the same profile for decreasing subsequences.

Define F₀(x)=∫₀ˣ H(z) dz for x≥0. Given a weight ω>0, put f_ω(x)=ω² F₀(x/ω). At interior 0<x<2ω,

f'_ω(x)=ω H(x/ω),            f''_ω(ω R(θ))=−(π−θ)/θ.

Indeed R'(θ)=2θ sinθ/π and S'(θ)=−2(π−θ) sinθ/π. The reward is increasing and concave (strictly so before saturation), flat after saturation. If a unit square has constant Poisson intensity γω², its maximum union of at most floor(x√γ) decreasing subsequences, divided by γ, tends in probability to f_ω(x). This follows by Greene's formula and classical Plancherel shape convergence, conditioning on the Poisson number of points. Uniformity on each compact interval of x follows from monotonicity and continuity by a finite mesh.

In reflected coordinates (x,−y), put squares A,B,C,D of side length one with lower-left corners (0,2),(2,6),(4,0),(6,4), respectively. Reflect back to ordinary (x,y). Every point in one square precedes every point in another in decreasing order exactly for the three ordered pairs A<B, A<D, C<D. The other pairs A,C; B,C; B,D are incomparable. All coordinate intervals are disjoint with positive gaps. This is the four-element N poset. Assign intensities γA²,γB²,γC²,γD² on these squares; positive letters A,B,C,D denote block labels and weights, while lower-case letters a,b,c,d below denote continuous chain quotas.

For a deterministic finite point set in these blocks, let L_i(k_i) be the maximum union size of at most k_i decreasing subsets within block i. Let L(k) be analogous globally. Exactly

(1)  L(k) = max Σ_i L_i(k_i)
     over nonnegative integers k_i satisfying
         k_A+k_C≤k, k_B+k_C≤k, k_B+k_D≤k.

For the upper bound, partition a chosen union into at most k actual chains (remove duplicate points). Their nonempty pieces within each block give quotas k_i and cannot use two incomparable blocks. For the lower bound, choose each local optimal union, disjointly partitioned into at most k_i chains. Replace vertex i in N by k_i mutually incomparable copies, corresponding to local chains (pad by empty chains if needed), and give copies in comparable blocks the same order as original blocks. The maximal antichains of N are exactly the three listed pairs. Any antichain of this blow-up comprises copies in incomparable blocks, so width≤k by the displayed inequalities (singletons covered as well). Dilworth's finite chain partition theorem gives a partition into at most k chains of copies. Each copy chain concatenates its local decreasing chains into a valid global chain by complete interblock comparability. Thus the chosen local unions are jointly feasible, proving (1).

Taking k=floor(r√γ), divide (1) by γ, use local uniform convergence and rescale quotas. Integer feasible points approximate every continuous feasible point by componentwise floors, since floor(x√γ)+floor(y√γ)≤floor(r√γ) for x+y≤r. Conversely every rescaled integer point is feasible continuously. By continuity and compactness the maximum converges in probability to

(2) F(r) = max [f_A(a)+f_B(b)+f_C(c)+f_D(d)]
    over a,b,c,d≥0, a+c≤r, b+c≤r, b+d≤r.

By source Theorem 10.2(b), this is exactly F_max(r) for the indicated density domain. Monotonicity permits setting a=r−c,d=r−b even if some rewards saturate. Put t_A=r−c and t_B=b. The constraint b+c≤r becomes t_B≤t_A, so equivalently

(3) F(r) = max [f_A(t_A)+f_C(r−t_A)+f_B(t_B)+f_D(r−t_B)]
    over 0≤t_B≤t_A≤r.

## 3. Exact nonempty family of weight choices

Let q=S(π/3)/R(π/3)=1+1/(√3/π−1/3). Then 1<q<8. For example π<22/7, √3>5/3 give R(π/3)>35/66−1/3>1/7. Set t=q, u=1, r₀=q+1. Choose

(4)  B=q/R(π/2), D=1/R(π/3).

On the independent B,D pair, at r=r₀ the unique optimal allocation to B is t and to D is u: their marginal derivatives equal q since S(π/2)=R(π/2)=2/π. All quotas are strictly interior and unsaturated. The implicit function theorem gives smooth independent pair optimizer T_B(r) near r₀. Differentiating f'_B(T_B)=f'_D(r−T_B),

(5) T'_B(r₀)=−f''_D(u)/[−f''_B(t)−f''_D(u)]=2/(1+2)=2/3.

For A,C choose sufficiently small α>0, and let β∈(0,α) solve

(6) S(β)/R(β)=q S(α)/R(α).

Existence and uniqueness follow because S/R strictly decreases continuously from infinity to zero on (0,π), R strictly increasing and S strictly decreasing and positive there. As α↓0, β↓0, and R(θ)~2θ³/(3π), S(θ)→2, so α/β→q^(1/3). Choose α small enough that

(7) [(π−β)/β] / [(π−α)/α+(π−β)/β] <2/3.

This is possible since the left side tends to q^(1/3)/(1+q^(1/3))<2/3, using q<8. This gives a nonempty one-parameter family of exact witnesses, not a numerical test. For a specific selection, take the first integer m≥2 such that α=1/m satisfies (7) with the unique β from (6); existence is proved above.

Set A=q/R(α), C=1/R(β). On the A,C pair at r₀ the allocation t,u again has equal positive marginal values by (6), giving unique strictly interior unsaturated optimizer. The smooth independent optimizer T_A(r) satisfies T'_A(r₀) equal to the left side of (7), hence T'_A(r₀)<T'_B(r₀). Both pair optima equal t at r₀. Thus

(8) T_B(r)−T_A(r)<0 for r<r₀, and >0 for r>r₀,

for all r sufficiently close to r₀. Pair optimizers are globally unique because the objectives are globally concave and strictly concave near these interior stationary points; if two maxima existed, their joining segment would be flat, contradicting the local strict curvature.

## 4. Strict downward derivative jump

Before r₀ the independent maxima satisfy (3), so on that interval

F_−(r)=max_x[f_A(x)+f_C(r−x)] + max_y[f_B(y)+f_D(r−y)],

where x,y range over [0,r]. After r₀ the independent maxima violate the inequality. A constrained maximizer must have t_A=t_B: if it had strict slack, either optimizer could move slightly toward its own independent maximum without violating the inequality unless already both were independent optima. Concavity gives strict improvement by uniqueness of independent maxima. Thus on this interval

F_+(r)=max_x[f_A(x)+f_B(x)+f_C(r−x)+f_D(r−x)], x∈[0,r].

Near r₀ the latter has a smooth unique interior optimizer because at r₀ the marginal derivatives match at t,u and the second derivative of the objective is strictly negative. These formulas apply exactly on their respective intervals. At r₀ the two expressions agree and have the same first derivative, by their envelope identities F'_−(r₀)=f'_C(u)+f'_D(u)=F'_+(r₀). Thus F is C¹ there.

Let a₀=−f''_A(t), b₀=−f''_B(t), c₀=−f''_C(u), d₀=−f''_D(u), all strictly positive. Differentiating the first-order equations and envelope rule gives

F''_−(r₀)=−a₀c₀/(a₀+c₀)−b₀d₀/(b₀+d₀),
F''_+(r₀)=−(a₀+b₀)(c₀+d₀)/(a₀+b₀+c₀+d₀).

The strict direction is particularly transparent from

−F''_− = min_x[a₀x²+c₀(1−x)²]+min_y[b₀y²+d₀(1−y)²],
−F''_+ = min_z[(a₀+b₀)z²+(c₀+d₀)(1−z)²].

The unconstrained unique minimizers x,y are T'_A(r₀),T'_B(r₀), different by (7). Imposing their equality strictly increases the minimum, by exactly

J=(a₀+c₀)(b₀+d₀)/(a₀+b₀+c₀+d₀) × (T'_B(r₀)−T'_A(r₀))²>0.

Consequently F''_+(r₀)=F''_−(r₀)−J. A convex F' must have its left difference quotient at r₀ at most its right difference quotient, contrary to this strict inequality. Thus source Conjecture 14.1 is false.

So far the density mass is M=A²+B²+C²+D². Normalize it to a probability density by dividing by M. The Poisson scale changes to γ/M; therefore F_norm(r)=F(r√M)/M. Its derivative remains nonconvex with the same curvature jump at r₀/√M. This constructs an actual probability law, not merely an artificial intensity. Fixed sample size is included in the source coupling theorem; alternatively couple the Poisson count and exact n by one infinite iid list so their symmetric difference is O_P(√n), and a union size changes by at most that many, negligible after division by n.

## 5. Smooth connected support by a strict finite-difference certificate

This strengthening needs no differentiability theorem for general F beyond the source. For an integrated profile F whose derivative has a convex representative, every equally spaced third finite difference is nonnegative:

Δ_h³ F(x)=F(x+3h)−3F(x+2h)+3F(x+h)−F(x)≥0.

Indeed the source's Theorem 11.3(c) says F is concave, hence locally absolutely continuous in the interior; Δ_h³ F is the integral over length h of the second finite difference of its convex derivative. Our piecewise smooth profile has, for z=r−r₀ small,

F(r₀+z)=F(r₀)+F'(r₀)z+(1/2)F''_−(r₀)z²−(1/2)J(z_+)²+o(z²).

At x=r₀−h the third difference cancels the first quadratic polynomial, while the third difference of (z_+)² at z=−h is 4h²−3h²=h². Therefore Δ_h³ F(r₀−h)=−Jh²/2+o(h²)<0 for all sufficiently small h>0. Pick one such h with r₀−h>0. The same after mass normalization gives a strict four-point certificate.

For two integrable densities ρ and ρ~ on a common bounded open box, couple Poisson sets at intensity γ by the shared minimum and independent residual processes. Their symmetric-difference cardinality divided by γ tends in probability to ||ρ−ρ~||₁. Changing one point changes maximum union size at each chain quota by at most one. Passing to source Theorem 10.2(b) limits yields

sup_{r≥0}|F_{ρ,max}(r)−F_{ρ~,max}(r)|≤||ρ−ρ~||₁.

(The deterministic bound holds for each r separately, hence their supremum.) Each fixed third finite difference changes by at most 8||ρ−ρ~||₁. Starting from our probability density, mollify with compactly supported smooth mollifier within a larger rectangular box, then mix with an arbitrarily small positive multiple of a normalized smooth bump strictly positive throughout the interior of that box and zero outside its closure. This yields compactly supported smooth probability densities converging in L¹ to the block law, and for small enough smoothing/mixing they retain the strict negative finite difference. They have connected rectangular support, are bounded and strictly positive throughout its interior. Thus no disconnected-support loophole is necessary.

## 6. Interpretation and scope

The finite-block optimization switches from two independent resources to a shared active bottleneck. Its second derivative jumps downward, disproving convexity of the limiting Young-diagram profile itself, not of integrated F (which is concave by the source). No conclusion on whether the diamond shape is triangular follows: Proposition 14.2 only gives universal convexity implies diamond conjecture. Classical Plancherel, Greene, Dilworth and Poisson coupling are prior; contribution under review is the weighted N-poset construction, exact cusp and stability. Both independent cold mathematical/source audits checked version/priority, finite quota identity, derivative signs and normalization. No numerical certification is needed.
