# Boundary improvement is genuine, but the spectral gap cannot replace nonlinear decay: Maas–Matthes QDD

Internally audited mathematical proof: two separate cold reconstructions passed (see audit reports). External priority and peer review remain unconfirmed.

## Source and scope

Jan Maas and Daniel Matthes, *Long-Time Behavior of a Finite Volume Discretization for a Fourth Order Diffusion Equation*, arXiv:1505.03178v2 (20 May 2015), Nonlinearity 29(7), 2016, DOI 10.1088/0951-7715/29/7/1992. Primary https://arxiv.org/html/1505.03178, §4.4.2 and Remark 9 discuss rates greater than the minimum potential curvature because the domain is bounded. They compare their observed discrete rates with the first nonzero Fokker–Planck eigenvalue and suggest improving the analytical estimates. Distinguish the weaker strict improvement from the stronger conjectural substitution of the spectral gap into all-time nonlinear estimates with prefactor one. The former is established below in the continuum for the intended gradient-flow boundary conditions and for every fixed finite grid of the source. The latter is false in both settings, even in dimension one for smooth uniformly strictly convex potentials. The same fixed continuum counterexample persists on all sufficiently fine grids. This does not challenge a linearized/asymptotic rate or the observed numerical trajectory. No assertion of optimal improved nonlinear constant or a mesh-uniform discrete improvement is made.

**Printed boundary sign.** The source's Eq. (1) reads u_t = -div(u grad[Δu/u+Δlog u])+div(u grad W), Eq. (4) defines W=|grad V|²-2ΔV, and Eq. (5) writes both ∂ν(u/π)=0 and ∂ν(Δu/u+Δlog u+W)=0, where π=e^-V/Z. At u=π, Δu/u+Δlog u=W. Thus the printed plus sign fails even for the alleged equilibrium if ∂νW≠0. Eq. (7), the stated gradient-flow formulation, instead gives the mass-conserving second condition ∂ν(Δu/u+Δlog u-W)=0, as also follows by differentiating the Fisher information. Our continuum positive result concerns this intended no-flux boundary condition, not the literal erroneous plus sign. For the continuum negative result we construct W constant, so both conditions coincide exactly and the printed sign is irrelevant. The discrete model is independently well-defined by the source's Eqs. (14),(47),(50) and Theorem 1.

## 1. Definitions and transfer

Write dμ=π dx, f=u/π, and L=Δ-grad V·grad with Neumann boundary conditions. In the finite case π_i are actual probability masses, L the reversible backward generator, and c_ij=π_i q_ij=π_j q_ji. In both settings use the μ pairing of functions and write the density as f. Define H=∫ f log f dμ and I=∫ f|grad log f|² dμ (continuum); equivalently I=−⟨Lf,log f⟩. In the discrete case I=∑_{i<j} c_ij Ψ(f_i,f_j), Ψ(x,y)=(x−y)(log x−log y). Probability normalization is ∫f dμ=1. J=−d I(e^{sL}f)/ds at zero.

The Onsager operator K_f in the μ pairing is defined by ⟨a,K_f b⟩=∫ f grad a·grad b dμ, or the undirected edge sum ∑ c_ij θ(f_i,f_j)(a_i−a_j)(b_i−b_j), where θ is the logarithmic mean. Thus FP is f_s=Lf=−K_f DH, and QDD is f_t=−K_f DI. Consequently −H'_FP=I, −I'_FP=J, −H'_QDD=⟨DH,K_f DI⟩=J, −I'_QDD=⟨DI,K_f DI⟩≥J²/I by Cauchy–Schwarz, with constant equilibria treated separately.

If J≥2κ I uniformly, FP exponential decay and integration to equilibrium give H≤I/(2κ). Hence FP H and I each decay at rate 2κ, while QDD H and I each decay at rate (2κ)², exactly in the prefactor-one convention of source (9),(11),(17). This transfer is the source's established CDI framework (Prop. 2 and §2.4), not a new principle. In continuum use positive sufficiently regular solutions with the stated variational boundary conditions; the FP estimates extend to regularized initial data by semigroup/entropy approximation. No unconditional assertion about weak QDD solution selection or existence is needed.

## 2. Explicit continuum strict gain in every rectangular dimension

Let Ω=∏[0,l_i], V smooth, Hess V≥λ Id, λ≥0. No separability is needed in this continuum claim. Put osc_i V=sup over transverse coordinates of the oscillation in coordinate i and
κ=λ+ min_i π_geom² exp(−osc_i V)/l_i²,
where π_geom denotes the number 3.14159..., not the equilibrium density. Then J≥2κ I.

Indeed the weighted Bochner identity for f>0, g=log f and ∂νf=0 gives
J=2∫ f [||Hess g||_F²+ Hess V(grad g,grad g)] dμ.
On every flat face, ∂νg=0 and tangential differentiation implies the tangential-normal Hessian entries vanish; thus ∂ν|grad g|²=0, the boundary term in the identity. Edges and corners are null in face integration. One can derive the formula by g_s=Lg+|grad g|² and the identity (1/2)L|grad g|²−grad g·grad Lg=||Hess g||²+Hess V(grad g,grad g), integrating by parts.

For each coordinate line put w=√f. Then w'=0 at its endpoints and
∫ f(g'')² dx=4∫(w''−w'^2/w)² dx
=4∫w''² dx+(4/3)∫w'^4/w² dx
≥(π_geom/l_i)²∫ f(g')² dx.
The middle identity integrates (w'^3/w)' with vanishing endpoint terms. The last inequality is Dirichlet Poincaré for w'. On each line compare its maximum and minimum values of the weight π, whose ratio is at most exp(osc_i V). Thus ∫π f(g'')²≥(π_geom/l_i)² exp(−osc_i V)∫π f(g')². Sum the diagonal Hessian entries, discard cross-square terms, and use the potential lower bound. This establishes κ>λ and the source's weaker boundary improvement quantitatively in every box, for the corrected mass-conserving condition. For V constant the additive value is exactly the first eigenvalue on a longest side, and the lower bound is attained infinitesimally at equilibrium by its first Neumann mode, so this method has the exact unconfined-box constant.

## 3. Every fixed finite grid has a strict CDI improvement

Here restrict to the separable potentials of the source's discretization. One dimension suffices by the already published CDI tensorization theorem (source §3.4, Theorem 2). A coordinate has N≥2 cells, h=1/N in the unit interval, potential cell averages V_i, and rates a_i=h^-2 exp(−(V_{i+1}−V_i)/2), b_{i+1}=h^-2 exp((V_{i+1}−V_i)/2), with a_N=b_1=0. Convexity gives V_{i+1}−2V_i+V_{i−1}≥λ h². Put t_h=1−exp(−λh²/2)>0 and λ^h=2 t_h h^-2 as in source Eq. (52). Define γ_i=a_i−a_{i+1}≥t_h a_i, η_i=b_{i+1}−b_i≥t_h b_{i+1}. The inequalities are strict at the terminal edge for γ and at the initial edge for η (since t_h<1). All γ_i,η_i are positive.

Let A_i=(f_i,f_{i+1}). The evolution of each pair couples common left and right shifts at rates b_i and a_{i+1}, respectively; the excess rates are a difference γ_i toward the right endpoint in the first coordinate and η_i toward the left endpoint in the second coordinate. This is a decomposition of the two componentwise FP equations, not an assumption about a stochastic coupling. Edge weights c_i=π_i a_i satisfy c_i a_{i+1}=c_{i+1} b_{i+1}. Differentiating I=∑c_i Ψ(A_i) and using this detailed balance gives the exact formula
J=∑_{i=1}^{N−2} c_i a_{i+1} (gradΨ(A_i)−gradΨ(A_{i+1}))·(A_i−A_{i+1})
 + ∑_{i=1}^{N−1} c_i[(γ_i+η_i) Ψ(x,y)+(γ_i/x+η_i/y)(x−y)²] at (x,y)=A_i.
The formula follows by differentiating Ψ in the two coalescence directions γ_i(y−x,0) and η_i(0,x−y), and collecting reversible shift terms. Ψ is convex: it is the perspective y φ(x/y), φ(r)=(r−1)log r, φ''(r)=1/r+1/r²>0. Thus the shift terms are nonnegative. For x≠y, the second coalescence expression divided by Ψ equals
(γ_i/x+η_i/y) θ(x,y) ≥ 2√(γ_iη_i) θ(x,y)/√(xy) ≥2√(γ_iη_i).
Here θ(x,y)/√(xy)=sinh(|log(x/y)|/2)/(|log(x/y)|/2)≥1, with equality only at x=y and growth to infinity as the ratio tends to zero or infinity. Along all edges γ_i+η_i+2√(γ_iη_i)≥4 t_h h^-2=2λ^h, since a_i b_{i+1}=h^-4. At both boundary edges this coefficient is strictly greater. We now show inf_{f>0, I>0} J/I>2λ^h, not just pointwise strict.

Suppose to the contrary a sequence has quotient tending to 2λ^h. Since N is fixed and all terms in the excess are nonnegative, any edge with a positive limiting share c_i Ψ(A_i)/I must have ratio r=f_i/f_{i+1}→1 by the strict θ/√xy bound. Boundary edges have zero limiting share. Pass to a subsequence and choose a dominant edge (share bounded away from zero). Along it r≠1, r→1, and Ψ(A_i)=f_{i+1} φ(r)~f_{i+1}(r−1)². If a neighboring edge B=(u,v) has ratio R=u/v, the shift term contains the nonnegative Bregman term D_Ψ(A_i,B)=f_{i+1}[φ(r)−φ(R)−φ'(R)(r−R)] by the perspective formula. Its ratio to Ψ(A_i) tends to zero since the shift coefficient is fixed positive and the chosen edge share is positive. For r near 1, the bracket cannot tend to zero unless R→1: it is uniformly positive away from 1 in compact R intervals by strict convexity and tends to infinity at R→0 or ∞ (directly from φ,φ'). In a neighborhood of 1 it is bounded below by a positive constant times (r−R)². Hence R−r=o(|r−1|), so φ(R)/φ(r)→1. The consecutive pairs share a coordinate and both ratios tend to one, so v/f_{i+1}→1. The neighboring edge therefore also has positive share. Iterate to a boundary edge, contradiction. If N=2 the single edge already has the strict boundary coefficient. Thus κ_h=(1/2) inf_{I>0} J/I strictly exceeds λ^h.

Tensorization as in the source gives the minimum of these coordinate κ_h for the product generator. Consequently Theorem 1's all-time decay bounds improve strictly for every fixed grid N≥2. The single-cell grid is trivial equilibrium. Source Eq. (64) already provides an improved lower bound in some potentials; the proof here is strict even when the local curvature criterion attains λ^h at interior edges. No claim of a uniform positive gap κ_h−λ^h in the limit h→0.

## 4. A universal cubic obstruction to spectral-gap substitution

Let a reversible generator L have bounded smooth first nonconstant eigenfunction g, Lg=−Λ g, ∫g dμ=0. For the continuum suppose boundary conditions permit the identities and derivative below. Write M_j=∫g^j dμ. If M_3≠0, choose ε of its sign, nonzero and sufficiently small so f=1+εg is positive. Then the four prefactor-one rate inequalities with κ=Λ all fail at this state.

Taylor expansion gives
H=(M_2/2)ε²−(M_3/6)ε³+O(ε⁴);
I=Λ ε∫ g log(1+εg)dμ=Λ M_2 ε²−(Λ M_3/2)ε³+O(ε⁴);
J=Λ ε I'(ε)=2Λ² M_2 ε²−(3Λ² M_3/2)ε³+O(ε⁴),
because the FP path sends ε to ε exp(−Λ s). In particular
I−2Λ H=−(Λ M_3/6)ε³+O(ε⁴)<0;
J−2Λ I=−(Λ² M_3/2)ε³+O(ε⁴)<0;
J−4Λ² H=−(5Λ² M_3/6)ε³+O(ε⁴)<0.
The first two violate instantaneous FP entropy and Fisher rates, the third QDD entropy rate.

For the QDD Fisher rate expand DI=2Λ ε g+ε² B+O(ε³) in the μ pairing, modulo additive constants. This follows from the quadratic term I=−⟨L(f−1),f−1⟩+... and differentiability; differentiating I(1+εg) gives ⟨B,g⟩=−3ΛM_3/2. Meanwhile K_1=−L, and ⟨g,K'_1[g]g⟩=Λ M_3/2. In continuum the latter is ∫g |grad g|²dμ=(1/2)⟨g²,−Lg⟩. In discrete it is the edge sum c_ij(g_i+g_j)(g_i−g_j)²/2 from θ'(1,1)[g_i,g_j]=(g_i+g_j)/2, the same Dirichlet identity. Therefore
⟨DI,K_f DI⟩=4Λ³M_2 ε² + ε³[4Λ⟨g,K_1 B⟩+4Λ²⟨g,K'_1[g]g⟩]+O(ε⁴)
=4Λ³M_2 ε²−4Λ³M_3 ε³+O(ε⁴).
Subtract 4Λ²I to obtain −2Λ³M_3 ε³+O(ε⁴)<0. The sign εM_3>0 makes every deficit strictly negative. For smooth solutions these instantaneous failures invalidate the corresponding all-time exponential estimates already at short times. The argument is local near equilibrium, not a large-data artifact. It does not refute the asymptotic exponent given by the linearized equation.

## 5. Exact source finite-volume counterexample

Use N=2, h=1/2, V(x)=x²+(2 log 2−1)x. It is smooth strictly convex with λ=2. Its two cell averages differ by log 2: the x² difference is 1/2, the x difference is 1/2. Thus π=(2/3,1/3), a_1=4/√2, b_2=4√2 and Λ=6√2. Take g=(1,−2), M_2=2, M_3=−2 and any negative ε of sufficiently small magnitude. The previous calculation is a fully analytic counterexample in the *actual* finite-volume model and all four rate bounds, without numerical estimates. Product copies give examples in every dimension with density depending on one coordinate. The source guarantees positive global discrete QDD flow; local smooth ODE existence also suffices.

## 6. Smooth continuum counterexample satisfying literally both boundary signs

First take the tilted potential V_c=cx on [0,1]. Its first nonconstant Neumann eigenfunction and eigenvalue are
g_c(x)=exp(cx/2)[cos(π_geom x)−c/(2π_geom) sin(π_geom x)], Λ_c=π_geom²+c²/4.
Indeed conjugate by exp(cx/2), reducing to the constant coefficient Laplacian with Robin endpoint conditions, or verify the ODE and one internal zero and use Sturm oscillation. Orthogonality to constants follows from selfadjointness. The third moment in π_c=e^-cx/Z_c has zero value at c=0 and derivative there
(1/2)∫_0^1 x cos³(π_geom x) dx −3/(2π_geom)∫_0^1 cos²(π_geom x) sin(π_geom x) dx
=−7/(9π_geom²)−1/π_geom²=−16/(9π_geom²).
The derivative of normalization contributes zero because M_3(0)=0. Fix small c>0 so M_3(c)<0.

Now set V''=δ exp(V), V(0)=0, V'(0)=c. For sufficiently small δ>0 the unique smooth ODE solution exists on the entire closed unit interval and tends to V_c in C² as δ↓0 by continuous dependence on the parameter about a bounded reference trajectory. Its minimum second derivative is strictly positive. Also W=V'^2−2V'' is exactly constant because V'''=V'' V'. The first eigenfunction retains negative cubic moment, by continuity of the first normalized simple Neumann eigenfunction in C⁰ (sign at left positive). To see continuity directly, the weighted Rayleigh quotient with subtracting the weighted mean gives convergence of the first eigenvalue by uniform weight convergence; normalized first eigenfunctions have uniformly bounded H¹ norm under the uniform positive density bounds. Subsequence compactness in C⁰, weak form convergence and simplicity identify the unique limit with the sign choice. All source assumptions therefore hold, including the printed and intended second boundary condition, now identical.

For f=1+εg, g'=0 at the endpoints; DI=−2 Lf/f+|f'|²/f² has derivative zero there since (Lf)'=−Λ εg'=0. Thus the initial data satisfy both boundary conditions. Local classical solution is also justified by the standard semilinear fourth-order formulation: in dimension one the f boundary conditions are f'=0 and (Lf)'=0 (because f>0 and the expression for DI). Define A=2L², positive selfadjoint with domain H⁴ and those two endpoint conditions. Then f_t=−Af+N(f), where
N(f)=π^-1 (π[2(Lf) f'/f+2 f'f''/f−2 f'^3/f²])'.
This is locally Lipschitz from positive H³ with f'=0 into L², by one-dimensional Sobolev multiplication, and the leading order is entirely in A. The graph norm of (1+A)^{3/4} is equivalent to H³ with f'=0 (standard interpolation of regular separated elliptic boundary conditions; alternatively use D((1−L)^{3/2})={f∈D(L): (1−L)f∈H¹} by the Neumann form domain). Analytic semigroup smoothing into this norm has integrable t^-3/4 singularity, giving local positive mild solution by contraction, continuous in H³. Smooth parabolic regularization for positive times and D(A) initial data gives the instantaneous L² derivative at zero: expand the mild formula using N(f(s))→N(f(0)) in L² and f(0)∈D(A). For the Fisher derivative, the H¹ difference is O(t^{3/4}) from semigroup smoothing of bounded L² N and the smooth initial D(A) datum. The Taylor remainder of I on positive H¹ data near f0 is O(||f−f0||_{H¹}²)=o(t), while the first variation pairs DI(f0) with the L² derivative. Thus all four strict inequalities from §4 apply to actual local positive QDD/FP solutions, not just inadmissible formal states. Tensor copies V(x)=∑V(x_i) retain W constant and a coordinate-dependent solution gives all dimensions.

## 7. Failure on arbitrarily fine actual grids of a fixed potential

Fix the strictly convex V from §6. For h=1/N, let Λ_h,g_h be the first nonconstant eigenpair of the source reversible path generator with μ_h mass normalization and sign at first cell positive. The corresponding quadratic energy is ∑_{i=1}^{N−1} h^-1 √(Π_i Π_{i+1})(g_{i+1}−g_i)^2 with Π_i=π_i/h, which converge uniformly to the density at cell centers by uniform continuity of V and the cell-average formula. Piecewise linear interpolation through the centers, constant on the half-cell endpoint segments, gives bounded H¹ norm for normalized g_h (energy controls derivative because the weights are uniformly bounded above and below, and the normalization controls L²). A sampled smooth continuum first eigenfunction minus its discrete mean gives limsup Λ_h≤Λ. Subsequence H¹-weak and C⁰-strong compactness, discrete norms/means converging via uniform convergence and Riemann sums, and lower semicontinuity of weighted derivative energy give liminf Λ_h≥Λ. The limit is the unique normalized continuum first eigenfunction up to sign. With sign chosen positive at left endpoint (nonzero by the Neumann ODE uniqueness), every subsequence tends to the same g. Hence M_{3,h}→M_3≠0 under identical L² normalization. For every sufficiently fine actual grid, the cubic obstruction applies to its own exact first eigenvalue. This removes any interpretation that the failure is merely a coarse discretization effect.

## 8. Literature/priority limits

Direct source arXiv HTML v2 primary and source paper title/section inspected. Source already proves CDI transfer and tensorization. Entropy Hessian and square-root integration are classical techniques: Matthes–Jüngel–Toscani, *Convex Sobolev inequalities derived from entropy dissipation*, ARMA 199 (2011), 563–596, DOI 10.1007/s00205-010-0331-9, author PDF https://mate.unipv.it/toscani/publi/ConvexSobolev.pdf; Jüngel–Toscani, *Exponential time decay of solutions to a nonlinear fourth-order parabolic equation* 2003 (Dirichlet/Neumann different boundary data), https://d-nb.info/1079909850/34 ; related discrete convexity criteria Caputo–Dai Pra–Posta arXiv:0712.2578, and source §3.3. The cubic obstruction is a simple consequence of entropy expansion; no claim to inventing the generic idea that log-Sobolev constants may differ from spectral gap. The two attached cold reconstructions independently check the four simultaneous source-rate failures, compatible smooth constant-W strictly convex continuum example, fine-grid persistence, and strict fixed-grid CDI proof. External priority remains provisional. Direct specialty checks: WRS fulltext exact 1505.03178 returned 0 matching pages in 0 PDFs; Diderot query Maas Matthes returned no papers; Luminary all-fields same query returned 0 entries. Conventional source-title, authors and spectral-gap conjecture searches found related methods but no exact same theorem. Current live repository exact arXiv search returned no match in this lane's precheck. This is provisional negative priority evidence, not historical priority.

No physical device or practical rate claim. No weak-flow regularity beyond what is explicitly used. No external contact.

## Follow-up: mesh-uniform result and exact formal counterexample

   [Mesh-uniform improved rate for every source grid and positive implicit step](Analysis/Maas-Matthes-QDD-Boundary-Improvement-and-Spectral-Gap-Obstruction-20261228/Mesh-Uniform-CDI.md), strict additive δ=e^(−3 osc(V)/2−λ/2)/2916, including fixed flat potentials and all spatial resolutions. Two cold audits; [32 Lean declarations prove the actual two-cell all-four spectral-gap counterexample](Analysis/Maas-Matthes-QDD-Boundary-Improvement-and-Spectral-Gap-Obstruction-20261228/TwoCell-Lean/README.md), separate independent replay. Full mesh-uniform proof remains prose.


## Exact Lean proof of the central nonlinear estimate

   [36 Lean declarations prove the entire actual finite positive-path Bregman coercivity inequality I₀/(1458N²)≤R](Analysis/Maas-Matthes-QDD-Boundary-Improvement-and-Spectral-Gap-Obstruction-20261228/MeshCoercivity-Lean/README.md), independently replayed; this is the load-bearing nonlinear step, not the weighted dynamics/transfer.


## Actual weighted one-dimensional finite-volume Lean theorem

   [38 additional Lean statements prove the actual normalized one-dimensional finite-volume weighted CDI and source rate](Analysis/Maas-Matthes-QDD-Boundary-Improvement-and-Spectral-Gap-Obstruction-20261228/WeightedCDI-Lean/README.md), including cell-average curvature, exact Bregman shift/coalescence and differential Fisher identity for every mesh. 74 combined declarations independently replayed; arbitrary-dimensional product and flow transfer remain prose.


## Arbitrary-dimensional actual product-grid CDI in Lean

   [Complete arbitrary-dimensional finite rectangular-grid CDI kernel verification](Analysis/Maas-Matthes-QDD-Boundary-Improvement-and-Spectral-Gap-Obstruction-20261228/ProductCDI-Lean/README.md): exact normalized product generator, physical cell averages and mesh-uniform coefficient, 34 new and 108 combined Lean declarations independently replayed. The positive Fokker–Planck/QDD trajectory and implicit Euler transfer remain prose in this packet.


## End-to-end finite-grid decay inequalities in Lean

   [Complete finite-grid improved FP/QDD and implicit Euler decay inequalities in Lean](Analysis/Maas-Matthes-QDD-Boundary-Improvement-and-Spectral-Gap-Obstruction-20261228/DecayCDI-Lean/README.md): 47 new, 155 combined declarations independently replayed, all six source inequalities with the actual mesh-independent improved rate. Explicit known source FP convergence/access and positive trajectory or implicit solution hypotheses remain; continuum PDE and existence not formalized.
