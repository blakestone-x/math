# Sharp energy-constrained cooling on smooth simply connected planar domains

**Post-audit status (December 26, 2026):** Two independent mathematical/source cold checks PASSED: [planar-formal-audit.md](planar-formal-audit.md), [planar-geometry-audit.md](planar-geometry-audit.md). Frozen pre-status SHA-256 dd213a9f23de99a33ce857166e7641ed610572dc4dde536362855dd4422bfc50. Historical candidate wording describes the pre-audit state. Prior literature explicitly credited; research priority remains provisional. No external peer review or full Lean proof claim. See [priority review](priority-screen.md). 

Companion to exact frozen disk theorem (13742B) and full-source weak-solution chain addendum (4535B). Same PDE and research program; no separate named-problem count. Credit Marcotte–Doering–Thiffeault–Young arXiv1710.00646 Eq58 scaling prediction, Iyer–Van arXiv2101.10287 Theorem1.1/Prop1.2 sup-norm velocity lower, Tobasco arXiv2110.13291 Prop5.1 stated upper and §4 branching, and Braga–Fantuzzi arXiv2608.14334v2 Thms5.1–5.2 steady log²Pe/Pe² lower in disk/annulus. No geometry optimizer, exact coefficient, nonsimply connected case, time-varying or signed-source assertion. Mathematical candidate for independent cold review, priority provisional.

## Theorem
Let Ω be any bounded simply connected planar domain with smooth (C∞) Jordan boundary, and f∈C∞(closure Ω), f≥0, f not identically zero. For passive heat advection-diffusion
\[
T_t+u\cdot\nabla T=\Delta T+f,\quad T|_{\partial\Omega}=0,\quad \operatorname{div}u=0,\quad u\cdot\nu=0,
\]
the infimum of long-time mean squared gradient over divergence-free velocities with long-time mean squared speed at most Pe² is comparable to Pe^-1 for Pe≥1. Here both space means are normalized by |Ω|. Constants depend on Ω and f, not Pe. More precisely every source-class weak solution (T∈L²_loc H¹_0, T_t∈L²_loc H^-1, continuous L² initial trace) satisfies liminf mean squared gradient ≥c(Ω,f)/(1+Pe) if limsup mean squared speed ≤Pe². There exist smooth steady no-slip velocities of exact mean squared speed Pe² whose steady solution gradient energy is ≤C(Ω,f)/Pe. Transient arbitrary L² initial data do not change long-time value for steady velocity. No dynamical equation is imposed on u; not a hardware claim.

## 1. Weighted-source lower, all admissible time-dependent u
Energy equation, positivity, uniform L² temperature bound and removal of arbitrary initial data follow precisely as in frozen disk proof, replacing 1 by fixed f and using Poincaré on Ω. CLMS estimate (source Eq2.2) on smooth planar domain follows by div-free/curl-free theorem with zero extension of velocities and Dirichlet tests: a no-penetration solenoidal L² field extends by zero divergence-free, and ∇ of extended T remains a gradient. The CLMS Hardy–BMO pairing and two-dimensional Sobolev–BMO embedding yield ||u·∇T||H^-1 ≤C||u||₂||∇T||₂. Alternatively for simply connected Ω, conformal transfer to disk at a.e time preserves energy and the dual pairings with Piola velocity, as §3 below shows, so source disk estimate applies directly. Time derivative weak regularity and same time mollification then prove the chain rule with test φζ'(T).

Let E_t=A_t \overline{fT}; differs from A_t \overline{|∇T|²} by O(1/t). Here A_t is average from time 0 to t, and bar normalized Ω integral. Choose nonnegative φ∈C_c∞(Ω) with B=\overline{φ f}>0, which exists by smoothness and nontrivial nonnegative f. Same concave clipping ζ_a(T), bounded by 2a for T≥0 with derivative 1 below a and 0 beyond 2a, gives
\[
B-\|\phi\|_\infty E_t/a\le 2a\left[\overline{|\Delta\phi|}+(A_t\overline{|u|²})^{1/2}(\overline{|\nabla\phi|²})^{1/2}+2\|\phi\|_\infty/t\right].
\]
Indeed ζ'_a(T)f≥f1_{T≤a}, and weighted discarded source satisfies \overline{φ f1_{T>a}}≤||φ||∞\overline{fT}/a, using f≥0. The favorable chain diffusion defect is exactly as in disk. Set a=2||φ||∞ E_t/B, with E_t=0 excluded by taking a↓0 in the inequality. This gives the claimed lower bound with explicit positive constant. It is independent of geometry except φ and Poincaré; no lower claim for mixed-sign source.

## 2. Matching upper on disk with an arbitrary smooth source
We use the same dyadic parameters and smooth cutoffs χ_j from frozen disk construction: k_j=2^jK, l_j=k_j^-1, x_j=(1/2)2^-3j/2, r_j=1−x_j, J maximal l_J≤x_J, transition widths δ_j∼x_j including last layer δ_J=x_J∼K^-3. Bulk χ0=1 at r≤1/2, consecutive transition active χ_j²+χ_(j+1)²=1, |χ'_i|≤C/δ_j, modes zero elsewhere, last χ_J cuts to zero flat at boundary. In particular ∑δ_j/l_j=O(K), ∑l_j²/δ_j=O(K^-2), and all l_j≲δ_j.

Let g be any smooth nonnegative nonzero source on unit disk. Define
\[
F(r,\theta)=\frac1r\int_0^r \rho g(\rho,\theta)\,d\rho
=r\int_0^1 s g(rs\cos\theta,rs\sin\theta)\,ds.
\]
Then div(F e_r)=g, including distributionally at center since F=O(r). Also |F|≤Cr, |∂_rF|≤C, |∂_θF|≤Cr². These follow by differentiating the second formula, constants depending ||g||C¹. Higher derivatives needed for ordinary smoothness away from center follow from g smooth.

Use streamfunction and test
\[
\psi=2\sqrt2\, r^{1/2}F(r,\theta)\sum_{j=0}^J\chi_j\sqrt{l_j}\cos(k_j\theta),
\qquad
\eta=\frac{r^{1/2}}{\sqrt2}\sum_{j=0}^J\chi_j\sqrt{l_j}\sin(k_j\theta).
\]
For g=1 this is exactly frozen construction, since F=r/2. Let u=∇^⊥ψ. No slip follows from χ_J=χ'_J=0 at boundary. At center u=O(r^1/2), η=O(r^1/2) for fixed K, derivatives of u and η O(r^-1/2) thanks to smooth g and F bounds; both H¹ and η zero trace. Each transition norm integrand of |u|²+|∇η|² bounded by C_g(l_j^-1+l_j δ_j^-2) (bounded radii and derivatives of F). In bulk radial factors yield the same O(K) integral as before. Thus ||u||₂²+||∇η||₂²≤C_g K.

To control B=uη−F e_r, write L=∑χ_i², and set
\[
Q=2\sum_{i,h}\chi_i\chi_h\sqrt{l_h/l_i}\sin(k_i\theta)\sin(k_h\theta)-L.
\]
Only active indices included. Q has zero azimuthal mean for every r, since diagonals have average 1/2 and off-diagonals average 0. Every nonzero Fourier frequency on transition j is ≥k_j and all coefficients O(1), radial derivatives O(δ_j^-1). Define P=∂_θ^-1Q as its zero-mean periodic antiderivative; |P|≤Cl_j, |∂_rP|≤Cl_j/δ_j. Bulk gives |P|≤Cl0 and P_r=0. Directly differentiating ψ in θ gives
\[
B_r=F(L-1)+FQ-2F_\theta\sum_{i,h}\chi_i\chi_h\sqrt{l_i l_h}\cos(k_i\theta)\sin(k_h\theta).
\]
The last term is O(|F_θ|l_j). Let Φ=−r F P; since ∂θP=Q, (∇^⊥Φ)_r=FQ+F_θ P. Subtracting this divergence-free field, W=B−∇^⊥Φ has radial component
\[
W_r=F(L-1)+O(|F_\theta|l_j).
\]
The first term vanishes except last shell, yielding squared L² norm O(δ_J); second errors on every layer have squared norm ≤C_g l_j²δ_j and bulk ≤C_g l0².

Tangentially B_θ=u_θη. Differentiating ψ in r and multiplying η shows
\[
|B_θ|\le C l_j(|F|+r|F_r|+r|F|/\delta_j)
\]
and same bound for |∂_r(rFP)| from P estimates. In bulk omit δ_j term. Since F=O(r), F_r=O(1), these are bounded by C_g r l0 in bulk, and C_g l_j/δ_j on each transition (δ_j≤1). The correcting potential Φ is H¹ through center, since F=O(r) and its first derivatives obey bounds, hence Φ=O(r²), gradient O(r) with fixed K. Thus W is a legitimate L² vector field and div W=div B distributionally, including center. Summing proves
\[
\|u\cdot\nabla\eta-g\|_{H^{-1}}²
\le \|W\|₂²
\le C_g\left[l_0²+\sum_j l_j²/\delta_j+\delta_J\right]
\le C_g K^{-2}.
\]
All oscillatory radial terms are removed by explicit divergence-free correction; variable F contributes only first-derivative errors of the same order.

Smooth center by radial cutoff vanishing on r≤ρ, equal one on r≥2ρ, multiplying ψ and η. For fixed K, u_ρ→u in L², η_ρ→η in H¹ and u_ρη_ρ→uη in L²: in r≤2ρ both products O(r) for uncut and O(ρ) for cut, including derivative of cutoff because ψ=O(r^1.5). Consequently for sufficiently small ρ=ρ(K,g) the norm and residual upper bounds persist, with constants adjusted, and u_ρ,η_ρ smooth. The velocity is nonzero for nonzero nonnegative g: F>0 somewhere in disk interior, some χ active with trigonometric product not identically zero on an open set where F>0, hence ψ nonconstant (zero on boundary), and center smoothing preserves nonzero norm. All subsequent exact rescalings well-defined.

Steady comparison as frozen: set U=λu with λ=P/(\overline{|u|²})^1/2 for desired disk rms P. For h=η/λ and steady solution T_*, test difference against T_*−h to get
\[
\overline{|\nabla T_*|²}\le C_g(K^{-2}+K²/P²).
\]
With K∼P^1/2 this is ≤C_g/P for P≥1 (bounded P handled by coercivity and any nonzero smooth no-slip divergence-free test field). Thus full disk upper holds for every such g.

## 3. Conformal transport to arbitrary smooth simply connected Ω
Take orientation-preserving conformal diffeomorphism X:D→Ω. By the Riemann mapping theorem and smooth-boundary conformal regularity (Kellogg–Warschawski), X and inverse extend smoothly to the closed domains with nonzero derivative everywhere; for smooth Jordan boundary these statements hold at every finite regularity order needed here. Write J=det DX=|X'|²>0. Standard planar conformality gives DX^T DX=J I, and J,1/J bounded.

Transform arbitrary physical source f to smooth disk source g=J f∘X, nonnegative and nonzero. For a disk velocity v, send it to physical Piola velocity
\[
U(X(x))=\frac{DX(x)}{J(x)}v(x),\qquad T(X(x))=S(x).
\]
Then weak divergence-free property is preserved: for smooth φ, ∫_Ω U·∇φ=∫_D v·∇(φ∘X). If v is no-slip so is U; smoothness preserved. Kinetic norm is exactly invariant without area normalization, because |DXv|²=J|v|², hence
\[
\int_\Omega|U|²=\int_D |v|².
\]
Likewise ∫Ω|∇T|²=∫D|∇S|² by conformality. The steady weak PDE transforms exactly:
\[
\int_\Omega \nabla T\cdot\nabla\phi+\int_\Omega (U\cdot\nabla T)\phi
=\int_D\nabla S\cdot\nabla(\phi\circ X)+\int_D (v\cdot\nabla S)(\phi\circ X)
=\int_D g(\phi\circ X)=\int_\Omega f\phi .
\]
Thus disk solution for g gives physical solution for f, with no anisotropic diffusion or hidden source scaling. The same change of variables preserves the residual in Dirichlet H^-1 when distribution transformed with volume density, should one prefer the variational comparison directly.

To achieve physical mean squared speed Pe², choose disk rms P=(|Ω|/π)^1/2 Pe, because ∫D|v|²=πP². Dirichlet energy physical mean equals (π/|Ω|) times disk mean, so disk bound gives C(Ω,f)/Pe for sufficiently large Pe; finite remaining Pe≥1 covered by uniform energy bound at fixed geometry. The velocity is smooth steady no-slip, hence in physical source class. Only the steady equation is conformally transferred; the unsteady lower is directly physical as §1, so no false time-change invariance is invoked.

## 4. Scope and priority
This gives a sharp scale in the full smooth simply connected planar geometry family, with arbitrary fixed smooth nonnegative nonzero source; constants not uniform under degeneration or vanishing source. A source that changes sign can cancel net transport and the lower proof explicitly fails in that regime. Domains with holes need a different global upper construction; no claim. The theorem concerns only RMS velocity budget and squared gradient average; sup-temperature and enstrophy optimization are different. The previous disk target is the explicitly numbered source conjectural scaling direction; this companion is a mathematical generalization, not a separate source conjecture. Prior source programs and conformal/CLMS machinery credited; priority provisional. No external edits.