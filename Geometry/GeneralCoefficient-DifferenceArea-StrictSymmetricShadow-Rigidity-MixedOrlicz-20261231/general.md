# Exact planar symmetric difference-area maximum for general coefficient domains

This generalizes the strict-shadow rigidity proof in freeze.md. The original Lp equality instance is prior work, with exact proof transport in KitaKen1/lp-rogers-shephard-conjectures-lean commit c646c668c0568b8533bf5534abcf02aab4d2df72, lean/LpRogersShephardFC.lean lines108–128 and lean4web/LpRogersShephardEquality.lean theorem conjecture5_proved. Its method uses parameter-fiber volume equality and endpoint-fiber rigidity. Our alternate mechanism is a strict area-preserving shadow deformation with fixed optimizing slice coefficients, and it has the following broader application.

## Theorem

Let D be a compact convex subset of the nonnegative quadrant with the following properties.
- It is downward closed: if (α,β)∈D and 0≤α'≤α, 0≤β'≤β, then (α',β')∈D.
- Its coordinate maxima a=max_D α and b=max_D β are strictly positive.
- For each u,v>0 there is a point with α,β>0 maximizing αu+βv on D.
- If a point (α,β)∈D with α,β>0 maximizes both positive linear functionals (u,v) and (u',v') (all coefficients positive), then these two normals are positive scalar multiples of one another.
These last two hypotheses will be called positive attainment and positive normal uniqueness, respectively. They allow nonsmooth D; no coordinate exchange symmetry is assumed.

For a compact convex planar body K with interior, symmetric about a point and containing 0, define
N_D(K)={αx−βy : (α,β)∈D, x,y∈K}.
Then
|N_D(K)|/|K| ≤ a²+b²+2|D|,
with equality if and only if K is a parallelogram with a vertex at 0.

## Proof of maximization and rigidity

The set N_D(K) is compact and convex by the same convex-combination argument as Section1 of freeze.md; its support is h_D(h_K(u),h_K(−u)), where h_D denotes the support of D in the first quadrant. It has interior because aK⊂N_D(K). The ratio is unchanged under any invertible linear change of coordinates, fixing the origin.

Existence of a maximizer follows from standard planar compactness, as follows. For each K, write K=c+C where C=−C is a centered convex body. By the centrally symmetric version of John's ellipsoid theorem there exists an origin-centered ellipse E⊂C⊂√2 E. (Alternatively choose any uniform dimensional ellipsoid normalization.) Apply an invertible linear map sending E to the unit Euclidean disk B. Then B⊂C⊂√2B and |c|≤√2 because 0∈K. Thus all normalized K lie in 2√2B and have area≥π. The Blaschke selection theorem yields a Hausdorff convergent subsequence of any maximizing sequence; the limit is a compact convex body of positive area, contains 0, and is centrally symmetric (pass the bounded centers c to a convergent subsequence). The ratio is finite uniformly since N_D(K)⊂(a+b)2√2B. Area is continuous under Hausdorff convergence of planar convex bodies; N_D(K) also continuous because support functions converge uniformly, as is clear from Lipschitzness of h_D on bounded inputs. The ratio attains its supremum.

Let K be a maximizer. The argument of Sections1–5 of freeze.md applies verbatim with feasible coefficient pair in D instead of the nonnegative ℓ_q unit ball. Here are the exact substitutions, to check every place where p or q was used:
1. The representation of N_D is now its definition, proved convex above. Its vertical projection is fixed in every horizontal shadow with fixed vertical projection of K_t. The common maximizer lemma (right-slice convexity, left-slice concavity, continuity and midpoint equality) is independent of the coefficient shape, so remains valid. When K_t are fixed-area centrally symmetric bodies, global maximality of K forces |N_D(K_{−δ})|=|N_D(K_0)|=|N_D(K_δ)| and hence the common optimizer condition.
2. For positive h_K(1,s) and h_K(−1,−s), choose α,β>0 maximizing the coefficient support, using positive attainment. As in Section1, the same tuple is optimal for every t and the supporting normal s_t=−r_t'(y) where the right boundary differentiable. The two support values remain positive for sufficiently small t about 0 by their explicit affine dependence on t (not required for all t). The same coefficient point maximizes over D. Positive normal uniqueness implies the support-value pair remains on its original positive normal ray, so the ratio remains constant near 0. No Hölder formula is needed.
3. Section2's translation contradiction, eliminating nonextreme origin, uses exactly this constant ratio near 0. The supports at the chosen y have explicit values h_++t and h_−−t, both positive in a small interval, so their ratio strictly changes.
4. Sections3 and4 (exposed/nonexposed coordinates, positive denominator W(y)=C r(y)−d y, curvature measure μ, tent perturbation η, fixed area) use no property of coefficient domain, and thus stay unchanged.
5. Section5 derives (η/W)'=0 from constant positive-support ratio near t=0 for each chosen differentiability point. Its support functions H_t and H_t−2D_t are affine in t, so comparison at arbitrarily small nonzero t is enough. The arguments propagating to affine exterior pieces and using ∫η=0 stay unchanged.

Consequently any maximizer must be a parallelogram with a vertex at 0. This argument is independent of the previously established inequality for Lp; it establishes existence and the whole maximality conclusion under the coefficient hypotheses.

For computation, normalize a vertex-origin parallelogram to K=[0,1]². Then αK−βK=[−β,α]². In the positive-positive quadrant the union over D is [0,a]² and in negative-negative it is [−b,0]², using the attained coordinate extrema and downward closure. In the positive-negative quadrant its coordinates (x,−y) describe exactly D by downward closure (nonnegative x≤α, nonnegative −y≤β). The remaining negative-positive quadrant also has area |D| by coordinate reflection. These quadrants overlap only on sets of area zero. Hence |N_D(K)|=a²+b²+2|D|. Affine invariance makes all vertex-origin parallelograms equal. Since some maximizing K exists and every maximizing K is of this form, the formula and complete equality characterization follow.

## Corollary: strictly convex Orlicz addition, including unequal generating functions

Let φ1,φ2:[0,∞)→[0,∞) be finite convex strictly convex functions with φi(0)=0, φi(1)=1. These are strictly increasing: for 0≤s<t, strict convexity with 0 gives φi(s)<(s/t) φi(t) for s>0; positivity for t>0 follows strict convexity/nonnegativity by contradiction from any zero at t>0. In particular φi are unbounded and continuous on [0,∞) (right continuity at 0 follows convexity and nonnegativity). Define
A={ (s,t)≥0: φ1(s)+φ2(t)≤1 },
D={ (α,β)≥0: αs+βt≤1 for every (s,t)∈A }.
Both are compact convex downward-closed domains with coordinate intercepts 1. Compactness of A follows unboundedness, and compactness of D from points (1,0),(0,1) in A. The set A contains the positive simplex s+t≤1 because φi(s)≤s for s≤1, so D is a subset of [0,1]²; it contains the positive simplex α+β≤1 because A⊂[0,1]²; in fact coordinate intercepts are both 1. The functional h_D(u,v) for u,v≥0 is the gauge of A, equivalently the unique nonnegative number h with φ1(u/h)+φ2(v/h)=1 if (u,v)≠(0,0), and h=0 at zero. We justify this below along with the coefficient conditions.

For u,v>0, let γ>0 put z=(u/γ,v/γ) on the upper level boundary of A. Such γ exists uniquely by continuity, strict increase and unboundedness. Both z_i>0. Finite convex φi admit a finite subgradient w_i at each such positive point, and w_i≥φi(z_i)/z_i>0 by the subgradient inequality at 0. For any x∈A, subgradient convexity of the sum implies
w·(x−z) ≤ φ1(x1)+φ2(x2)−1 ≤0.
Therefore d=w/(w·z)>0 lies in D and d·z=1. Every d'∈D has d'·z≤1, proving positive attainment and h_D(u,v)=γ. If u or v is zero, the coordinate maxima 1 show the gauge identity directly. The coordinate intercepts of D are 1 because A⊂[0,1]² and includes (1,0),(0,1).

For positive normal uniqueness, suppose d∈D, d>0, maximizes two positive functionals u,u' (considered as 2-vectors). Normalize each vector by its positive gauge γ,γ' to z,z' in A. By the preceding identity d·z=d·z'=1. If z≠z', their midpoint z0 has strictly positive coordinates and φ1(z01)+φ2(z02)<1 by strict convexity of the sum, so z0 can be increased slightly in each coordinate while remaining in A, contradicting d·z0=1 and d∈D. Thus z=z', so u,u' are positive scalar multiples. All theorem conditions hold.

Hence for generalized Orlicz difference addition, defined by the support h in the preceding equation with u=h_K(v), v=h_K(−v), the exact sharp area ratio over centrally symmetric planar convex bodies containing 0 is
2+2|D|,
and its equality cases are exactly parallelograms with a vertex at 0. This includes unequal generators φ1,φ2, not necessarily symmetric addition. For φ1(s)=φ2(s)=s^p with p>1, A is the positive ℓ_p disk, D the positive ℓ_q disk, and |D|=Γ(1+1/q)^2/Γ(1+2/q), recovering the prior Lp equality. Our new theorem is the general coefficient-domain statement, not the already established Lp case.

No claim for arbitrary nonstrict φ, for coefficient domains failing positive attainment/normal uniqueness, higher dimensions or nonsymmetric bodies. The upper bound for ordinary same-function Orlicz addition by shadow systems was already noted in source arXiv2607.03582v1 Remark5, citing Jin–Yuan. This proof gives strict equality and mixed/general coefficient-domain classification.
