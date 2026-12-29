# Euclidean magnitude jumps even along C^1-convergent radial graphs of a sphere, in all ambient dimensions n≥3 (frozen companion, 2026-12-29)

## Statement and prior scope

In R^n with its ordinary Euclidean distance, for every n≥3 let A=S^{n−1}. There are smooth embedded hypersurfaces A_j each diffeomorphic to A, converging to A as radial graphs in C^1 and therefore in both Hausdorff and Lipschitz distance, and a constant c>0 such that
liminf Mag(A_j) ≥ Mag(A)+c.
All sets are contained in a fixed compact ball; thus the jump is finite, not divergence. Moreover for every 0≤β<n/2−1 with β<1 one may arrange C^{1,β} convergence, and more generally for any positive integer k<n/2, C^k convergence. For n≥5 choose k=2 to obtain convergence of smooth strictly convex hypersurfaces with positive principal curvatures. (The hypersurfaces are boundaries, not convex bodies as sets; this does not assert fixed/full-dimensional convex-body discontinuity.) No claim n=2 or optimal regularity threshold.

Meckes arXiv:1904.08923v2 Conjecture 10 and Magnitude 2019 problem list Q1 ask negative-type bi-Lipschitz continuity; general negative answer is already Pendyala arXiv:2610.13958v1 Thm5.7 even jointly Hausdorff/Lipschitz, but not a fixed Euclidean host. Pendyala Thm5.2 and 5.4–5.6 already give compact convex l1^3 Hausdorff jumps. Euclidean sphere/shell discontinuity was already Gimperlein–Goffeng 2019 and Willerton, explicitly credited by Meckes, but shells change topology/dimension (or number of components). New scope here is near-isometric same-sphere-topology radial smooth hypersurfaces in fixed Euclidean dimension, even positive-curvature boundary perturbations when n≥5. Willerton, *On the magnitude of spheres, surfaces and other homogeneous spaces*, Geom. Dedicata, prior uniform measure weighting, fully credited; we verify representer and derivative directly. Barceló–Carbery and Meckes Sobolev formulation credited. This is an extension of exact17560B companion (flat hyperplane disk and slabs n≥5). No first general disproof claim.

Own exact source/title checks same as preceding note. Direct indexed historical/rolling exact phrases Euclidean magnitude radial graphs, oscillatory graph, smooth manifold near-isometric, only source Pendyala, Meckes problem and unrelated results. Prior worker final WRS and detailed exact graph priority gate pending; no release until double HARD reviews.

## 1. Hilbert norm and potential on a sphere

Use the real RKHS H of the kernel exp(−|p−q|), with exact normalization
||f||_H² = (n!ω_n)^(-1)∫_{R^n}(1+|ζ|²)^s |fhat(ζ)|²dζ,   s=(n+1)/2,
unitary Fourier transform, ω_n volume unit n-ball. For compact nonempty Q⊂R^n, magnitude is min of this norm squared over continuous f=1 on Q. The unique minimizer u_Q is in the closed linear span of evaluation kernels K_p with p∈Q; feasible f obey
||f||_H²=Mag(Q)+||f−u_Q||_H².
These facts follow by finite Gram inversion and approximation by nested finite dense sets (section 1 of frozen companion17560B), or the classical magnitude variational theory.

Let σ be probability surface measure on A. Define
w(q)=∫_A exp(−|q−p|)dσ(p),       d_0=w(q_0)>0 for q_0∈A.
Rotational invariance makes d_0 independent of q_0. The map p↦K_p is continuous in H, since ||K_p−K_q||_H²=2(1−exp(−|p−q|)). Hence its Bochner integral w is in the closed span of K_p for p∈A (approximate by finite sums). Therefore u=w/d_0 is the unique minimum-norm feasible potential for A: u=1 on A and is orthogonal to every f−u with f=1 on A by its closed-span membership.

For a fixed unit vector θ, set U(r)=u(rθ), a radial function. For p≠θ, the derivative of exp(−|rθ−p|) at r=1 is
− exp(−|θ−p|)(1−θ·p)/|θ−p| = −(1/2)exp(−|θ−p|)|θ−p|.
The difference quotient is bounded in absolute value by 1 because the kernel as a function of radial r is 1-Lipschitz. Since σ has no atom at θ, dominated convergence gives the two-sided derivative
U'(1)=− (2d_0)^(-1)∫_A exp(−|θ−p|)|θ−p| dσ(p) =: −b_n <0.
No explicit evaluation of d_0 or b_n is needed. The same derivative is obtained for every direction by rotation. This strict derivative is the obstruction to near-isometric graph continuity.

## 2. Smooth local coordinates and bounded local Sobolev operations

Let m=n−1. Use a small open cube D centered at zero in R^m, with closure inside {|x|<1/2}, and a fixed t_0∈(0,1/4). Define
θ(x)=(x,sqrt(1−|x|²))∈A,       Φ(x,y)=(1+y)θ(x)
for (x,y)∈D×(−t_0,t_0). This is a smooth diffeomorphism onto its image, with inverse q↦(q'/|q|, |q|−1). On this patch and its closure both coordinate maps have bounded derivatives of every fixed order and the Jacobian bounded above and away from zero. They are bi-Lipschitz there: for Φ use bounded derivatives on the convex coordinate cylinder; for inverse use ||q|−|q'||≤|q−q'| and the Lipschitz estimate for q/|q| when radii≥1−t_0, giving a bound for all pairs.

Pick χ∈C_c^∞(D), 0≤χ≤1, with χ=1 on a nonempty smaller cube; pick a nonzero nonnegative ψ∈C_c^∞ of that smaller cube. Choose a fixed cutoff ρ∈C_c^∞(D×(−t_0,t_0)) identically one on a neighborhood of supp ψ × [−t_0/2,t_0/2]. For f∈H^s(R^n) define G_f(x,y)=ρ(x,y) f(Φ(x,y)) on the coordinate cylinder, extended by zero elsewhere. Then
||G_f||_{H^s(R^{m+1})} ≤ C ||f||_H.                    (1)
Here the constant is independent of f.

For completeness (1) is the standard localization/change-of-coordinates bound, and can also be proved directly in this setting. For integer s, the chain rule and Leibniz rule express derivatives up to s as finite sums of smooth bounded compactly supported coefficients times (D^r f)∘Φ, r≤s. Change of variables bounds their L² norms. For half-integer s=k+1/2, use equivalence of the Fourier H^s norm with L² derivative norms through order k and the Gagliardo fractional order 1/2 seminorms of derivatives of order k. This follows by Fourier/Plancherel and ∫ |e^{iζ·z}−1|²/|z|^{n+1} dz=const·|ζ|. Every chain-rule term is a compactly supported smooth coefficient a times (D^r f)∘Φ, r≤k, which has H^{1/2} bound on the cylinder: split its differences as a(p)[g(Φ(p))−g(Φ(q))]+[a(p)−a(q)]g(Φ(q)); the first numerator is controlled after bi-Lipschitz/Jacobian coordinate change by the global H^{1/2} seminorm of D^r f, the second by Lipschitz and boundedness of a, integrating min(C|p−q|²,C)/|p−q|^{n+1} in p, a finite constant times its L² norm. Cross terms outside the cylinder, after extension by zero, contribute bounded L² because supp a has positive distance from the boundary. The same L² derivative bounds apply. Approximate general H^s f by Schwartz, using completeness and pointwise continuity of H^s (s>n/2) to identify the extension. This handles all integer n (s integer or half-integer).

For h=G_f, the flat hyperplane trace operators T_0 h=h(·,0) and T_1 h=∂_y h(·,0) map continuously
H^s(R^{m+1})→H^{n/2}(R^m) and H^{n/2−1}(R^m)
respectively: with unitary Fourier transform, (T_r h)hat=(2π)^(-1/2)∫(iη)^r hhat(ξ,η)dη; Cauchy–Schwarz with weight (1+|ξ|²+η²)^s gives constant ∫η^{2r}(1+|ξ|²+η²)^(-s)dη = C_r(1+|ξ|²)^{r+1/2−s}; integrate after multiplication by reciprocal power. This holds for r=0,1 since n≥3. It uses no second-derivative trace.

Likewise Fubini gives ∫ ||h(x,·)||_{H^s(R)}²dx≤||h||_{H^s(R^{m+1})}². Choose 0<γ<min(1,s−3/2). One-dimensional Fourier embedding H^s→C^{1,γ}, proven by Cauchy–Schwarz with ∫ |η|^{2+2γ}(1+η²)^(-s)<∞, gives vertical Taylor formula for every measurable bounded displacement H(x), |H|≤ε:
h(x,H(x))=T_0h(x)+H(x) T_1h(x)+R_h(x), 
||R_h||_{L²_x}≤C ε^{1+γ}||h||_{H^s(R^{m+1})}.       (2)
As in preceding note, fiber continuous representatives agree a.e. x with the ambient continuous h for every y; their derivatives at zero agree with the trace operators by boundedness/density. Thus (2) does not require a variable-graph derivative trace theorem.

Define the bounded real linear functional on original H,
L(f)=∫ ψ(x) T_1 G_f(x)dx.
For the sphere minimum u, ρ=1 near the relevant points, u(Φ(x,y))=U(1+y), and U'(1)=−b_n implies the classical fiber derivative exists there. The trace/fiber equality proves L(u)=−b_n∫ψ<0. Thus D=||L||_{H*}² is finite positive. Whenever f=1 on A and L(f)=0, affine orthogonality and Cauchy–Schwarz imply
||f||_H²≥Mag(A)+c,       c=b_n²(∫ψ)²/D>0.           (3)

## 3. Construct the near-isometric smooth spheres

Choose any 1<a<n/2; let ε_j=j^(−a). Define φ_j on the sphere by φ_j(θ(x))=χ(x)cos(j x_1) in the patch, and φ_j=0 elsewhere. These functions are globally smooth because χ has compact support in D. Let
P_j(p)=(1+ε_j φ_j(p))p,          A_j=P_j(A).
For all sufficiently large j, radial factors are positive, so P_j is injective, with smooth inverse given by radial projection on A_j. Its differential on tangential vectors is nonsingular because tangential component is a positive scalar multiple of original tangential vector; thus A_j is an embedded smooth compact hypersurface diffeomorphic to sphere.

||φ_j||_∞≤1, ||∇_Aφ_j||_∞≤Cj for fixed patch, yielding global |φ_j(p)−φ_j(q)|≤Cj d_A(p,q)≤C'j|p−q| (great-circle distance ≤π/2 times chord). Therefore
|(P_j(p)−P_j(q))−(p−q)|≤ε_j(1+C'j)|p−q|,
so distortion between (1−o(1)) and (1+o(1)) and Lipschitz distance tends to zero. Hausdorff ambient ≤ε_j. The same patch derivative estimates give C^k norms of P_j−identity ≤C_k ε_j j^k for every integer k≥0, and C^{1,β} norms ≤C ε_j j^{1+β} using interpolation of sup and Lipschitz bounds on first derivatives: min(Cj,Cj²d)≤Cj^{1+β}d^β. Choose a>k or >1+β within a<n/2 for the stated convergence. For n≥5 one may choose a>2; then C² proximity to sphere yields positive principal curvature everywhere by continuous dependence of the first and second fundamental forms, uniformly on a finite atlas. To justify “strictly convex hypersurface” globally without relying only on terminology, the sphere-like radial domain can be written as a smooth globally strictly convex sublevel set: for radius r in a fixed annulus of the sphere define F_j(q)=|q|²/(1+ε_jφ_j(q/|q|))²; this converges C² to |q|² on the annulus. Extend via a fixed smooth radial cutoff equal one near r=1 and zero near 0 and outside an enclosing annulus, using |q|² outside; the resulting global F_j has Hessian ≥I for large j by uniform C² difference. Its unit sublevel boundary is exactly A_j, since outside the annulus where cutoff equals one the radial values stay uniformly away from 1 (perturbation uniform small), inside that annulus F_j=1 iff prescribed radius. So A_j bounds a smooth strictly convex compact body. No assertion of magnitude discontinuity for these full-dimensional bodies themselves.

## 4. Oscillation forces an extra normal constraint in every weak limit

Let f_j=u_{A_j}. They are uniformly bounded in H because all A_j lie in a fixed compact Euclidean ball admitting a single compactly supported smooth competitor. For any H-weak subsequential limit f, evaluation continuity and the bound ||K_{P_j(p)}−K_p||²≤2(1−e^{−ε_j}) give f(p)=1 for every p∈A. Thus f is sphere-feasible.

Write g_j=T_0 G_{f_j}, v_j=T_1 G_{f_j}. By (1) and trace estimates, g_j bounded in H^{n/2}, v_j bounded in H^{n/2−1}. On supp ψ (χ=1) for large j, the radial graph constraint and cutoff imply G_{f_j}(x, ε_j cos(j x_1))=1. Formula (2) gives there
1=g_j(x)+ε_j cos(jx_1) v_j(x)+R_j(x),
||R_j||_2≤C ε_j^{1+γ}.
Multiply by ψ(x)cos(jx_1), integrate and divide by ε_j. The left side tends to zero: ∫ψ cos(jx_1)=O_N(j^{-N}) by integration by parts, N arbitrary. The zeroth term tends to zero by oscillatory pairing estimate
||ψ cos(k j x_1)||_{H^{-b}}=O(j^{-b}) for b≥0 and fixed k≠0,
proved by Fourier transform shift and Schwartz tail as in preceding note; here b=n/2 and ε_j^{-1}j^{-n/2}=j^{a−n/2}→0. The remainder tends to zero by Cauchy–Schwarz O(ε_j^γ). The first-derivative term becomes ∫ψ cos²(jx_1) v_j = (1/2)L(f_j)+(1/2)∫ψ cos(2jx_1) v_j. The second summand tends to zero at rate O(j^{−(n/2−1)}) because n≥3. Hence L(f_j)→0 along the whole sequence and weak continuity gives L(f)=0.

Finally take a subsequence realizing liminf magnitudes and an H-weakly convergent further subsequence. Its limit f=1 on A and L(f)=0; (3) and weak lower semicontinuity yield
liminf_j Mag(A_j) ≥ ||f||_H² ≥ Mag(A)+c.
This proves the theorem. All dimensions/regularity conditions are explicit, all proofs deterministic, and no exhaustive search or numerical constant is needed.