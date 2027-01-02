# The direct uniform-latitude faceted bi-zonoid in odd dimensions

2 January 2027. Companion to the all-dimensional facet existence theorem.

The separate all-dimensional theorem [P] already proves facet-bearing bi-zonoid existence in every dimension via a direct uniform-latitude construction in every even dimension and reflection descent to odd dimensions. Here we prove the **same direct uniform sphere profile** in each odd ambient dimension too, without descending from a different sphere dimension. This is a strengthening of the exact family, not a new solution of the existence question. We also compute its facet contact exponent.

## 1. Statement and inherited profile formulas

For n≥3, let U be uniform on S^{n−2}⊂R^{n−1} and let Z_n be the zonoid with support
 h_{Z_n}(t,x)=E|t+U·x|.
Set K_n=Z_n°. We prove K_n is a zonoid for every n≥3, including odd n directly with this U. Both bodies are centered and full-dimensional. The axial facets of K_n are opposite unit-radius (n−1)-balls, and near their edge in a meridian plane the outward nonflat branch has vertical departure from the facet plane asymptotic to a positive constant times the n/2-th power of the horizontal departure from facet radius one.

The support maximization and hinge criterion of [P, §§2–4] are valid also for n=3: its sphere-coordinate density has exponent β=−1/2, still integrable, F is smooth for z<1, and every calculation uses β>−1. We recall exact notation. V the first coordinate of U has density c(1−v²)^β on (-1,1), β=(n−4)/2>−1, c>0. For z∈[0,1) let
 F(z)=E|z+V|, F′(z)=2c∫₀^z(1−t²)^β dt, F″=2c(1−z²)^β,
 C₀=F−zF′=c/(β+1)(1−z²)^{β+1},
 s=F′/C₀,   H(s)=h_{K_n}(s,e)=1/C₀,
 H′=z/F, H″=C₀³/(F³F″).
Then s increases from0 to∞, H is even, H′(0)=0, H′(∞)=1, H(s)−s→1 by the unit facet, ∫₀∞H″=1, and ∫₀∞sH″ds finite, since H″∼ const s^{-2−1/(β+1)}. As in [P], it suffices to represent
 G(y)=H″(√y)=∫(q−y)_+^β λ(dq),   λ≥0.
Indeed weighted η(dq)=q^{β+1/2} λ(dq)/(2c) is finite with finite √q moment by Tonelli and the two H″ integrals. The corresponding support profile H̃(s)=∫E|s+√q V| η(dq) has same H″ and equal derivative0 at the origin, its derivative at∞ gives η total1, and H−H̃=1 by the facet limit and H̃−s→0. Hence h_{K_n}(t,x)=|x|+∫E|t+√q U·x|η(dq), a sum of positive zonoid supports. This sufficiency is independent of parity of n.

It remains to prove positive hinge representation for half-integral β. All nonnegative integer β already established in the parent analytically; the β=−1/2 edge case is handled in §3.

## 2. A fractional-exponent extension of the positive differentiation induction

Let w=1−z²∈(0,1], Φ(w)=F(√(1−w)), B(w)=1/Φ(w), D_t(w)=1−t²+w t², J(w)=∫₀¹ D_t(w)^β dt, N=2β+3. For odd n, β=m+1/2 with m≥0. From the exact derivative relations,
 Φ′(w)=−cJ(w),
 G(y(w))=const w^N B(w)^3,
 −dy/dw=const J(w) Φ(w) w^{-N}.
Thus up to a positive scalar negative differentiation in y is the operator
 L=(w^N B/J)d/dw.
This follows just as in the parent by w′(z)=−2z, dy/dz=2F′F″F/C₀³, F′/z=2cJ and substitution. All profiles are smooth on (0,1], including at w=1 by the evenness of F and the displayed J. The map w↦y decreases from ∞ to0.

For k≤m+1, J^{(k)}(w)≥0: differentiation under the integral brings a falling factorial β(β−1)⋯(β−k+1), whose factors are all positive for k≤m+1, times t^{2k}D_t(w)^{β−k}>0. On any compact subinterval of 0<w≤1, all D_t≥w>0, so dominated differentiation applies. Therefore Φ^{(j)}≤0 for 1≤j≤m+2 and all B derivatives up to order m+2 are nonnegative by differentiating BΦ=1 exactly as in [P].

We prove L^k(w^N B³)≥0 up to k=m+2. A useful positive-numerator class now allows fractional powers of the D_t. At iteration k, each term is a nonnegative integral (including finite sums or no integral) of expressions
 w^ℓ A(w) Π B^{(γ_i)}(w) / J(w)^r,
 where ℓ=N+k(N−1), r=2k, 0≤γ_i≤k, and
 A(w)=w^i Π_j D_{t_j}(w)^{p_j},  i≥0,
 with real exponents p_j and total negative magnitude M=Σ_{p_j<0} |p_j|≤k.
Nonnegative coefficients independent of w may sit outside, and the integration over finitely many t_j∈[0,1] carries nonnegative bounded products of 1−t_j² and t_j² weights; products of integrals are interpreted as product integrations. Such terms are nonnegative. Initially k=0 has A=1, i=0, M=0 and three factors B, so is of the class.

As in [P], L of a term has common factor w^{ℓ+N−1} B/J^{r+2} times
 (ℓ J A + w J A′−r w J′ A) Π B^{(γ_i)}
   + w J A (Π B^{(γ_i)})′.
The second term gives nonnegative representations with one additional w and a J factor of exponent β≥0; differentiation of a B factor stays within the proved derivative order since k+1≤m+2. For the first term, write α_j=1−t_j²≥0, b_j=t_j²≥0, so D_j=α_j+w b_j, and use its exact logarithmic derivative. Splitting negative exponents and the J contribution gives
 ℓ J A + w J A′−r w J′ A
  = A [(ℓ+i−rβ−M)J + r(βJ−wJ′)
       + J Σ_{p_j>0} p_j w b_j/D_j
       + J Σ_{p_j<0} |p_j| α_j/D_j].
This identity follows from w A′/A=i+Σ p_j w b_j/D_j and, for p_j<0, p_j w b_j/D_j=p_j+|p_j|α_j/D_j. The coefficient of the first J term satisfies
 ℓ+i−rβ−M ≥ N+k(N−1−2β)−M = N+2k−M ≥ N+k>0.
Also βJ−wJ′=β∫(1−t²) D_t^{β−1}dt is a nonnegative integral. The remaining bracket terms are nonnegative representations because p_j>0 and |p_j| positive. In each term either a single existing exponent p_j is lowered by one (increasing its negative magnitude by at most one), or a new exponent β or β−1 is introduced (the possible new negative magnitude is at most one), or no negative magnitude changes. Some terms add a w factor, never lower i. Thus every new numerator contribution has M≤k+1. The extra B factor and possible B differentiation remain nonnegative. The common exponents update to ℓ+N−1 and r+2 exactly, as required.

For formal differentiation of these finite positive integrals, restrict first to w∈[ε,1] for any ε>0. Then each D_t(w)≥ε, exponents finite for the fixed iteration, weights bounded, and all derivatives used are uniformly bounded on this compact interval. Differentiation under finitely many integrals is justified by dominated convergence; the conclusion then holds for every w>0. This completes the induction through k=m+2.

Consequently (-1)^k G^{(k)}(y)≥0 for 0≤k≤m+2, y≥0, with continuous endpoint y=0. We do not claim complete monotonicity of the odd direct profile beyond that required finite derivative order.

## 3. From an integer hinge to the exact odd-order spherical hinge

Put M₀=m+1=ceil β. The sign just proved for k=M₀+1 makes G an integer hinge mixture
 G(y)=∫(t−y)_+^{M₀} dλ₀(t),
  dλ₀(t)=(-1)^{M₀+1}G^{(M₀+1)}(t)dt/M₀! ≥0.
Here the integration-from-infinity identity is justified exactly as in the even case. For clarity, as w→0, Φ→1 and J→J(0)>0. The limiting functions admit finite derivatives to the required orders since J^{(k)} involves an endpoint power D_t^{β−k}; at w=0 the worst derivative at t→1 can be singular when k=m+1 (power −1/2, still integrable) and further derivatives may grow. The needed decay in y follows directly from the operator expression: each iteration has w^ℓ/J^r times products of B derivatives bounded for k≤m+2 (since J^{(j−1)} is integrable at w=0 for j−1≤m+1), and negative D_t exponents in A have total magnitude M≤k, so A(w)≤C w^{-M}≤C w^{-k} for w≤1. Hence L^k G=O(w^{N+k(N−1)−k})=O(w^{N+k(N−2)}). With y=s² comparable to w^{-2(β+1)}=w^{-(N−1)}, this gives derivatives tending to zero and sufficient decay of the (M₀+1)st derivative after multiplying by (t−y)^{M₀}: its power exponent in y is at least [N+(M₀+1)(N−2)]/(N−1)=M₀+2−M₀/(N−1)>M₀+1 since M₀<N−1. Thus all integrations converge and boundary terms vanish; for lower derivatives k≤M₀, y^k G^{(k)}→0 because N−k>0 in the same bound. Repeated fundamental theorem/Taylor at infinity yields the displayed identity.

For M₀>β the exact elementary Beta integral gives
 (t−y)_+^{M₀} = [Beta(β+1,M₀−β)]^{-1}
             ∫_y^t (q−y)^β (t−q)^{M₀−β−1}dq
when t>y, and both sides zero otherwise. This follows by q=y+(t−y)u. The exponents β≥0 and M₀−β−1>−1 ensure integrability. Tonelli now produces a positive measure λ on (0,∞) such that G(y)=∫(q−y)_+^β λ(dq): explicitly integrate the positive measure with density proportional to (t−q)^{M₀−β−1}dq for 0<q<t against λ₀(dt). This is exactly the spherical-hinge representation of §1. Its weighted moments are finite by the integrals of G already proved in [P], regardless of any unweighted moment growth of λ. Thus the direct odd uniform-latitude polar K_n is a zonoid. The even case is the parent analytic theorem. The remaining n=3 case β=−1/2 is even simpler: N=2, Φ′(w)=−cJ(w)<0 gives B′(w)>0, so G(y(w))=const w²B³ is increasing in w and decreasing in y, tending to zero at infinity. Therefore with M₀=ceil β=0, G(y)=∫_y^∞(−G′(t))dt is a positive zero-hinge mixture, and the same Beta conversion is valid since β=−1/2>−1 and M₀−β=1/2>0. The kernel (q−y)^β has an integrable endpoint singularity in this case; Tonelli and the same moment identities justify the support representation. This completes the stronger direct uniform-latitude family for all n≥3.

## 4. Exact contact at the edge of the facet

At the nonflat meridian branch near the top facet, z↑1 from below. Write δ=1−z. Then t=z/F(z), r=1/F(z) are the boundary axial and horizontal radius coordinates of K_n. Set E(z)=F(z)−z. At z=1 both E and E′ vanish, because F(1)=1,F′(1)=1. Hence
 E(z)=∫_z^1 (u−z)F″(u)du
      =2c∫_z^1(u−z)(1−u²)^β du.
Putting u=1−δ v gives
 E(z)=2c δ^{β+2}∫₀¹(1−v)v^β(2−δ v)^β dv
      ∼ [2^{β+1}c/((β+1)(β+2))] δ^{β+2}.
Dominated convergence applies also for β=−1/2 and more generally β>−1: v^β is integrable at zero and (2−δv)^β is uniformly bounded when δ is small. Because β+2=n/2>1 and F=1−δ+E, one has r−1=(1−F)/F∼δ>0 and 1−t=E/F∼E. Thus
  1−t ∼ [2^{β+1}c/((β+1)(β+2))] (r−1)^{n/2}
as r↓1 along the nonflat side. This is a genuine flat facet meeting an increasingly high-order contact branch, and not the ordinary barrel's fixed quadratic departure. The claim is an exact leading asymptotic; no derivative regularity class at the seam is asserted without further analysis.

## 5. Source and scope

[P] B. Stone, *Faceted zonoids whose polars are zonoids in every dimension*, January 2, 2027, separate all-dimensional analytic theorem, immutable https://github.com/blakestone-x/math/blob/548e2136b84b52768ceef8ce404f65d1abd855c2/Geometry/LonkeAlfonseca-FacetedBiZonoids-ReversedSingleLatitude-AllDimensions-UniformCompleteMonotonicity-20270102/proof.md (blob 7189372547941ec06775a94c617f95f1a251a0e3). It credits Lonke1997 n4 single latitude ancestor, Alfonseca actual AIM A.1 facet existence question, and Ryabogin–Zvavitch2026 Gaussian complete-monotonicity/previous BM solution. The parent already answers existence in all d≥3 via even dimension and projection; this companion proves direct uniform-latitude profile in odd dimensions additionally and its exact facet contact exponent, not first existence.

## Verification receipt

Root and prior independently cold-reconstructed the complete 11,724-byte mathematical version (HARD), including the fractional differentiation induction, endpoint derivative bounds, Taylor-at-infinity and positive Beta conversion for β≥1/2 and β=−1/2, and contact coefficient. Discovery independently cold-reconstructed the previous 10,664-byte mathematical version and the n=3 and endpoint corrections (HARD). No mathematical gap reported. The parent all-dimensional facet prior search is recorded in its immutable text; prior agent's separate direct searches for the odd profile and exact contact exponent, together with the current native all-dimensional registry screening through 15:37 UTC, yielded no matching extra-scope result (scoped GREEN). This is an extension of the explicit family and contact computation, not a second first solution of facet existence.