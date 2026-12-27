# The exact cubic gap of large-interval Schrödinger operators: all bounded compact potentials and the zero-energy resonance transition

Candidate proof, December 27, 2026. Independent review required. No priority guarantee or public edits.

**Primary source.** Joachim Kerner and Matthias Täufer, *On the spectral gap of one-dimensional Schrödinger operators on large intervals*, Archiv der Mathematik 123 (2024), 641–652, DOI 10.1007/s00013-024-02060-3, arXiv:2012.09060. The directly inspected published PDF https://d-nb.info/1355196604/34 physical p10, journal p650 Remark 10 conjectures cubic inverse-length gap for every bounded, nonnegative, nonzero compactly supported potential, and suggests relaxing nonnegativity to strictly positive average. Their Proposition 9 gives two-sided cubic bounds for a symmetric step potential; Theorem 5 proves o(L^-2) for sufficiently fast decaying nonnegative potentials. We prove the complete compact-support conjecture, exact positive coefficient for any nonsymmetric potential in that class, all fixed low spectral doublets, and the exact sign-changing classification. Positive average alone fails, even for smooth potentials with no negative eigenvalues.

**Prior.** Transfer matrices, their Wronskian determinant, and zero-energy resonance criteria are classical scattering tools, not novel. See Loran–Mostafazadeh arXiv:2102.06084, DOI10.1063/5.0050990, which develops zero-energy transfer matrices/resonance identifications for one-dimensional scattering, with low-energy expansions. Kerner arXiv:2103.03813 (Arch Math119, 613–622,2022) gives polynomial lower bounds for a weak-potential subclass under Neumann boundary conditions. Hofmann–Kerner–Pechmann arXiv:2508.16353v2 (Jan 2026), DOI10.1177/09217134261465640, direct PDF §§4–5 Theorem7, Cor9, Thm11 prove the discrete path-graph variant, cubic upper bound for general positive compact discrete potentials, cubic lower bound in restricted classes, and limit for a single central vertex. Their physical p9 explicitly contrasts the continuous symmetric step result and earlier quartic lower bound with the KT24 cubic conjecture. This is not the discrete problem and we claim no first derivation of transfer matrices, scattering or the step-potential order. Targeted source title/DOI/arXiv/current author searches found no exact continuous general resolution; source-specific internal repo author and DOI queries on main f4a451d0 yielded no match; indexed specialty searches arXiv ID with WRS, LeftToSolve, aiXiv and Hexagon found no match, not exhaustive direct registry completeness.

## 1. Statement

Let v be real, essentially bounded and supported in [-R,R], with R>0 fixed. Let H=-d²/dx²+v on L²(R) and H_L its Dirichlet restriction to (-L/2,L/2), L>2R. Denote simple, increasing eigenvalues ε_j(L), j=0,1,..., and gap Γ(L)=ε_1(L)-ε_0(L). Let

M(E) = [[a(E), b(E)], [c(E), d(E)]]

be the Cauchy-data transfer matrix from -R to R for -u''+vu=Eu, and write a,b,c,d for its entries at zero.

The full classification is:
* If H has a negative eigenvalue, Γ(L) tends to a strictly positive constant: E_1-E_0 when H has at least two negative eigenvalues E_0<E_1, and -E_0 if it has only one.
* If H≥0 and c=0 (zero-energy resonance), L²Γ(L)→3π². In fact L²ε_j(L)→(j+1)²π² for each fixed j.
* If H≥0 and c>0 (nonresonant), define t_±=(-(a+d)±sqrt((a-d)²+4))/(2c). Then for every integer m≥1 fixed,
  ε_{2m-2}(L)=4m²π²/L²+16m²π²(R+t_-)/L³+O_m(L^-4),
  ε_{2m-1}(L)=4m²π²/L²+16m²π²(R+t_+)/L³+O_m(L^-4).
  In particular,
  lim L³ Γ(L)=16π² sqrt((a-d)²+4)/c >0.
  Every fixed doublet has splitting equal to m² times this coefficient at scale L^-3.

If H≥0, c≥0 always; no fourth phase. Every nonnegative nonzero v has H≥0 and c>0, so the literal KT24 Remark10 compact potential conjecture holds, strengthened to exact asymptotics. The coefficient is independent of padding R beyond support. Positive integral of a sign-changing v alone does not determine the phase.

## 2. Transfer matrices and zero-energy sign

For E in a fixed bounded neighborhood of zero, the first-order Cauchy system F'=[[0,1],[v-E,0]]F, F(-R)=I, has unique absolutely continuous fundamental matrix. Picard iterates (bounded coefficient on a finite interval) converge locally uniformly in complex E, showing entire dependence. Wronskian conservation gives det M(E)=1. All entries real for real E.

Assume H≥0 in quadratic-form sense on H¹(R). The core Dirichlet operator on (-R,R) has strictly positive first eigenvalue. Indeed extension by zero gives nonnegative core form. If first eigenvalue were zero, its zero extension w would have full-line form zero and hence, by Cauchy–Schwarz for the nonnegative closed form, vanish in form pairing with every H¹ test. Thus w is a distributional solution -w''+vw=0 on R, with continuous Cauchy data (v bounded). Its value and derivative vanish in the exterior and uniqueness gives w=0, contradiction. Consequently zero-energy core solution with arbitrary endpoint values exists uniquely.

In particular the solution with data (0,1) at -R has value b>0 at R: it begins positive and any first subsequent zero no later than R would give a nonzero Dirichlet solution at energy zero on that subinterval, contradicting strict positivity of the larger core Dirichlet form via zero extension. For boundary values U at -R, V at R, the zero-energy core solution minimizes core form (subtract this solution; cross term vanishes by integration by parts and remainder positive). Its outward derivatives are

(-u'(-R),u'(R))=(1/b)[[a,-1],[-1,d]](U,V),

using detM=1. This Dirichlet-to-Neumann matrix is positive semidefinite: extend each endpoint value linearly to zero over exterior lengths T, giving energy equal to the core minimizer energy plus (|U|²+|V|²)/T. Nonnegative full-line form and T→∞ prove the claim. Since b>0 and offdiagonal nonzero, PSD implies a,d>0 and ad≥1. Thus c=(ad−1)/b≥0.

The full-line zero resonance means a nonzero bounded solution at E=0: on either exterior it must be constant, so the solution is determined by data (U,0) at -R, U≠0. Boundedness on the right is equivalent to c=0. Then ad=1. No nonzero square-integrable solution exists at zero because it would vanish identically on each exterior.

For a nonnegative v not zero almost everywhere, the solution with initial data (1,0) is ≥1 and nondecreasing by its Volterra equation
u(x)=1+∫_{-R}^x(x-y)v(y)u(y)dy.
Since v≥0, its iterates are nonnegative and u≥1. Therefore c=u'(R)=∫_{-R}^R v(y)u(y)dy>0. This establishes the strict nonresonant case for all source conjecture potentials.

## 3. Exact finite-volume quantization

Put l=L/2−R. For E=k²>0 the left exterior Dirichlet solution with unit derivative at -L/2 has data (s,C) at -R with s=sin(kl)/k, C=cos(kl). The right exterior solution satisfying zero at +L/2 has data proportional to (s,-C) at R. Both vectors nonzero. Transfer gives the exact necessary and sufficient scalar condition
c(k²)s² + (a(k²)+d(k²))s C + b(k²) C²=0.    (1)
Indeed determinant of the transferred vector and (s,-C) is minus the left side. This is valid even when either sine or cosine vanishes; later divisions will be justified separately.

H≥0 ensures every H_L eigenvalue is nonnegative, and actually strictly positive, by the same zero-extension argument as in §2 for the full interval. Thus all eigenvalues come from positive k in (1). No artificial k=0 root is counted.

### Nonresonant case c>0

For sufficiently small k, all four entries remain positive, c(k²)>0, and detM=1. At C=0, (1) is c(k²)s²>0, so no roots there. At s=0 it is b(k²)C²>0, so no roots there either. Dividing by C² reduces (1) to
t²c(k²)+(a(k²)+d(k²))t+b(k²)=0,
t=tan(kl)/k.

The characteristic discriminant equals (a(E)-d(E))²+4 by detM=1. It is strictly positive, the two quadratic roots t_-(E)<t_+(E)<0 are real, distinct, smooth for small real E, with t_±(k²)=t_±+O(k²). This sign excludes roots on half-periods where tan(kl)≥0. On each negative tangent interval θ=kl in ((m−1/2)π,mπ), m fixed and 1≤m≤M, t=l tan θ/θ increases strictly from -∞ to 0. Its derivative l(θ sec²θ−tanθ)/θ²≥l/(mπ). The derivatives in θ of t_±(θ²/l²) are O_M(l^-2) since t_±(E) smooth. Hence each equation t=t_±(θ²/l²) has exactly one crossing on that interval, by continuity, endpoint signs, and strict increase of the difference. The more negative branch crosses first. No other positive roots below Mπ for all large l, so Sturm simplicity and ODE equivalence enumerate the first 2M eigenvalues in order. No reliance on eigenvalue asymptotics is needed for root indexing.

For the root of branch σ∈{−,+}, tan θ=k t_σ(k²) and θ in the specified negative interval, exactly
kl=mπ+arctan(k t_σ(k²)).
k=O_m(l^-1) therefore gives arctan(k t_σ(k²))=k t_σ+O(k³). Rearranging k(l−t_σ)=mπ+O_m(l^-3) and
k=mπ/(l−t_σ)+O_m(l^-4).
Consequently k²=m²π²/(l−t_σ)²+O_m(l^-5).
Since l−t_σ=L/2−(R+t_σ), expansion gives the stated two eigenvalues up to O_m(L^-4), and their difference at L^-3 has limit 16m²π²(t_+−t_-)=16m²π² sqrt((a-d)²+4)/c.

Independence of support padding: enlarging R by h>0 replaces M(0) by P_h M(0) P_h with P_h=[[1,h],[0,1]]. The lower-left c remains invariant; both diagonal entries increase by hc, so difference a-d unchanged. The gap coefficient is invariant. The trace increases by 2hc, giving t_σ→t_σ−h and R+t_σ invariant as well.

### Resonant case c=0

Write θ=kl. Multiply (1) by k. The resulting equivalent condition at k>0 is
F_l(θ)=[c(θ²/l²)/(θ/l)] sin²θ
       +[a(θ²/l²)+d(θ²/l²)]sinθ cosθ
       +b(θ²/l²)(θ/l)cos²θ=0.    (2)
Extend the first term at θ=0 using analyticity and c(0)=0. On every fixed [0,A], F_l→(a+d)sinθ cosθ in C¹, since c(E)=O(E), c(E)/k=O(k), and all remaining coefficients analytic. Here a+d>0 by §2.

All limiting zeros at θ=jπ/2 are simple, including j=0, with derivative ±(a+d). Choose A between two consecutive positive zeros. On small separated intervals around the positive zeros, uniform derivative approximation gives strict monotonicity and endpoint signs give exactly one root. Off these intervals and near zero, uniform convergence excludes roots away from limiting zeros, while F_l(0)=0 and uniform positive derivative on a fixed small interval exclude any nearby positive root (the algebraically added zero is not eigenvalue). Thus the first finitely many positive roots occur successively with θ_j→(j+1)π/2. Since k=θ/l and L/l→2, L²ε_j→(j+1)²π². In particular L²Γ→3π², the same leading gap coefficient as the free Dirichlet interval, even if v is not zero.

## 4. Negative spectrum phase

For bounded compact real v, the full-line essential spectrum is [0,∞); e.g. the resolvent perturbation is compact by local Rellich, and the free operator spectrum is [0,∞). Negative eigenvalues are isolated finite multiplicity, simple by one-dimensional ODE uniqueness and the decaying solution on the left exterior (one-dimensional). If any exist, lowest E0<0 is isolated. There are finitely many negative eigenvalues here: Neumann decoupling at ±R leaves nonnegative free exteriors and a compact core bounded below by its Neumann Laplacian minus ||v||∞, with only finitely many negative eigenvalues. 

The Rayleigh min-max levels of H_L converge to those of H below zero and to zero for fixed indices above the number of negative levels. Lower inequality follows by zero extension to the full-line min-max. For negative levels, use compactly supported H¹ approximations of the finite eigenfunction span in full-line form norm, then enlarge L to include support, giving matching upper inequality. For levels at zero, use arbitrarily many disjointly supported long smooth exterior bump functions with energy quotient arbitrarily small, together with compact approximations of any negative spectral subspace, arranged disjoint from the exterior bumps. Equivalently use bumps alone for upper bound zero. Thus ε0(L)→E0 and ε1(L)→E1<0 if a second negative level exists, otherwise ε1(L)→0. Simplicity makes E1>E0; limit gap strictly positive. No assertion that all excited positive modes share a specific asymptotic in this phase.

## 5. Positive-average relaxation is false, even without negative eigenvalues

Take any real nonzero nonconstant φ∈C_c^∞((-R,R)). Set g=e^φ>0 and
v=g''/g=φ''+(φ')².
It is smooth and compactly supported; ∫v=∫(φ')²>0. For any compactly supported smooth f, integration by parts gives
∫(|f'|²+v|f|²)=∫|f'−φ'f|²≥0.
By density this holds on H¹. Yet g is a nonzero bounded zero-energy solution, equal to 1 on both exteriors. Its transfer sends (1,0) to (1,0), so c=0, and the preceding theorem gives Γ(L)∼3π²/L² instead of L^-3. In particular positive integral alone is insufficient even if one also excludes negative bound states. The potential necessarily changes sign because a nonzero v≥0 would have c>0 by §2. Factorization used here is classical; its application gives a literal counterexample to the source's suggested relaxation.

It also does not exclude negative states: for example define v=−10 on [−2,0] and v=25 on [1,2], zero elsewhere. Then integral +5. The first two sine modes on [−2,0] have Rayleigh eigenvalues π²/4−10 and π²−10, both negative; their zero extensions span a negative subspace for the full-line form. Thus in this explicit bounded compact example the gap converges to a nonzero constant. Smooth variants follow by approximating inside the negative region and preserving integral, but already a smooth resonant counterexample exists above.

## 6. Relation to source and limitations

This answers exactly the compact nonnegative Dirichlet conjecture in Remark10, without symmetry or weak potential assumptions, gives a sharp coefficient rather than an order comparison, and classifies all real bounded compact potentials even when sign-changing. The source's suggestion via distributional delta approximation does not by itself justify cubic rates: the relevant coefficient is a zero-energy Cauchy transfer invariant rather than just integral of v, and even positive average can enter resonance. We do not challenge their established Proposition9 or Theorem5.

For the centered symmetric constant step v0 1_{[-R,R]}, M(0)=[[cosh(2R√v0), sinh(2R√v0)/√v0],[√v0 sinh(2R√v0),cosh(2R√v0)]]. Our gap coefficient becomes 32π²/(√v0 sinh(2R√v0)), consistent with their cubic order. The formula need not extend at fixed coefficient to noncompact decays, higher-dimensional domains, different boundary conditions, energy-dependent v or potentials varying with L. Those are outside the theorem. No physics experiment, engineering device or application-specific performance claim. All priority statements provisional and independent cold audit pending.