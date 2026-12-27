# Confined encounter: exact bulk/boundary principal-decay phases for d≥3

Candidate companion, 2026-12-27. Independent cold review required. This is a separate spectral statement from the equilibrium-start law; no expected time is equated to inverse eigenvalue without proof.

## 1. Source, dependency, and theorem

F. Le Vot, S. B. Yuste, E. Abad, D. S. Grebenkov, *First-encounter time of two diffusing particles in two- and three-dimensional confinement*, Phys. Rev. E 105, 044119 (2022), DOI 10.1103/PhysRevE.105.044119, arXiv https://arxiv.org/pdf/2201.05388. Specifically sections VI–VII discuss small diffusion ratios and the singular static limit; physical p.17 Eq.(72) gives the empirical decay-time formula and asks to explain the 3D constant. Its next paragraph proposes higher dimensional scaling. Prior S. D. Lawley and C. E. Miles, J. Nonlinear Sci. 2019, author PDF https://www.chrismil.es/docs/LawleyMiles2019JNLS.pdf Eq.(2.4)–(2.5) gives the interior moving target matched-asymptotic mean, including the familiar 3D relative diffusivity constant. It treats also boundary targets; different process (motion constrained to the boundary) and not the simultaneous localization of an interior mobile target. The preceding equilibrium-law companion (exact private manuscript 16405 B, SHA f76a1c4d93fa2a9684a72b333f7fe22871019471bdad5b449272b0bab658cfca) gives a rigorous uniform equilibrium-start Exp(1) law and all moments across all splits and leading fixed-split bottom of spectrum. Its form definitions, radial Cauchy–Schwarz identity and total diffusivity scaling are used here; the essential estimates are rederived. Current conventional searches on slow diffusion, moving small capture and boundary localization returned the source and general narrow capture references, not the exact simultaneous spectral phases proved here; provisional priority. No finite ratio empirical correction.

Let Omega be a bounded connected C² domain in R^d, d≥3, volume V. Two independent reflected Brownian centers have generators D_i Δ. Kill at distance e. Assume D1≥D2>0, let D=D1+D2 and p=D2/D∈(0,1/2]. The parameter p may depend arbitrarily on e. Write c_e=(d−2)|S^{d−1}|e^(d−2). Let Λ_e be the bottom killed eigenvalue (positive by uniform coercivity). In particular, Λ_e is the source's long-time decay rate, for each e with both diffusivities positive, and the equilibrium-start exponential typical decay need not be set by this eigenvalue in simultaneous limits.

**Theorem.**
(i) If p/e^d→∞, then V Λ_e/(D c_e)→1.
(ii) If p/e^d→0, then V Λ_e/(D c_e)→1/2.
(iii) For arbitrary sequences,
  1/2 ≤ liminf V Λ_e/(D c_e) ≤ limsup V Λ_e/(D c_e) ≤ 1.
Thus in d=3 the actual true long-time decay time has two different leading constants, 1 or 2 multiplying the source's Rbar³/(3D e) for a spherical center domain. The crossover p comparable to e^d is not determined here. The companion equilibrium-start theorem gives E tau_e∼V/(D c_e) in both cases and all intermediate cases. In particular, in (ii) the ratio of inverse principal eigenvalue to equilibrium mean tends to 2. This is an actual noncommutation of long-time and small-target limits, not a claim that the numerical 1.2 at moderate e is the latter limit.

Additionally in (ii), if the normalized principal eigenfunction is u_e with ||u_e||²=V², its fiber averages concentrate in vanishing slow-coordinate boundary layers: for every fixed R>0,
  ∫_{dist(y,∂Omega)>R} |g_e(y)|²dy→0,
where g_e(y)=V^(−1)∫u_e(x,y)dx. Consequently the overlap of the normalized eigenfunction with the normalized uniform state tends to zero, explaining explicitly why typical survival can have a different leading rate. These are L² statements; no pointwise localization width or precise critical crossover asserted.

## 2. Form estimates uniform in e

Scale total diffusivity to one; let E(u)=(1−p)∫|∇_x u|²+p∫|∇_y u|² for part-form zero extensions. The radial test U=f(|x−y|), zero up to e, one from a fixed outer radius R0, with f'(r)=q_e(R0)r^(1−d), where q_e(R)=[∫_e^R r^(1−d)dr]^(−1), has E(U)≤V |S^{d−1}|q_e(R0)=V c_e(1+o(1)) and ||U||²→V². Thus Λ_e/D≤c_e/V(1+o(1)). Normalize a principal eigenfunction ||u||²=V², so E(u)≤C c_e. Define its slow-coordinate mean g(y) as above. First-coordinate Poincaré and Jensen give
  ||u−g||²_{L²(Omega²)}≤C c_e,
  ∫_Omega g²dy→V,
  ∫_Omega |∇g|²dy≤C c_e/p.
The last bound follows by differentiating the bounded averaging operator weakly in y, since both mobilities are positive. Constants depend only on the fixed domain/dimension.

We require localized fast-fiber control at a radius R varying with e. For d≥3, the bounded Lipschitz domain Sobolev–Poincaré inequality reads
  ||w−avg w||_{L^{2d/(d−2)}(Omega)}²≤C∫_Omega |∇w|².
For any measurable set A contained in Omega∩B_R(y), Hölder with |A|≤C R^d implies
  ∫_A |w−avg w|² ≤ C R²∫_Omega |∇w|².
Apply to each x-fiber and integrate y. Consequently when R=R_e→0 with e/R→0, for any measurable angular sets Theta_y and selected y-subset Y such that rays to R stay in Omega, the shell-discrepancy estimate is
  ∫_Y ∫_{Theta_y} avg_s |u(y+sθ,y)−g(y)|² dθdy
      ≤ C R^(2−d)c_e = O((e/R)^(d−2)) →0.
Here avg_s is normalized s^(d−1)ds on [R/2,R]. The identity to ordinary x-volume gives the R^(−d) factor. The error of replacing squared u by squared g in these integrals tends to zero by Cauchy–Schwarz and the uniform bound on ∫g² and the angular measure. This removes the larger restriction R≫c_e^(1/d) that a global L² error alone would impose.

For each y, radial rays in Omega obey the elementary identity
  ∫_e^R |∂_r u|²r^(d−1)dr ≥ q_e(s)|u(y+sθ,y)|²
for every endpoint s∈[R/2,R], a.e. on the shell, by Cauchy–Schwarz starting from the zero trace at r=e. Uniform in s,
  q_e(s)/(c_e/|S^{d−1}|)→1
if e/R→0. Dropping slow energy gives
  E(u)/c_e ≥ [(1−p)(1−o(1))/|S^{d−1}|]
               ∫_Y |Theta_y| g(y)²dy −o(1).
The same inequality holds for partitioned Y with disjoint pieces and distinct angular caps per piece. No overlapping energy is counted in this fiberwise lower bound.

## 3. Uniform near-hemispheric cone geometry

For C² boundary, there are R0,C>0 such that for any y∈Omega with h(y)=dist(y,∂Omega)≤R<R0, the nearest boundary point b is unique and y=b+h n_b with inward unit normal n_b. In a coordinate chart about b, the boundary is x_d=F(x') with F(0)=0, ∇F(0)=0 and |F(x')|≤C |x'|² uniformly in b; the local domain is above the graph. For θ·n_b≥C'R with C' sufficiently large, y+rθ has normal coordinate h+r θ_d ≥ C' Rr, while graph height ≤C r²≤C Rr for 0<r≤R. All points remain within chart for uniform small R. Thus the whole ray is inside. Such cap has area |S^{d−1}|/2−O(R). If h>R all rays stay in Omega. Nearest point and normals measurable; angular sets as specified satisfy the shell estimate. This gives for every R_e→0 with e/R→0, as p→0,
  E(u)/c_e ≥ (1−o(1))[
       ∫_{h>R}g² + (1/2)∫_{h≤R}g² ]−o(1).
Taking total ∫g²→V proves the lower half for any p→0. In sequences p bounded away from zero the weighted relative-center proof in the equilibrium companion gives the stronger limit 1. An arbitrary sequence splits by taking convergent subsequences of p; this proves (iii).

## 4. Bulk phase p≫e^d

It suffices to handle p→0. A boundary collar estimate for each G∈H¹(Omega) is
  ∫_{h<R}|G|² ≤ C R( ||G||² + ||G|| ||∇G|| ),
uniformly for small R. To see it, use the smooth normal tubular coordinate (b,t) with uniformly bounded positive Jacobian on 0<t<R0. For a.e. b, a one-dimensional Sobolev function F(t)=G(b+t n_b) has, for any t∈(0,R0),
  |F(t)|² ≤ R0^(−1)∫_0^{R0}|F(s)|²ds
             +2∫_0^{R0}|F(s)F'(s)|ds.
This follows by comparing at every s, bounding the difference in squared values by the integral of its absolute derivative, and averaging s. Integrate the inequality over 0<t<R and b∈∂Omega, use Jacobian bounds and Cauchy–Schwarz to prove the collar estimate. Density or normal-coordinate Sobolev restriction extends from smooth to H¹.

For g, the preceding form bounds yield collar mass at most C R(1+√(c_e/p)). Because p/e^d→∞, e√(c_e/p)→0. There exists R_e→0 with e/R_e→0 and R_e(1+√(c_e/p))→0; for example set B_e=1+√(c_e/p), R_e=√(e/B_e). Indeed eB_e→0. The shell-discrepancy bound and full-sphere rays on h>R then imply E(u)/c_e≥∫_{h>R}g²−o(1)→V. Since E(u)=(Λ_e/D)V², this proves (i). If p does not tend zero, the already noted subsequential fixed-positive argument completes (i). No assumption of slow particle global mixing is needed: p can be much smaller than c_e.

## 5. Boundary phase 0<p≪e^d

Here p→0 and √(p/c_e)≪e. Choose a collar width l=l_e satisfying √(p/c_e)≪l≪e, say l=[e√(p/c_e)]^(1/2). Let χ be a fixed nonzero Lipschitz function supported in [0,1], zero at 1 and otherwise arbitrary, and let G_l(y)=a_l χ(h(y)/l) with a_l chosen for ∫_Omega G_l²=1. This is H¹, supported in h≤l; the tubular Jacobian bounds give a_l²=O(1/l) and ||∇G_l||²=O(l^(−2)). No vanishing at the exterior reflecting boundary is necessary or imposed. Let R_e=√e (any R→0 with e/R→0 works) and let f=f_e be the full-space radial capacitary cutoff between e and R_e from §2. Test
  v(x,y)=G_l(y) f_e(|x−y|).
It is admissible and zero on K_e. Its squared norm lies between V−C R_e^d and V, because f_e=1 for |x−y|≥R_e, 0≤f_e≤1, and ∫G_l²=1.

For y in the collar h≤l, use the same graph coordinates about b. A point x=y+rθ∈Omega for e≤r≤R_e satisfies h+r θ_d ≥ F(r θ') ≥−C r², hence θ_d≥−l/e−C R_e. The directions for which x lies in Omega therefore have surface measure at most |S^{d−1}|/2+O(l/e+R_e), uniformly in y,r. All points under consideration are in the chart by choice of R_e. Since |∇_x f_e|² is radial,
  ∫_Omega |∇_x f_e(|x−y|)|² dx
     ≤ (|S^{d−1}|/2+o(1)) q_e(R_e)
     = (1/2+o(1))c_e,
uniformly in collar y. The same bound holds for |∇_y f_e|² before multiplying G_l. The fast part of E(v) is therefore ≤(1−p)(1/2+o(1))c_e. Bounding the slow product derivative by twice the sum of the two squares gives
  p∫|∇_y v|² ≤ 2p V ||∇G_l||² +2p(1/2+o(1))c_e = o(c_e),
since p/l²=o(c_e). Rayleigh quotient now yields Λ_e/D≤[(1/2+o(1))c_e]/[V−o(1)]. Together with lower half from §3 this proves (ii).

## 6. Boundary localization and vanishing equilibrium weight

In (ii), the eigenfunction's energy satisfies E(u)/c_e→V/2 and ∫g²→V. The lower estimate at end of §3 can be used with any e≪R_e→0, for instance R_e=√e. It then reads
  E(u)/c_e ≥ (1/2)∫g² + (1/2)∫_{h>R_e}g²−o(1).
Consequently ∫_{h>R_e}g²→0. In particular each fixed interior cutoff has vanishing g² mass, as asserted. The integral of |g| is bounded by
  |{h≤R_e}|^(1/2)||g|| + V^(1/2)||g 1_{h>R_e}||,
which tends to zero because the smooth boundary has zero Lebesgue measure and ||g|| bounded. Since ∫_{Omega²}u=V∫_Omega g, the overlap V^(−2)∫u with the constant state tends to zero. Equivalently the uniform-start spectral coefficient of this normalized ground state is (∫u)^2/V^4→0. This explicitly reconciles the half-capacity bottom with the full-capacity equilibrium exponential law at times of order V/(D c_e). The spectral coefficient may be small without changing which exponential dominates at arbitrarily large time for each e.

No positive-parameter claim for p=0 as eigenfunction statement; the direct-integral static model can have continuous spectrum and a location-dependent survival rate. No d=2 phase claim here: logarithmic capacity and the necessary collar/inner scales are different. Critical scale p/e^d→const∈(0,∞) is not classified, and no localization-width asymptotic is claimed. The proof uses only uniform C² chart geometry, bounded-domain Sobolev–Poincaré, elementary radial inequalities and Rayleigh minmax.

## 7. Review status

Separate from the uniform equilibrium-law manuscript. The outer endpoint bounds and half-sphere geometry make a sharp two-phase theorem in all d≥3; source fixed-dimensional numerical findings and matched-asymptotic mean are credited, no claim of new classical half-space capacitance. Await independent mathematical review and source/current priority gate; no external publication or accepted erratum.
