# Villani's Remark 20.7(i): weighted C² convergence implies exponential full Fisher information decay

Two independent internal mathematical audits passed; external review and historical priority provisional. No claim of novelty for classical Glaeser inequality or hypocoercivity itself.

## Exact source and scope

Cédric Villani, *On the kinetic Fokker–Planck equation in curved geometry*, arXiv:2608.14904v1 (14 August 2026), https://arxiv.org/html/2608.14904v1. On the tangent bundle of a smooth compact connected n-dimensional Riemannian manifold M without boundary, his equation (4.12) is

∂_t f + ξ f = Δ_V f + v·∇_V f + n f,

with ξ the geodesic flow generator and invariant probability density μ(x,v)=vol(M)^(-1)(2π)^(-n/2) exp(−|v|²/2) relative to base and fiber volume. In Remark 20.7(i), Villani explicitly asks whether exponentially convergent entropy and Sobolev regularity already imply exponential Fisher convergence, thereby avoiding the Gaussian-tail Poincaré (GTP) assumption. Corollary 20.5 gives exponentially convergent weighted uniform covariant derivatives of f−μ of every fixed order and polynomial velocity weight if the initial probability has all moments, for any exponent λ<κ in his notation. Theorem 19.1 equation (19.2) supplies analogous weighted estimates with λ<ν in the square-exponential initial moment class; use only t≥1, avoiding any small-time source convention. The conditional full Fisher assertion in the source additionally uses GTP/radial log-concavity.

Our proof of the direct transfer does not need the entropy estimate once the stated weighted uniform convergence is given. Thus the open implication holds in the full all-polynomial-moments class of the weighted derivative conclusion of Corollary 20.5, with the very same admissible rates λ, and in the square-exponential class of Theorem 19.1 with its rates. We do not assert the sharper conditional rate 2κ, or that the entropy estimate alone implies Fisher decay. In particular we do not silently replace all moments with a finite moment threshold not explicitly established by that weighted derivative conclusion.

## A quantitative static theorem

Write w(v)=1+|v|, and for a nonnegative C² density f put g=f−μ. Fix r>n+2 and define

ε = sup_(x,v) w^r (|g|+|∇_V g|+|∇_H g|+|∇_V²g|+|∇_H²g|).

Here horizontal second directional derivatives are along lifted base geodesics with v parallel transported; these equal the corresponding covariant second derivative contraction. Vertical ones use the straight fiber line. The full relative Fisher information, in the convention I(f|μ)=∫ f(|∇_V log(f/μ)|²+|∇_H log(f/μ)|²), satisfies

**I(f|μ) ≤ C(M,n,r) ε.**

The convention at f=0 is zero for the ratio of squared relative gradients to f, justified below. No lower-bound assumption on f, log-concavity, Gaussian-tail Poincaré, or relative weighted Sobolev control is required. For ε=0 the claim is immediate.

### Proof

A classical elementary nonnegative-function estimate (Glaeser type) in its needed local form is as follows. If F∈C²([-ℓ,ℓ]) is nonnegative and F(0)>0, then

|F'(0)|²/F(0) ≤ 2 sup |F''| + 4 F(0)/ℓ².

Let a=|F'(0)|, B=sup|F''|. Taylor in the direction decreasing F at zero gives F(0)≥a s−Bs²/2 for 0≤s≤ℓ. If a≤Bℓ use s=a/B, yielding 2B; otherwise use s=ℓ, yielding a≤2F(0)/ℓ and the second term. B=0 follows from s=ℓ. At F(0)=0 necessarily F'(0)=0. This estimate also proves local Lipschitz regularity of √F; more generally use √(F+δ) and pass to the weak derivative in charts, or use pointwise classical differentiation where F>0 and the locally Lipschitz square root vanishes with gradient zero almost everywhere on its zero set.

The horizontal covariant derivatives of μ vanish since parallel transport preserves |v|. In contrast ∇_V μ=−v μ and ∇_V²μ=(v⊗v−Id)μ. Thus the exact full relative gradient ratio integrand is

J = (|∇_V g+vg|²+|∇_H g|²)/f.

Split the bundle at μ=2εw^(−r).

On A={μ≥2εw^(−r)}, positivity f≥μ/2 is immediate from |g|≤εw^(−r). The numerator is at most C ε² w^(2−2r), so J≤C εw^(2−r).

On B={μ<2εw^(−r)}, f≤3εw^(−r). At each point use the local nonnegative-function inequality with ℓ=1/w along each of n orthonormal vertical directions and n horizontal directions. The horizontal path lies above a unit-speed base geodesic, with v parallel transported, so w and μ are constant. Vertical neighboring points have |v'−v|≤1/w, giving w'/w bounded above and below uniformly (in fact between 1/2 and 2), and ||v'|²−|v|²|≤2|v|/w+1/w²≤3. Hence μ(x',v')≤e^(3/2) μ(x,v) throughout all these local segments. The directional Hessian of f=g+μ is consequently bounded in absolute value along each such segment by C εw^(2−r): for g this follows directly from the norm definition and w'≈w, and for μ it follows from the explicit Gaussian Hessian or horizontal constancy. The local inequality with f(0)≤3εw^(−r) and ℓ^(-2)=w² gives

(|∇_V f|²+|∇_H f|²)/f ≤ C εw^(2−r).

Finally |∇_V f+vf|²/f ≤2|∇_V f|²/f+2|v|²f, and the added term satisfies the same bound on B. At zeros the gradients vanish; the formula agrees almost everywhere with 4μ times the squared full gradient of √(f/μ) by the local square-root argument. Integrate J≤Cεw^(2−r) over compact M and each n-dimensional Euclidean fiber. It is finite for r>n+2. Done.

## Dynamic consequence

For the source semigroup under the all-moments initial class, apply the static theorem at each t≥1 with ε_t≤C(f0,r,λ)e^(−λt) from Cor.20.5. This proves I(f_t|μ)=O(e^(−λt)) for every λ<κ in that statement; no GTP required. For the source square-exponential case use Thm19.1 with (19.2) on t≥1 and retain each source admissible λ<ν and its stated dependence on the initial moment. Smoothing and nonnegativity suffice even for initial probability measures, in the class for which the quoted source bounds apply.

This gives a direct structural reason full relative Fisher convergence follows from sufficiently strong absolute smooth convergence even when relative errors are unbounded far in the velocity tails: the denominator-small region is controlled through nonnegativity and the local second derivative, instead of a lower bound for the evolving density or a Poincaré estimate in its tail.

## Prior gate and credit

Direct primary HTML verified equation, Cor20.5, Thm19.1 and Remark20.7(i). Classical Glaeser inequality is the standard nonnegative derivative estimate; it is proved in the exact scaled local form rather than claimed new. Villani's older *Hypocoercivity*, Mem. AMS 202 (2009), arXiv:math/0609050, is direct methodological background on twisted Fisher functionals in kinetic equations; it does not by itself give the present static implication for these curved-geometry weighted absolute bounds. Conventional searches for source exact ID/title, Remark20.7, Glaeser/Fisher/curved geometry yielded the source and general hypocoercivity background, not an exact prior for the transfer. Direct WRS title/source-index search (13,749 works) exact 2608.14904 returned zero, and "kinetic Fokker" only WRS-P005469 unrelated resolvent compactness. Repo exact source query returned zero. Indexed searches of Diderot, Hexagon, Luminary and AIProofWatch combined with exact source returned no exact resolution; these are not exhaustive, and direct registry rechecks before release recommended. Physics Commons lists related GTP/horizontal inequality community questions PC-10293 and PC-10294, but no verified identical resolution in this search; independent review should check them, especially PC-10293. No external first-priority claim without completed specialist screen.


Mandatory related prior: Physics Commons [PC-010293](https://openrsi.foundation/openrsi-physics/commons/p/PC-010293/), Xinglang Zhang and Zhiqing Cui Dec26 [result 9104](https://github.com/OpenRSI-Foundation/physics-commons/issues/9104), eventual GTP for closed flat manifolds under finite Gaussian-type moment and additional restricted classes, and Wang–Wang arXiv1308.1713 velocity-only GTP. These do not give the no-GTP full tangent Fisher transfer for curved manifolds under the source's all-polynomial-moments derivative estimates. Villani's own Remark20.7 also explicitly cites Lions–Villani and Lions–Toscani weighted H²-to-square-root-H¹ regularity; classical square-root control and Glaeser are prior. No new GTP claim, no claim of the sharper 2κ rate. [Independent audit 1](Audit-Geometry.md) · [Independent audit 2](Audit-Prior.md).