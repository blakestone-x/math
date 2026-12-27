# Full projected convex-order dichotomy for every integrable common radial generator

AI-assisted companion dated 27 December 2026. Two independent internal mathematical audits passed; priority provisional.

## 1. Exact source and scope

Olivier Guéant, *Convex Order Beyond Dimension One: Projection Tests, Counterexamples and Gaussian Mixtures*, arXiv:2610.07404v1 https://arxiv.org/pdf/2610.07404, Theorem4 proves equivalence of projected and multivariate convex order for a centered Gaussian below a two-component centered Gaussian mixture in every finite dimension. His direct Remark12, printed p26 (PDF page26), states the same equivalence for linear images of a common integrable nontrivial radial random vector Z, with positive semidefinite shape matrices. This prior positive result is important and explicitly credited. Section4 printed p27 asks the centered Gaussian n≥3 question. The previous exact candidate Gueant-Jourdain-Pages-Planar-Centered-Gaussian-Mixture-Projected-ConvexOrder-Full-DimensionComponent-Dichotomy-AllPrescribedWeights-EqualWeight-PositiveDefinite-Counterexamples-Review-20261227.md (12,716 bytes) answers that question by a planar Jensen argument using independent Gaussian coordinates. The present stronger extension removes Gaussianity and independence and proves a full dichotomy for every common radial generator. It does not count another resolution of the same source question.

Related prior Jourdain–Pagès arXiv:2410.07958 supplies the directional inequalities in the Gaussian case, and Ercan Hexagon2612.05368v1 Dec21 separates the all-translations multivariate condition from block realization in a particular equal-weight equiangular Gaussian planar family; his centered comparison actually holds there. Our nonhomogeneous convex test and non-equally separated directions yield centered failure and apply to arbitrary radial generators. Current direct arXiv ID/author repo and LeftToSolve issue/PR gate returned zero before the preceding planar proof, indexed Hexagon/AIProofWatch searches found the source and the distinct Ercan work, not this theorem. No guarantee of priority; specialized historical coverage is incomplete.

**Theorem.** Let d≥1. Let Z be any random vector on R^d with radial law (invariant under all orthogonal transformations), E||Z||<∞ and P(Z≠0)>0. Set X=Z. For every n≥3 and d≥2, and every prescribed strictly positive weight vector p₁,...,p_n summing to one, there are distinct positive definite symmetric matrices A_i such that Y has mixture law Σ p_i L(A_i^(1/2)Z), all scalar linear projections of X are below the corresponding projections of Y in convex order, yet X is not below Y in multivariate convex order. More strongly the same assertion holds for X=LZ for any prescribed invertible matrix L by applying L simultaneously to both distributions and adapting the test. The matrices are shape matrices, not necessarily covariance matrices when Z has no finite second moment.

Thus the universal implication for every fixed such radial generator and every choice of common-generator shape matrices holds exactly for d=1 or n≤2. The d=1 branch is tautological, n=1 follows from projection norms and contraction on radial laws (or Guéant's two-component theorem by duplicating one component), and n=2 is the cited prior Remark12. We prove failure at every other pair and every weight vector, with positive definite shapes, including equal weights. No non-radial, non-common-generator claim.

## 2. Directional comparison and exact planar geometry

For a radial vector Z the law of any linear functional u·Z equals ||u|| W, where W is the first coordinate of Z. W is symmetric, integrable, and nontrivial; E|W|>0. The projected convex comparison between X=Z and common-generator mixture Y holds iff

||u|| ≤ Σ p_i ||A_i^(1/2)u|| for all u.

Indeed the scalar Gaussian argument is purely symmetric-scale: E f(sW) is convex and even as function of real s for every finite convex f, thus nondecreasing on nonnegative s; Jensen over the finite weighted scales proves sufficiency. Necessity is the absolute-value test since E|W|>0. Standard monotone approximation after subtracting an affine lower bound extends the assertion to all admissible convex tests.

First d=2 and n=3. Write Z in radial coordinates R≥0 and angle uniform on the circle independent of R. Such a representation follows from orthogonal invariance by disintegration outside the origin; at R=0 choose an independent uniform angle. Let p=p₀∈(0,1), p_+,p_->0 sum with p to 1, t=p/2∈(0,1/2), θ=2 arctan t∈(0,π/2), a=tanθ=2t/(1−t²). Define

v₀=(1,0), v_±=(cosθ,±sinθ),
w₀=t, w_+=w_-=1/(2 sinθ).

As in the preceding planar companion, the weighted directional support of the singular rank-one matrices A_j⁰=(w_j/p_j)²v_jv_j^T equals h(u)=Σw_j|u·v_j|≥||u||. To verify directly on unit directions, each perpendicular breakpoint has value exactly1, since the vertical gives 2w sinθ=1 and the other two give t sinθ+cosθ=1. Between breakpoints each dot-product sign is fixed, so the angular function satisfies h''=−h≤0, is concave and at least its endpoint minimum. Thus all scalar comparisons hold for the singular common-generator mixture.

The distribution of A_j⁰^(1/2)Z equals (w_j/p_j)Wv_j, since radiality gives v_j·Z equal in law to W. Unit direction sign is immaterial.

## 3. Angular strict stop-loss order

Fix a threshold c>0 to be chosen. The separating even finite convex function is

f(x,y)=max(|y|,a|x|−c).

As a|cosθ|=sinθ, on either v_± line f(rv_±)=sinθ|r|. Their total weighted contribution to E f(Y⁰) is exactly E|W|, the same as E|Z_y|. The dominant v₀ contributes p E[((a t/p)|W|−c)_+], with a t/p=a/2. Write |W|=R|cosΦ| in distribution, with Φ uniform on [0,2π), independent of R. Thus for the full starting mixture

E f(Y⁰)= E|Z_y| + E[(R B−c)_+],

where B=(a/2)I |cosΦ|, I a Bernoulli(p) independent of Φ and R. The equality follows by conditioning I; the zero branch gives no excess since c>0.

For the source,

E f(Z)=E|Z_y|+E[(a|Z_x|−|Z_y|−c)_+]
      =E|Z_y|+E[(R Λ−c)_+],

where Λ=(a|cosΦ|−|sinΦ|)_+ is independent of R. Truncating its coefficient at zero does not alter the positive part with c>0.

We establish a strict stop-loss comparison of the bounded nonnegative angular variables Λ,B. By absolute-value symmetry, |cosΦ|,|sinΦ| can be represented by cos U,sin U for U uniform on [0,π/2]. Then Λ>0 precisely for U<θ. Its mean is

EΛ=(2/π)∫₀^θ(a cos u−sin u)du
    =(2/π)(a sinθ+cosθ−1)
    =(2/π)(√(1+a²)−1)
    =(2/π)a t,

since a t=secθ−1. The other mean is EB=(a/2)p(2/π)=(2/π)at, equal.

Put L=√(1+a²). For 0≤r≤a, using a cos u−sin u=L sin(θ−u) on [0,θ], we get

P(Λ>r)=(2/π)[θ−arcsin(r/L)].

For 0≤r≤a/2,

P(B>r)=p(2/π)arccos(2r/a).

Both survival probabilities vanish beyond their maxima a and a/2 respectively. At r=0 their difference is (2/π)θ−p<0, since θ=2 arctan t<2t and (4/π)t<2t=p. At r=a/2 the difference is positive, because Λ has strictly positive survival and B survival zero. On (0,a/2) the derivative of the difference, divided by 2/π, is

−1/√(1+a²−r²) + (2p/a)/√(1−4r²/a²).

The magnitude of the first negative term is ≤1 because r≤a/2; the positive term is ≥2p/a=2(1−t²)>3/2, since p=2t and a=2t/(1−t²), t<1/2. Thus the difference is strictly increasing there and has exactly one zero r_* in (0,a/2), by continuity. On (a/2,a) it is strictly positive, and above a both are zero. This proves the single-crossing tail inequality, from negative to positive.

Equal means imply ∫₀^∞[P(Λ>r)−P(B>r)]dr=0. Hence for every threshold b∈(0,a),

E[(Λ−b)_+]−E[(B−b)_+]
 = ∫_b^∞[P(Λ>r)−P(B>r)]dr >0.

Indeed if b≤r_* the integral equals minus the strictly negative integral from 0 to b; if b>r_* it is a strictly positive integral over (b,a). At b=0 they agree by equal means, and b≥a both vanish. Consequently the stop-loss comparison is nonstrict for all b≥0 and strict exactly for b∈(0,a).

Condition on R. For R>0,

E[(RΛ−c)_+−(RB−c)_+ | R]
 = R [E(Λ−c/R)_+−E(B−c/R)_+] ≥0,

strict when R>c/a; R=0 gives equality zero. Choose any c>0 satisfying P(R>c/a)>0, which exists since P(R>0)>0 (for example find r₀>0 with P(R>r₀)>0 and let c=a r₀). Conditional expectations are integrable because both angular variables bounded and E R<∞. The strict inequality on an event of positive probability implies strictly positive unconditional difference. Therefore E f(Z)>E f(Y⁰), completing the exact planar centered comparison counterexample for every nontrivial integrable radial law. This does not require independent coordinates, smooth density, second moment, or a particular radial tail.

## 4. Positive definite perturbations

Replace A_j⁰ by A_j^ε=A_j⁰+ε I₂, ε>0. Directional square-root norms increase pointwise since quadratic forms increase; thus every scalar projection comparison persists. By continuity of the positive semidefinite square root in operator norm, ||(A_j^ε)^(1/2)−(A_j⁰)^(1/2)||→0. Coupling the corresponding component images using the same Z and noting f has finite Euclidean Lipschitz constant max(1,a), their expectation differences in absolute value are ≤max(1,a) E||Z|| times this operator-norm difference, tending to zero. Since the unperturbed expectation separation is fixed and strictly positive, sufficiently small positive ε preserves it. There are three distinct matrices because v_j spans are distinct and common identity shifts do not erase their differences. This argument is valid even when the radial law has an atom at zero, compact support, or infinite variance. No independent Gaussian noise is added, preserving the common radial generator exactly.

## 5. Arbitrary dimensions and weights within the same radial law

Fix d>2 and common radial vector Z∈R^d as in the theorem. Its planar marginal Z_T=(Z₁,Z₂) is radial and integrable and P(Z_T≠0)>0: conditional on ||Z||>0, uniform spherical direction almost surely has nonzero projection on the first two coordinates. Orthogonal invariance gives the same planar polar representation as above, with its own random radius R_T and independent uniform angle. Apply the planar construction to this marginal.

For each j extend the singular shape matrix to block diagonal A_j⁰⊕I_(d−2). The common-generator component is the image of the original Z_d by the positive square root of this block matrix, not the sum of independent coordinates. For every u=(u_T,u_⊥),

Σ_j p_j ||(A_j⁰⊕I)^(1/2)u||
 = Σ_j sqrt((w_j |u_T·v_j|)²+(p_j||u_⊥||)²)
 ≥ sqrt((Σ_j w_j|u_T·v_j|)²+||u_⊥||²)
 ≥ ||u||,

by the triangle inequality in Euclidean R² and the planar directional lower bound. Thus scalar comparisons hold despite dependence between planar and remaining coordinates. The separating convex function f of the first two coordinates still gives exactly the strict gap established via their marginal. Perturb shapes by εI_d (or only their planar blocks); positive definiteness, projected inequalities and strict gap follow as in Section4 using E||Z||<∞. No independent auxiliary Gaussian or assumption of Gaussian convolution is needed.

For n>3 partition labels into three nonempty groups with combined probabilities p,p_+,p_-. Construct the base shapes as above and assign a common base matrix to all labels in each group, exactly preserving the three-group mixture. Now assign separate sufficiently small positive scalar perturbations ε_i. Projection comparisons increase pointwise; total expectation change can be bounded by the sum of p_i Lipschitz errors and made smaller than the gap. Choose ε_i pairwise distinct within each group and avoid finitely many forbidden pairwise differences between groups, ensuring all shapes distinct. This proves every positive prescribed weight vector, in particular equal weights for exactly n=3 and every n≥3.

For any prescribed invertible source factor L, transport the entire construction through L: covariance-like shapes become L A_i L^T (positive definite), source shape becomes LL^T. The image L A_i^(1/2)Z has the same law as (L A_i L^T)^(1/2)Z by polar decomposition and radial invariance. Every scalar linear comparison is preserved by invertible linear maps, and the separating convex test composes with L^−1. The same conclusion therefore holds for every full-rank elliptical source with this common generator. No assertion of an arbitrary prescribed singular source shape is necessary or made.

## 6. Verified scope and priority caution

The positive equivalences for d=1 or n≤2 are prior, specifically Guéant Remark12 for the common radial generator. The present argument supplies the negative cases for all d≥2,n≥3 and every prescribed positive weight vector and every nontrivial integrable radial generator. It proves centered actual convex-order failure, not just failure of Gaussian block realization, and does not assert an all-translations multivariate comparison. The Gaussian case is one instance of this stronger angular theorem; the earlier explicit rational Gaussian covariance/test margin remains useful and separately preserved. The angular proof is exact and does not rely on simulations, asymptotics, or a numeric bound. No public edits.