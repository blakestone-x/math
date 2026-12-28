# Bounded proper mass Kerr-ended EV fill-in at every fixed subextremal spin

27 Dec 2026. Private analytic candidate extending checkpoint95's rotating-all-subextremal.md. No publication/priority claim. This removes the prior δ^(-1/2) proper-volume and proper-mass divergence; it does not prove global future completeness or stable equilibrium.

## Theorem

Fix M>0, |a|<M. There exist constants C and δ_* >0 (possibly badly spin dependent) such that for every 0<δ<δ_* there are smooth, regular, one-ended, complete Einstein–Vlasov initial data (h,K,f) on R^3 of ADM mass M and angular momentum Ma which agree identically with Kerr's BL t=0 data at radii r >= r_+ + Mδ, with zero f there, and satisfy:

1. No closed, embedded initial MOTS or strictly future-trapped surface.
2. Uniform proper interior volume <= C M^3, uniform radial proper length from center to matching surface <= C M, and uniform proper mass-energy and particle rest mass each <= C M. Pointwise initial energy density <= C/M^2.
3. Genuine smooth nonnegative massive kinetic distribution, compact in position and momentum for each δ. In the base version physical velocity support is bounded uniformly across δ.
4. Exact finite exterior Kerr observation gate from checkpoint95: any fixed compact exterior Kerr observation window is contained in the actual EV development's matched domain for sufficiently small δ.

The matching family contains an arbitrarily small near-horizon neck but not a fixed-coordinate annulus of F~δ. **The centered base version still traps if the fixed floor κ is chosen sufficiently small**, by the previous cylinder argument at scale κ rather than δ (section 7). Rank-one outward corrections to both the edge and spherical cap remove that static local hypothesis without establishing global future escape. Small-spin subfamilies can have all initial matter ultra-outgoing (section 8).

## 1. Fixed coefficient construction and constraints

Scale M=1. Denote r_h=r_+, s=F_K=1-r_h/r. Use exactly the δ-independent horizon coefficient path and axis-regular patch of rotating-all-subextremal.md: h=B^2 dr^2/F + γ, K_{rφ}=L/sqrt(F), K_{θφ}=sqrt(F)N, otherwise zero. Fix 0<r1<r2<r_h/2 and small ε>0 such that coefficients are spherical for r<=r1, coincide with analytically extended factored Kerr for r>=r_h-ε, and have positive H0 throughout. On the fixed compact transition annulus [r1,r_h+ε/2], E0>0 and E2<0 after shrinking ε and taking the previous coefficient path. E0 and -E2 have positive lower bounds. Coefficients and their derivatives are fixed independently of δ. Identities:

    16π e = E0 + F E1 + F' E2,
    E0=R_γ-2 Δ_γ B/B - 2 γ^{φφ} L^2/B^2,
    E2=-H0/B, H0=tr_γ(γ'/(2B))>0.

The only original momentum source j is axial, with invariant |j|<=C sqrt(F) away from the central spherical part and zero identically in the exact Kerr-coefficient region (irrespective of F). The formal vacuum identity E0+s E1+s' E2=0 holds there by analytic continuation. All claims use invariant angular norms in regular charts, including poles. This is exactly the independently checked identity/path from checkpoint95.

## 2. The finite-length replacement for the collapsing long throat

Pick fixed small κ>0 satisfying all of:
- κ small enough that on the fixed transition annulus E0-κ |E1|>=c>0 and C sqrt(κ)/e <= the moment positivity threshold on that annulus.
- 2κ < -s(r_h-ε/2); thus any change of F near the horizon happens where coefficients are already Kerr.
- κ<1/4.

Choose a smooth nondecreasing saturation function h(z), z>=0, equal to z for 0<=z<=κ/3, equal to κ for z>=2κ, and valued in [κ/3,κ] when z>=κ/3. Existence follows from a smooth nonnegative derivative with prescribed integral, identically 1 near κ/3 and 0 near 2κ. Derivative is bounded, fixed.

Choose smooth odd nondecreasing p(z), p=+1 for z>=1, p=-1 for z<=-1, strict range (-1,1) on (-1,1). Let R0=r_h+δ, s0=s(R0)=δ/(r_h+δ), require s0<κ/6. Define

    g(s)=s+int_s^{s0}[1-p(v/s0)] dv.

Then g'=p(s/s0), g(s)=s for s>=s0, g(s)=-s for s<=-s0 (oddness), and g(s)>=c_p s0 on [-s0,s0], where c_p=int_0^1[1-p(z)] dz>0. Also g(s)<=s0 there by convexity. Smooth flat joins at both ±s0.

In the exact Kerr-coefficient region r>=r_h-ε put

    F=h(g(s)) if s<0,
    F=g(s)    if s>=0.

There is no seam at s=0 since g<=s0<κ/3 there, so h(g)=g. This F is constant κ near r_h-ε, matches F_K exactly on r>=R0, and is positive. In the interior r1<=r<=r_h-ε put F=κ. For r<=r1 set F=1 near center, then smoothly nonincreasing to κ, constant by 2r1/3. All cutoff choices except scaled p are fixed independent of δ.

## 3. Constraint inequalities, including the flat vacuum edge

In the spherical center and cap e=(1-F-rF')/(8π r^2)>=0, j=0. Euclidean vacuum near center.

On the coefficient transition intervals F=κ, so the fixed positive E0 and small κ give e>=c>0 and small |j|/e as required.

For s<=-s0 in exact Kerr region F=h(-s) is nonincreasing with r (F'=-h'(-s)s'<=0) and <=κ. Thus E2 F'>=0, E0+E1F>=c>0, j=0.

For -s0<s<s0, use vacuum subtraction and D=g(s)-s, with D>0 and D'=-(1-p(s/s0))s' <0. Since 1-p is nonincreasing,

    D=int_s^{s0}(1-p(v/s0))dv <= (s0-s)(1-p(s/s0)).

Hence D/(-D')<=2s0/min(s')=O(δ), uniform. Therefore 16π e=E1 D+E2 D'>= (min(-E2)-Cδ)(-D')>0 for sufficiently small δ. No ratio ρ'/ρ needed; D and D' flat at R0. j=0 exactly in all this collar and e=0 outside R0 by vacuum.

Invariant j satisfies strict small-current threshold on matter support everywhere. Use the fixed velocity kernel from prior checkpoint: W=(e+j·v/σ^2)ψ(v), ψ nonnegative radial smooth normalized compact bump on |v|<1/4, covariance σ^2 I. Set f(x,p)=W(x,v)(1-|v|^2)^3, v=p/sqrt(1+|p|^2). The mass-shell Jacobian p^0 d^3p=(1-|v|^2)^(-3)d^3v proves exact e,j. By threshold choice W>=0. Smoothness includes vacuum joins because no division by e and radial kernel is frame-invariant. Standard EV Cauchy theory gives a unique maximal local development.

## 4. Uniform volume and energy bound (the substantive improvement)

On [0,R0], F and F' are uniformly bounded independently of δ: g'=p bounded by 1, saturation derivative bounded, s'=r_h/r^2 is bounded on fixed outer collar, and inner cutoffs fixed. E0,E1,E2 also uniformly bounded away from the center, where data exactly spherical vacuum. Thus e<=C. Fixed B and area coefficients bounded. It remains to bound int_0^{R0} dr/sqrt(F).

For s on outer collar with s<=-s0 and -s<=κ/3, F=-s; for s<=-s0 with -s>=κ/3, F>=κ/3; and on [-s0,s0], F>=c_p s0. The change dr/ds=r^2/r_h is uniformly bounded. Consequently on the near edge,

    int_{-s0}^{s0} ds/sqrt(F) <= 2 sqrt(s0/c_p),
    int_{-κ/3}^{-s0} ds/sqrt(F) <= 2 sqrt(κ/3),

while remaining intervals have fixed F lower bounds. The full integral is bounded uniformly as δ->0. Thus every radial curve from center to matching surface has bounded proper length. dV=B sqrt(det γ) dr dθ dφ /sqrt(F) gives uniform volume bound; e<=C gives uniform integrated proper energy. For unit rest mass number density n=int f d^3p <= e=int p^0 f d^3p, so particle rest mass uniformly bounded. This also applies to the optional boosted version below despite its growing momentum support.

Scale M back: h scales by length^2, K in physical frames scales as M^-1, e and f as M^-2, so volume <= C M^3, radial length <= C M, proper energy and rest mass <= C M, pointwise e<=C/M^2. These bounds are at fixed spin rather than uniform at extremality.

## 5. Initial trapping and exterior observables

All spheres have H=sqrt(F)H0>0 and tr_S K=0. At maximum-r point of any closed embedded surface S with outward normal towards the AF end, its tangent plane is that of the sphere, H_S>=H_sphere>0 via surface Laplacian comparison; tr_S K=0 there. Thus outgoing expansion >0 at that point. No closed embedded initial MOTS or future-trapped surface. Complete regular R^3 initial data, exact Kerr outside R0. Geometric uniqueness gives Kerr domain of dependence, including sufficient BL gate

    |t| < int_{R0}^{r} sqrt((s^2+a^2)^2-a^2 Delta(s)) / Delta(s) ds.

The gate diverges logarithmically as R0 approaches outer horizon at fixed subextremal spin. No vanishing signal needed.

Checkpoint95's trapping obstruction used F~δ over a FIXED spherical annulus and exact cylindrical proper-coordinate limit on fixed-size slab. Here that annulus has F=κ>0 independent of δ, and the small-F neighborhood of the neck has coordinate width O(δ) and physical radial width O(sqrt(δ)). There cannot be that fixed-length cylinder neighborhood generated by the same mechanism. It is NOT valid to infer future nontrapping. F'' can diverge; local smooth uniform convergence across neck is not asserted. Even though e bounded and integrated mass bounded, gradients and boosts may become large. The centered base distribution has zero radial current and may collapse. Full rotating future-completeness remains open.

## 6. Optional all-spin ultra-outgoing near-horizon matter at same bounded proper mass

Strengthen initial dynamics near matching edge, not the global future theorem. In the exact Kerr coefficient collar use regions |s|<κ/3 with F=g(s), where e=(E1D+E2D')/(16π), D=F-s. Add rank-one radial K_{rr}=(B^2/F)k with k=q(r,θ)/(sqrt(F) B). It adds k to tr K, k^2 to norm squared and no cross term (K previously only off-diagonal), so Hamiltonian unchanged. Direct mixed divergence gives

    8π j(n) = q H0/B,       n=sqrt(F)/B partial_r,
    8π j_A = -partial_A q/(sqrt(F)B)   (A angular),

in addition to old axial source, which is zero in this collar. Here q may depend on angle, unlike the earlier radial-only optional term. (Using K convention of earlier proof.)

Choose u(r)=1-K0 F and uncut q0=8π e B u/H0, where K0>0 fixed later. Then j_rad=e u exactly and

    q0 = (u/2) [(E1 B/H0)D - D'].
    partial_A q0 = (u/2) D partial_A(E1 B/H0).

On -κ/3<s<=-s0, D=2F and -D'=2s'; on |s|<s0, D/(-D')<=C s0<=C' F. Thus everywhere in this unsaturated collar where matter exists, D/(-D')<=C F. By the estimates in section 3 and after shrinking κ, e>=c(-D'), so invariant angular j_perp obeys |j_perp|<=C1 e sqrt(F) (assuming 0<u<=1). Constants can be chosen from fixed coefficient collar before shrinking κ, independent of δ. This is the key estimate: angular variation of required radial current does NOT cost F^-1/2 after dividing by e, because the angular derivative sees only D rather than D'.

Choose smooth product kernel in velocity space about center u n, radial width F and tangential disk radius L0 sqrt(F), invariant under rotations of tangential plane. Start fixed normalized even smooth radial 1D bump on (-1,1) and radial 2D disk bump on |z|<1 with per-component covariance σ_t^2>0. Scale radial and tangential variables by F and L0 sqrt(F); normalized kernel ψ_F(v-u n) has tangential covariance σ_t^2 L0^2 F and zero mean. Set

    W_out=[e + j_perp dot (v-u n)_perp/(σ_t^2 L0^2 F)] ψ_F(v-u n).
    
Take L0>=2 C1/σ_t^2, ensuring correction <=e/2 throughout support. Choose fixed K0>L0^2+2. Shrink κ (and hence δ_*) so K0 F small enough that throughout support

    v_rad >= 1-(K0+1)F >0,
    |v|^2 <= [1-(K0-1)F]^2 + L0^2 F < 1.

This also bounds 1-|v|^2 from below by c F. W_out has exact e, radial current e u, and j_perp by kernel normalization and covariance. Convert to f as before. For every δ>0, F>0, all kernels smooth and compactly supported in velocity space away from |v|=1 (uniform margin depends on δ); physical p may be O(F^-1/2), not uniformly bounded as δ->0. Smooth at flat edge since formula linear in e,j and does not divide by e.

Take smooth radial cutoff χ=1 for s>=-κ/12 and χ=0 for s<=-κ/6, on inner unsaturated collar. Extend q=χ q0 by zero to center; outside support e=0, q0=0 and flat. Momentum source is precisely χ times (j_rad,j_perp) in the cutoff collar because j formula has no radial derivative of q; e unchanged. Thus set f=(1-χ) f_base+χ f_out; exact e,j and nonnegativity. In inner regions no change. On s>=-κ/12, s<s0 every particle initially has v_rad>0, with v_rad=1-O(F) and hence ultra-outgoing in physical normal frame at neck, for all fixed subextremal spins. Angular current is automatically consistent with the constraints. K's new rank-one component can diverge like F^-1/2 in physical frames, and high velocity support costs substantial boost. Its tangential trace on r-spheres is still zero; initial barrier and exact exterior gate unchanged. Proper volume and integrated rest mass/energy remain bounded.

This version removes the centered near-horizon velocity assumption, but DOES NOT prove future dispersion: no spherical mass/velocity monotonicity generalizes automatically to rotating axisymmetry, and inner matter need not be outward. Prior checkpoint's spherical escape Q threshold is not asserted (even formally it may fail for large K0 needed to accommodate angular current). The exact physical advantage established is finite proper matter cost and explicit outward kinetic initial motion near the neck, not permanently horizonless compact rotating alternatives.

## Prior art / context

Corvino–Schoen, On the asymptotics for the vacuum Einstein constraint equations, https://arxiv.org/abs/gr-qc/0301071, exact Kerr-ended data outside a large ball, not near-horizon mass-controlled matter in this explicit construction. Chruściel–Delay and subsequent gluing papers also relevant. Andréasson–Kunze–Rein, Rotating, stationary, axially symmetric spacetimes with collisionless matter, https://arxiv.org/abs/1212.5028, stationary axisymmetric EV existence near Newtonian solutions, not a proof of stationary near-Kerr geometry here. Andréasson 2012, https://arxiv.org/abs/1201.3510, spherically symmetric complete outgoing near-horizon collapse-time reversals, not general rotating future stability. Standard small-data massive EV nonlinear stability (Lindblad–Taylor, https://pmc.ncbi.nlm.nih.gov/articles/PMC7010697/) does not directly handle this neck or large gradients. Prior-art searches not exhaustive; no novelty assertion.

Next: prove a global future escape result or a precise no-go theorem for this new bounded-mass geometry; or design data entirely outgoing, with a quantitative rotating propagation criterion. Need uniform hyperbolic control through the neck and at late times, not merely constraint inequalities.

## 7. Stronger self-falsification and outgoing cap correction

**Important:** the centered base version still has a spherical plateau F=κ at 2r1/3<r<r1, K=0. If the chosen fixed κ is sufficiently small, the previous rotating-throat-trapping.md theorem applies with η replaced by κ: the exact compact-cylinder extension and its local trapped sphere construction use only this slab, independent of δ. In particular choosing a sufficiently small κ once and then sending δ->0 gives a bounded-mass family that still forms a future-trapped sphere by O(sqrt(κ)) local proper time, and is future null-incomplete. This is NOT a future-complete alternative to Kerr. It removes the δ-driven proper mass divergence, but merely taking κ fixed does not solve the old dynamical mechanism.

The following correction removes *all* of the unchanged static spherical cap/plateau (at any spin) as a local hypothesis for that mechanism. It can be combined with section 6, whose support lies in the distant exact edge collar.

In spherical regions e=e_sph(r)=(1-F-rF')/(8πr^2), use radial q_sph=4π r e_sph u, u=1-F/4. Then j_rad=e_sph u exactly, j_perp=0 by rank-one identity, and e unchanged. e_sph=0 near center so q_sph smooth and vanishing there. Choose an anisotropic velocity kernel centered at u n with radial support width F/16 and tangential radius sqrt(F)/4; it is smooth for all F>0. Then every particle has

    1-(5/16)F <= v_rad <= 1-(3/16)F,
    |v|^2 <= [1-(3/16)F]^2+F/16 <1  (0<F<=1),
    F/(1-v_rad^2) >= 8/5 >1.

This last inequality is the exact spherical Q^2 from compact-outgoing.md, helpful only in spherical symmetry. The kernel is even about its center so W=e_sph times the kernel, exact moments.

The central q is continued into r slightly larger than r1, where F=κ. Define uncut q_sph(r)=(1-κ)u/(2r), smoothly agreeing from below r1, since F=κ spherical already. Coefficients b(r) and derivatives flat at r1, so e, B, H0 and old axial j depend continuously on r across r1 and agree there with e_sph=(1-κ)/(8πr^2), B=1,H0=2/r,j_old=0. For sufficiently small *fixed* interval r1<r<r1+τ, choose τ depending on κ and spin so j_rad from uncut radial q_sph differs from e u by arbitrarily small multiple of e κ and old j_perp by arbitrarily small multiple of e sqrt(κ), uniformly at angles. Exact bounds follow by continuity plus e(r1)>0 and κ>0 fixed. Use the same scaled kernel with linear moment adjustment for both differences:
    
    W=[e+(j_rad-eu) z_rad/var_rad + j_perp dot z_perp/var_perp] kernel,
    z=v-u n,
    var_rad=c_rad (κ/16)^2, var_perp=c_perp κ/16.

With e positive and each ratio chosen small enough, correction <=e/2 by the kernel support radii. Prescribed moments exact. Multiply q_sph by a smooth radial cutoff equal 1 up to r1 and 0 beyond r1+τ, blend W with the unmodified base W with same cutoff; again momentum linear with no radial cutoff derivative, Hamiltonian unchanged. Thus every particle initially in the entire spherical cap/plateau is rapidly outgoing with Q^2>=8/5 there. K_rr nonzero in matter, invalidating the static-cylinder acceleration and initial K=0 hypotheses. This is not a proof that no trapped sphere forms: it only demonstrates a family not covered by that specific local trapping theorem. Where q is interpolated to zero the matter may not be outgoing; nonspherical global future control remains unresolved.

## 8. Entirely outgoing small-spin bounded-mass subfamily, spherical limit genuinely disperses

For a sufficiently small *fixed* nonzero spin one can strengthen sections 6/7 to make ALL initially populated phase points uniformly outward in the sense F/(1-v_rad^2)>=8/5. Here the smallness threshold is independent of δ. It depends on a fixed κ chosen first so all section 3 inequalities are uniform for spins in a small compact interval about zero (possible by coefficient smoothness and strict E0,H0 margins at zero).

Take one global rank-one correction q=8π e B u/H0 with u=1-F/4 wherever matter nonzero; set q=0 at vacuum center and exterior. All smooth since H0>0 away from center, e identically zero near center, and flat edge. It realizes radial j_rad=e u exactly. Total transverse j is sum of old axial and new angular j_A=-partial_A q/(8π sqrt(F)B). In the spherical cap j_perp=0 exactly. In the fixed nonspherical path/patch F=κ, e>=c>0 and all coefficients smooth in a including a=0. At a=0 there L=N=0, γ round, B=1 and e radial; therefore j_perp/e tends to zero uniformly as a->0. Because κ is fixed, for any chosen d0>0 one may bound |j_perp|/e<=d0 sqrt(F) there. In exact Kerr coefficient collar where s<=-s0 and F saturated or partially saturated with F>=κ/3, the same estimate holds by uniform coefficient bounds and e lower bound at fixed κ; F' bounded, all angular derivatives of e smooth in a and zero at a=0. For the unsaturated collar including rounded cusp and vacuum edge, section 6 bounds |j_perp|/e <= C1(a) sqrt(F) by D/(-D')<=C F, where C1(a)->0 as a->0 since partial_A(E1 B/H0)=0 at a=0 and coefficient denominator margins uniform. Thus choose one spin threshold a_* before varying δ so |j_perp|<=d0 e sqrt(F) globally.

Use anisotropic kernel centered u n of section 7 throughout, same linear transverse correction as section 6, no radial adjustment required. Choose d0 small enough for positivity. Then the prescribed angular and radial j are exact, distribution smooth and fully outward at every point of support with F/(1-v_rad^2)>=8/5, physical p finite for each δ. Proper volume/energy/rest mass bound unchanged, no initial trapped/MOTS, exact Kerr-end gate still holds. At a=0 the data are spherical and Q_min>1, so checkpoint95 proves actual future causal completeness and no horizon. At small but nonzero a there is no known argument carrying that spherical escape theorem to axisymmetry: local constraint and radial velocity data, even uniform in δ, do not imply future global existence. For each fixed δ and finite evolution interval in the spherical solution, ordinary smooth finite-time Cauchy stability may furnish sufficiently small nonzero spin remaining regular over that interval, but the needed spin threshold can depend on the interval and δ. This is not the user's requested permanently horizonless rapidly rotating alternative; it narrows the unresolved step to propagation of outward kinetic motion without spherical symmetry.

Relationship to independent regularity obstruction in skeptic-kerr-collar-obstruction.md: the present bounded-mass profile evades uniform collar regularity, not the theorem. On rounded F=g(s) edge F''=p'(s/s0)(s')^2/s0+O(1), thus second derivative of sphere expansion in proper length can be order δ^-1/2 even when e bounded; no smooth uniform-geometric limit across neck follows.
