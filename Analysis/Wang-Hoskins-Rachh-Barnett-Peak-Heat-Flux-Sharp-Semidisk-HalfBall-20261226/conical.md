# Sharp conical corner coefficients for the first Dirichlet eigenfunction

**Post-audit status (December 26, 2026):** Independent mathematical/source cold checks PASSED: [conical-formal-audit.md](conical-formal-audit.md), [conical-independent-audit.md](conical-independent-audit.md). Frozen pre-status SHA-256 eeb815c2e0ca6edc59ea043f7a552bb0aae87082a636c71e69925fe8a75a12da. Historical candidate wording describes pre-audit state. Research priority provisional; no external acceptance or full Lean proof claim. See [priority review](priority-screen.md). Source Remark 5 already gives sector Bessel modes and normal singularity; classical local expansion and spectra credited. New sharp coefficient variational bound across supported domains, not first sector spectrum.

Private companion to the audited Wang–Hoskins–Rachh–Barnett peak heat-flux result (arXiv2603.16452 Conj3). Same spherical-projection mechanism, no separate named source problem count. No priority claim or external publication.

## 1. Domain class and exact theorem
Let d≥2 and Σ a nonempty connected proper Lipschitz open subset of S^{d−1}, with positive first Dirichlet spherical eigenvalue μ>0. Set C={rω:r>0, ω∈Σ}. Assume C has Lipschitz domain boundary locally at its apex, so each bounded truncated cone C∩B_R is a Lipschitz domain (this latter can instead be assumed explicitly). Away from apex the local boundary is the radial product of the Lipschitz angular boundary; at the outer-sphere rim the product with an interval gives a Lipschitz corner. Examples include every full-dimensional proper convex polyhedral cone without entering both sides of every hyperplane, and planar sectors of openings 0<θ<2π.

Consider any bounded connected Lipschitz Ω⊂C with 0∈∂Ω, and with exact local cone near the apex: Ω∩B_ρ=C∩B_ρ for some ρ>0. Thus every convex polygon at any actual corner, and every bounded full-dimensional convex polytope at a vertex, qualifies after translation with C its open tangent cone. No assumption that global Ω is a truncated cone or rotationally symmetric. Outside the local ball Ω can be nonconvex, as long as it is contained in the same C.

Let λ=λ_1(Ω)>0, u its positive L²-normalized ground state, φ>0 the first angular eigenfunction on Σ normalized by ∫_Σ φ²=1. Define β>0 via β(β+d−2)=μ, let ν=β+(d−2)/2>0, j=j_{ν,1} the first positive Bessel Jν zero. Then there is a positive coefficient
\[
 A_\Omega=\lim_{r\downarrow0}r^{-\beta}\int_\Sigma u(r\omega)\phi(\omega)\,d\sigma,
\qquad
 r^{-\beta}u(r\cdot)\longrightarrow A_\Omega\phi
 \quad\text{in }L^2(\Sigma).
\]
The sharp inequality is
\[
 \boxed{\frac{A_\Omega}{\lambda^{d/4+\beta/2}}
 \le \frac{\sqrt2}{2^\nu\Gamma(\nu+1)j|J_{\nu+1}(j)|}.}
\]
Equality holds precisely for Ω=C∩B_R centered at the apex with arbitrary R>0. In particular for a plane convex polygon of opening θ∈(0,π), β=ν=π/θ and the unnormalized sine coefficient c defined by
\[
 u(r,t)=c\,r^{\pi/\theta}\sin(\pi t/\theta)+o(r^{\pi/\theta})
 \quad (0\le t\le\theta)
\]
uniformly in t satisfies
\[
 \frac{c}{\lambda^{(1+\pi/\theta)/2}}
 \le \frac{2}{\sqrt{\theta}\,2^{\pi/\theta}\Gamma(1+\pi/\theta)
 j_{\pi/\theta,1}|J_{\pi/\theta+1}(j_{\pi/\theta,1})|}.
\]
The sector attains this bound in the broader convex exact-local-wedge class. The same constant is the supremum already among *convex polygons* of that opening, but no finite polygon attains it. This is a corner coefficient, not the ordinary boundary gradient (which vanishes at a convex polygon corner of angle <π). For θ=π, the sine coefficient is the flat-face derivative and the constant recovers precisely the audited semidisk value.

## 2. Local expansion, with no hidden tip assumption
As in the main theorem dilate by √λ and rescale u by λ^{-d/4}; the coefficient is thereby divided by λ^{d/4+β/2}. Work at λ=1. The ground state is bounded (Dirichlet semigroup domination by free heat kernel and u=e^t e^{tΔ_D}u). Extend by zero as U∈H¹(R^d).

Since Σ is Lipschitz on compact sphere, its Dirichlet Laplacian has an orthonormal basis of real L² eigenfunctions φ_l with eigenvalues 0<μ_1<μ_2≤μ_3≤… counting multiplicities; strict first gap follows connectedness and ground-state simplicity. Put β_l>0 solving β_l(β_l+d−2)=μ_l, ν_l=β_l+(d−2)/2. On 0<r<ρ the domain agrees with C. For almost every r the slice u(r·) belongs to H¹₀(Σ). One can see this by polar coordinates on compact radial annuli, zero boundary trace of u and approximation by compactly supported smooth functions in Ω: on a smaller annulus radial and angular H¹ convergence is equivalent to ordinary H¹ convergence, and the slice subspace H¹₀(Σ) is closed. The coefficient m_l(r)=∫_Σ u(rω)φ_l(ω) is locally H¹. Testing −Δu=u with radial compactly supported functions times φ_l gives
\[
 m_l''+\frac{d-1}{r}m_l'
 +\left(1-\frac{\mu_l}{r^2}\right)m_l=0
\]
in distributions in (0,ρ), and standard scalar ODE regularity makes m_l smooth there. Its solutions are combinations of r^{-(d−2)/2}J_{\nu_l}(r) and r^{-(d−2)/2}Y_{\nu_l}(r). The latter diverges like a nonzero multiple of r^{-β_l-d+2} as r↓0 (ν_l>0, including positive integer orders). Since u bounded, each m_l bounded by ||u||∞||φ_l||_1, so the singular coefficient is zero. Write
\[
 m_l(r)=a_l f_l(r),\qquad f_l(r)=r^{-(d−2)/2}J_{\nu_l}(r).
\]
In particular m_1>0 for a.e. local r by positivity, f_1>0 for small r, so a_1>0; and A=a_1 b where b=(2^ν Γ(ν+1))^{-1}. This proves existence and strict positivity of the projected tip coefficient.

For completeness, the full leading angular L² expansion follows uniformly in the angular modes. The Bessel series gives
\[
 f_l(r)=b_l r^{\beta_l}S_l(r),\quad
 b_l=(2^{\nu_l}\Gamma(\nu_l+1))^{-1},\quad
 |S_l(r)-1|\le e^{r²/(4(\nu_l+1))}-1.
\]
Indeed the absolute series of the remaining terms is bounded using Γ(ν_l+k+1)/Γ(ν_l+1)≥(ν_l+1)^k. Choose 0<r_0<min(ρ,1) with a good L² slice; the uniform error <e^{1/4}−1<1/2 yields |f_l(r)/f_l(r_0)|≤3(r/r_0)^{β_l}, 0<r<r_0. Thus Parseval and first angular gap give
\[
 \left\|r^{-\beta}u(r\cdot)-r^{-\beta}m_1(r)\phi\right\|_2
 \le 3r_0^{-\beta}(r/r_0)^{\beta_2-\beta}\|u(r_0\cdot)\|_2.
\]
Initially a.e. in r; canonical radial L²-continuous representative on annuli (u H¹ radially into L²) gives all r. The first normalized coefficient converges to A. For a planar sector φ_l(t)=sqrt(2/θ) sin(lπt/θ), β_l=lπ/θ, hence summation of the absolute mode series via Cauchy–Schwarz and geometric series gives uniform angular convergence of the rescaled higher modes to zero. Interior smoothness identifies the representative pointwise, and the continuous Dirichlet boundary values on straight sides are zero (or equivalently the uniformly convergent sine expansion has those values). The sine coefficient c=A sqrt(2/θ), proving the claimed actual expansion even for noninteger angles. No reliance on a general tip asymptotic theorem.

## 3. Global radial comparison
For nonnegative smooth ψ compactly supported in R^d, test inside Ω with ψ min(u/ε,1). Let ε↓0; the derivative cutoff term is nonnegative, and positivity of u gives
\[
 \int \nabla U\cdot\nabla\psi\le\int U\psi
\]
i.e. (Δ+1)U≥0, same zero-extension sign as the main theorem. By convolution and H¹ convergence the inequality holds for nonnegative compactly supported H¹ tests.

Let m(r)=∫_Σ U(rω)φ(ω)dσ globally. Because U∈H¹(R^d) vanishes outside C, for a.e. r its angular slice belongs to H¹₀(Σ): on annuli the zero extension is in angular H¹, vanishes outside Σ, and the zero-extension characterization on Lipschitz Σ applies. Test with ψ=η(r)φ(ω) on C, zero outside, where η∈C_c^∞((0,∞)) nonnegative. The angular eigenfunction is nonnegative in H¹₀(Σ), so the test is compactly supported H¹ and admissible. The angular weak eigenfunction identity yields
\[
 (r^{d-1}m')'+r^{d-1}(1-\mu/r²)m\ge0
\]
in distributions. m is locally H¹ in r, hence has continuous representative. Set f=f_1. It is positive on (0,j), solves equality, has f/r^β→b>0. Then W=r^{d-1}(fm'-f'm) has distribution derivative ≥0 there, hence a nondecreasing representative. In fact on the exact local cone m=a_1 f, so W=0 on a nonempty initial interval. It follows W≥0 a.e. throughout (0,j), so (m/f)'≥0 and m≥(A/b)f. This exact-local-cone argument avoids any singular initial derivative estimates. More generally the same comparison holds for any bounded Lipschitz Ω⊂C admitting a finite projected tip limit, even without exact local equality: if W negative, integration of (m/f)'≤−const r^{-(d−1+2β)} would force m/f→∞, since d≥2 and β>0. The theorem does not claim such a limit exists for arbitrary curved tips.

The angular Cauchy–Schwarz bound ∫_Σ U²≥m², and radial positivity, give
\[
 1=\|U\|_2²\ge (A/b)^2\int_0^j r^{d-1} f(r)^2 dr
 =(A/b)^2\frac{j²}{2}J_{\nu+1}(j)^2.
\]
The last identity is standard Bessel integration ∫_0^j rJν(r)²dr; differentiate r²(Jν²−Jν−1 Jν+1)/2, use Bessel recurrences at zero j and small-r series at origin. Thus the displayed sharp upper.

## 4. Equality and polygon sharpness
The truncated cone C∩B_j has positive eigenfunction proportional to f(r)φ(ω), in H¹₀ by separation, regular near origin with energy integrable since d−2+2β>0, zero angular trace and radial boundary, equation −Δu=u (weakly through origin by cutoff). Explicitly the H¹ cutoff error near origin scales O(ε^{d−2+2β}), and radial/angular product can be approximated by compactly supported smooth functions away from apex and other boundaries. Positivity gives first eigenvalue one; normalization and coefficient calculation show equality. For general Ω attaining equality, the radial bound and angular Cauchy–Schwarz have equality, forcing U=(A/b) fφ a.e. inside C∩B_j, zero a.e. outside. Both Ω and C∩B_j are bounded Lipschitz open sets and the respective ground states are positive a.e. inside. Hence their symmetric difference has zero volume; two Lipschitz open sets of equal a.e. indicator must coincide (at any point of difference either exterior interior or a Lipschitz boundary exterior cone gives positive-volume difference in a ball contained in the other domain). Thus unique equality shape. Inverse scaling gives radius j/√λ.

For 0<θ<π, approximate the unit circular sector from inside by nested convex polygons Q_k formed by convex hull of apex and vertices at dyadically refined equally spaced points on the unit arc (including endpoints). Each has actual corner θ at apex; the polygons increase, every compact subset of sector included eventually, and they all coincide with the wedge in a fixed apex ball r<r_*>0 (all arc chords have distance bounded below by cos(θ/2)>0 from apex; refine if desired). Standard monotone Dirichlet exhaustion: λ_k decreases to sector λ by variational testing on smooth compact functions eventually included. Zero-extended normalized ground states u_k have uniformly bounded H¹ norms and common bounded support, so by Rellich subsequential strong L² convergence and weak H¹ convergence; limit lies in H¹₀(sector) (zero outside Lipschitz sector), is nonnegative normalized, and by lower semicontinuity its Rayleigh quotient at most λ. Hence it is unique ground state and whole sequence converges L². For the tip coefficient use any fixed nonzero nonnegative smooth η supported in a sufficiently small radial interval (0,r_*). By the local ODE in the original scale,
m_{1,k}(r)=A_k r^β S_\nu(√λ_k r)
where S_\nu is the regular Bessel series normalized S_\nu(0)=1. The integral ∫η(r)m_{1,k}(r)dr converges by L² convergence on the fixed annulus (r bounded away from0). The denominator ∫η r^β S_\nu(√λ_k r)dr tends to positive quantity for small enough support. Hence A_k→A_sector; normalized ratios converge to sharp value, proving the exact supremum in convex polygons. No finite polygon equals the circular sector.

## 5. Source and prior
The main source Conj3 arXiv2603.16452 concerns first-mode ordinary boundary flux in convex planar domains only; this corner theorem is a distinct mathematical extension, not another source-named conjecture. Classical Fourier–Bessel expansion for polygon corners is well established; e.g. Betcke–Trefethen, *Reviving the Method of Particular Solutions*, SIAM Review (2005), section 2, directly indexed primary author PDF https://people.maths.ox.ac.uk/~trefethen/publication/PDF/2005_112.pdf; Dauge's corner singularities lecture notes https://www.ricam.oeaw.ac.at/specsem/specsem2016/school1/program/files/LinzCourse_Dauge.pdf and Costabel–Dauge cone exponent methods likewise credited. No novelty in local conical expansion, Bessel sector spectra, or angular eigenbasis; the sharp global coefficient bound and sector extremizer is the contribution. Exact targeted conventional searches found these prior methods, no matching global extremal coefficient theorem; specialty archive gate previously inaccessible, no bypass. No general domain-stability, hardware or physical derivative-at-corner claim. Independent audit required.