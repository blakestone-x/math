# Future trapping in the all-spin long-throat fill-in
27 December 2026. Independent theorem for the particular family in rotating-all-subextremal.md, using exact compact Einstein–Vlasov extensions and ordinary local Cauchy well-posedness.

**Theorem.** Fix any strictly subextremal spin, the radial cutoffs and centered velocity bump of the all-spin construction. For sufficiently small matching delta>0, its actual maximal Einstein–Vlasov development contains a smooth strictly future-trapped sphere at Gaussian normal proper time O(sqrt(eta))=O(sqrt(delta)) from the initial slice, where eta is the positive F floor. Thus the family cannot be future null-geodesically complete. This is compatible with no initial MOTS and exact exterior causal matching. It does not itself prove existence of a regular future null infinity or a global event horizon.

## 1. Exact spherical plateau

In that construction, the fixed annulus 2 r1/3 < r < r1 has C=1, gamma=r² dOmega², L=N=0 and F=eta constant, since b=0 and the spherical F transition is already complete. Thus there h=dr²/eta+r² dOmega², K=0, e=(1-eta)/(8 pi r²), j=0. Distribution is precisely the fixed isotropic velocity bump times e, with the reported mass-shell Jacobian. Let r0=5r1/6 and x=(r-r0)/sqrt(eta). Every fixed slab |x|<=L lies in the annulus for sufficiently small eta. Its exact data have h=dx²+R(x)²dOmega², R=r0+sqrt(eta)x, K=0. Physical coordinates remove any singular F inverse. Limit is the cylinder dx²+r0²dOmega², with positive e=1/(8 pi r0²).

## 2. Uniform short-time evolution without global norm assumptions

Construct exact compact extensions on a fixed circle S¹ in x (large enough to contain [-L,L]) times S². Choose one smooth periodic w(x) agreeing with x on [-L,L]. Let Rbar_eta=r0+sqrt(eta)w and define
    hbar=dx²+Rbar_eta²dOmega²,
    Kbar=0,
    ebar=[1-(Rbar_eta')²-2 Rbar_eta Rbar_eta'']/(8 pi Rbar_eta²), jbar=0.
This is the exact spherical warped metric scalar-curvature constraint. Rbar_eta>0 and ebar>0 for sufficiently small eta because w, w', w'' bounded, r0 fixed. Use the same fixed isotropic bump moment realization. The extended data satisfy the full EV constraints, agree exactly on the slab, and converge C^k for every finite k on the fixed compact spatial manifold and fixed compact physical momentum support to smooth positive-energy data at eta=0. No global uniform bounds on the original R³ are asserted.

Classical smooth local EV Cauchy stability (wave-transport hyperbolic reduction) gives common t_*>0 and convergence in every fixed finite C^k norm after using common gauges. Basic existence/uniqueness: H. Andréasson, The Einstein-Vlasov System/Kinetic Theory, Living Rev Relativity 14 (2011) 4, Theorem 1, https://link.springer.com/article/10.12942/lrr-2011-4 ; A.D. Rendall, An introduction to the Einstein-Vlasov system, https://arxiv.org/abs/gr-qc/9604001 . For the local stability part specifically, see H. Ringström, On the Topology and Future Stability of the Universe (Oxford, 2013), as cited by Fajman, Local Well-Posedness for the Einstein–Vlasov System, https://doi.org/10.1137/15M1030236, and Martin Taylor, The Global Nonlinear Stability of Minkowski Space for the Massless Einstein–Vlasov System, section 1.3 Cauchy Stability, https://pmc.ncbi.nlm.nih.gov/articles/PMC6507450/ . Local continuous dependence needed here is in the ordinary high-regularity smooth regime: fixed compact charts, bounded momenta and C^k convergence of initial fields. Gaussian normal coordinates exist on a uniform small interval by smooth metric dependence, geodesic ODE continuous dependence and initial nonsingularity of the normal coordinate map on the compact slice. Spherical symmetry by uniqueness gives metric
    g_eta=-dt²+A(t,x)²dx²+R(t,x)²dOmega²,
where t is proper time along timelike initial normals. At t=0: A=1, R=Rbar_eta, A_t=R_t=0. Uniform positive lower bound for A on common small time interval implies |dx/dt|<=A^-1 for any causal trajectory, so choose t_* small enough that all points x=0, 0<=t<=t_* lie in the domain of dependence of central slab [-L,L]. Geometric uniqueness identifies the corresponding local region in the true original rotating development; its global nonsphericity is immaterial.

## 3. Exact local acceleration and both negative expansions

Write U=R_t, V=R_x/A. The future null expansions of sphere {t,x constant} using future normals ell±=partial_t ± A^-1 partial_x are
    theta± = 2(U ± V)/R.
For a spherical warped metric g=g_AB dy^A dy^B+R² dOmega² the base Einstein tensor is
    G_AB=-(2/R) Hess_AB R + [2 Box R/R + ((grad R)²-1)/R²]g_AB.
In synchronous coordinates above this gives
    A^-2 G_xx = -2 R_tt/R + (-U²+V²-1)/R².
Hence Einstein's equations give exactly
    U_t = (-U²+V²-1)/(2R) - 4 pi R p_x,
where p_x=T_xx/A²>=0 is physical radial massive-kinetic pressure. At t=0,x=0 we have U=0, V=sqrt(eta), R=r0, V_t=0 (from A_t=R_t=0 on the slice), and U_t<= -(1-eta)/(2r0). At eta=0 this negative acceleration is strict. By C² local convergence and continuity in the limiting smooth solution, with c=1/(4r0) there is a fixed t_*>0 such that all sufficiently small eta have on the entire interval 0<=t<=t_* at x=0
    U_t<=-c,   |V_t|<=c/4.
Integration gives U(t,0)<=-ct and |V(t,0)|<=sqrt(eta)+(c/4)t. Set t_eta=2 sqrt(eta)/c<t_* for eta small. Then
    U(t_eta,0)+|V(t_eta,0)| <= -sqrt(eta)/2 <0.
Thus both theta+ and theta− are strictly negative over the entire sphere at x=0, t=t_eta. The sphere lies within common determined region, so is trapped in genuine rotating development. This proves O(sqrt(delta)) proper-time future trapping.

## 4. Scope and implications

Null convergence holds for nonnegative Vlasov matter. Penrose trapped-surface incompleteness theorem applies to the original globally hyperbolic development (its Cauchy surface is noncompact R³, not the compact auxiliary extension), excluding future null-geodesic completeness of these near-throat data. No weak cosmic censorship assumption or event-horizon conclusion is inserted.

Exact Kerr exterior finite experiment gate remains valid for large BL time O(log(1/delta)), even while an interior trapped region forms in tiny proper time O(sqrt(delta)). The long throat dynamics prove an obstruction stronger than diverging proper rest mass: the particular all-spin family is not a complete stable horizonless mimic. This does not exclude other profiles (no such spherical plateau, initial outward K, or otherwise different moment data), nor does it challenge diffuse weak-data global completeness at much larger matching radius. No novelty or priority claim.
