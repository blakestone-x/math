# Confined first encounters: uniform exponential law and exact capacity constant

Candidate manuscript, 2026-12-27. Mathematical proof for independent cold review, not externally accepted or published.

## 1. Source and exact scope

F. Le Vot, S. B. Yuste, E. Abad, D. S. Grebenkov, *First-encounter time of two diffusing particles in two- and three-dimensional confinement*, Phys. Rev. E 105, 044119 (2022), DOI 10.1103/PhysRevE.105.044119, arXiv:2201.05388 (https://arxiv.org/pdf/2201.05388). Direct arXiv physical p.2 Eq.(1)–(5): independent reflected diffusion of centers on a common smooth domain, killed at separation rho. Eq.(12)–(13) describes long-time exponential decay. Physical p.17 Eq.(72) suggests T ≃ C_d Rbar²/(d D) times log(Rbar/rho) in d=2 or Rbar/rho in d=3, with D=D1+D2 and equal radii, Rbar=R−rho/2. In the next sentences the paper gives empirical C2≈1, C3≈1.2 and explicitly asks to explain the deviation of C3 from 1. The subsequent paragraph conjectures higher dimensional scaling Rbar^d/[d(d−2)D rho^(d−2)] up to C_d. The plotted ratios Rbar/rho in Fig.13 are only approximately 3.5–7.5. Section VII and conclusion also discuss the singular slow/static limit. We determine the exact leading coefficient for every fixed positive mobility split and every dimension d≥2, and prove a full **uniform equilibrium-start law with every positive moment** even when the split varies arbitrarily with rho, including zero mobility. We do not assert that the empirical finite-radius 1.2 fit was a mathematical error, nor compute its finite-radius correction. The fixed-split leading coefficient is C_d=1; the ultra-slow principal tail can be different, and is not implied by the equilibrium-start law. The latter distinction matters because the source's T is the inverse lowest killed eigenvalue and is not defined by an arbitrary fitted time or equilibrium mean.

Prior: S. D. Lawley, C. E. Miles, *Diffusive search for diffusing targets with fluctuating diffusivity and gating*, J. Nonlinear Sci. 29 (2019), direct author PDF https://www.chrismil.es/docs/LawleyMiles2019JNLS.pdf ; section 2 Eqs.(2.4)–(2.5) physical pp.5–6 and §3.3 explicitly obtain the leading matched-asymptotic MFPT in three-dimensional domains bounded by orthogonal-coordinate level surfaces. For one always-open spherical interior target of radius rho and constant diffusivities, their expression is |Omega|/[4π rho (D1+D2)]. This leading mean and the capacitance interpretation in d=3 are prior, not claimed novel. Their discussion addresses small and large target diffusivity; the present proof is a direct variational/spectral argument on arbitrary connected smooth domains and proves the full distribution with all moments, uniformly over simultaneous degenerating diffusivity splits. Source Eq.(72) and the higher-dimensional leading constant follow in the fixed-positive case. Current repo exact 2201.05388, title and broad author+first encounter search returned no matching files immediately before freezing. Conventional current searches of title, mobile narrow encounter exponential law and varying diffusivity/radius locate the above primary articles and fixed-target asymptotic literature; no exact uniform all-split theorem found. Provisional priority only.

## 2. Definitions and theorem

Let Omega be a bounded connected C² domain in R^d, d≥2, of Lebesgue volume V. Consider two independent reflected Brownian motions with generators D1 Delta and D2 Delta (not D_i Delta/2), reflected on the same Omega, with at least one diffusivity positive. A motion of zero diffusivity remains at its initial point. Their initial positions are independent uniform on Omega. Put tau_e = inf{t≥0: |X_t−Y_t|≤e}. Initially overlapping centers are killed at time zero. Diffusivities D_i=D_i(e) may vary arbitrarily, with D=D1+D2>0. Define
  c_e = (d−2) |S^{d−1}| e^(d−2) for d≥3,
  c_e = 2π/log(1/e) for d=2,
where e is measured in any fixed reference length unit (the leading logarithmic expression is invariant under a fixed change of unit).

**Theorem.** The law of W_e = D c_e tau_e/V converges to the mean-one exponential law as e↓0 uniformly in D1/D∈[0,1]. For every real p>0, E W_e^p→Gamma(p+1) uniformly, and there are constants b>0 and e0>0, depending only on Omega,d, such that P(W_e>t)≤exp(−b t) for all t≥0 and e<e0. The same limits hold for the uniform pair conditioned on initial separation >e.

For fixed positive split, or more generally min(D1,D2)/(D c_e)→∞, let Lambda_e be the principal eigenvalue of the killed joint generator. Then Lambda_e ∼ D c_e/V, and the next eigenvalue is at least min(D1,D2) times the first positive Neumann eigenvalue of Omega. In a ball of center radius Rbar, this yields T=1/Lambda_e ∼ Rbar² log(Rbar/e)/(2D) for d=2, and Rbar^d/[d(d−2)D e^(d−2)] for d≥3. A varying Rbar→R>0 in the source equal-radius model follows directly by spatial scaling e/Rbar. No principal eigenvalue assertion is made for arbitrary simultaneous slow splits in this theorem.

## 3. Part form and exact radial cost

Scale time by D, then rename diffusivities p1+p2=1 with p1≥1/2 (exchange labels if necessary). All Hilbert integrals below use ordinary Lebesgue product measure on Omega². Let K_e={(x,y):|x−y|≤e}. The killed operator A_e is associated with the Neumann product diffusion part form E_e(u)=p1∫|∇_x u|²+p2∫|∇_y u|² on functions vanishing quasi-everywhere on K_e, extended by zero to Omega². Standard reflected Brownian/Neumann Dirichlet-form theory identifies its semigroup with the process killed on reaching the closed set. In the p2=0 case use the direct integral, over stationary uniform y, of the first-coordinate Neumann forms killed on the respective closed balls; no fictitious y derivative is imposed. Every finite-energy part function vanishes a.e. on K_e and has the corresponding Sobolev slice regularity; all Lipschitz test functions identically zero on K_e are admissible by the continuous representative and part-form characterization. One can equivalently use cutoffs at e(1+o(1)) to vanish on a whole neighborhood without changing the asymptotics. These are the only domain properties required below. The underlying Hilbert space for the killed operator is L²(Omega²\K_e); all semigroup/resolvent expressions are zero extended and the constant input 1 is understood restricted to survival configurations.

For e<s, write
  q_e(s) = ( ∫_e^s r^(1−d) dr )^(−1).
A Sobolev slice w along a ray, zero for r≤e, satisfies
  ∫_e^s |w'(r)|² r^(d−1) dr ≥ q_e(s) |w(s)|².
This is the fundamental theorem for absolutely continuous representatives on [e,s] and Cauchy–Schwarz. For each fixed R>0, q_e(s)/c_e →1/|S^{d−1}| uniformly for R/2≤s≤R; d=2 follows by comparing log(s/e) to log(1/e). Rays from a set of starting points with full measure obey the inequality by polar Sobolev disintegration.

## 4. Upper bound: common radial recovery sequence

Fix R>0 sufficiently small. Define f_e(r)=0 for r≤e, f_e=1 for r≥R, and f_e(r)=q_e(R)∫_e^r u^(1−d)du between. The function U_e(x,y)=f_e(|x−y|) is admissible, bounded by 1, and converges strongly in L²(Omega²) to 1 by dominated convergence. The two spatial gradient squares are equal almost everywhere, hence
  E_e(U_e) = ∫_{Omega²}|f'_e(|x−y|)|² dxdy
            ≤ V |S^{d−1}| q_e(R) = V c_e(1+o(1)).
The inequality uses ||1_Omega 1_(Omega−z)||_1≤V after the difference-coordinate change of variables. It is independent of p1,p2. In particular Lambda_e≤c_e/V(1+o(1)) whenever both diffusivities are positive.

## 5. Uniform lower form bound for weak limits

Consider any sequence e↓0 and mobility splits, passing to a subsequence so that p2→b∈[0,1/2]. Suppose u_e are finite-energy extended part functions with uniformly bounded L² norms and E_e(u_e)=O(c_e). Pass to a weak L² subsequence converging to u.

**Case I: b>0.** Product-domain Neumann Poincaré implies u_e differs in L² from its spatial average by o(1). Hence u_e→u=a strongly, a real constant. Introduce
  r=x−y, z=p2 x+p1 y;
  x=z+p1 r, y=z−p2 r.
The absolute Jacobian is 1 (each coordinate block determinant has absolute 1), and
  p1|∇_x u|²+p2|∇_y u|²
      = |∇_r u|²+p1p2|∇_z u|².
For Omega_R={dist(z,∂Omega)>R}, the entire r-ball radius R stays in the original product. In each radial direction apply §3 and then average s∈[R/2,R] with probability density proportional to s^(d−1). The radial energy up to R bounds every endpoint inequality and therefore also their average. Integrate over z∈Omega_R and directions. Because of strong L² convergence, the average squared outer endpoint tends to a² |Omega_R| |S^{d−1}|; the variable coordinate transform preserves Lebesgue volume, with all transformed points in Omega², so its p_i dependence causes no error. Divide by c_e and take liminf to obtain a²|Omega_R|. Let R↓0:
  liminf E_e(u_e)/c_e ≥ V a² = ||u||²/V.

**Case II: b=0.** Let g_e(y)=V^(−1)∫_Omega u_e(x,y)dx. First-coordinate Poincaré and p1≥1/2 give ||u_e−g_e||² ≤ C c_e, where g_e is viewed as a function on Omega² independent of x. Consequently the weak limit u=g(y), with g_e→g weakly in L²(Omega). For y∈Omega_R use centered rays x=y+r θ of length R. Drop the nonnegative slow-coordinate gradient energy; apply the §3 endpoint inequality and average in s with the same fixed shell probability measure. The L² discrepancy between u_e(y+sθ,y) and g_e(y) on this shell tends to zero (its ordinary measure weighted by s^(d−1) is a subset of Omega², with fixed normalizing constant). The difference between the squared shell integrals tends to zero by the bounded L² norm and Cauchy–Schwarz. Thus
  liminf E_e(u_e)/c_e ≥ liminf p1 ∫_{Omega_R}|g_e(y)|²dy ≥ ∫_{Omega_R}|g(y)|²dy,
using p1→1 and weak lower semicontinuity. Let R↓0 to give exactly ||u||²/V. This argument includes p2=0 and requires no slow mixing or comparison of p2 with c_e.

Therefore in both cases the weak limit of any bounded-energy sequence satisfies the same sharp lower bound on the scaled form. The proof need not determine the complete reduced generator for slow configurations: its additional slow derivative energy is nonnegative, and a constant recovery sequence attains precisely the cost needed for an equilibrium resolvent.

## 6. Equilibrium resolvent and exponential law

For each s>0, define the zero-extended killed resolvent u_e=(s+A_e/c_e)^(−1)1. Equivalently it uniquely minimizes
  J_e(v)= E_e(v)/c_e + s ||v||² −2∫_{Omega²}v
on the real part-form domain. The norm and energy of u_e are uniformly bounded after scaling because J_e(u_e)≤J_e(0)=0 and |∫u_e|≤V||u_e||. Let v be any weak subsequential limit. Section 5 shows that
  liminf J_e(u_e) ≥ (s+1/V)||v||²−2∫v.
The functional on the right, on all L²(Omega²), has unique minimizer equal to the constant a=1/(s+1/V), value −V²/(s+1/V). By the recovery sequence aU_e from §4, limsup of the minimized functional is at most precisely this value. All weak limits must therefore equal a and, using weak convergence of ∫u_e, the whole sequence of resolvent scalar products satisfies
  V^(−2)⟨1,(s+A_e/c_e)^(−1)1⟩ → 1/(s+1/V).

For t≥0 set S_e(t)=P(c_e tau_e>t)=V^(−2)⟨1,exp(−t A_e/c_e)1⟩ in normalized diffusivity units. Its Laplace transform in t is the scalar resolvent above. This determines the weak law of c_e tau_e as exponential of rate 1/V: explicitly the Laplace transform of the nonnegative random time equals 1−s∫_0∞ exp(−s t) S_e(t)dt, and hence converges to (1/V)/(s+1/V). The limiting transform is continuous at zero and is a probability law. The formulas include killing at zero for overlaps; the killed semigroup at time zero is projection off K_e. All arguments apply to arbitrary sequences of splits, so compactness of [0,1/2] and the subsequence criterion yield uniformity over splits. Returning to total diffusivity D and normalizing by V proves the claimed typical law.

## 7. Uniform survival tail and every positive moment

We give a quantitative coercivity independent even of vanishing slow diffusivity. A bounded C² domain has a uniform interior cone condition: there exist R>0, angular surface measure omega>0, and for each y∈Omega a spherical cap of directions Theta_y of measure at least omega such that y+r θ∈Omega for 0<r≤R, θ∈Theta_y. This follows from finitely many uniform boundary graph charts and a fixed inward cone, with full balls for points a fixed distance from the boundary. For each y and w∈H¹(Omega) zero on Omega∩B_e(y), denote its average m. Section 3 integrated in Theta_y and averaged on R/2<s<R gives
  E_x(w) ≥ C1 c_e ∫_{Theta_y} avg_s |w(y+sθ)|² dθ.
The right integral is at least omega m²/2 − C2 ||w−m||²: use |m+z|²≥m²/2−|z|² and the positive fixed shell normalization. Neumann Poincaré bounds ||w−m||² by C3 E_x(w). Consequently
  E_x(w) ≥ C4 c_e m²
uniformly for all y and small e. Together with Poincaré once more and ||w||²=V m²+||w−m||² this yields E_x(w)≥C5 c_e ||w||² with C5>0 independent of y,e. Integrate over y, multiply p1≥1/2, and drop the slow energy:
  E_e(u)≥(C5/2)c_e ||u||².
Thus the semigroup norm of exp(−t A_e/c_e) is at most exp(−C5 t/2), even for direct-integral p2=0. Since ||1_(Omega²\K_e)||²≤V², the normalized survival of W_e has a uniform exponential bound with b=V C5/2. Integrating p t^(p−1)P(W_e>t) over (0,∞) and dominated convergence yields all positive moments and their uniform convergence. Conditioning on nonoverlap divides positive-time probabilities and moments by P(nonoverlap)=1−O(e^d), so the limits remain identical (the displayed unconditioned tail bound becomes at most a fixed factor times the same exponential bound for the conditioned law).

## 8. Principal eigenvalue in the mixed regime and source interpretation

For p2>0, compact H¹ embedding on the bounded Lipschitz product gives discrete killed spectrum. The Rayleigh upper bound of §4 and a normalized first eigenfunction with ||u_e||²=V² imply E_e(u_e)=O(c_e). If p2/c_e→∞, product Poincaré gives strong convergence to a constant of absolute value 1. The relative/weighted-center argument of Case I does not require p2 bounded below once this strong convergence holds, so liminf Lambda_e/c_e ≥1/V, matching the upper bound. Zero extension embeds the killed form domain into the full Neumann product form domain; by minmax the second killed eigenvalue is at least p2 times the first positive Neumann eigenvalue of Omega. In particular this holds for all fixed positive mobility splits, and the rescaled spectral gap diverges on the encounter scale. Then the principal inverse eigenvalue is exactly the leading long-time decay T of source Eq.(13); for a ball the surface/volume ratio yields Eq.(72) with C_d=1 in every d≥2 (for d=2 choose spatial units Rbar). In d=3 this agrees with the prior matched-asymptotic mean and the source Wiener-sausage conjectural capacity coefficient. The observed 1.2 in a moderate-radius range is not a leading constant for fixed positive split; this theorem supplies no exact finite-e correction.

For arbitrary mobility sequences our equilibrium law proves the leading mean and all distribution moments without a slow mixing hypothesis. This does not identify the bottom of the spectrum in arbitrary slow regimes: spectral weight of a low eigenmode can vanish in the uniform initial state, so an inverse principal eigenvalue and a typical encounter time need not coincide when limits are simultaneous. In particular, this theorem deliberately does not state Lambda_e∼D c_e/V uniformly over every split, nor extension to fixed deterministic boundary initial points in the static case. A separate boundary-localization analysis is needed for that question.

## 9. Review boundary

A source-confirmed capacity coefficient and higher-dimensional scaling, with known d=3 matched-asymptotic leading mean credited, plus a full uniform all-diffusivity equilibrium law with tail and moments. All proof steps are mathematical, not numerical evidence. No accepted erratum, physical validation, accuracy at finite source ratios, external priority guarantee, or public release claimed. Independent cold mathematical and current specialist prior audits required.
