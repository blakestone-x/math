# Strict monotonicity of the high-dimensional norm-sum constant for all ℓ_p gauges

Candidate proof of the separate asymptotic conjecture of J.-B. Gouéré and F. Labéy, *Percolation in the Boolean model with convex grains in high dimension*, arXiv:2012.04370, §2.6 printed p.8 (https://arxiv.org/pdf/2012.04370). Their Conjecture 2.4 asserts finite-dimensional CDF monotonicity as p moves from 1 toward 2 and then toward infinity. Immediately following it they separately conjecture that the limiting norm-sum constant N(p) is decreasing on [1,2] and increasing on [2,∞], and state they could not prove it. We prove this latter asymptotic conjecture in full, with strict inequalities, not the stronger finite-dimensional CDF conjecture. The source already proves the Euclidean stochastic extremum across symmetric convex bodies by Riesz rearrangement (their Theorem2.3), and the high-dimensional limit via standard ℓ_p-ball representation; those are credited, not new claims. Direct exact author/ID and conventional current searches found the primary paper, adjacent generalized Gaussian/convex geometry, but no matching proof of this monotonicity. Exact internal GitHub source-ID search 2012.04370 returned zero matches. Priority remains provisional pending independent audit; no external acceptance.

## Theorem (full asymptotic conjecture)

For p∈[1,∞], let X_d,Y_d be independent uniform points in the unit ℓ_p ball in R^d. (Equivalently use the volume-one homothetic ball B_p of the source and interpret its norm as its corresponding gauge; radial rescaling cancels.) Then ||X_d+Y_d||_p converges in probability, as d→∞ at fixed p, to N(p). For finite p let G,H be independent symmetric real generalized Gaussians of density proportional to exp(−|x|^p); equivalently E|G|^p=1/p. The constant is
N(p)=[p E|G+H|^p]^(1/p).
Then N is strictly decreasing on [1,2] and strictly increasing on [2,∞], with N(1)=3/2, N(2)=sqrt(2), N(∞)=2, and N(p)→2 as p→∞. In particular its unique global minimum is at p=2. Only independent pairs are considered; no claim for sums of three or more or finite-dimensional stochastic monotonicity.

## 1. Source constant and planar angular reduction

For completeness the familiar high-dimensional limit follows from the product generalized Gaussian representation. For finite p, let (G_i),(H_i) be independent iid sequences as above and U_d,V_d independent uniforms in (0,1) (one can use fixed uniforms for all d). Define
X_d=U_d^(1/d) (G_1,...,G_d)/(Σ|G_i|^p)^(1/p),
and similarly Y_d from V,H. These are uniform in the unit ℓ_p ball: density of the generalized Gaussian vector is proportional to exp(−||x||_p^p), so its angular cone distribution is the same as that of the uniform ball, independent of radial coordinate. This can be checked on every cone by radial integration using homothetic volume scaling. Uniform ball radial coordinate has CDF r^d, r∈[0,1], giving representation. By the law of large numbers, d^(1/p) U_d^(1/d)/(Σ|G_i|^p)^(1/p)→p^(1/p) in probability, and likewise for H. The norm inequality implies that replacing both random coefficients by their common limit in the scaled empirical p-norm of the vector sum costs at most their coefficient errors times the respective empirical p-norms (tight, by the law of large numbers). Another law of large numbers then gives the displayed constant N(p). For p=∞ independent coordinates are uniform on [−1,1], so max_i |X_i+Y_i|→2 in probability, by the positive probability of any fixed near-endpoint interval. This is the standard source result, provided to fix normalization.

Study the finite p constant in two Euclidean polar coordinates of (G,H). Put, for θ∈[0,π/4],
φ_p(θ)=log[(cos^p θ+sin^p θ)^(1/p)], θ'=π/4−θ,
R_p(θ)=φ_p(θ')−φ_p(θ).
Let μ_p be the probability measure on [0,π/4] with density proportional to exp(−2φ_p(θ)) relative to dθ. This is the Euclidean angle reduced to the first octant under sign flips and coordinate exchange: the generalized Gaussian planar density is a function only of its ℓ_p radius, and the change of radial variable from Euclidean r to r exp(φ_p(θ)) has two-dimensional Jacobian factor exp(−2φ_p(θ)). The ℓ_p-radius variable is independent of this angle with p-th moment 2/p (either by a Gamma radial integral or E|G|^p+E|H|^p). The transform (G,H)→(G+H,G−H) multiplies Euclidean radius by sqrt(2) and reflects/reduces angle to θ'. Its two output coordinates have equal p-th moment by sign symmetry. Thus dividing by the independent radial factor gives exactly
N(p)^p = 2^(p/2) ∫ exp(p R_p(θ)) μ_p(dθ).
Equivalently
log(N(p)/sqrt(2)) = F(p)/p,
F(p)=log ∫ exp(pR_p) dμ_p.
Let ν_p be the tilted probability measure with density exp(pR_p−F(p)) relative to μ_p. The angular variables are compact and φ_p continuous for p≥1, with parameter derivative formulas below continuous even at zero sine/cosine by the convention 0 log0=0. All parameter differentiations under the integral on compact finite p intervals are justified by these uniform bounds.

## 2. Entropy derivative and reflection order

Define H_p(θ) to be binary entropy of the normalized powers cos^p θ/(cos^p θ+sin^p θ) and sin^p θ/(cos^p θ+sin^p θ), using natural logarithm. The elementary derivative of log p-norm is
∂_p φ_p(θ)=−H_p(θ)/p²,
hence ∂_p R_p(θ)=[H_p(θ)−H_p(θ')]/p².
Indeed differentiating (1/p)logΣu_i^p gives Σw_i log w_i/p² with w_i=u_i^p/Σu_i^p. Since tan θ increases on [0,π/4], the smaller Bernoulli weight increases toward 1/2; binary entropy H_p(θ) therefore strictly increases with θ on the open interval for every finite p>0.

For p<2, φ_p(θ) strictly increases with θ, and for p>2 it strictly decreases. Differentiate cos^p+sin^p: its angular derivative is p cosθ sinθ(sin^(p−2)θ−cos^(p−2)θ), with the stated signs for 0<θ<π/4. At p=2 φ≡0. Consequently for p>2, R_p strictly increases with θ and is positive on the balanced half θ>π/8; for p<2 it strictly decreases and is positive on the axis half θ<π/8. In both cases R_p(θ')=−R_p(θ). The density of μ_p is larger at the positive-R member of each reflected pair (because that member has smaller φ_p); the same is true, more strongly, for ν_p by its exp(pR) tilt.

It follows also that F(p)≥0, with strict positivity for p≠2: pair θ with θ', let R>0 on the positive member and weights w≥w' there. Then
w e^{pR}+w'e^{-pR} ≥ (w+w') cosh(pR)≥w+w',
strict whenever R>0. Integrating over pairs and normalizing proves F≥0. This is also consistent with the source's Riesz comparison, but the reflection proof suffices here.

Differentiating the normalized density and the tilted integral gives
F'(p)=E_{ν_p}[R_p+p∂_p R_p]+(2/p²)(E_{ν_p}H_p−E_{μ_p}H_p).
We now check each side's sign needed for (F/p)'.

## 3. Strict increase for p>2

Here R_p and H_p are both increasing functions of θ. Thus covariance under μ_p of exp(pR_p) and H_p is nonnegative (for any probability on a line, covariance of increasing bounded functions is one half of the expected product of their differences over independent draws). Equivalently E_ν H_p−E_μ H_p≥0.

Also ∂_p R_p is antisymmetric under reflection and positive on the balanced half because the entropy is larger there. The ν_p density has larger weight at the balanced half member of each pair as shown above, so E_ν ∂_p R_p≥0 by pairing. The derivative formula therefore gives F'(p)≥E_ν R_p, and
p F'(p)−F(p)≥p E_ν R_p−F(p)
=∫ log(dν_p/dμ_p) dν_p ≥0.
The last is relative entropy, nonnegative by Jensen (or x log x≥x−1), and strictly positive for p>2 since R_p is nonconstant and ν_p≠μ_p. Hence (F(p)/p)'>0 for p>2. This proves strict increase up to every finite p>2.

## 4. Strict decrease for 1≤p<2

Here R_p decreases with θ while H_p increases, giving covariance of exp(pR_p) and H_p under μ_p nonpositive, hence E_ν H_p−E_μ H_p≤0. It remains to control R_p+p∂_p R_p, not simply R_p separately.

Fix θ∈(0,π/8), its reflection θ'>π/8, and let v=log cot θ, v'=log cot θ'. Then v>v'>0. Express the entropy at exponent s>0 in terms of v:
H_s(θ)=log(1+e^(−sv)) + sv/(1+e^(sv)).
Its derivative with respect to v is −s² v/[4 cosh²(sv/2)]. Thus for the positive entropy difference A(s)=H_s(θ')−H_s(θ) one has
A(s)/s²=∫_{v'}^v w/[4cosh²(sw/2)]dw,
strictly decreasing in s>0 because w>0 on an interval of positive length. By the entropy derivative,
∂_p R_p(θ)=−A(p)/p²,
and using R_2=0 yields
R_p(θ)=∫_p^2 A(s)/s² ds < (2−p) A(p)/p² for p<2.
The strict inequality holds at every interior axis angle; endpoint values follow by continuity (strict there is not required). Since p≥1 implies 2−p≤p,
R_p(θ)+p∂_p R_p(θ)<0
on the entire open axis half. This is the decisive estimate. The function R_p+p∂_p R_p is antisymmetric under reflection. For p<2 the ν_p density has strictly larger weight on the axis half member of each reflected pair. Consequently E_ν[R_p+p∂_p R_p]<0. Combining with the covariance sign in the derivative formula proves F'(p)<0 for 1≤p<2 (right derivative at 1 suffices). Since F(p)≥0, we have pF'(p)−F(p)<0 and therefore (F(p)/p)'<0 throughout 1<p<2. Continuity at 1 and 2 gives strict decrease on the closed interval.

This uses no numerical interpolation or assumption of monotonicity for the full finite-dimensional norm-sum distribution.

## 5. Endpoints

At p=2, φ=R=0 so F=0 and N(2)=sqrt(2). At p=1, |G| and |H| are independent rate-one exponentials with independently fair signs. The same-sign contribution has mean sum=2, opposite signs mean absolute difference=1 (by the exponential minimum formula), each with probability 1/2. Thus N(1)=3/2.

As p→∞, φ_p converges uniformly to φ_∞(θ)=log cosθ on [0,π/4], since max(cosθ,sinθ)≤||(cosθ,sinθ)||_p≤2^(1/p) max(cosθ,sinθ). Hence R_p converges uniformly to R_∞, whose maximum is (log2)/2 at θ=π/4: directly cos(π/4−θ)/cosθ=(1+tanθ)/sqrt(2) increases from 1/sqrt(2) to sqrt(2). The densities of μ_p are uniformly bounded above and below by positive constants on this compact interval for p≥1, since φ_p lies between −(log2)/2 and +(log2)/2. For any continuous limit R_∞ on compact interval with such uniformly nonvanishing densities, (1/p)log∫exp(pR_p)dμ_p→max R_∞: upper by sup, lower by any fixed positive-length neighborhood of an approximate maximizer and the uniform lower density. Thus N(p)→sqrt(2) exp((log2)/2)=2, agreeing with the direct p=∞ value above. Strict increase for finite p>2 also implies N(p)<2 for every such p, and closed-endpoint monotonicity follows.

## Scope and references

Gouéré and Labéy, arXiv:2012.04370, §2.6, explicitly distinguish Conj2.4 finite dimension from this asymptotic related conjecture. The proof resolves the latter for the exact two independent norm-ball points and their dimensionless gauge constant. No finite-dimensional full CDF monotonicity is asserted. Their earlier proofs of percolation threshold/probability for arbitrary symmetric convex grains and universal Euclidean stochastic extremum are not claimed. Standard generalized Gaussian representation and entropy differentiation are credited mechanisms. Current conventional prior check found no exact matching monotonicity proof, but specialist priority remains provisional. Not peer-reviewed or formally verified.
