# Nonsmooth spectral obstruction at a shrinking ball share

Let d≥3, m=d−1, B the unit Euclidean ball, and normalize a convex body K to have B's volume and centroid 0. Let 1+f be its radial function, ε=||f||∞. For ρ>0 write c=(1+ρ²)^{1/2}, θ=arctanρ, t=cosθ=1/c, q=sinθ=ρ/c. Let a(ρ) be the volume of B∩B_ρ(ce), independent of e. There are absolute dimensional constants ρ₀,c₀,C>0 such that if 0<ρ≤ρ₀ and ε≤c₀ρ², then at every unit direction e there is a competitor of **exact** volume a(ρ) in K with relative perimeter at most
    I_B(a(ρ)) + L_θ f(e) + C ε^(3/2) ρ^(d−2),
where, with A=|S^(m−1)| and M_u f(e) the normalized latitude mean at spherical angle u,
    L_θ f = A [ q^(m−1) M_θ f − (m/ρ)∫₀^θ sin(u)^(m−1) M_u f du ].
The exact linear operator and eigenvalues are those of the smooth directional theorem [3555](https://github.com/blakestone-x/math/blob/main/Square-Partitions/ball-directional-all-shares-3555/theorem.md). The new content is the derivative-free uniform remainder, including shrinking volume shares, and the resulting spectral exclusion for Hausdorff perturbations.

**Consequences.** If I_K(a(ρ))≥I_B(a(ρ)), then ||L_θ f||₁≤C ε^(3/2)ρ^(d−2) (spherical norms). For each fixed degree l≥2 and sufficiently small ρ depending on l,
    |∫ fY| ≤ C_{d,l} ||Y||∞ ε^(3/2)/ρ²
for each degree-l real harmonic Y. In particular any failing sequence with ρ→0 and ε=o(ρ⁴) has f/ε weak-* converging to zero in L∞; no nonzero, even merely weak-* limit, normalized radial direction is possible in this regime. More explicitly, for an absolute dimensional a₀>0 and orthogonal projections f_l onto degree l,
    ∑_{2≤l≤a₀/ρ} (l(l+m−1)−m)² ||f_l||₂² ≤ C ε^(5/2)/ρ⁴ .
On any fixed compact share band contained in (0,1/2), with ρ bounded above and below, the same test has error O(ε^(3/2)) and any weak-* limit of normalized failing deformations belongs to the first-order blind subspace at the limiting share. This does not exclude high-frequency failures or settle the all-share conjecture.

## Geometry and exact-volume repair

The inclusions (1−ε)B⊂K⊂(1+ε)B imply that f is C_d√ε-Lipschitz in spherical distance. Indeed at any boundary point x=Rω with outer unit supporting normal ν the inner ball gives ν·ω≥(1−ε)/(1+ε). At differentiability points the radial derivative satisfies |∇_S R|=R |proj_(ω⊥)ν|/(ν·ω)≤C√ε. The radial function is initially Lipschitz by the gauge of K, so the almost-everywhere bound integrates along local charts to the same uniform Lipschitz bound.

Define V_K(σ,e) and P_K(σ,e) to be the volume of K∩B_σ(c_σ e) and the relative perimeter of this intersection inside K, where c_σ=(1+σ²)^(1/2). Domains in this family are nested, since on the ray rω the defining inequality is ω·e>(r²+1)/(2c_σ r), decreasing in σ. By radial integration,
    V_K(σ,e)−V_B(σ)= U_σ f(e) + O(ε² σ^(d−1)),
    U_σ f(e)=∫_{ω·e>1/c_σ} f(ω) dω ,
uniformly for σ comparable to ρ. In fact the exact difference is the signed radial shell integral over r from 1 to 1+f with weight r^(d−1). The cutoff in ω·e is shifted from 1/c_σ by (r−1)²/(2c_σ r)=O(ε²), so the wrongly retained or lost angular belt has measure O(ε²σ^(d−3)) by the cosine density on the sphere. The belt is separated from the pole on the σ² scale since ε≤c₀ρ². Its shell thickness is O(ε); the radial weight adds O(ε²σ^(d−1)). The belt error O(ε³σ^(d−3)) is absorbed using ε≲σ². In particular |U_σ f|≤C ε σ^(d−1) and, for comparable σ,σ', |U_σ f−U_(σ')f|≤C ε σ^(d−2)|σ−σ'|.

For perimeter parametrize the cutting sphere by x=c_σ e+σ (s e+sqrt(1−s²)η), η unit in e⊥ and s∈[−1,1]. The original contact s₀=−σ/c_σ has |x|=1. Any changed interior decision lies within |s−s₀|≤Cε/σ because |x|²=1+2c_σ σ(s−s₀). On a fixed neighborhood there, |x|'≍σ and |(x/|x|)'|≤Cσ, where primes denote derivatives in s. Thus |x|−1−f(x/|x|) is strictly increasing there for small ε and crosses once. The crossing s* obeys
    c_σ σ(s*−s₀)= f(ω₀) + O(ε^(3/2)),
    ω₀=x(s₀)/|x(s₀)| = (1/c_σ)e+(σ/c_σ)η .
Indeed the squared radius identity contributes O(ε²) and the latitude argument moves by O(σ|s*−s₀|)=O(ε), changing f by O(ε^(3/2)). For these exact threshold circles the set equals the cutting ball locally in int K, so the relative perimeter is the sphere area inside int K. Integrating its cosine density (1−s²)^((d−3)/2) between s₀ and s* gives
    P_K(σ,e)−P_B(σ)
       = A sin(arctanσ)^(d−2) M_(arctanσ) f(e) + O(ε^(3/2) σ^(d−2)).
The density derivative on the changed interval is O(σ) since ε≲σ²; its quadratic integration error is O(ε²/σ) before multiplying by σ^(d−1). This is bounded by the displayed remainder. The first coefficient simplifies from σ^(d−1)(1−s₀²)^((d−3)/2)/(c_σ σ).

By the classical orthogonal cap characterization (e.g. [Rosales §1](https://arxiv.org/abs/2211.16400)), the ball has exactly this optimal perimeter for these volumes. The formula
    P_B(σ)=σ^(d−1) A ∫_{−1}^{−σ/c_σ}(1−s²)^((d−3)/2) ds
implies P_B'≍σ^(d−2) and |P_B''|≲σ^(d−3) for small σ. First variation along the orthogonal cap family gives P_B'(σ)=(d−1)V_B'(σ)/σ: the spherical interface has mean curvature (d−1)/σ, and the moving boundary lies on ∂B, to which the interface conormal is normal. It follows that V_B'≍σ^(d−1) and |V_B''|≲σ^(d−2). The uniform volume perturbation bound therefore brackets the prescribed a(ρ) at σ=ρ±C₁ε for a fixed C₁ chosen sufficiently large; both σ are comparable to ρ by decreasing c₀ and ρ₀ if necessary. Continuity gives σ=ρ+h of exactly that volume. The volume expansion and difference estimate for U give
    V_B'(ρ)h + U_ρ f(e) = O(ε² ρ^(d−2)).
Then P_B(ρ+h)=P_B(ρ)+P_B'(ρ)h+O(ε²ρ^(d−3)). Replacing σ by ρ in the perimeter linear term costs at most O(ε^(3/2)ρ^(d−2)+ε²ρ^(d−3)), since latitude means of f vary at Lipschitz rate C√ε in angle. The latter term is absorbed by ε≤c₀ρ². The exact curvature coefficient gives the asserted L_θ formula.

For a compact subinterval of 0<ρ<∞ the same arguments with constants depending on the compact interval work unchanged: original contact and its density stay a positive distance from the small sphere poles, directional and radius derivatives are bounded there, and V_B'>0 throughout. The last positivity follows directly by differentiating the strictly nested defining function: `V_B'=∫_Σ c_ρ'(1+|x|²)/(2c_ρ² |∇_x(x·e−(1+|x|²)/(2c_ρ))|)>0` where Σ is the cutting interface in int B.

## Harmonic estimates

Volume and centroid of K give ∫ f=O(ε²) and ∫ f(ω)ω=O(ε²) by expanding ∫(1+f)^d and ∫(1+f)^(d+1)ω. The mean multiplier is O(ρ^d), by cancellation of the θ^(d−2) terms in the two explicit integrals of L_θ. A failure forces L_θ f≥−C ε^(3/2)ρ^(d−2) pointwise, so integrating the positive and negative parts and using the mean yields the L¹ estimate. The pointwise operator bound |L_θ f|≤C ερ^(d−2) is immediate from its formula. Consequently ||L_θ f||₂²≤C ε^(5/2)ρ^(2d−4).

For degree l with eigenvalue µ_l=l(l+m−1), the exact multiplier (3555, or integrate the zonal differential equation in the displayed integral) is −A q^d P_l''(t)/µ_l, with P_l normalized zonal polynomial P_l(1)=1. Since P_l''(1)=(µ_l−m)µ_l/[m(m+2)], this yields the specified fixed-degree control. Pairing with harmonics and using density of finite sums in L¹ gives weak-* nullity when ε^(1/2)/ρ²→0, with degrees zero and one handled as above. At a compact share limit, multipliers vary continuously, so every nonblind fixed harmonic coefficient vanishes after normalization.

For the growing band, |P_l'''(z)|≤P_l'''(1) for −1≤z≤1: after three differentiations of the zonal equation the normalized third derivative is the zonal polynomial two sphere dimensions higher per derivative, and its absolute value is at most 1 by the addition formula and Cauchy–Schwarz. Degrees below three have constant P_l''. For l≥3,
    P_l'''(1)/P_l''(1)=(µ_l−2(m+1))/(m+4).
Thus for lρ≤a₀ small enough (1−t)P_l'''(1)≤P_l''(1)/2. The absolute multiplier is then at least c_d ρ^d(µ_l−m). Parseval and the L² bound imply the growing-band estimate.

Prior art: the exact smooth first variation and blind multipliers are credited to batch 3555 (planar predecessor Wang–Wang). The smooth bounded high-regularity all-share result 3571 addresses a different regime. This note gives neither a global result nor uniform exclusion at or near any scale not covered by its estimates.
