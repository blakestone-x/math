# Post-point Hänggi–Klimontovich relativistic diffusion: exact dimension-dependent high-temperature laws

Candidate companion to Itô all-dimensional high-temperature theorem. Independent audit and priority required; mathematical model only, no experimental or device claims.

## Source and normalization
J. Dunkel and P. Hänggi, Phys Rev E72 036106 (2005), DOI10.1103/PhysRevE.72.036106, direct https://arxiv.org/pdf/cond-mat/0505532 . Source Eq22 actual tensor, Eq35–36 χ=νm²c²/D, physical p8 Eq40–41 post-point current j_HK=−[νp f+D A^-1 ∇_p f], Eq42 Jüttner stationary f∝exp(−χγ). We use exactly **the transport-form forward generator specified in Eq41**, not an arbitrary multidimensional stochastic-discretization conversion. Dimensionless momentum q=p/(mc), dimensionless bath time t=ν physical time, dimensionless position Y=νX/c. Backward generator is
    L_HK f=[−q+(d/χ)q/γ]·∇f +(1/χ)B:D²f,
    B=(I+qq^T)/γ, γ=sqrt(1+|q|²),
with reversible density π_HK∝e^-χγ. This follows by integration by parts in exact Eq41: div B=d q/γ, B∇γ=q. Position velocity is g(q)=q/γ. The Itô model of Eq33 instead has drift −q and invariant γ^-d e^-χγ. Source p12 Eq57 fitted data use Itô; the following prose is ambiguous concerning whether conventions affect the asymptotic result. They have profoundly different temperature laws in the defined models, even though each has a diffusive long-time limit. We do not assert their numerical fit actually evaluated HK or overclaim physical significance.

Prior Angst–Franchi arXiv:math/0702481v2 Theorem1/Cor2 all-dimensional fixed-parameter CLT and ODE representation, and Proposition4 Itô d=1 high-temperature order, credited in Itô companion. Their general model includes HK by taking b(r)=1−d/(χγ), σ²=2γ, η=r, β=χ, f=γ^-1 in their notation. Hypotheses H hold for each fixed χ>0 since b→1, σ≥√2, h(r)=2rb/σ²→1, and f decays. Thus fixed-temperature CLT/variance convergence from arbitrary starts is prior, not claimed solved. Classical reversibility/Kubo/spherical harmonics same as Itô companion. Dunkel–Hänggi Physics Reports 471 (2009), arXiv0812.1996v2 §4.2 credits general analytic formula, concerns specific 1D friction models. Targeted current queries for relativistic HK postpoint Jüttner high-temperature spatial diffusivity all d found original and prior reviews, not this multidimensional phase. Live repo exact source ID previously empty; novelty provisional. We give d≥2 only; no 1D HK novelty.

## Theorem
For each d≥2 at fixed χ use bath-coordinate L_HK above, and let Dχ be limiting one-coordinate dimensionless diffusivity from equilibrium, or any deterministic start via AF (in particular source initial momentum zero). Then as χ↓0, after the long-time limit,
   Dχ ~ 1/(2χ)                                   if d=2;
   Dχ ~ 1/[3χ² log(1/χ)]                         if d=3;
   Dχ ~ ((d−2)(d−3)/d) χ^-2                     if d≥4.       (1)
Multiply by c²/ν for physical units. In contrast Itô companion proves Dχ~π²/[6d log(1/χ)], so the post-point and pre-point models have disjoint high-temperature behavior, not a convention-invariant coefficient. Source actual dimension3 HK theorem is second case.

## 1. Exact variational radial formula
As in Itô companion, stationarity/reversibility gives one-coordinate Dχ=<g_i,(-L)^−1g_i>=sup_F[2<g_i,F>−(1/χ)∫∇F^TB∇F dπ]. This follows from spectral theorem and covariance, no new fixed-χ CLT; AF extends to deterministic starts. Rotation symmetry admits projection to first spherical harmonic F=f(r)θ_i, angular norm 1/d and angular gradient energy (d−1)/d, independent radial weight. Compact smooth radial tests supported away from origin suffice by form-core cutoff as established in Itô companion (smooth first harmonic behaves O(r) near0, cutoff cost O(ε^d)), for this smooth HK density too.

Rescale s=χr, G=sqrt(s²+χ²). Here normalize radial measure by removing constant χ^-d, so
   w=s^{d−1}e^-G, Zχ=∫w ds→Z0=Γ(d),
   b=(s/G)w,  P=G w, U=(d−1)χ² w/(G s²).
Then
   d Zχ Dχ = sup_{f∈C_c^∞(0,∞)} {2ℓχ(f)−Eχ(f)},
   ℓχ(f)=∫ b f, Eχ(f)=∫ (P f'^2+U f²).                        (2)
Let Bχ=∫b ds→Γ(d)=Z0 by dominated convergence. 
For any d≥2 choose c=f(1) (this c is local scalar, not speed of light). We prove uniform source plateau estimate
   |ℓχ(f)| ≤ (Bχ + o(1)) |c| + C_d √Eχ(f).                    (3)
In fact Bχ alone plus constant suffices. For s≥χ, P≥c_d s^d e^-s using G≥s, G−s≤χ≤1; integrating derivative gives
   |f(s)−c|≤√Eχ(f) [∫_{min(s,1)}^{max(s,1)} P^-1 du]^1/2.
On χ≤s≤1, bound bracket ≤ C_d s^{(1−d)/2}; on s≥1, ≤C_d e^{s/2} (loose sufficient). Thus integrating against b≤s^{d−1}e^-s yields uniformly C_d√E (near0 power s^{(d−1)/2} integrable, near∞ exponential). On (0,χ), b²/U=s^{d+3}e^-G/[(d−1)χ² G], integral ≤C_dχ^{d+1} by s=χr. Cauchy gives |∫_0^χ b f|≤C_dχ^{(d+1)/2}√E. The missing constant term can be covered by Bχ|c|, since ∫_χ∞ b≤Bχ. This proves (3) even with o(1)=0. No uncontrolled tail.

## 2. Dimensions d≥4
On a fixed compact interval [δ,R] with 0<δ<1<R<∞ the derivative estimate gives |f(s)−c|≤C_δ,R√E. Therefore by triangle inequality,
  √E ≥ ||√U f||_{L²(δ,R)}
      ≥ χ |c| √Kχ(δ,R) − C_δ,R χ√E,
where Kχ(δ,R)=∫_δ^R U/χ²→(d−1)∫_δ^R s^{d−4}e^-s ds=:K0(δ,R)>0. Hence |c|≤(1+C_δ,Rχ)√E/[χ√Kχ]. Substituting into (3), optimizing 2ℓ−E using E≥0, and multiplying by χ² gives
  limsup χ² d Zχ Dχ ≤ Z0²/K0(δ,R).
Let δ↓0,R↑∞; K0=(d−1)Γ(d−3) finite positive for d≥4.

Matching lower: choose fχ equal 1 for s between 2χ and Rχ, smooth cutoffs on [χ,2χ] and [Rχ,2Rχ], 0≤fχ≤1; Rχ=10 log(1/χ) for sufficiently small χ. Gradient cost at inner cutoff O(χ^{d−1}) because P≤Cχ^d there and derivative O(1/χ); outer gradient O(e^-Rχ polynomial(Rχ)) negligible. Thus derivative cost o(χ²) for d≥4. Angular potential U/χ²≤(d−1)s^{d−4}e^-s and converges pointwise, so Eχ(fχ)/χ²→K0 by DCT. ℓχ(fχ)→Z0. Scale this test by optimal scalar t=ℓ/E to get sup≥ℓ²/E. Hence χ² d Zχ Dχ→Z0²/K0 and
  χ² Dχ→ Γ(d)/[d(d−1)Γ(d−3)]=(d−2)(d−3)/d.
No assumption minimizer or exact constant-profile test (not in core).

## 3. Dimension d=3 (logarithmic angular energy)
Here U=2χ² e^-G/G. For fixed α∈(0,1), restrict angular energy to Iχ=[χ^α,1], where derivative estimate above gives |f(s)−c|≤C s^-1√E. Triangle:
   √E ≥ |c|(∫_I U)^1/2 − (∫_I U |f−c|²)^1/2
       ≥ |c|(∫_I U)^1/2 − C χ^{1−α}√E,
because U≤2χ²/s, integrate s^-3 to get χ² (χ^α)^-2. On Iχ, ∫e^-G/G ds∼α log(1/χ): relative difference versus 1/s away from s=1 negligible, e.g. difference bounded by ∫[(s+χ)/s +(χ/s)^2/s] =O(1)+o(1). Thus
   |c|≤(1+o(1))√E/[χ √(2α log(1/χ))].
By (3) and scalar optimization,
   limsup χ² log(1/χ) d Zχ Dχ ≤ Z0²/(2α).
Then α↑1 gives denominator2. Lower use same fχ cutoff as above, derivative cost O(χ²)=o(χ² log), potential integrated on [2χ,Rχ] gives asymptotic 2χ² log(1/χ), and tails/change in [χ,2χ] contribute O(χ²). Indeed on [2χ,1], each bounded difference from 1/s integrates O(1), above1 finite. Then ℓ→Z0=Γ3=2. Scaling test gives χ² log d Zχ Dχ→Z0²/2, or χ² log Dχ→2/(3*2)=1/3. This is the actual 3D source HK model.

## 4. Dimension d=2 (nontrivial inner capacity)
Here U=χ² e^-G/(G s). Use coordinate r=s/χ and F(r)=f(χr); exact transformation gives full energy
  Eχ(f)/χ = ∫_0∞ e^-χγ(r) [γ(r) r F'(r)^2 + F(r)^2/(γ(r)r)] dr,
  γ(r)=sqrt(1+r²).                                               (4)
Transform again by z=log tanh(asinh r/2); dz/dr=1/(γr), z∈(−∞,0). The unweighted bracket in (4) is exactly ∫(F_z²+F²)dz. For any fixed R≥1, restriction r≤R and test F vanishing near0:
  Eχ(f)/χ ≥ e^-χγ(R) ∫_{−∞}^{z(R)} (F_z²+F²)dz
             ≥ e^-χγ(R) |f(χR)|².
Last inequality by integrating (F_z−F)²≥0, boundary identity 2∫F F_z=F(z(R))². No assumption about actual optimizer. For χR<1, derivative estimate s=χR gives |f(χR)−c|≤C(χR)^−1/2√E. Hence
   |c|≤(e^{χγ(R)/2}+C R^-1/2)√(E/χ).
By (3) and scalar optimization, limsup χ d Zχ Dχ≤Z0²(1+C R^-1/2)² for each fixed R; R→∞ gives Z0²=1.
For lower consider F_*(r)=e^{z(r)}=r/(γ(r)+1), whose limiting inner capacity exactly
   ∫_0∞ (γr F_*'^2+F_*²/(γr))dr=∫_{−∞}^0 2e^{2z} dz=1.
Let fχ(s)=F_*(s/χ) times cutoff for s≥Rχ=10 log(1/χ) (smooth equal1 up to Rχ and zero from 2Rχ). This function vanishes linearly at r=0 and is permitted in form closure by approximating near0 as in §1; for each fixed χ the supremum over core bounds its scaled objective, no uniform choice of tiny cutoff required. By DCT in (4), uncut Eχ/χ→1. Outer cutoff reduces original derivative and potential components except cross term and cutoff derivative, whose extra contribution divided by χ is o(1) since P≤C s²e^-s on s≥Rχ, F_*≤1, cutoff derivative O(1/Rχ), and cross term bounded by Cauchy–Schwarz in gradient energy. Thus Eχ(fχ)/χ≤1+o(1) (and in fact convergence by inner DCT). ℓχ→Z0=Γ2=1 by DCT as F_*(s/χ)→1 at s>0. Scaling test gives liminf χ d Zχ Dχ≥Z0². Therefore χ Dχ→Γ2/2=1/2, exact boundary capacity coefficient.

All three cases use different angular-integrability regimes but same exact stochastic generator and normalization. Comparison to Itô is intrinsic to these specified mathematical models; it does not settle which physical stochastic interpretation is appropriate for real materials or high-temperature experiments. 
