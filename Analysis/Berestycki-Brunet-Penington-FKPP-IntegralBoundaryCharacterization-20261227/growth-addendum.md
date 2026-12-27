# Addendum: uniqueness beyond an affine lower bound by integrated excursion control

Candidate companion to the exact 14024-byte heat-resolvent theorem for BBP arXiv:1805.03702v2 Eq.(2.2). The source, prior and reconstruction of the PDE are as in that frozen note. This addendum proves a genuine enlargement of its uniqueness class, and records what the scalar identity alone controls. No claim for unrestricted paths or external publication.

## 1. Statement
Retain ν with finite lower support edge x₀, b continuous with b(0)=x₀, and the scalar identity (I) for all sufficiently large c. Replace the pointwise affine lower bound by the following integrated hypothesis: for some real a≥0, let B(t)=b(t)+at. Require
  ∫₀∞ exp[−s+K(B(s)_−)^2/(1+s)]ds <∞     for every K>0.     (E)
Here x_−=max(−x,0). Then the exact same uniqueness conclusion holds: b is the actual BBP free boundary. A pointwise affine lower bound implies (E) for a sufficiently large a, because B_- is bounded. But (E) does not imply any affine lower bound: take a continuous function b(t) equal to zero except on pairwise disjoint triangular excursions of depth n² supported on [n,n+exp(−n⁵)], n≥2. For any K, the contribution from the nth interval is at most exp(−n⁵+Kn³), summable. This example is only a comparison of the two assumptions, not a spurious solution of (I).

## 2. Exact exterior transform without separating halfline
Use the same heat potential z(t,x) and shifted Z(t,X)=z(t,X−at) as in the main note. Fix X<x₀, but do not require X below the entire graph. The resolvent kernel is unchanged. Write c=a/2+√(λ+a²/4) and use the stated scalar identity to cancel the expression obtained by pretending X<B(s) for all s. For B(s)<X, the true resolvent kernel instead has exponent (a−c)(X−B(s)), since X−B(s)>0. Thus, exactly,
  L_t Z(λ,X) = (2c−a)^−1 ∫_{B(s)<X} e^{−(λ+1)s}
      [e^{c(X−B(s))}−e^{(a−c)(X−B(s))}]ds.                (R)
All terms are finite: the fake term follows from (I) and the true transform from Tonelli and the elementary heat-kernel bounds. This expression is nonnegative. The term B(s)=X gives zero difference. For the unshifted case a=0 this is the hyperbolic-sine expression.

Put τ_X=inf{s≥0:B(s)≤X}, with ∞ if never. It is strictly positive (continuity and X<x₀). When τ_X=∞ the expression vanishes and standard Laplace uniqueness gives Z(t,X)=0 all t. Otherwise, for each θ∈(0,1), Young's inequality gives
  c B(s)_− ≤ θ c²(1+s)+ B(s)_−²/[4θ(1+s)].
Consequently the nonnegative right side of (R) is bounded by
  e^{c|X|+θc²−(1−θ)c² τ_X+acτ_X}/(2c−a)
       × ∫₀∞ exp[−s+B(s)_−²/(4θ(1+s))]ds
for c sufficiently large (so (1−θ)c²−ac≥0). This uses λ=c²−ac and s≥τ_X. Hypothesis (E) makes the integral finite. Since λ/c²→1 and c/λ→0,
  limsup_{λ→∞} λ^−1 log|L Z(λ,X)| ≤−(1−θ)τ_X+θ.
Let θ↓0. The upper bound becomes −τ_X.

## 3. Elementary support lemma for signed Laplace transforms
For any continuous f on (0,∞) satisfying ∫₀∞ e^{−λ₀t}|f(t)|dt<∞, if limsup_{λ→∞} λ^−1 log|∫ e^{-λt}f(t)dt|≤−T, then f(t)=0 on 0<t<T. Proof: fix d<T and set y=e^(−t). Push the finite signed measure e^(−λ₀t) f(t)dt onto [0,1], denoting it ρ. Its moments m_n=∫y^nρ(dy) have |m_n|≤C e^(−dn) by the given bound applied at λ₀+n. The Cauchy transform G(w)=∫(w−y)^−1ρ(dy) for w outside [0,1] equals Σ_{n≥0}m_n/w^(n+1) for |w|>1. The moment bound continues this series holomorphically to |w|>e^(−d), and it is real on real w>e^(−d). On a compactly supported continuous test φ in (e^(−d),1), the imaginary parts of G(x+iη) therefore tend uniformly to zero as η↓0. But −π^−1 Im G(x+iη) is the convolution of ρ with the Poisson approximate identity η/[π(x²+η²)]. Integrating against φ gives ∫φ dρ in the limit. Hence ρ vanishes on (e^(−d),1), so f=0 on (0,d) by continuity. Arbitrary d<T proves the statement. No positivity of f is needed. For T=∞ apply to every finite d.

Apply to f(t)=Z(t,X), which meets the integrability condition by the main note's heat-potential bounds. We obtain Z(t,X)=0 whenever 0<t<τ_X. For any fixed t>0, choose X<min_{0≤s≤t}B(s) and X<x₀. Such X form a nonempty left halfline for this finite t; then τ_X>t (continuity at t). Thus Z(t,X)=0 on this halfline. After shifting back, the main note's local spatial analyticity extends z(t,x)=0 to every x<b(t), and the remaining positivity and classical PDE reconstruction are unchanged. This proves the theorem.

## 4. Consequences and limitations of the identity alone
For any measurable E⊂[t−1,t+1]∩[0,∞) on which b(s)≤−M, the step datum ν=δ₀ and large-c identity imply
  |E| ≤ exp[(1+c²)(t+1)−cM].
Keeping the minimizing c=M/[2(t+1)] if it is in the available tail yields
  |E| ≤ exp[t+1−M²/(4(t+1))].
With the full source c>0 range it holds for every M>0. This is a strong necessary restriction on deep excursions, but by itself is not a pointwise lower bound. For example, if b obeys a local Hölder estimate |b(s)−b(t)|≤C exp(Kt)|s−t|^h for |s−t|≤1/2 and fixed C,K,h>0, then letting b(t)=−M and taking a neighboring interval of width δ=min(1/2,(C exp(Kt))^(−1/h)) gives b(s)≤−M+1. Fix one c>0 in the identity tail. Combining δ≤const×exp[(1+c²)(t+1)−c(M−1)] with δ≥c₀exp(−Kt/h) yields M≤C'(1+t). Thus a broad regularity class of candidates automatically has an affine lower bound; no upper bound or global Lipschitz condition is needed.

An additional exact necessary integrated restriction for step initial data follows by integrating the full identity over c>0 with weight e^(−δc²), δ>0. By Tonelli, restrict to b(s)<0 and complete the square:
  ∫₀∞e^(−(s+δ)c²+c b(s)_−)dc
     ≥ (√π/[2√(s+δ)]) exp[b(s)_−²/(4(s+δ))].
Therefore
  ∫_{b<0}e^(−s) exp[b(s)_−²/(4(s+δ))]/√(s+δ) ds
     ≤ δ^(−1/2).
This does not by itself reach all K in (E). If identity known only c≥c₀, restrict to b_-/(2(s+δ))≥c₀ and use the same bound with lower integration limit at its Gaussian center; on the complement the depth is at most affine. No unsupported conclusion that arbitrary continuous solutions satisfy (E).

The genuine open remainder in this work is continuous growth-free paths whose extremely narrow negative excursions evade pointwise control and may fail (E). It is not resolved by formal asymptotic Laplace inversion; (R) shows the exact tail obstruction. No counterexample to the original identity is claimed.
