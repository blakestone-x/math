# Exact unary-pipe Sobolev threshold for transient biased Galton–Watson escape probabilities

Private proof candidate, 27 December 2026. Independent mathematical and priority audits required. No first-priority or external acceptance claim.

## Setting and prior

This extends the separate absolute-continuity candidate Lyons-Pemantle-Peres-GaltonWatson-Conductance-Question4-1-Full-AbsoluteContinuity-AllTransientBiases-Furstenberg-Fourier-Sobolev-Component-Review-20261227.md (21,110 bytes) and its sharper regularity companion Lyons-Pemantle-Peres-GaltonWatson-Conductance-Sharp-FiniteMean-HOneSixth-L3-Regularity-AllMoment-SmoothDensity-UnitBiasUnary-Companion-20261227.md (15,040 bytes). The former applies Li's projective Fourier-decay theorem to the exact recursive law; the latter proves the large-offspring Sobolev mixture estimates and treats unit bias.

Original source Lyons–Pemantle–Peres, 1997, Question 4.1, printed p13 in https://rdlyons.pages.iu.edu/pdf/opentree7.pdf, DOI 10.1007/978-1-4612-1862-3_18. The question asks absolute continuity of conductance law. The present result is a stronger regularity statement, not another named-question resolution. Restricted prior Perlin (2001), MIT thesis handle 1721.1/8673, reported in Lyons–Peres, Probability on Trees and Networks, p605, establishes bounded density for bounded offspring without unary vertices. It is credited; its full thesis was not available for checking. No claim of novelty for that restricted bounded-density result. The present explicit sharp unary obstruction concerns a different model class with single-child vertices and nonunit bias.

Let K≥1 be the number of surviving child subtrees, nonconstant, finite mean m>1. For the actual Galton–Watson law on survival this is the familiar thinning conditional on positive surviving progeny; its mean is the original offspring mean. Fix 0<λ<m. The nontrivial effective escape probability X has law ν supported on [0,1] and satisfies

X = distribution g_λ(X₁+...+X_K),   g_λ(u)=u/(λ+u),

with independent copies and K independent. By the parent Fourier theorem, ν has characteristic function bounded by C(1+|t|)^−η for some η>0; hence ν is absolutely continuous by the parent argument. Denote p=P(K=1)<1. For λ≠1 put ρ=min(λ,λ^−1)∈(0,1). For λ=1 set ρ=1.

**Theorem.** For every real s≥0:
1. If ν belongs to H^s(R), then p<ρ^(s+1/2).
2. If p<ρ^(s+1/2) and E K^(3/4+3s/2)<∞ then ν belongs to H^s(R).
Consequently if K has all finite moments (in particular bounded offspring), the necessary sufficient condition at every finite s≥0 is precisely p<ρ^(s+1/2). At equality for nonunit bias, ν does not belong to H^s. The unit-bias condition p<1 is automatic. Finite mean guarantees H^(1/6) when p<ρ^(2/3), and hence an L³ density. Failure of this strict condition obstructs H^(1/6) even for bounded offspring. No necessity of the offspring moment assumption is asserted outside the specific sharpness family in the parent companion. For p=0 the unary condition is vacuous.

The theorem speaks of the escape probability law, not an unqualified global H^s norm of unbounded conductance; local smooth changes of variables give its local regularity in the interior where applicable.

## 1. Exact iterate and uniform normalized diffeomorphisms

By induction
g_λ^j(x)=x/[λ^j+x(1+λ+...+λ^(j−1))] for j≥0 (empty sum zero).

For λ>1 write ρ=1/λ. Then g^j(x)=ρ^j h_j(x) with
h_j(x)=x/[1+(1−λ^−j)x/(λ−1)].
On [0,1], h_j has bounded image and its derivatives of all fixed orders are uniformly bounded in j, with derivative uniformly bounded away from zero. The same holds on a fixed slightly enlarged compact interval, because the denominator there remains bounded away from zero.

For 0<λ<1 write a=1−λ, ρ=λ. For any nontrivial recursive law X>0 almost surely: if z=P(X=0), then z=E z^K, which has only roots 0,1 because P(K≥2)>0. The recursive law stochastically dominates g(X), since at least one child is present and all X_i are nonnegative. Iterating this domination yields X≥st g^j(X), and the latter converges almost surely to the positive fixed point a as j→∞. Thus X≥a almost surely. This is also the ray resistance bound for the actual tree.

Now
g^j(x)=a+λ^j h_j(x),   h_j(x)=(x−a)/[λ^j+(1−λ^j)x/a].
On [a,1] and a fixed compact enlargement inside (0,∞) the denominator is bounded above and below uniformly in j. Its derivative formula h'_j(x)=1/[λ^j+(1−λ^j)x/a]² gives a uniform positive lower bound, and higher derivatives are bounded. Thus in both nonunit cases
g^j(x)=x_*+ρ^j h_j(x), where x_*=0 or a, and h_j maps the support into [0,C] for a uniform C.

For any fixed finite real u, pushing a compactly supported distribution on the indicated support through h_j is uniformly bounded on H^u. One can extend h_j to global smooth diffeomorphisms uniformly in j by smoothly blending its positive derivative to 1 outside the fixed enlargement. Normalize the additive constant to agree on the original interval. Inverse derivatives are then uniformly bounded. For nonnegative integral u this follows by change of variables and chain/product rules for the pushforward density; fractional u follows by interpolation, negative u by duality from the composition operator on positive-order spaces. The same construction works for j=0.

Under dilation by ℓ∈(0,1], the Fourier transform of the pushed distribution is ξ̂(ℓ t), so
||(D_ℓ)_*ξ||_(H^u)^2 = ℓ^−1 ∫(1+(z/ℓ)²)^u |ξ̂(z)|² dz
≤ ℓ^−1−2max(u,0) ||ξ||_(H^u)^2.
Translations are isometries. In particular the unary iterate pushforwards have operator norm at most C_u ρ^−j(1/2+max(u,0)).

## 2. Renewal decomposition and sufficient regularity

Let ζ=Σ_(k≥2)P(K=k) (g_λ)_*(ν^{*k}), a finite subprobability. Iterating ν=p g_*ν+ζ gives the exact decomposition in finite measures
ν=Σ_(j≥0) p^j (g^j)_*ζ.
The omitted remainder has mass p^(j+1), tending to zero. By the preceding uniform norm estimate this sum converges in H^u for any u≤s with ζ∈H^u, provided p<ρ^(s+1/2). This identifies its limit with ν by convergence as distributions.

For λ=1 the formula g^j(x)=x/(1+jx) gives only polynomial growth in j in each fixed H^u pushforward bound: extend the map left from x=0 on an interval of width O(1/(j+1)), where the denominator remains ≥1/2. Blend the derivative to a positive constant on that width and outside a fixed upper interval; derivatives and inverse derivatives are bounded by powers of j+1. Composition and density pushforward estimates as before give polynomial norm. The same renewal conclusion follows since p<1.

Here are the higher offspring estimates used to bootstrap ζ. The polynomial Fourier bound from the parent implies, for all large k and each fixed integer r≥0,
||f_k^(r)||₂ ≤ C_r k^−r/2−1/4, where f_k is the density of ν^{*k}.
Indeed near t=0 the nondegenerate bounded law has |φ(t)|≤exp(−c t²); outside every fixed neighborhood of zero, sup|φ|<1, from absolute continuity, continuity and polynomial Fourier decay. For large k the high-frequency integral ∫ |t|^(2r)|φ(t)|^(2k)dt is exponentially small after reserving a fixed number of factors for integrability. Integrating the Gaussian near zero gives the displayed bound.

The density after g is B(x)f_k(x) in the y=g(x) chart, where B=(λ+x)²/λ and dy=dx/B. Its rth y derivative is (B d/dx)^r(B f_k), a sum of polynomial coefficients of degree at most r+j+2 times f_k^(j), for 0≤j≤r. Since x∈[0,k] and B^(1/2) grows linearly, dividing each coefficient by B^(1/2) for the L²(dy) norm gives a bound C k^(r+j+1). Combined with the preceding derivative estimate this is ≤ C_r k^(3r/2+3/4). There are no boundary distributions: f_k and sufficiently many derivatives are continuous on the real line, supported in [0,k], and the change of coordinates is a smooth global diffeomorphism in a neighborhood of that interval, extendable for each k. Interpolating between adjacent nonnegative integer orders yields
||(g_λ)_*(ν^{*k})||_(H^s) ≤ C_s k^(3s/2+3/4).
Thus the high-k part of ζ lies in H^s under the stated moment condition. The low-k part consists of finitely many terms k≥2. If ν∈H^v, multiplying its Fourier transform by at least one additional φ gains η derivatives: ν^{*k}∈H^(v+η) and the fixed compact diffeomorphism g preserves this space. Hence ζ∈H^min(s,v+η).

Initially a finite measure ν belongs to H^v for every v<−1/2, by the bounded Fourier transform and integrability of (1+t²)^v. Repeatedly apply the ζ gain and the renewal implication finitely many times until v≥s, truncating the gain at s. This proves sufficiency. In one dimension H^(1/6) embeds in L³ by standard fractional Sobolev embedding.

## 3. Necessary strict inequality, including the critical exponent

For λ≠1 the renewal equation or direct recursion yields ν≥p^j (g^j)_*ν as measures. Section 1 implies
ν([x_*,x_*+Cρ^j])≥p^j.
This is a sharp obstruction at the boundary of the support, not merely a bound on total Fourier decay.

We prove the general boundary lemma: if f∈H^s(R) is nonnegative and vanishes almost everywhere on (−∞,a), then for every finite C>0
∫_a^(a+CL) f(x)dx = o(L^(s+1/2)) as L↓0.
The proof is valid at all half-integer powers as well. Choose integer M≥0 with M>s−1/2. Choose a smooth compactly supported function ψ₀ nonnegative everywhere and ≥1 on [0,C]. Adjust it by a finite linear combination of smooth bumps supported strictly in (−∞,0), imposing ∫x^j ψ(x)dx=0 for j=0,...,M−1; if M=0 no adjustment. The moment matrix is invertible using normalized sufficiently narrow bumps near M fixed distinct negative points, since it tends to the Vandermonde matrix. Thus ψ is nonnegative on [0,∞), ≥1 on [0,C], and ψ̂(z)=O(|z|^M) near zero with rapid decay at infinity.

Let ψ_L(x)=L^−(s+1/2) ψ((x−a)/L). By Fourier scaling
||ψ_L||_(H^−s)^2 = const ∫(L²+z²)^−s |ψ̂(z)|² dz.
This is uniformly bounded because |z|^−2s |ψ̂(z)|² is integrable near zero by the strict choice of M and at infinity by rapid decay. For each compact t-window, the Fourier representative of ψ_L is e^(−iat)L^(1/2−s) ψ̂(Lt), tending uniformly to zero there by M+1/2−s>0. In H^−s, the bounded family therefore converges weakly to zero: Fourier-compact testing is dense in the dual H^s space. For f∈H^s the pairing tends to zero. On the other hand, because f is nonnegative and zero to the left of a,
L^−(s+1/2) ∫_a^(a+CL) f(x)dx ≤ 〈f,ψ_L〉.
This proves the lemma including the exact equality threshold.

Apply it with a=x_* and L=ρ^j. It would imply p^j=o(ρ^(j(s+1/2))), which is impossible whenever p≥ρ^(s+1/2). Thus the condition is strictly necessary. At unit bias it reduces to p<1, already true in the nonconstant branching model.

The proof does not require a lower endpoint atom, a nonzero density value, or any power asymptotic. In particular all-moment bounded branching with sufficiently long unary pipes can fail even to have square-integrable escape-probability density, despite the absolute-continuity theorem. This is distinct from the upper-end concentration due to very large offspring.

## Scope and audit gate

The Fourier decay and source attribution are inherited from the two parent candidates. The exact threshold argument itself is independent of a Fourier decay exponent's size. It requires positive nonunit bias in the transient regime, with no claim about transient-critical equality λ=m, conditioning on extinction, or unknown support singularities for arbitrary dependent random trees. Direct priority for exact unary Sobolev threshold remains to be checked, including Perlin's actual thesis and later random conductance regularity literature. The proof is frozen for independent audit; no public edits.
