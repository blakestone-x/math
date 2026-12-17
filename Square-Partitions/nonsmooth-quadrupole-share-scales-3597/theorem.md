# Averaged orthogonal-cap correction, improving the nonsmooth endpoint to ε^(d/3)

In the [spectral gate](pointwise-gate.md) and its [quadrupole companion](quadrupole-band.md), one can improve ε=o(ρ⁴) to **ε=o(ρ³)** in the weak-* nullity criterion, and improve the positive quadrupole-dominant share threshold **C ε^(d/4) to C ε^(d/3)**. Here ρ is the base orthogonal cap radius, a(ρ)≍ρ^d, and ε is the radial sup perturbation. No assumptions on higher derivatives or energy are made. The main improvement is integrated reversal of coarea, not a claim of pointwise better remainder.

### 1. Lip bound for the exact-volume radius

Write σ(e)=ρ+h(e) for the nested family radius at prescribed volume a(ρ); the previous note proved |h|≤Cε when ε≤c₀ρ². We claim Lip(h)≤C ε/ρ. At a fixed σ comparable to ρ, V_K(σ,e)−V_B(σ) is the signed radial shell integral on 1−ε≤r≤1+ε. For each r its axis dependence is an integral over a spherical cap of angular radius comparable to ρ of a function bounded by 1. Rotating its axis by geodesic distance ℓ changes its area integral by at most C ρ^(d−2)ℓ, since the symmetric difference is in a strip of width ℓ at the rim for ℓ≪ρ, using polar angle coordinates, and for larger distances the same inequality follows by splitting the path into short arcs. Therefore |V_K(σ,e)−V_K(σ,e')|≤C ε ρ^(d−2)distance(e,e').

The increase of V_K in σ is bounded below by the increase for the inner ball (1−ε)B, by nestedness. For that inner ball the derivative is at least c ρ^(d−1): an angular patch of the moving interface pointing toward −e lies in (1−ε)B, since |c_σ e+σu|²=1+2σ²+2c_σ σ(u·e)≤1−cσ when u·e≤−1/2 and ρ small. Its outward normal speed is 1+(σ/c_σ)(u·e)≥1/2, and the whole remaining interface has nonnegative speed. Integrating or applying coarea gives the asserted lower slope uniformly on the interval σ=ρ+Oε. Thus σ(e) is unique there and Lipschitz with the claimed constant.

### 2. Reverse coarea on the signed radial shell

For any smooth spherical test φ on the axes e, the following uniform integrated estimate holds:
    |∫ φ(e) [P_K(σ(e),e)−I_B(a(ρ))−L_θ f(e)] de|
      ≤ C_d ||φ||_(C¹) ε² ρ^(d−3).
Use first the case of smooth K, where σ(e) is smooth. Smoothness follows by the exact spherical threshold and radial transversality and the positive volume derivative; alternatively one uses local coordinates for intersecting defining surfaces as in 3555. General convex K follows by smooth strictly convex approximation (smooth its support function on SO(d) and add a small ball). Radial functions and exact-volume radii converge uniformly by the volume formula and its lower radius slope. Perimeters of these trial cuts converge uniformly by the uniform strict monotonicity in the small sphere cosine coordinate at the wall, proved in the previous note. The approximation need not have exactly equal total volume or centroid for this inequality; its target is the same absolute a(ρ). Constants depend only on a slightly relaxed uniform radial sup bound, which tends to ε.

For the difference P_K(σ(e),e)−P_B(σ(e)), fix r and ω and reverse the coarea over axes and radial points x=rω. The defining function of the sphere of radius σ(e) centered at c_(σ(e)) e is
    G(x,e)=|x|²+1−2c_(σ(e)) x·e ;
its x-gradient has magnitude 2σ(e) at G=0. Parametrize e by z=e·ω and η∈S^(d−2) of the orthogonal space. The equation is z=(r²+1)/(2r c_(σ(e))) when r∈[1−ε,1+ε]. All roots lie in the band |z−t|≤C(ρ ε+ε²), t=1/c_ρ, since |σ(e)−ρ|≤Cε and the factor (r²+1)/(2r)−1 is quadratic. This band stays at distance comparable to ρ² from the north pole. On the band, |∂_z e|≤C/ρ. The Lipschitz estimate for σ gives |∂_z c_(σ(e))|≤Cρ (ε/ρ)(1/ρ)=Cε/ρ. Hence the z-root z* is unique and transverse: the derivative of G in z is −2r(c_σ+z∂_zc_σ), whose parenthesized factor is 1+O(ρ²+ε/ρ)>0. Existence follows since the axis equation has opposite signs immediately outside the band containing all possible roots, evaluating a large enough constant C (the same pointwise band bound supplies the signs).

The switched coarea formula is then exactly
    ∫_ω ∫_1^(1+f(ω)) ∫_η
      [ r^(d−2) σ(e*) φ(e*) (1−z*²)^((d−3)/2)
        / (c_(σ(e*))+z* ∂_z c_(σ(e*))) ] dη dr dω ,
where e*=z*ω+sqrt(1−z*²)η. To justify swapping integrals, replace the surface integral by ambient integration against δ_τ(G)|∇_xG|, with δ_τ a nonnegative compactly supported approximate identity. The signed indicator of the radial shell is measurable and supported in a fixed compact annulus. For each e, boundary contact with K/B has zero area on its cutting sphere by strict transverse graph threshold; Euclidean coarea gives the desired surface limit. With r,ω fixed, the uniform unique transverse root gives the other limit and derivative inverse. Roots are separated from poles, and fixed ρ,ε permit dominated convergence in both orders. The use of r^(d−2) includes ambient polar Jacobian and the derivative 2r in z. The x-gradient contributes precisely 2σ(e*) at the root.

At the reference e₀=tω+qη, q=ρ/c_ρ, the kernel coefficient with φ is q^(d−2)φ(e₀). The relative error in the non-test factors is O(ε/ρ): the radius changes at most O(ε), c_σ−c_ρ=O(ρε), ∂_zc_σ=O(ε/ρ), and relative change of 1−z² is O((ρε+ε²)/ρ²). The test differs by O(||φ||_(C¹) ε) since the change in e is O((ρε+ε²)/ρ). Integrating signed shell thickness bounded by ε yields kernel error O(||φ||_(C¹) ε²ρ^(d−3)). The main term is ∫φ(e) A q^(d−2)M_θ f(e) de by self-adjointness of latitude averaging. The baseline term P_B(σ(e))−I_B(a(ρ)) contributes pointwise −(d−1)U_ρ f(e)/ρ plus O(ε²ρ^(d−3)) by the exact-volume repair from the prior note. No derivative of h is needed for that term. Together these are the integrated estimate.

### 3. Consequences

If the shape fails to have smaller perimeter, then the exact trials T(e)=P_K(σ(e),e)−I_B(a(ρ)) are nonnegative. With φ≡1 the estimate and equal-volume mean normalization give ∫T=O(ε²ρ^(d−3)). Therefore for any fixed normalized harmonic Y of degree l≥2,
    |∫ Y L_θ f| ≤ |∫ Y T|+C||Y||_(C¹) ε²ρ^(d−3)
                ≤ C||Y||_(C¹) ε²ρ^(d−3).
For small enough ρ depending on l the nonzero multiplier magnitude is ≥c_(d,l)ρ^d, so |∫Yf|≤C_(d,l)||Y||_(C¹) ε²/ρ³. Together with volume and centroid normalization, whenever ε=o(ρ³) this forces weak-* nullity of f/ε along every failing sequence with ρ→0.

If ||f₂||₂≥δ ε, put Y=f₂/||f₂||₂ and use a nonnegative smooth test weight φ=1±Y/C where C is a fixed dimensional upper bound for ||Y||∞, choosing the sign opposing the nonzero degree-two multiplier. This test has integral |S^(d−1)| and uniformly bounded C¹ norm. Its integral against L_θ f is at most −c_d δ ερ^d+O(ε²ρ^d). The integrated error is absorbed whenever ρ³≥C_(d,δ)ε. A direction then has exact trial gap ≤−c'_(d,δ)ερ^d by comparing to the positive weight's integral. The compact band through half from the quadrupole companion completes the positive comparison with threshold C ε^(d/3) and gap c ε min(a,|B|−a).

The motivation and mechanism differ from the purely pointwise gate. The regime ρ³≲ε is still not resolved. The averaged bound and weak cutoff do not claim all-share Hausdorff stability or a pointwise C⁰ Taylor remainder of this better order.

### Fixed-center model barrier (not used in the theorem)

At fixed center in the shifted halfspace z≤g, take a sphere of radius σ, with exact volume equal to the half-ball of radius ρ. Set s=g/σ, γ=(d−1)/d, Φ(s)=∫_{−1}^s(1−u²)^((d−1)/2)du and Ψ(s)=∫_{−1}^s(1−u²)^((d−3)/2)du. Exact normalized relative area is (Ψ(s)/Ψ(0))(Φ(0)/Φ(s))^γ. Since Ψ(0)=Φ(0)/γ by the standard sphere-to-ball angular relation and Φ(s)=Φ(0)+s+O(s³), Ψ(s)=Ψ(0)+s+O(s³), this is 1+γ(1−γ)s²/(2Φ(0)²)+O(s³). Also s=g/ρ+O((g/ρ)²) after the implicit volume adjustment. Thus fixed center can lose O(g²ρ^(d−3)) area in a flat model, with a strictly positive leading coefficient. It does not rule out better optimally recentered or nonspherical competitors; it explains why an absolute second-order remainder of this size naturally arises and why the next step should transport the center to the actual wall or optimize shape, not merely re-estimate the linear term.
