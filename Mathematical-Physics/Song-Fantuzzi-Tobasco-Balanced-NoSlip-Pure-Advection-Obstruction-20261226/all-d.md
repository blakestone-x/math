# All-dimensional no-slip boundary obstruction for balanced passive heating

**Post-audit status (December 26, 2026):** Two independent mathematical/source cold checks PASSED: [all-d-geometry-audit.md](all-d-geometry-audit.md), [all-d-formal-audit.md](all-d-formal-audit.md). Frozen pre-status SHA-256 5ea39575849225e77ecfaeac2e2ad7d347717c7fcc29fe3fa4732af2cfcf8f7b. Historical candidate wording describes pre-audit state. Research priority provisional; no external acceptance or full Lean proof claim. See [priority review](priority-screen.md). 

Private candidate companion to the exact planar Hardy-shell result `Song-Fantuzzi-Tobasco-Balanced-SourceSink-Pure-Advection-NoSlip-Boundary-Obstruction-LogSquared-Enstrophy-Heat-Dissipation-Review-20261226.md` (10533B). This extension removes the two-dimensional streamfunction restriction via a local boundary-coordinate vector potential. Same source question, no additional named result count. Independent audit required.

## Theorem

Let d≥2 and Ω⊂R^d be a bounded smooth connected domain. Let f∈C(closure Ω), ∫Ω f=0 and f|∂Ω not identically zero. Then there is no distributional pure advection solution u·∇T=f with div u=0, u∈H¹₀(Ω;R^d), T∈H¹(Ω).

Moreover for insulated passive diffusion T_t+u·∇T=ΔT+f with no-slip solenoidal u∈L²_loc(H¹₀), consider energy-class solutions with T∈L²_loc(H¹), the compact-test weak equation, conserved spatial mean, and the usual L² energy inequality after removing that mean. Such an energy inequality yields uniform mean-free L² temperature and bounded time-averaged gradient energy by Poincaré and Young. This formulation explicitly assumes the energy inequality, rather than claiming it follows for every rough distributional solution in arbitrary dimension. If limsup A_t meanΩ|∇u|²≤Pe², then
liminf A_t meanΩ|∇T|²≥c(Ω,f)(log Pe)²/Pe²
for Pe sufficiently large. In particular the result holds for smooth steady solutions, and steady weak solutions with energy estimate. No general existence, no-slip removal, kinetic budget, matching upper, or Boussinesq dynamics theorem.

## 1. Local boundary potential from conservation of volume

Choose one boundary point with nonzero f. After replacing f,T by their negatives if needed, choose a smooth normal chart X(p,s), p∈Q⊂R^{d−1} a bounded local coordinate region, 0<s<b inward distance, and a smaller compact tangential patch, on whose collar f∘X≥c_f>0. Shrink the chart so X is a diffeomorphism with derivatives, inverse and positive Jacobian J bounded, J bounded away from zero. All norms in this proof can be measured with dp ds up to fixed constants.

Pull back velocity by the contravariant Piola coordinate transform
(b₁,...,b_{d−1},a)(p,s)=J(p,s) DX(p,s)^{-1} u(X(p,s)).
It belongs to H¹ in the chart and has zero traces at s=0, because u is no-slip. The Piola identity gives div_p b+∂_s a=0 weakly: indeed the physical weak pairing of u against gradients becomes that of these components against coordinate gradients with measure dp ds. Define the tangential vector potential
B(p,s)=∫₀^s b(p,r)dr.
In H¹ locally, ∂_s B=b. Integration of the divergence equation and the zero trace a(p,0)=0 gives
div_p B(p,s)=−a(p,s)
in distributions and hence a.e. For a rigorous trace interpretation, test against any compact smooth tangential p function; its scalar pairings with a,b are H¹ in s by slicing. Integrate the weak derivative relation from zero, use the zero trace and Fubini; then vary tangential tests. This proves the identity without differentiating a boundary trace.

The zero trace b(p,0)=0 gives for almost every p,
B(p,s)=∫₀^s(s−r)∂_r b(p,r)dr,
B(p,s)/s²=∫₀^1(1−v) ∂_s b(p,vs)dv.
Taking L²(Q×(0,b)) norms by Minkowski and change of variable yields
||B/s²||₂≤(4/3)||∂_s b||₂≤C(||u||₂+||∇u||₂)≤C'||∇u||₂.
Last step uses no-slip Poincaré on Ω. This is the exact second-order collar Hardy estimate, independent of dimension and topology. The antiderivative B replaces the planar streamfunction. Velocity derivatives in the last bound include fixed chart coefficients and their first derivatives, all bounded.

## 2. The cancellation for a thin-shell test

Write T for T∘X in chart. For any scalar φ compactly supported in the interior of the chart shell (including tangentially), let its physical version be φ∘X^{-1}, extended by zero. Distributional div(Tu) testing gives, up to sign,
∫ T u·∇φ dx =∫ T (a ∂_sφ+b·∇_pφ) dp ds.
Substitute a=−div_p B, b=∂_s B, then integrate once in p and s, respectively. The mixed derivatives of smooth φ cancel:
∫ T (a φ_s+b·∇_pφ)
=∫ B·∇_p(T φ_s) −∫ B·∂_s(T ∇_pφ)
=∫ B·(∇_p T φ_s−T_s∇_pφ).
All operations valid with T,B∈H¹ by weak product rule W¹,¹ and compact test supports; L²×L² products are integrable in any d. In particular no dimension-dependent Sobolev embedding or H² velocity is required.

Take nonnegative nonzero smooth χ compactly supported in the fixed tangential patch, ρ∈C_c^∞((1,2)) nonnegative nonzero, and disjoint widths δ_j=b₀4^-j, 2b₀<b. Set φ_j(p,s)=χ(p)ρ(s/δ_j), supported in S_j={p∈suppχ, δ_j<s<2δ_j}. Then
∫Ω fφ_j dx≥c δ_j, ||∇φ_j||∞≤C δ_j^-1, ||∇φ_j||₂≤C δ_j^-1/2.
The last norm scales with shell thickness only because tangential support is fixed; coordinate Jacobians harmless. From the cancellation,
|∫Ω T u·∇φ_j|≤C δ_j A_j D_j,
where A_j=||B/s²||_{L²(S_j,dpds)}, D_j=||∇_{p,s}T||_{L²(S_j,dpds)}. Pairwise disjoint shells yield
Σ A_j²≤C||∇u||²_{L²(Ω)}, Σ D_j²≤C||∇T||²_{L²(Ω)}.
These are precisely the two squared sums from the planar proof and give its full dimension-independent shell argument.

For pure advection, testing div(Tu)=f yields cδ_j≤Cδ_j A_jD_j for every j. The resulting nonvanishing product each shell is impossible by Cauchy–Schwarz of the above finite squared sums. This already proves nonsolvability, with no need to assign a classical value of u·∇T on the boundary.

## 3. Diffusive logarithmic estimate

For steady diffusion, let E=||∇T||₂² and P=||∇u||₂. Diffusion tested by φ_j is bounded by C√E δ_j^-1/2, giving
c≤C A_jD_j+C√E δ_j^-3/2.
For δ_j≥K E^(1/3), fixed sufficiently large K, the second term ≤c/2, so A_jD_j≥c'. Number of such shells ≥c''log(1/E) for E small. Sum over them, use squared sums, obtaining P√E≥c₁log(1/E). Then E≥Pe^-1 already exceeds desired order for large Pe; if E<Pe^-1 this inequality gives E≥c(log Pe)²/Pe². Area factors absorbed; E bounded away from zero automatic.

For time-dependent energy-class solutions, replace A_j,D_j by root-time-mean squares and P²,E by A_t||∇u||₂²,E_t=A_t||∇T||₂². Time average weak shell equation adds an endpoint O_j(1/t), using uniform L² mean-free temperature from assumed energy inequality; test against fixed φ_j. Take t_k→∞ with E_{t_k}→E and use velocity budget. If E>0 small, select the finitely many shells δ_j≥K E^(1/3), with K chosen margin so diffusion+endpoint errors ≤c/2 (after dividing by fixed δ_j) for all large k. Sum and take limit gives Pe√E≥c log(1/E). If E=0 one fixed shell contradicts finite velocity budget. Thus identical lower bound. No interchange of time limit with a diverging number of shells.

## Source and limitations

Song–Fantuzzi–Tobasco arXiv2208.04421 equation (1.5) and discussion following (6.2) ask general pure advection solvability, explicitly including arbitrary dimension and no-penetration. The audited planar precursor proves the obstruction only in the no-slip H¹ subclass with nonzero boundary source trace; this local Piola argument now extends that precise subclass to every dimension. It uses elementary boundary-coordinate divergence and Hardy estimates, not a general Jacobian solvability theorem, and does not refute the source's conditional theorem or its inverse kinetic-budget examples. No sharper dimension dependence or optimal correction claimed. Same source prior gate as planar note; classical Piola transformation credited, no first-priority guarantee. No external edits or physical validation.
