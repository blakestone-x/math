# Balanced internal heating: exact no-slip boundary obstruction to pure advection and a logarithmically stronger enstrophy lower bound

**Post-audit status (December 26, 2026):** Two independent mathematical/source cold checks PASSED: [formal-audit.md](formal-audit.md), [geometry-audit.md](geometry-audit.md). Frozen pre-status SHA-256 e69ef877162161ab28ba24b228fde9ded8cd6c834827b1dafd04e8d9ec56b2b8. Historical candidate wording describes pre-audit state. Research priority provisional; no external acceptance or full Lean proof claim. See [priority review](priority-screen.md). 

Private mathematical candidate, 26 Dec 2026. No claim of a matching upper, arbitrary velocity class obstruction, accepted source conjecture resolution, physical pumping performance, or experimental result.

## Source target and scope

Binglin Song, Giovanni Fantuzzi and Ian Tobasco, *Bounds on heat transfer by incompressible flows between balanced sources and sinks*, Physica D 444 (2023), 133591, DOI 10.1016/j.physd.2022.133591, arXiv:2208.04421, https://arxiv.org/pdf/2208.04421. Section 1 equation (1.5), PDF p.4, and conclusion equation (6.2), p.22, explicitly ask for solvability of the pure advection equation u₀·∇T₀=f, divergence-free and no penetration, linking it to asymptotic Pe^-2 energy law for steady source-sink problems. Their conditional variational theorem 4.1 uses regularity hypotheses on velocity Banach space X continuously embedded in L^d; their reference [42] credits the difficult general Hardy/Jacobian problem. Their Eq(6.1) already proves inverse squared kinetic-speed lower, and examples show sharpness for suitable source patterns. Those are credited. We give a systematic obstruction and log² improvement in the important specifically **no-slip enstrophy-constrained** subclass, not a counterexample to arbitrary L² no-penetration solvability. No matching upper or optimal logarithmic law claimed.

Live public repo exact ID 2208.04421 returned zero on direct code search. Conventional primary searches for exact source, balanced source-sink no-slip boundary logarithmic lower, and pure advection boundary obstruction yielded the original source and related passive heat literature, without matching result. Specialized direct aiXiv earlier returned HTTP403; no bypass. Priority provisional.

## Theorem

Let Ω⊂R² be a bounded smooth connected planar domain with smooth boundary, possibly multiple components. Let f∈C(closure Ω) satisfy ∫Ω f=0 and f|∂Ω not identically zero. With insulated boundary conditions, consider the following two claims.

1. There is no steady solution of u·∇T=f with u∈H¹₀(Ω;R²), div u=0, and T∈H¹(Ω), in distributions on Ω. In particular no finite-enstrophy no-slip realization of exact pure advection of such a balanced source.
2. For passive heat diffusion
T_t+u·∇T=ΔT+f, ∂νT=0 on ∂Ω,
assume no-slip solenoidal u∈L²_loc(H¹₀), a weak energy-class solution T∈L²_loc(H¹), time derivative in the dual sufficient for the usual L² energy chain (e.g. L²_loc(H¹*) with continuous L² trace), and
limsup_{t→∞} A_t meanΩ |∇u|² ≤ Pe²,
where A_t is time averaging. Then for a positive constant c=c(Ω,f), all sufficiently large Pe satisfy
liminf_{t→∞} A_t meanΩ |∇T|² ≥ c (log Pe)²/Pe².
The same lower holds in particular in the steady class. No dynamics imposed on u and no assertion for general rough distributional temperature solutions. The bound is genuinely stronger than the general lower c/(1+Pe²) coming from Poincaré and source inverse kinetic energy bound. The source trace assumption is indispensable to this argument: f can vanish in a wall neighborhood in the source's competitive examples.

Example unit disk f(x)=|x|²−1/2 is smooth balanced and strictly positive on its boundary. A sign-changing boundary trace also suffices, since the tests below may use a local angular or arc-length window. The source remains fixed independently of Pe.

## 1. Streamfunction and a second-order collar Hardy estimate

Choose a smooth boundary component Γ on which f is nonzero somewhere. By continuity, there is an arc and fixed inward collar of width b>0 where f has one sign and magnitude ≥c_f>0; replace f,T by −f,−T if needed. Smooth tubular coordinates (p,s) with p∈Γ, s=dist(x,Γ)∈(0,b) have a smooth Jacobian bounded above and below. Choose b smaller than distances to other components and the normal injectivity radius.

For any no-slip divergence-free H¹₀ field u, there is an H² streamfunction ψ with u=∇^⊥ψ on this collar, whose traces ψ=0 and ∂_sψ=0 on Γ. One way to see this without global topology assumptions is to zero extend u to R²; the extension is H¹, divergence-free, compactly supported. Rotating the field gives a curl-free vector field on simply connected R², hence a global local-H² potential ψ with gradient that rotated field; its tangential derivative on Γ vanishes (indeed all first derivative traces vanish), so ψ is constant along the connected Γ. Subtract that constant; gradient unchanged. Equivalently integrate normal/tangential relations directly in the collar. The Hessian norm of ψ equals the gradient norm of u. All statements hold at almost every time for the evolving velocity.

For almost every p, the normal-line restriction is H² with zero value and first derivative at s=0, so
ψ(p,s)=∫_0^s(s−r)∂_r²ψ(p,r)dr,
ψ(p,s)/s²=∫_0^1(1−v)∂_s²ψ(p,vs)dv.
Minkowski in L²(Γ×(0,b)), change variables vs, and the Jacobian comparability yield
||ψ/s²||_{L²(collar)} ≤ C ||∂_s²ψ||_{L²(collar)} ≤ C ||∇u||_{L²(Ω)}.
Indeed the one-dimensional integral of (1−v)v^-1/2 is 4/3; no artificial log or wall endpoint term. Normal curves are straight in Euclidean space, so ∂_s²ψ is a directional Hessian entry. This elementary second-order Hardy inequality is the key extra no-slip information beyond source kinetic-energy bound.

## 2. Disjoint dyadic shell tests

Take a smooth nonnegative arc cutoff χ supported where f≥c_f, not identically zero, and fixed smooth nonzero nonnegative bump ρ supported in (1,2). For δ_j=b₀ 4^-j (j=0,1,...), b₀ small fixed with 2b₀<b, define φ_j(p,s)=χ(p)ρ(s/δ_j) on the collar, zero elsewhere. The support S_j lies in δ_j<s<2δ_j; the supports are pairwise disjoint, compactly contained in Ω. Uniform geometry bounds yield
∫Ω f φ_j ≥ c δ_j,
||∇φ_j||∞≤C/δ_j, ||∇φ_j||₂≤C δ_j^-1/2.
Use unnormalized norms for the rest of the proof; fixed area factors may be absorbed afterward.

For distributional advection, integration by parts twice with compactly supported smooth φ_j gives
|∫Ω φ_j u·∇T|=|∫Ω ψ J(T,φ_j)|,
up to an irrelevant sign depending on the chosen orientation, where J is the planar Jacobian. This is legitimate for H² ψ,H¹ T by ordinary weak approximation, or directly as the distribution div(Tu), since div u=0. Therefore
|∫Ω φ_j u·∇T|
≤ (C/δ_j)||ψ||_{L²(S_j)} ||∇T||_{L²(S_j)}
≤ C δ_j a_j b_j,
where a_j=||ψ/s²||_{L²(S_j)} and b_j=||∇T||_{L²(S_j)}. Disjointness and the collar Hardy estimate imply
Σ_j a_j²≤C||∇u||₂², Σ_j b_j²≤||∇T||₂².
These also hold for the corresponding time-averaged squared quantities.

For a hypothetical pure steady solution, every test gives c δ_j≤C δ_j a_j b_j, or a_j b_j≥c/C. Summing over arbitrarily many disjoint shells contradicts Cauchy–Schwarz and the two finite squared sums. This proves exact nonsolvability in the asserted Sobolev class. It does not rely on a pointwise boundary equation or continuity of u,T at the wall.

## 3. Diffusion and a finite logarithmic number of shells

For any steady no-slip solution of the diffusion equation write E=||∇T||₂² and P=||∇u||₂. Testing by φ_j gives
c δ_j≤ C δ_j a_j b_j + C δ_j^-1/2 b_j,
hence
c ≤ C a_j b_j + C δ_j^-3/2 √E.
For all shells with δ_j≥K E^(1/3), choose fixed K sufficiently large so diffusion term ≤c/2. Each such shell then forces a_j b_j≥c'>0. When E is sufficiently small, the number J(E) of such shells is bounded below by c_0 log(1/E), because δ_j=b₀ 4^-j. Summing and using the squared sums yields
P√E ≥ c_1 log(1/E).
There cannot be E=0 for nonzero source, and for E bounded away from zero the ultimate lower below is automatic. To convert the implicit inequality for large Pe (P≤√|Ω| Pe), split into E≥Pe^-1, when E≥c(log Pe)²/Pe² holds eventually, and E<Pe^-1, when log(1/E)>log Pe and the implicit inequality gives E≥c(log Pe)²/Pe² directly. This proves steady claim with fixed geometry area normalization absorbed.

For unsteady energy-class solutions, subtract the conserved spatial mean of T (source balanced), which does not change equation or gradients. Energy estimate with Poincaré gives uniform L² temperature bound:
(1/2)d||T||₂²/dt+||∇T||₂²=∫fT≤(1/2)||∇T||₂²+C||f||₂².
Skew cancellation holds for H¹₀ velocity and H¹ temperature, by Sobolev embedding in 2D and smooth approximation (or CLMS). Thus E_t=A_t||∇T||₂² bounded. Test equation by fixed φ_j and average time:
cδ_j≤ Cδ_j a_{j,t} b_{j,t}+Cδ_j^-1/2√E_t+O_j(t^-1),
where a_{j,t}²=A_t||ψ/s²||²_{S_j}, b_{j,t}²=A_t||∇T||²_{S_j}. The endpoint error follows uniform L² temperature, and may depend on fixed shell. Again Σ a_{j,t}²≤C A_t||∇u||₂² and Σ b_{j,t}²≤E_t. Take t_k→∞ with E_{t_k}→E=liminf E_t and velocity budget limsup≤|Ω|Pe². If E>0 sufficiently small, select all finitely many shells with δ_j≥K E^(1/3), with K chosen a margin larger than needed, so after large k the diffusion and endpoint errors total at most cδ_j/2 for each shell. For each selected shell a_{j,t_k} b_{j,t_k}≥c'>0. Sum and use Cauchy–Schwarz, then k→∞ gives the same Pe√E≥c log(1/E). If E=0, even one fixed shell yields a contradiction by uniform velocity bound and E_{t_k}→0. This avoids interchanging a dynamically growing shell count with time; the count is fixed after choosing the limiting E. Area normalization at end changes only constants.

## 4. Interpretation and limitations

This is a boundary regularity obstruction complementary to the source's difficult global Jacobian solvability question. It requires the no-slip trace, not only impermeability; a tangential slip velocity does not generally yield the second-order Hardy estimate. The logarithmic lower is for gradient-speed budget (enstrophy), not the root mean squared kinetic Péclet number used in the disk flagship. It prohibits a pure no-slip advective limit and shows that simple inverse-squared enstrophy-energy law cannot be sharp for these source traces. It makes no claim that the log² correction is optimal, that heat source fibers are arbitrary, or that the Boussinesq momentum-constrained problem is solved. Standard Sobolev/Hardy/divergence machinery and primary source conditional theorem credited; not a new general Jacobian theorem.
