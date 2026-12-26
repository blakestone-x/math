# Strict convexity of the restricted fractional Robin function and a Brunn–Minkowski theorem for its radius

Mathematical manuscript, 26 December 2026. Two independently assigned cold mathematical audits passed; original research priority provisional. Not formally verified or externally peer reviewed. Exact pre-audit source SHA256: f4b28e57c1aab9c5b1cd3d3b24bc99469304a6cc9b77378b9572c589a1bc57e8.

## Source and distinction from known results

Sidy M. Djitte and Franck Sueur, *A Brezis and Peletier Type Result for the Fractional Robin Function*, Potential Analysis 64:21 (2026), DOI 10.1007/s11118-025-10240-1, arXiv:2602.07221v1, https://arxiv.org/pdf/2602.07221, published online 11 December 2025. Their equations (13)–(17), physical PDF pp4–5, define the regular part and Robin function for the **restricted** fractional Laplacian, with zero exterior data. Remark 1.10, physical PDF p6, explicitly raises convexity of the fractional Robin function on convex domains, following the classical planar convexity and unique nondegenerate critical point. Their Corollary 1.7 gives a boundary gradient identity, while Corollary 1.9 establishes directional criticality and certain mixed-derivative identities under reflection symmetries. We answer the convexity question in the affirmative for every 0<s<1 and d>2s, with positive-definite Hessian throughout, unique nondegenerate minimizer without symmetry, and a stronger inverse-power Minkowski theorem and its equality characterization.

Important direct prior: Xiuda Liang and Wenjie Wang, *Convexity of inverse spectral Green kernels and nondegeneracy of Robin centers in convex domains*, arXiv:2609.29288v2, proves strict convexity/nondegeneracy and inverse Green kernel convexity for the inverse **spectral** operator A^{-s}, A=−Δ_D. This is the Brownian-killed-before-subordination operator; it is not the restricted fractional operator, whose process is subordinated Brownian motion killed after subordination. Their theorem is credited and not claimed here. Classical harmonic-radius strict concavity in dimensions ≥3 is established prior, e.g. *Sur la stricte concavité du rayon harmonique en dimension N≥3* (2001), https://www.sciencedirect.com/science/article/abs/pii/S0764444201021267. We do not claim the Brownian case or the critical logarithmic case d=2s. Standard stable process scaling, bridge, Hunt formula, ball Poisson kernel and Dirichlet heat kernel estimates credited below; new step is a fixed bridge range homothetic fitting radius and its negative-power mean. The earlier Djitte–Sueur 2309.09114 preprint is credited as precursor.

Live repository 6b5b4ebbe56b51d32b324c769f2873df7ce03d89 exact source-ID search 2602.07221 returned zero. Searches for author/convexity/restricted stable bridge and indexed specialty archive variants did not reveal the present result; direct spectral priority found and credited. No inaccessible archive bypass. Priority provisional.

## Theorem

Let 0<s<1, α=2s, d>α, β=d−α>0, and Ω any bounded open convex subset of R^d with nonempty interior. Let G_Ω be the Green kernel of the restricted fractional Laplacian (−Δ)^s killed on exiting Ω. Use Euclidean norm and the source normalization
Φ(z)=b_{d,s}|z|^{−β},
b_{d,s}=Γ((d−2s)/2)/(2^{2s}π^{d/2}Γ(s)).
For x,y∈Ω set H_Ω(x,y)=Φ(x−y)−G_Ω(x,y) off the diagonal, continuously extended at x=y, and R_Ω(x)=H_Ω(x,x).

1. R_Ω is positive, C∞ on Ω, and its Hessian is positive definite everywhere, indeed bounded below by a positive multiple of the identity on each fixed compact subset of Ω. As x tends to the boundary, R_Ω(x)→∞. It follows that its critical point exists, is unique, and is a nondegenerate global minimum.

2. Define the fractional Robin radius r_Ω(x)=R_Ω(x)^{−1/β}. For any bounded open convex Ω_0,Ω_1 and x_i∈Ω_i, and 0≤θ≤1, put Ω_θ=(1−θ)Ω_0+θΩ_1 and x_θ=(1−θ)x_0+θx_1. Then
r_{Ω_θ}(x_θ) ≥ (1−θ) r_{Ω_0}(x_0)+θ r_{Ω_1}(x_1).                (A)
For 0<θ<1 equality holds if and only if Ω_1−x_1=c(Ω_0−x_0) for some c>0. In particular r_Ω is strictly concave on Ω. Taking optimal centers gives the same Brunn–Minkowski inequality for max_x r_Ω(x), with equality if and only if the domains are positive homothetic translates. No boundary smoothness assumption is needed.

## 1. Exact random bridge representation

Use the rotationally symmetric α-stable Lévy process X with characteristic exponent |ξ|^α; its transition density p_t(z)=t^{-d/α}p_1(t^{-1/α}z) is continuous and strictly positive. The time-integrated whole-space heat kernel gives Φ because d>α, either by the Fourier multiplier |ξ|^{−α} or the classical Riesz potential integral. The killed Green kernel of the restricted fractional Laplacian is the time integral of the killed heat kernel. The Hunt formula for y∈Ω,
p_t(y−x)−p_t^Ω(x,y)=E_x[1_{τ_Ω<t} p_{t−τ_Ω}(y−X_{τ_Ω})],
where τ_Ω=inf{u≥0:X_u∉Ω}, is standard from strong Markov. This formula, the identification with the zero exterior operator, and killed kernel estimates on bounded C^{1,1} sets can be found in Chen, Kim and Song, *Heat kernel estimates for the Dirichlet fractional Laplacian*, JEMS 12 (2010), 1307–1329, DOI 10.4171/JEMS/231, https://ems.press/journals/jems/articles/1931. For general bounded open convex Ω the killed kernel and Hunt formula are still defined by the killed process; no estimate requiring smoothness of Ω is used here. Exit is almost surely finite since a jump larger than twice the diameter forces exit while inside.

Integrating Hunt's nonnegative right side and using Tonelli gives
H_Ω(x,y)=E_x Φ(y−X_{τ_Ω}).                                      (1)
In particular this formula is finite even at y=x because y has positive distance to Ω^c, so it defines the exact continuous diagonal regular part, and
R_Ω(x)=∫₀^∞(p_t(0)−p_t^Ω(x,x))dt.
One may justify the diagonal directly by this integrated Hunt identity without subtracting two divergent integrals: the integral of the difference equals the finite exit potential (1). The probabilistic Green is the inverse of the zero-exterior Dirichlet form of the restricted operator, which is the source operator. For smooth domains this agrees with source equations (13)–(17) by uniqueness, or directly via its harmonic exterior correction (1).

Let b be the standard α-stable bridge on [0,1] from 0 to 0. Recall its finite-time absolute continuity formula: on history through u<1 its density with respect to free X started at 0 is p_{1−u}(−X_u)/p_1(0). Consistent densities follow from the convolution semigroup. This defines the usual Markov bridge, with paths càdlàg on every compact subinterval of [0,1), right-continuous at 0. By symmetry of p, reversal has the same finite-dimensional distributions; this yields a version continuous at the terminal endpoint in the sense b(1−)=b(1)=0. More explicitly, the event that rational-time values near 1 tend to 0 has probability one by reversal and the corresponding rational-time event at 0; right continuity on [0,1) extends this to all times. Hence its range is bounded and its closed convex hull K=conv closure{b(u):0≤u≤1} is compact, contains 0, and is almost surely nontrivial (the midpoint has a continuous density).

For a duration-t bridge from x to x, scaling of transition densities and finite-dimensional laws gives the path x+t^{1/α}b(u/t). The probability of exit before t under this bridge equals (p_t(0)−p_t^Ω(x,x))/p_t(0). Indeed its history density through v<t is p_{t−v}(x−X_v)/p_t(0); applying this to the event τ_Ω≤v and conditioning at the stopping time τ_Ω gives
P_bridge(τ_Ω≤v)= E_x[1_{τ_Ω≤v}p_{t−τ_Ω}(x−X_{τ_Ω})]/p_t(0).
Let v↑t by monotone convergence and use the Hunt identity. The exact equality uses τ<t, and the terminal point x is interior; no endpoint hit is included. The same argument for survival or the killed Markov property gives the usual product of killed heat kernels for intermediate-time bridge events. All events are measurable under the càdlàg bridge; in the range argument below the exceptional threshold is immaterial.

For a fixed compact convex K containing 0 and not {0}, define the homothetic fitting radius
λ_K(Ω,x)=max{a≥0:x+aK⊂closure Ω}.
It is positive and finite for x∈Ω, since K bounded/nontrivial and Ω bounded/contains a ball at x. It is measurable as a function of K, e.g. by the support function formula
λ_K(Ω,x)=inf_{n∈S^{d−1}:h_K(n)>0} (h_{closure Ω}(n)−n·x)/h_K(n),   (2)
where h denotes the support function. Equivalently λ_K=1/max_{z∈K}γ_{closure Ω−x}(z), with γ the Minkowski gauge of the convex body containing 0 interior. The latter is continuous in K for Hausdorff metric because the gauge is Lipschitz; the maximum is positive for nontrivial K.

If a<λ_K, then all scaled path points lie inside Ω with positive margin: express x+aK as a contraction toward x of x+a'K⊂closure Ω for some a'>a, and use the ball around x and convexity. If a>λ_K, some actual path point is outside closure Ω, since otherwise the whole closed convex hull would be inside closure Ω. Thus exit of the scaled bridge occurs exactly for a>λ_K, except possibly at equality. For each fixed K this equality selects a single time t=λ_K^α; it has zero Lebesgue measure, even for boundary hitting or jump/left-limit subtleties. We may therefore use the same random K for all t and interchange expectation with the nonnegative t-integral by Tonelli:
R_Ω(x)=p_1(0) E ∫_{λ_K(Ω,x)^α}^∞ t^{-d/α} dt
      = [α p_1(0)/β] E λ_K(Ω,x)^{−β}.                         (3)
Exact finite positive value follows also from (1); no moment of the free stable process has been presumed. This is the key representation.

## 2. Concavity and exact Minkowski equality

For any such K, set λ_i=λ_K(Ω_i,x_i). By Minkowski combination of the two inclusions x_i+λ_i K⊂closure Ω_i,
x_θ+[(1−θ)λ_0+θλ_1]K ⊂ (1−θ)closure Ω_0+θ closure Ω_1
=closure Ω_θ.
Here convexity of K gives equality of weighted scaled copies with their combined scale; in fact each point with the same z∈K already suffices. It follows that λ_θ≥(1−θ)λ_0+θλ_1, in particular concavity in x for fixed Ω. Also direct scaling/translation covariance λ_K(x+c(Ω'−x'),x)=c λ_K(Ω',x') holds.

For positive random variables U,V on a common probability space with finite positive negative moments, define M(U)=(E U^{−β})^{−1/β}. This functional is increasing, homogeneous, and superadditive in the weighted form M((1−θ)U+θV)≥(1−θ)M(U)+θM(V). Proof: put a=M(U), b=M(V), m=(1−θ)a+θb, and η=(1−θ)a/m. The ratio of the weighted sum to m is η U/a+(1−η)V/b. Convexity of z^{−β} gives its expected negative power ≤η E(U/a)^{−β}+(1−η)E(V/b)^{−β}=1. Taking inverse powers yields the result. For 0<θ<1 equality in this inequality holds iff U/a=V/b almost surely, by strict convexity. Equation (3) then proves (A).

To prove the claimed equality characterization we need a simple support property of K: for every unit e and ε>0 arbitrarily small,
P(d_H(K,[0,e])<ε)>0.                                          (4)
Take the bounded disconnected C^{1,1} open set U=B(0,ε/2)∪B(e,ε/2), with ε<1/4. The stable killed heat kernel is strictly positive for any two points of U and positive time, including different components, by the Chen–Kim–Song two-sided Dirichlet stable heat kernel estimate (Theorem 1.1(i), cited above). This is specific to the jump process; Brownian killed kernel between disconnected components would be zero. Hence the bridge event of staying in U through its whole duration and having b(1/2)∈B(e,ε/2) has strictly positive probability, namely integral of p^U_{1/2}(0,z)p^U_{1/2}(z,0)/p_1(0) over that ball. On this event K is contained in the ε/2-neighborhood of [0,e] because this neighborhood is convex, and contains the segment from 0 to b(1/2), within Hausdorff ε/2 of [0,e]. This proves (4). Isotropy makes its probability independent of e.

If equality holds in (A), both inequalities through the negative-power mean must be equalities, so λ_K(Ω_0,x_0)/a=λ_K(Ω_1,x_1)/b almost surely, where a=M(λ_0)>0 and b=M(λ_1)>0. This ratio equality extends to K=[0,e] for each fixed e by (4) and continuity of λ_K in K: if it failed there, an open Hausdorff neighborhood would have strict failure and positive probability. For a segment, λ_{[0,e]}(Ω,x) is exactly the radial distance from x to closure Ω along e. Equality of normalized radial functions for all e gives closure Ω_1−x_1=(b/a)(closure Ω_0−x_0), and the same for their interiors. Conversely such a positive homothety implies weighted inclusions exactly proportional, and scaling of (3) gives equality. In a single bounded domain Ω_0=Ω_1, volume forces c=1 and boundedness forces x_0=x_1 if the translated bodies coincide; so r_Ω strictly concave. No smooth boundary needed.

## 3. Positive-definite Hessian and boundary blow-up

We now give a quantitative strict convexity proof that is stronger than strict concavity of the inverse radius. Fix an arbitrary compact subset of Ω on which x ranges; enlarge it if needed by a small closed neighborhood still within Ω. Let δ>0 be a common lower bound on distance of that enlarged set to Ω^c, and D=diam Ω>0. For x and x±h e in the enlarged set, choose a bridge-range event
d_H(K,[0,e])<ε
with 0<ε<min(1/4,δ/(4D)). The probability p_ε>0 is independent of e. On this event max_{z∈K}|z|≤1+ε and some z has |z|≥1−ε, so
δ/(1+ε) ≤ λ_K(Ω,y) ≤ D/(1−ε)≤2D
for all y in the enlarged set. In (2) an infimum is attained at some unit n with h_K(n)>0: the positive numerator is ≥δ, and the quotient tends to +∞ as h_K(n)↓0, so compactness gives attainment away from zero. Each active normal has h_K(n)≥δ/(2D). The support function is within ε of h_[0,e](n)=max(0,n·e). Hence n·e≥δ/(2D)−ε≥δ/(4D)>0, and h_K(n)≤1+ε≤2. All active normals therefore have slope n·e/h_K(n)≥c_0=δ/(8D), uniformly over this event and all such y,e.

Apply the active constraint at x−he to x+he: λ_K(Ω,x+he)≤λ_K(Ω,x−he)−2h c_0 for h>0. Set a=λ_K(Ω,x−he), b=λ_K(Ω,x+he) and m=λ_K(Ω,x). We have a−b≥2hc_0 and concavity gives m≥(a+b)/2. The function f(z)=z^{−β} is decreasing and f''(z)=β(β+1)z^{−β−2}≥c_1=β(β+1)(2D)^{−β−2} for 0<z≤2D. Thus
f(a)+f(b)−2f(m) ≥ f(a)+f(b)−2f((a+b)/2)
                 ≥ (c_1/4)(a−b)^2 ≥ c_1 c_0² h².
Outside the event the same expression is always nonnegative by λ concavity and convex decreasing f. Equation (3) therefore gives a second difference of R_Ω bounded below by (αp_1(0)/β)p_ε c_1 c_0² h², uniformly on the compact set. This establishes local strong convexity, and positive-definite Hessian once smoothness is justified below.

For boundary blow-up let δ_x=dist(x,Ω^c). Choose a nearest boundary point and supporting unit normal n there. The contained closed ball of radius δ_x at x forces the support gap h_Ω(n)−n·x to equal δ_x, by comparison with the contact point and Cauchy–Schwarz. On event (4) with e=n and ε<1/4, h_K(n)≥1−ε, so λ_K≤δ_x/(1−ε); its probability is uniform in n. Equation (3) gives R_Ω(x)≥const δ_x^{−β}→∞. Hence its minimum is achieved inside Ω. Strict convexity ensures uniqueness and positive-definite Hessian ensures nondegeneracy.

## 4. Interior smoothness, including the diagonal

For clarity no assumed differentiability of the random fitting radius is required. Use (1). For y ranging in any fixed compact subset of Ω, every derivative of Φ(y−z) in y of fixed order is uniformly bounded for z∈Ω^c, since |y−z| has a positive lower bound and Φ decays at infinity. Differentiating under the exit expectation gives derivatives in y, continuous uniformly as functions of y for every initial x. Extend H(x,y) to x∉Ω by Φ(x−y). For fixed y, this expected exterior value is bounded uniformly in x and is α-harmonic in x inside Ω by the strong Markov property. More directly, for any ball B with closure inside Ω, optional stopping at its exit gives
H(x,y)= ∫_{B^c} P_B(x,z) H(z,y) dz, x∈B,
where P_B is the standard stable ball Poisson kernel
P_B(x,z)=c_{d,α} [(r²−|x−c|²)/(|z−c|²−r²)]^{α/2}|x−z|^{−d},
B=B(c,r), |z−c|>r.
This formula and its harmonic representation are classical (see Bucur, *Some observations on the Green function for the ball in the fractional Laplace framework*, Commun. Pure Appl. Anal. 15 (2016), 657–699, cited in the source). On compact subballs each x-derivative of fixed order of P_B(x,z) is bounded by a fixed multiple of P_B(c,z): the numerator and derivatives are bounded with positive interior denominator, and |x−z| is comparable to |c−z|≥r. This is an integrable bound because P_B(c,·) is the exit probability density. All y-derivatives of H(z,y) are uniformly bounded as already shown, including z outside Ω by the same exterior distance. Thus mixed differentiation under the Poisson integral is valid, all mixed derivatives continuous on compact interior products, and H is C∞ jointly, including on the diagonal. Consequently R_Ω(x)=H(x,x) is C∞, and its second difference inequality proves the stated compact-uniform lower bound for its Hessian.

This completes the proof for the actual restricted operator in the transient range d>2s. Classical and spectral fractional prior are explicitly distinguished; no claim about d≤2s, general nonconvex domains, or external expert acceptance.