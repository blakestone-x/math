# Generalized vibrational pencils: all mesoscopic temperature scales and the exact linear heat-capacity crossover
Internally audited theorem, 28 December 2026. Two independent cold mathematical/source reviews passed; worldwide priority and external review remain provisional. Companion to Energy lane's independently audited microscopic same-realization hard-edge / activated theorem, not new hardware or pendulum claim. Source J. Feinberg and R. Riser, *Dynamics of Disordered Mechanical Systems with Large Connectivity, Free Probability Theory, and Quasi-Hermitian Random Matrices*, Ann. Phys. 435, 168456 (2021), arXiv:2106.01117v1, DOI 10.1016/j.aop.2021.168456. Direct latest https://arxiv.org/html/2106.01117 §II.2 lines166–192 model, line184 explicitly leaves finer spectral statistics open, §II.4 Eq(39),(43) and line321 low-energy inverse-square-root density, §IV lines414–444 thermal integral. Line437 incorrectly suggests exponential suppression after the thermodynamic ensemble average, despite the correct nonzero density of frequencies at zero. We prove exact linear law, including all simultaneously vanishing temperatures with diverging expected number of active modes. The sequential thermodynamic constant is a direct consequence of source's own density, not an independent new microscopic law.

Prior: Cacciapuoti–Maltsev–Schlein arXiv:1206.1730 hard-edge local Marchenko–Pastur law with log loss; Kafetzopoulos–Maltsev arXiv:2206.01971v2, https://arxiv.org/html/2206.01971 Theorem1 Eq1.13–1.14, optimal no-log spectral scale for complex square covariance, implies bare complex mesoscopic transform at every diverging scale. We explicitly credit these stronger local laws and give a short self-contained real/complex Gaussian argument for the particular imaginary-frequency positive transform needed below. No novelty claim of the general hard-edge local law. Correlated Wishart hard edge Hachem–Hardy–Najim, Wirtz–Guhr and the audited parent pointwise coupling/thermal functional already credited. The distinctive result is same-realization subspace counting transfer at every arbitrarily slowly diverging scale, with full random thermal LLN and every positive moment convergence under independently isotropic bounded-norm mass metrics. Direct conventional exact queries source title/ID, finite-size heat capacity / mesoscopic hard edge / generalized mass found known local laws and earlier source, no exact new transfer or thermal result. Parent direct specialty gate actual arXiv2106.01117, Feinberg Riser zero WRS full text 13,837 versions and 100,595 pages, zero Diderot 330 and Luminary 806; internal repo check before parent release. Two independent cold reviews passed and direct source/registry criteria were repeated; no first priority guarantee.

## 1. Statement
Let K_N=σ_K² G G*/N with G real standard iid Gaussian, or circular complex standard iid Gaussian with E|G_ij|²=1, σ_K>0. Let M_N positive definite and relative eigenbasis conditionally uniform Haar, as in prior parent theorem; independent isotropic M_N suffices. Assume μ_N=Tr(M_N)/N→μ∈(0,∞) in probability and ||M_N||=O_P(1). For all prescribed deterministic scales T_N↓0 with τ_N=N T_N→∞, and each fixed x>0,
\[
\frac{\#\{i:\omega_{N,i}\le x T_N\}}{N T_N}
 \xrightarrow{\mathbb P}\frac{2\sqrt{\mu}}{\pi\sigma_K}x,
\qquad
\omega_{N,i}=\sqrt{\lambda_i(M_N^{-1/2}K_NM_N^{-1/2})}.
\tag{1}
\]
The convergence of distribution functions is uniform on fixed compact x-intervals [0,A] in probability. It holds at arbitrary rates τ_N→∞ without logarithmic restrictions. No lower uniform ellipticity of M needed. If in addition sup_N E||M_N||^p<∞ for every p>0, the normalized total quantum harmonic heat capacity C_N(T)=Σ_i f(ω_i/T), f(u)=u² e^u/(e^u−1)², f(0)=1, satisfies
\[
\frac{C_N(T_N)}{N T_N}
 \longrightarrow \frac{2\pi\sqrt{\mu}}{3\sigma_K}
\tag{2}
\]
in probability and in every positive L^p. In fact each fixed compact [a,b]⊂(0,∞):
\[
\sup_{u\in[a,b]}\left|
\frac{C_N(uT_N)}{N T_N} - u\frac{2\pi\sqrt{\mu}}{3\sigma_K}
\right|\to0
\]
in every positive L^p. All assumptions hold for source M_N=m_0 I+σ_M² B B*/N with independent standard Gaussian B, m_0>0, σ_M≥0, and μ=m_0+σ_M². Combined with parent NT_N→0 sample-specific activation and NT_N→finite positive Bessel heat law, this covers all low-temperature prescribed sequences via subsequences. Here k_B=ℏ=1; physical capacity coefficient is (2π√μ/(3σ_K))(k_B²/ℏ) times T per degree of freedom.

## 2. Bare Gaussian mesoscopic count, elementary positive-resolvent proof
Let X=G/√N, s_i its singular values, H=[[0,X],[X*,0]]. For η→0,Nη→∞ deterministically set
\[
m=\frac1N\operatorname{Tr}\frac{\eta}{X^*X+\eta^2I}
=\frac1N\sum_i\frac{\eta}{s_i^2+\eta^2}.
\]
The same trace using XX* equals m. Remove row i from X, obtaining X^{(i)}; let R_i=η(X^{(i)*}X^{(i)}+η²I)^−1 and m_i=TrR_i/N. Rank-one addition of the deleted row and eigenvalue interlacing for positive matrices gives
\[
0\le m_i-m\le d,\qquad d=(N\eta)^{-1}\to0.
\]
For rigor the difference of traces of decreasing test η/(s+η²) is bounded by its entire endpoint range 0 to 1/η by interlacing/telescoping. Let q_i=x_i R_i x_i^*, with x_i row i of X. By Schur complement of H−iηI (row-i left vertex removed), its i-th diagonal resolvent equals i/(η+q_i), and upper block trace divided by iN is m. Thus
\[
m=\frac1N\sum_i(\eta+q_i)^{-1}.
\tag{3}
\]
Conditional on all other rows q_i=Σ_l w_{il} Z_l with w_{il}≥0, w_{il}≤d, Σ_l w_{il}=m_i, and independent Z_l=χ²_1 in real case or Exp(1) complex, by row Gaussian isotropy and spectral diagonalization of R_i/N. In both cases E(q_i|X^{(i)})=m_i and Var≤2dm_i. Consequently
\[
E\frac{|q_i-m_i|}{1+m_i}\le \sqrt{2d}.
\]
Averaging and Markov yields E_N=N^-1 Σ |q_i−m_i|/(1+m_i)=o_P(1). This is not a uniform all-rows event and needs no independence of the q_i. From m_i≤m+d,
\[
\bar q=N^{-1}\sum q_i\le m+d+ E_N(1+m+d).
\]
Jensen in (3) gives m≥1/(η+\bar q). On m<1/2, d,η,E_N sufficiently small deterministic constants, the right side exceeds 1, contradiction. In particular P(m≥1/2)→1.

For the upper/self-consistency direction we need inverse quadratic-form control, not merely variance. Given X^{(i)}, for t≥0 both real and complex cases satisfy
\[
E(e^{-tq_i}|X^{(i)})\le (1+2td)^{-m_i/(2d)}.
\tag{4}
\]
Real formula is exact product of (1+2tw)^−1/2, and concavity of log yields log(1+2tw)≥(w/d)log(1+2td); complex factors (1+tw)^−1 ≤(1+2tw)^−1/2. By positive Laplace integral, for m_i>4d,
\[
E(q_i^{-2}|X^{(i)})\le
\int_0^\infty t(1+2td)^{-m_i/(2d)}dt
=\frac1{(m_i-2d)(m_i-4d)}.
\]
For m_i≥1/2 and small d, conditional Cauchy–Schwarz now gives
\[
E\left[\left|\frac1{\eta+q_i}-\frac1{\eta+m_i}\right|\mid X^{(i)}\right]
\le \frac{\sqrt{2dm_i}}{m_i}
     \big(E[q_i^{-2}|X^{(i)}]\big)^{1/2}
\le C\sqrt d.
\]
Apply this with conditional-measurable indicator 1_{m_i≥1/2} and average, Markov; on the high probability event m≥1/2 all indicators equal one. Since m_i∈[m,m+d], inverse denominators differ by ≤4d there. Equation (3) proves
\[
m=(\eta+m)^{-1}+o_P(1).
\]
Together with m≥1/2 whp, this implies tightness (right side ≤2+o_P) and m→1 since the unique positive solution at η=0 is 1. This proof works independently at each prescribed η. No logarithmic bound on Nη is used.

Let ν_N=(Nη)^−1 Σ δ_{s_i/η} on [0,∞) and weighted finite measures ξ_N=(1+x²)^−1 ν_N on the compactification [0,∞]. Their total masses equal m→1. For each c>0,
\[
\int \frac{1+x^2}{c^2+x^2}\,d\xi_N
 =\frac{m(c\eta)}{c}\to\frac1c.
\]
Candidate ξ has density 2/[π(1+x²)] and no atom at ∞; elementary integral yields exactly 1/c. These tests plus constant determine finite measures: using t=1/(1+x²)∈[0,1], they give 1/[1+(c²−1)t]. Expanding near c=1, equality of the analytic transforms gives all moments of t; polynomials dense in C([0,1]). For convergence in probability, extract arbitrary subsequence, then further subsequence with almost sure countably many rational c>0 and mass limits by diagonal selection. Compactness gives cluster measures, identity for rational c extends by continuity all c, uniqueness as above. Thus ξ_N⇒ξ weakly in probability. On compact [0,x] multiply by 1+t² (here t is the original nonnegative singular-value coordinate), use absence of atom at x. Hence
\[
\frac{\#\{i:s_i\le x\eta\}}{N\eta}\to\frac{2x}{\pi}
\tag{5}
\]
in probability for every x≥0. Zero is automatic Gaussian invertibility. This is a special Gaussian consequence of stronger prior local MP results (and a direct self-contained proof also in real case), not an assertion of all-point resolvent law or microscopic universality.

## 3. Transfer via growing but o(N) isotropic coordinate compression
Write K eigenbasis D=diag κ_i increasing and A=D^-1/2 M D^-1/2. Its descending eigenvalues are 1/ω_i². From (5), with η=T_N,
\[
(NT_N)^{-1}\#\{i:\sqrt{\kappa_i}\le y T_N\}\to 2y/(\pi \sigma_K)
\tag{6}
\]
every fixed y>0.

Let P be projection onto first r_N=⌈L N T_N⌉ coordinates, fixed L>0, eventually r_N<N and r_N/N→0. Conditional on mass/stiffness spectra, P M P restricted to its range obeys
\[
\|P M P-\mu_N I_r\|\to0 \text{ in probability}.
\tag{7}
\]
Proof for general relative Haar and ||M|| tight: fix bound B on mass norm and deterministic ε>0; each fixed unit vector v in this r-dimensional coordinate space maps under the relative Haar unitary to uniform sphere vector. Represent it by standard real/complex Gaussian divided by its norm. Each quadratic form differs from normalized trace by ≤ε with failure ≤C_B,ε exp(−c_B,ε N) uniformly over spectra bounded by B. Indeed the numerator centered sum Σ m_i(Z_i−1) has mgf log ≤C_B t²N for |t|≤c/B by independent normal-square/exponential mgfs, and denominator ΣZ_i/N similarly concentrates; apply Chernoff and use m_i≤B. A fixed 1/4-net of real sphere dimension r (2r complex) has ≤9^(2r) vectors. Symmetric/Hermitian quadratic norm bound ≤2 net maximum, so union gives vanishing failure since r=o(N). Then B arbitrarily large by tightness. This checks conditional spectral dependence, no independence beyond relative Haar. Equation (7) and μ_N→μ>0 imply P M P between (μ−δ)I and (μ+δ)I with probability tending one for each δ>0.

In block decomposition P⊕P⊥, positivity gives |u*A12 v|≤√[(u*A11u)(v*A22v)], via Cauchy–Schwarz for A's square root. For any ε>0,
\[
 A\le (1+\epsilon)A_{11}\oplus(1+\epsilon^{-1})A_{22},
\]
and A11=D_low^-1/2 M11 D_low^-1/2 is bracketed by (μ±δ) D_low^-1 on (7). Also A22≤||M|| κ_{r+1}^-1 I. Fix threshold x>0, choose ε,δ>0 with δ<μ and mass bound B with failure limsup arbitrarily small. Choose L>2y/(πσ_K) where y>x sqrt[(1+ε^-1)B] and also y>x sqrt[(1+ε)(μ+δ)], y>x sqrt(μ−δ). Equation (6) implies κ_{r+1}>y²T_N² with probability tending one since count below y T_N <r whp. Thus upper block A22 after factor cannot contribute eigenvalues ≥(x T_N)^−2. By minmax for A compared to block upper, and interlacing of A11 as principal compression, we obtain on this event
\[
\#\{\sqrt{\kappa_i}\le x T_N\sqrt{\mu-\delta}\}
\le \#\{\omega_i\le x T_N\}
\le \#\{\sqrt{\kappa_i}\le x T_N\sqrt{(1+\epsilon)(\mu+\delta)}\}.
\]
No clipping by r because all these bare thresholds <y T_N have count <r. Let N→∞ using (6); B chosen for arbitrary error probability and L then fixed; ε,δ↓0 yields (1). Finite x=0 count zero. Monotonicity and deterministic continuous limit give compact-uniform count convergence via finite mesh. This argument does not require concentration of the complete mass matrix toward a scalar, which is false for source Wishart mass.

## 4. Thermal UI and tails at all growing scales
We repeat the parent minor estimate to show why infinite first inverse moment causes no problem. For any fixed p≥1, any integer r>2p+2, N>r, the principal (N−r)-square minor of K is rectangular Gaussian Wishart. Interlace κ_i≥κ'_{i−r} for i>r; inverse diagonal of rectangular G'G'^* is reciprocal squared row distance to span remaining rows, hence inverse χ²_{r+1} or inverse Gamma(r+1,1). Gamma integration gives L^p norm O_p(r^-1), summing diagonals by triangle inequality after K scale σ_K²/N:
\[
\left\|N^{-2}\sum_{i>r}\kappa_i^{-1}\right\|_{L^p}
\le C_{p,\sigma_K}/r.
\tag{8}
\]
This is uniform for r growing with N. If N≤r tail is zero. For source and general theorem's every-moment bounded ||M||, Hölder applies even if mass and stiffness spectra dependent. Loewner A≤||M||D^-1 implies ordered ω_i^-2≤||M|| κ_i^-1 exactly.

Let τ=N T_N→∞ and r=⌈τ⌉; 0≤f≤1 and H_0=sup_{x>0} x² f(x)<∞. Therefore
\[
0\le C_N(T_N)/\tau
\le r/\tau + (H_0 T_N^2/\tau)\,\|M\|\sum_{i>r}\kappa_i^{-1}.
\tag{9}
\]
By (8), Hölder with 2p (r eventually large), T_N² N²/τ=τ, the right side has uniform L^p bound for every p≥1. For high scaled frequencies x>A, put h_A=sup_{x>A} x² f(x)→0, g_A=sup_{x>A} f(x)→0. Split first r terms and rest to obtain
\[
\left\|\tau^{-1}\sum_{\omega_i/T_N>A} f(\omega_i/T_N)\right\|_{L^p}
\le (r/\tau)g_A + C_p(\tau/r)h_A\to 0 \quad(A\to\infty)
\]
uniformly for all sufficiently large N (constant independent A). All low-frequency tiny inverse eigenvalues have been confined to bounded-by-r head; no illegal square inverse moment assumed. By (1), compactly supported continuous tests including x=0 integrate to limiting density 2√μ/(πσ_K), using finite mesh and count tightness. Then truncate f and let A→∞. Integral
\[
\int_0^\infty f(x)dx
=\sum_{j\ge1}j\int_0^\infty x^2 e^{-jx}dx
=2\sum_{j\ge1}j^{-2}=\pi^2/3.
\]
This gives (2) in probability. Uniform higher L^p bounds in (9) give every positive moment convergence and L^p convergence to deterministic constant. For u in fixed compact [a,b], apply pointwise result to u T_N and scale by u; f(ω/(uT_N)) increasing in u (f(x)=(x/(2sinh(x/2)))² decreasing in x>0). Thus monotonicity and continuous linear limit give uniform convergence in probability over [a,b] via finite mesh, and supremum UI from C_N(bT_N)/τ yields every positive L^p. Under merely tight ||M|| the same tail proof by Markov on events ||M||≤B gives in-probability heat law without moments.

## 5. Source-specific thermodynamic correction and exact constant
The source itself has correct macroscopic density. In rescaled variables ζ=(σ_M/σ_K)² z, parameter m=m_0/σ_M², cubic (39) reads
\[
(\zeta+\zeta^2)\Gamma^3-[(2+m)\zeta+m\zeta^2]\Gamma^2
 +(1+m+2m\zeta)\Gamma-m=0.
\]
For positive small real ζ=x, put v=√x Γ. Multiplying by √x yields
\[
(1+x)v^3-[(2+m)+mx]\sqrt{x}v^2
 +(1+m+2mx)v-m\sqrt{x}=0.
\]
At x=0 the three simple roots are 0,±i√(1+m); the physical positive-imaginary solution from source Eq43 approaches +i√(1+m) by continuity/implicit function. Therefore density of λ=ω² has leading coefficient √(m_0+σ_M²)/(πσ_K√λ); density of ω per mode has right limit 2√μ/(πσ_K). For σ_M=0 source reduces exactly to scaled MP, same coefficient. The continuum frequency density g is bounded: near zero finite limit above, compact support, analytic interior, vanishes at upper edge by source Eq43/line321. Hence dominated convergence in its thermal formula gives c_V(T)=∫f(ω/T)g(ω)dω~T g(0) π²/3. In physical units c_V(T)~(2π√μ/(3σ_K))(k_B²/ℏ)T. This literal correction of exponential claim is prior-derived from source's own macroscopic formula; exponential behavior only true for fixed finite sample with nonzero least mode, and ensemble average at finite N may also be nonactivated due random arbitrarily small frequencies. Statement (2) strengthens the sequential continuum result for every joint mesoscopic scale. No claim of critical PD-style law, true mechanical material validation, or finite-N ensemble low-temperature precise exponent beyond the current parent/sample law.
