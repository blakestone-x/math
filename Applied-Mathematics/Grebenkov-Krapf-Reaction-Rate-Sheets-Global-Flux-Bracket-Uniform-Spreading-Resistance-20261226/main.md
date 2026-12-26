# Exact flux bounds and uniform three-to-two dimensional spreading resistance for a reactive disk in a sheet

**Status:** Independent internal mathematical audits passed. External expert review and priority remain provisional. Frozen pre-publication proof SHA256: `82fbe57d5d353173a8e65f395403363e3fa23ffd8a52768ebf83c06697b79c0f`. 


Author-side mathematical candidate, frozen for independent cold proof and priority review. Denis S. Grebenkov and Diego Krapf, *Steady-state reaction rate of diffusion-controlled reactions in sheets*, J. Chem. Phys. 149 (2018) 064117, DOI 10.1063/1.5041074, arXiv:1911.00948, https://arxiv.org/pdf/1911.00948. Their Eqs (2)–(4) define the capped cylindrical sheet with absorbing central bottom disk, Eq (6) gives coaxial-cylinder approximation, Eq (11) the simple constant-flux approximation in the wide-sheet regime, and Eq (12) explicitly states the observed two-sided bounds without rigorous proof (PDF index3, lines424–429). Eq (13) extends the approximation to finite Robin reactivity. We prove Eq (12) in the *entire* geometry range and its finite-reactivity lower analogue, sharpen the lower bound by an exact constant, and derive an exact additive resistance expansion with certified uniform error in the dimensional crossover. This is stronger than estimating the self-consistent approximation alone.

No measured thermal device, biological or medical claim. The same Laplacian boundary problem models diffusion, electrical conductance, and steady thermal spreading resistance after physical coefficients are substituted appropriately. Primary authors' separate halfspace electrified disk flux (Appendix B, Weber prior, Eqs49–52) and constant-flux technique (Shoup–Lipari–Szabo and later Grebenkov et al.) are credited. Classical potential energy principle, separation and regularized lattice Fourier sum are prior ingredients, not newly invented mathematics. Direct live repository exact ID 1911.00948 yielded no hits; ordinary author-title, exact Eq12, disk-slab resistance and subsequent-work searches identified the original result, known narrow escape capacitance and self-consistent approximations, but no exact matching global inequality proof and uniform resistance constant found. Current priority checks provisional; no first-priority claim.

## 1. Exact model and conclusions

For R>ρ>0 and L>0 let Ω=B_R(0)×(0,L), with B_R a disk in R². Lateral boundary concentration C0>0 fixed. Bottom patch Γ=B_ρ(0)×{0} has concentration zero for perfect reaction, or −D∂_ν C=κ C for κ>0 (outward normal). All remaining top/bottom boundary is reflecting. Set u=1−C/C0, so u=0 on lateral wall, u=1 on Γ for perfect reaction, or ∂_ν u=q(1−u) on Γ for finite q=κ/D>0. On the remaining boundary ∂_ν u=0. Let cap=J/(D C0)>0 be normalized absorbed flux in units of length, and resistance ℛ=cap⁻¹=1/(4πρ Ψ), with Ψ exactly the original source Eq (4). Write q=∞ for perfect reaction, with 1/q=0.

Theorem 1 (all R>ρ,L>0, q∈(0,∞]): exact inequalities
    Ψ ≥ {4πρ [ 8/(3π²ρ) + (log(R/(4L))+γ)/(2πL)
                          +1/(qπρ²) ]}⁻¹,                 (1)
    Ψ ≤ L/[2ρ log(R/ρ)],                                  (2)
where γ is Euler's constant. The displayed denominator in (1) is positive (as also follows from the proof). Thus the source Eq11/13 expression, interpreted as the explicit function
    Ψ_app(q) = (1/2)[16/(3π)+(ρ/L)log(R/(2L))+2/(qρ)]⁻¹,
is a rigorous lower bound, strictly weaker than (1), for every valid geometry and reactivity. This proves both inequalities of source Eq12 for perfect reaction, and its natural finite-reactivity lower analogue. The global proof does not assume R≫L≫ρ. The strict improvement in resistance bound is (log2−γ)/(2πL)>0.

Theorem 2 (uniform crossover): suppose 0<ρ≤L/2 and R≥2L. Define the halfspace disk resistance
    ℛ_H(ρ,q)=inf_{probability μ on disk} [ ∫∫ (1/(2π|x−y|)) μ(dx)μ(dy)
                                               + (1/q)∫ μ(x)² dx ],
where for finite q the infimum is over nonnegative L² densities of mass1 and for q=∞ over finite Coulomb-energy probability measures. Then
    | ℛ−ℛ_H(ρ,q) − [log(R/(4L))+γ]/(2πL) |
      ≤ C [ρ²/L³ + L⁻¹ exp(−π(R−ρ)/L)]                    (3)
with an absolute C, uniformly over q∈(0,∞]. The finite-q nearfield function is an exact variational halfspace term depending only on qρ after scaling; no elementary Robin disk solution assumed. For perfect reaction ℛ_H(ρ,∞)=1/(4ρ), giving
    1/(4πρ Ψ) = 1/(4ρ)+[log(R/(4L))+γ]/(2πL)
                +O(ρ²/L³+L⁻¹ e^(−π(R−ρ)/L)).
In particular the source self-consistent constant-flux nearfield coefficient 8/(3π²ρ) is not the exact nearfield resistance. The relative error in its use remains nonzero when ρ/L→0 and the far logarithmic resistance is negligible. The logarithmic term and its constant are exact uniformly even if R/L is exponentially large relative to L/ρ. These are deterministic Laplace problem results; no new physiological measurements.

## 2. Weak mixed problem and flux energy duality

Work in V=H¹(Ω) with zero trace on the lateral wall. The form a(v,w)=∫_Ω∇v·∇w is an inner product equivalent to H¹ norm by Poincaré (nonempty Dirichlet wall). The cylinder is a bounded Lipschitz domain. The bottom patch closure is strictly away from its lateral rim. For q=∞, u is the unique energy minimizer with trace1 on Γ. Equivalently minimize with trace≥1 almost everywhere on Γ: clipping into [0,1] does not increase energy and makes trace exactly1, so same minimizer with 0≤u≤1. The weak equation gives harmonic interior and reflecting boundaries.

Define the outward flux functional l(φ)=a(u,φ). It vanishes for all φ∈V whose trace is zero on Γ (the Euler variation), and is nonnegative whenever trace of φ is nonnegative there (one-sided variation for the obstacle ≥1 formulation). In particular, on smooth bottom trace tests supported in an open neighborhood of the closed patch and extended to V, it is a positive distribution supported in the closed patch, hence a nonnegative finite Radon measure j on Γ closure. Independence of extension follows from the vanishing variation for zero trace there. Finiteness follows compact support; choosing a smooth V function equal to1 on a neighborhood of Γ, the Euler variation against its difference with u gives
    j(Γ)=a(u,u)=cap>0.
Locally the flux distribution is H^(-1/2) on bottom plane, by bounded trace right inverse on interior bottom patch and compact cutoff; hence its compactly supported positive measure has finite Coulomb energy in the plane. For clarity use Fourier identity for kernel 1/(2π|x|), whose energy is proportional to ∫|jhat(ξ)|²/|ξ| dξ, finite at high frequencies by H^(-1/2) and at low frequencies by finite mass and dimension two. This can also be proved by smoothing with standard approximate identities and the nonnegative Fourier kernel. The actual flux measure may have the familiar singular density near disk rim; no L² assumption is made when q=∞. The total cap matches boundary flux in the classical smooth interior sense; no extra rim charge ambiguity, since a finite Coulomb-energy positive measure cannot have positive mass on a circle (cover by O(ε^-1) arcs of diameter ε gives pair probability≥cε and logarithmically divergent 1/r energy if positive mass there). The weak total flux definition already suffices.

For finite q, minimize a(v,v)+q∫_Γ(v−1)² over V. Strict convexity/coercivity gives unique u, clipping 0≤u≤1 again. Euler weak equation a(u,φ)=∫_Γ j φ with j=q(1−u)≥0, bounded L². Testing φ=u gives a(u,u)=∫ju, hence
    cap=∫j=a(u,u)+(1/q)∫j²>0.
This also equals minimized functional. Thus ℛ exists for every q>0.

Let K be the boundary Neumann-to-Dirichlet Green kernel with zero lateral trace, reflecting other walls. If a bottom distribution μ has finite trace dual norm, let V_μ solve a(V_μ,φ)=∫φ dμ (Riesz representation). Its energy is ∫∫K(x,y) μ(dx)μ(dy), as proved below from mode decomposition. The normalized actual flux μ*=j/cap has mass1 and V_{μ*}=u/cap. Therefore for both cases
    ℛ = E_K(μ*)+(1/q)||μ*||²_2.                          (4)
For q finite, any nonnegative probability density μ∈L²(Γ) satisfies
    E_K(μ,μ*)+(1/q)⟨μ,μ*⟩ = ℛ,
because the trace of V_{μ*} plus μ*/q is 1/cap on Γ. Consequently subtract μ* from μ and expand the nonnegative energy and L² norm: ℛ≤E_K(μ)+(1/q)||μ||², with equality at μ*. For q=∞, every smooth probability density supported inside Γ (also uniform L² density on Γ) pairs with trace u=1 a.e. and gives E_K(μ,μ*)=ℛ; the same square argument gives the upper bound. For halfspace capacity trial we may approximate its classical edge-singular density by radial truncated smooth or L² densities supported inside Γ (truncate increasingly, normalize, use positive kernel energy convergence), so the bound extends by limit. This suffices for all trials below without assuming arbitrary singular measures can be paired pointwise with traces. The lower bound in (3) uses actual positive μ* with finite Coulomb energy, not signed trial charges. For q finite same reasoning gives exact variational minimum over probability L² densities.

## 3. Exact boundary kernel by vertical modes

Let G_R^m(x,y) be Dirichlet Green kernel of −Δ_2+m² in the two-dimensional disk B_R. Using normalized Neumann cosine basis on (0,L),
    φ_0=1/sqrt L, φ_n(z)=sqrt(2/L)cos(nπz/L), n≥1,
the boundary source at z=0 has mode coefficients φ_n(0). Mode projection of weak harmonic equation with bottom flux μ gives (−Δ_2+(nπ/L)²) v_n=φ_n(0)μ, zero radial-side trace. Hence energy of V_μ is the sum of nonnegative mode energies φ_n(0)²⟨μ,G_R^{nπ/L} μ⟩. For smooth μ it follows by Fourier cosine expansion in H¹ using standard form orthogonality. For finite-energy compact bottom measure, μ is in local H^(-1/2) as above, the same weak mode tests valid; parseval of Dirichlet energy and continuity of the dual pairing yield exactly the sum. For each mode the positive Green kernel representation extends to compactly supported positive finite Coulomb-energy measures by smoothing (or by positive heat-kernel representation). In particular the 2D log singularity has finite energy because dominated near diagonal by 1/r. Monotone sum/Tonelli of these positive mode Green kernels then gives the scalar kernel
    K_{R,L}(x,y)= (1/L)G_R^0(x,y)+(2/L) Σ_{n≥1}G_R^{nπ/L}(x,y),  (5)
for x≠y on the bottom patch and its exact quadratic energy. Off-diagonal convergence by free massive-kernel bound below. For signed differences of finite-energy charges the form energy is positive by Riesz representation; only positive charge integrals need Tonelli, and cross terms by polarization.

Identify R² with C temporarily. The zero-mass Dirichlet Green kernel in disk is
    G_R^0(x,y)= (1/(2π))[ log(R/|x−y|)+ log|1−x conjugate(y)/R²| ].
For m>0 the whole-plane fundamental solution is (1/(2π))K_0(m|x−y|), where K_0 is modified Bessel function. The disk Dirichlet correction H_m is the solution of (−Δ_2+m²)H_m=0 with boundary values of the whole-plane kernel. Hence maximum principle gives
    0≤H_m(x,y)= (1/(2π))K_0(m|x−y|)−G_R^m(x,y)
      ≤ (1/(2π))K_0(m(R−ρ))                              (6)
for x,y on patch, using K0 decreasing and boundary distance≥R−ρ. Thus all massive boundary corrections are nonnegative and removed from the free kernel. Integral representation K_0(z)=∫_0^∞e^(−z cosh t)dt ≤sqrt(π/(2z))e^(−z) for z>0, by cosh t≥1+t²/2. This controls the error uniformly when R≥2L,ρ≤L/2:
    (2/L)Σ_{n≥1} H_{nπ/L} ≤ C L⁻¹ e^(−π(R−ρ)/L).          (7)

## 4. Exact regularized lattice Coulomb sum, including the sign

For s>0 define the regularized unit-period function, t∈[−1/2,1/2],
    F_s(t) = 1/sqrt(t²+s²)
          + Σ_{n≥1}[1/sqrt((t+n)²+s²)+1/sqrt((t−n)²+s²)−2/n].
Uniform convergence follows from centered Taylor pair remainder O_s(n^-3) for bounded t. Shifting t by one reindexes the original symmetric finite sum, changing only two endpoints with difference tending zero; hence F_s periodic. For Fourier index k≠0, integrating partial sums over one period and combining shifts under integer exponential gives integral over [−N−1/2,N+1/2] of e^(−2πikt)/sqrt(t²+s²); subtracted constants have zero integral. As N→∞ the conditional cosine integral converges by Dirichlet and equals 2K_0(2π|k|s). This standard Fourier integral follows from 1/sqrt(t²+s²)=π^(-1/2)∫_0^∞ u^(-1/2)e^(−u(t²+s²))du and Gaussian Fourier transform; if desired insert e^(−εt²), use dominated convergence on u≥ε and exponentially vanishing contribution u<ε for k≠0, while Dirichlet gives uniform tails in t. The zero coefficient is
    lim_N [2 asinh((N+1/2)/s)−2Σ_{n=1}^N 1/n]
     =2 log(2/s)−2γ.
Exponential decay of K_0 makes the Fourier series absolutely summable, so evaluate at t=0. We get the exact identity
    Σ_{n≥1}K_0(2πn s)
      =1/(4s)+(γ+log(s/2))/2
        +(1/2)Σ_{n≥1}[(n²+s²)^(-1/2)−1/n].               (8)
No small-s restriction; each term of final sum nonpositive. Also
    |Σ[(n²+s²)^(-1/2)−1/n]| ≤ (s²/2) ζ(3),
by derivative bound of (1+x)^−1/2. This proves the classical Poisson-summation relation directly; no novelty claimed for identity itself.

Combine (5),(6),(8), with r=|x−y|, s=r/(2L). The exact kernel is
    K_{R,L}(x,y) = 1/(2πr) + C_{R,L}
                   + (1/(2πL))Σ_{n≥1}[(n²+(r/(2L))²)^(-1/2)−1/n]
                   + (1/(2πL)) log|1−x conjugate(y)/R²|
                   − (2/L)Σ_{n≥1}H_{nπ/L}(x,y),            (9)
    C_{R,L}=[log(R/(4L))+γ]/(2πL).
All divergent logarithms cancel exactly. In particular the image sum is nonpositive for every r and O(r²/L³). For R≥2L and ρ≤L/2, the zero-mode disk correction obeys
    |log|1−x conjugate(y)/R²|| ≤−log(1−ρ²/R²) ≤C ρ²/R²,
so dividing by L is O(ρ²/L³). The massive correction is bounded by (7). Thus uniformly for x,y on patch, x≠y,
    |K_{R,L}(x,y)−1/(2πr)−C_{R,L}|≤C[ρ²/L³+L⁻¹ e^(−π(R−ρ)/L)].
Finite-energy probability charges have no atoms (otherwise positive 1/r energy infinite), so this kernel estimate transfers directly to all such integrated quadratic energies with error bounded by the same constant, not by charge L² norm. This uniformity is important for perfect reaction and varying q.

## 5. All-geometry strict lower and upper flux bounds

Let μ0 be the uniform probability density 1/(πρ²) on the patch. The exact halfspace Coulomb energy of μ0 is
    E_H(μ0)= 8/(3π²ρ).
Indeed ∫∫_{disk} 1/|x−y| dxdy =2π∫_0^{2ρ} area(B_ρ∩(B_ρ+r e_1)) dr. The overlap area equals 2ρ² arccos(r/(2ρ))−(r/2)sqrt(4ρ²−r²). Integrating with t=r/(2ρ) gives 4ρ³(∫_0^1 arccos(t)dt−∫_0^1 t sqrt(1−t²)dt)=8ρ³/3. Divide by 2π and (πρ²)² after multiplying 2π to get displayed energy.

For this centered radial charge the log correction in (9) integrates exactly zero: expand log|1−x conjugate(y)/R²|=−Re Σ_{k≥1}(x conjugate(y))^k/(k R^{2k}), uniformly absolutely convergent because ρ<R. All complex angular moments of a centered radial measure vanish for k≥1. More generally for any probability measure the integral is nonpositive (negative sum of squared absolute moments). The lattice image and massive-boundary corrections are both nonpositive by (6),(8). Consequently
    E_K(μ0)≤ 8/(3π²ρ)+C_{R,L}
for EVERY R>ρ and L>0, with no small aspect ratio assumption. Since ||μ0||²_2=1/(πρ²), the variational trial bound in Section2 gives
    ℛ≤8/(3π²ρ)+C_{R,L}+1/(qπρ²).                        (10)
As ℛ>0 this bound's denominator in normalized flux is positive. This is exactly (1). Comparing source Ψ_app inverse resistance,
    ℛ_app = 1/(4πρ Ψ_app)
           =8/(3π²ρ)+log(R/(2L))/(2πL)+1/(qπρ²).
The right side of (10) is smaller by (log2−γ)/(2πL)>0. The inequality γ<log2 is classical (e.g. γ≤H_5−log5<log2); hence Ψ_app<Ψ for all positive finite geometry and q including perfect. The original source Eq12 lower inequality is globally true as an inequality despite Ψ_app having been derived only as an approximation in a restricted regime.

For upper flux, take the admissible perfect Dirichlet primal trial function independent of z:
    v(r)=1 for r≤ρ,
    v(r)=log(R/r)/log(R/ρ) for ρ<r<R.
It has zero side trace, unit patch trace, and energy 2πL/log(R/ρ). For finite Robin q its boundary penalty is zero as well; minimized energy equals cap. Thus cap≤ this energy, which after scaling by 4πρ is exactly (2), the source upper Eq12. Both bounds are now rigorous in the exact stated geometry.

As a byproduct, the source Eq9 exact constant-flux SCA is itself a lower conductance bound: by total flux constant density, closure of average target potential gives conductance [E_K(μ0)]^−1 for perfect, or [E_K(μ0)+1/(qπρ²)]^−1 for partial, exactly the dual trial. This is the usual Thomson/Rayleigh energy interpretation, not priority claimed for a general constant-flux variational bound. Our exact inequalities and explicit improved global resistance bound use the kernel sign identity particular to this sheet geometry.

## 6. Uniform exact three-to-two dimensional crossover

Apply the uniform kernel estimate following (9) to positive charge probabilities. With finite q, both exact resistance and halfspace resistance are variational infima of identical added term (1/q)||μ||² over same nonnegative L² densities. Since the quadratic energy difference after subtracting C_{R,L} is uniformly bounded independent of charge and q, taking infima yields (3).

For q=∞, exact normalized flux μ* from Section2 has finite Coulomb energy, so comparison to halfspace minimum directly gives lower bound. For the upper bound use the classical halfspace disk equilibrium charge density
    dμ_H = [1/(2πρ sqrt(ρ²−|x|²))] dx  on |x|<ρ.
This is the normalized Weber flux from source Appendix B Eq51–52, whose total is one and whose potential from kernel 1/(2πr) is constant 1/(4ρ) across the disk (the halfspace mixed solution). This identity holds also on the rim by continuity of the explicit Weber potential; rim has zero charge, and no positive finite Coulomb-energy measure can charge that circle, as previously explained. Positivity of Coulomb quadratic energy (Fourier multiplier positive) proves it minimizes energy over probability measures: subtract μ_H, cross energy fixed to 1/(4ρ), remaining signed energy nonnegative. Thus ℛ_H(ρ,∞)=1/(4ρ), a classical prior fact. Approximate μ_H by normalized truncated nonnegative densities supported inside patch; positive kernel energy converges by monotone truncation before normalization, which tends1. The added bounded constant/error kernel comparison gives the upper bound through the admissible dual trials. Hence (3) also q=∞. All errors uniform as stated.

For finite q, scaling x=ρ z gives ℛ_H(ρ,q)=ρ^−1 ℛ_H(1,qρ). For interpretability the elementary exact brackets
    1/(4ρ)+1/(qπρ²) ≤ ℛ_H(ρ,q) ≤ 8/(3π²ρ)+1/(qπρ²)
follow respectively from separate halfspace capacity minimum and Cauchy–Schwarz on patch, and uniform charge trial. Perfect-reactivity recovery as q→∞ follows by truncating the Weber charge into finite L² then taking q large, and lower bound. No false claim that these two component minima can be simultaneously attained at finite q.

Therefore Eq12 is resolved globally and the actual wide-sheet crossover resistance, with exact geometric nearfield constant and additive far logarithm constant, is proved rather than fitted. For applications the model resistance scales with 1/D or inverse conductivity after restoring coefficient; this is a mathematical geometry result without experimental validation.

## 7. Status

Source exact model and open Eq12 checked directly from arXiv primary. No exact matching proof found in conventional searches before drafting; direct broader priority scan and independent mathematical audit required. No external outreach or accepted erratum claim.
