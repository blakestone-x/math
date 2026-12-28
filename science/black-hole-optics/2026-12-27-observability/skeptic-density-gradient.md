# Physical stress-gradient obstruction near fixed subextremal matching
27 December 2026, private analytic addendum to skeptic-kerr-collar-obstruction.md. No claim of a new global theorem or of priority. This makes the geometric price a matter-energy price in two restricted but relevant ansätze.

## I. Spherical polar-areal data: every profile, no uniform collar assumption

Normalize M=1, let δ>0 be dimensionless exterior matching offset Rδ=2+δ. Consider smooth regular-center spherical initial data, exact Schwarzschild BL outside r=Rδ, with nonnegative normal matter energy density e, spherical second fundamental form having only radial component K_{ss} (tr_{S²} K=0) everywhere. This is precisely the standard polar-areal class of checkpoint95, allowing nonzero radial momentum/current. Assume no initial spherical MOTS, so the outward proper radial derivative V=dr/ds is strictly positive away from center. Thus h=ds²+r(s)² dΩ² with r monotone, no bridge. The Hamiltonian constraint gives
    e=(1-V²-2rV_s)/(8πr²),
because K has one eigenvalue and (tr K)²-|K|²=0. This is an exact identity for all matter models. In vacuum e=0 outside and at the matching sphere by smoothness, V0=V(Sδ)=√(δ/(2+δ)).

**Theorem.** For every such no-MOTS dataset with 0<δ<1/24, the energy density e reaches e*=1/(288π) at inward proper distance at most 12 V0, and somewhere on that segment its inward proper derivative is ≥e*/(12 V0). In physical units e*=1/(288π M²), displacement ≤12M√(δ/(2+δ)), and
    max |∇e| ≥ [√2/(3456π)] M^-3 δ^-1/2.
No derivative bound assumed, no uniform density upper bound, no radial velocity or Vlasov momentum assumption. This is a lower bound on the Cauchy-frame stress-energy normal density gradient, not invariant spacetime Ricci scalar derivative independent of foliation.

**Proof.** Let x≥0 be inward proper distance from Rδ. As long as V>0, r_x=−V and the energy identity gives
    V_x=−(1−V²−8πr²e)/(2r).
While e≤e*, r≤Rδ<3, V≤V0<1/2, the right-hand side is ≤−(1−1/4−1/4)/(2r)≤−1/12. The condition V≤V0 bootstraps on a starting interval from this strictly negative derivative. Consequently if e stays ≤e*, V drops to ≤0 by x=12V0. The center cannot intervene: on this interval r_x≥−V0, so r≥2+δ−12V0²>1.5 by δ<1/24. Smooth no-MOTS dataset has V>0 and no boundary in this interval, contradiction. Thus there is first x*≤12V0 with e=e*. Since e(0)=0, the mean value theorem gives derivative at least e*/x*≥e*/(12V0). Restoring units proves the assertion. For completeness, generating radial spheres may be defined using spherical proper-radius coordinate from regular center; positivity of V follows from H=2V/r and tangential K trace 0, plus positive V in exterior and absence of r>0 where H=0 (spherical MOTS). No global regularity beyond the initial data used.

For these spherical initial data the standard causal gate at fixed observer radius has Lδ=2M log(1/δ)+O(M). Thus any sequence of such initially MOTS-free exact near-horizon Schwarzschild-matched data with arbitrarily long guaranteed matching windows requires actual density gradients growing ≳M^-3 exp(Lδ/(4M)). The outgoing EV theorem of checkpoint95 uses precisely this polar-areal gauge; enormous outward momentum boosts are not the only unavoidable limiting price. If a class additionally imposes uniform |∇e| bound at fixed M it has a positive lower limit on δ. No universal claims about arbitrary slicings with tangential K, bounded proper-mass alone, or finite wave data. The gradient bound is kinematic and does not itself imply future instability.

## II. All fixed subextremal spins in the factorized interior collar

Normalize M=1, fix subextremal Kerr spin. On a fixed coordinate annulus r∈[r_h−ε,r_h+δ] of a smooth fill-in, suppose factorized h=B²dr²/F+γ, K_{rφ}=L/√F, K_{θφ}=√F N, other K components zero, F=F(r)>0 and diagonal γ, as in checkpoint95. Assume the exact constraint-affine identity
    16π e=E0+F E1+F' E2,
with E0≥d>0, E2<0 and -E2≤h0, |E1|≤b0, 0<B_min≤B≤B_max, all constants positive and independent δ. It suffices that factored coefficients B,γ,L,N coincide exactly with the analytic Kerr factor coefficients over this annulus, as they do in the all-subextremal throat construction; E0>0 at r_h for every fixed subextremal spin by the independently checked horizon identity in checkpoint95, so choose fixed small ε>0. Exact analytic coefficient continuation does not assert existence of a spacelike BL slice below r_h. More general coefficients satisfying same margin/bounds suffice. Require exact Cauchy matching to Kerr outside r=Rδ=r_h+δ, hence F(Rδ)=F0=δ/Rδ, e(Rδ,θ)=0. Nonnegative e follows for genuine EV but only smooth constraint data and positivity of F are needed for the following bound.

**Theorem.** For all sufficiently small δ, along *each* inward coordinate radial ray θ,φ fixed, e reaches the same threshold e*=d/(64π) by proper ray length
    x_* ≤ (4 B_max h0 / d) √F0.
At some point on each ray before x_*,
    |∇_h e| ≥ [d²/(256π B_max h0)] F0^-1/2.
Physical normal energy density threshold and gradient bound scale M^-2 and M^-3 respectively. No estimate uniform toward extremal spin.

**Proof.** Along any angular ray define inward length x(r)=∫_r^Rδ B(s,θ)/√F(s) ds, increasing inward. For F≤F0 chosen small enough that b0 F0≤d/4 and e≤e*, solve the affine constraint:
    F'=(E0+F E1-16πe)/(-E2) ≥ d/(2h0)=c>0.
This sign implies F decreases inward, preserving F≤F0 until e exceeds threshold. The exact proper path derivative is d√F/dx=−F'/(2B)≤−c/(2B_max). Thus if e stays below e*, F would vanish by x=2B_max√F0/c, contradicting F>0. The inward boundary r_h−ε cannot intervene before this distance, since while F≤F0 the full ray length to r_h−ε is at least B_min(ε+δ)/√F0 ≫ √F0. Therefore e reaches e* at some x_* within the asserted length. By smoothness e(0)=0 and mean value theorem its derivative in the unit inward ray tangent (not assumed geodesic) is ≥e*/x_*; |∇e| at least this. QED.

Thus even a redesigned F-profile of bounded proper mass cannot keep stress-energy gradients uniformly bounded if the other Kerr-factor coefficients retain fixed collar margins. This argument does not require a plateau or future evolution. The stronger universal geometric theorem from skeptic-kerr-collar-obstruction.md does not assume this constraint structure, but only yields expansion derivative/collar degeneration, not necessarily matter-density gradient. The two claims should not be conflated.

## III. Sharp scaling and distinction from dynamical trapping

In the Schwarzschild smooth floor described in the preceding note the transition F=g(F_K) over Δr=O(δ) has F=Θ(δ), grad e=O(δ^-1/2) and at q/s0∈(0,1) with p' positive, ∂_proper e leading term −√F F_rr/(8πr) gives matching lower order coefficient. The symbolic/numeric script appended with density derivative checks tests this (dimensional M=1). Such initial data realize the same lower-bound scaling but are *not* future complete: checkpoint95 traps in its long static plateau. Whether future-complete near-Kerr families can realize bounded density-gradient after allowing other ansätze/slicings is open; within the spherical polar-areal and factored coefficient classes above it is ruled out.

Known static compactness bounds (e.g. Buchdahl and Andréasson sharp anisotropic bounds) use static stress restrictions; these gradient estimates permit outward or inward current and are not stationary equilibrium bounds. They are elementary local consequence of constraints and near-horizon exterior jets. No priority claim. Related nonextremal quasi-black-hole stress singularity literature cited in companion note uses different assumptions.
