# Exact Bergman reachable space for the Hermite heat equation and all entire stationary potentials

**Verification update, 26 December 2026:** two separate independent internal mathematical audits of this exact proof passed. Original frozen source SHA256 `fd73f49511e74e1e8c9044d0b4ff76b52cf5e7328e27382123aaa546c1cc2030`; editorial status/credit update only, theorem/proof unchanged. External acceptance and priority provisional.
26 Dec 2026. Two independent cold mathematical reviews passed. Primary Andreas Hartmann and Marcu-Antone Orsoni, Reachable space of the Hermite heat equation with boundary control, SIAM J Control Optim 60(6) (2022), DOI10.1137/21M1451634, arXiv2109.00243 https://arxiv.org/pdf/2109.00243. Direct source pp2–4: both-boundary L² controls, state X=W^{-1,2}=H^{-1}; Theorem1 reachable range included in square Bergman space; Theorem2 reaches enlarged-square Bergman functions, immediately preceded by explicit inability to prove exact equality. The symmetric interval case also has only such inclusions. We prove exact equality for both, and indeed every finite interval with any stationary entire potential (real on real for physical interpretation, arbitrary complex permitted mathematically). Core method applies a classical spatial Volterra transmutation after shifting the coordinate midpoint; new proof combines its precise operator properties on the complex diamond and H^{-1} endpoint states with L² trajectory/control traces. No novelty claimed for the classical transmutation identity itself.

Prior: Hartmann–Orsoni, Separation of singularities for the Bergman space and application to control theory, J Math Pures Appl 150 (2021)181–201 DOI10.1016/j.matpur.2021.04.009, arXiv2104.05268, establishes exact ordinary heat reachable=A²(square), used as prior without reproof. Classical Delsarte/Levitan transmutations credited, modern explicit kernel see Kravchenko–Torba, Transmutations for Darboux transformed operators with applications, J Phys A45 (2012)075201 DOI10.1088/1751-8113/45/7/075201, arXiv1111.4449; Construction of transmutation operators and hyperbolic pseudoanalytic functions arXiv1208.6166 (exact Goursat h=0). Also Kravchenko–Otero–Torba, Analytic approximation of solutions of parabolic partial differential equations with variable coefficients, Adv Math Phys2017 2947275 DOI10.1155/2017/2947275 https://onlinelibrary.wiley.com/doi/10.1155/2017/2947275 explicitly applies same transmutation to reaction–diffusion equation, establishes complete transmuted heat-polynomial families and numerical initial-boundary solutions (uniform approximation), but not exact L² control reachable Bergman equality. Current conventional direct exact paper/author, Hermite reachable equality and transmutation/Bergman/controllability searches retrieved these primary results, not matching exact potential general theorem. Source-ID GitHub blakestone-x/math search 2109.00243 zero. Indexed specialist exact-ID/transmutation searches no hit; direct specialist archives not asserted exhaustively checked. Priority provisional, no external review or first theorem claim for cited ingredients.

## 1. Statement and space convention

Let R>0, I=(-R,R) and D={z∈C: |Re z|+|Im z|<R}. Let q be entire, possibly complex. Fix duration τ>0. Denote by `Reach_q(τ)` the set of final states from zero initial data for the equation
 w_t−w_{xx}+q(x)w=0 on I,
 w(t,−R)=u_−(t), w(t,R)=u_+(t),
 u_±∈L²(0,τ),
in X=H^{-1}(I)=(H¹_0(I))^*. For q=0 use `Reach_0`. Identify holomorphic functions by restriction on the real open interval as distributions; this is the same space convention used by source (no assertion every reachable profile is an L² function on the real interval including its endpoints). Let A²(D) be the holomorphic Bergman space with planar-area L² norm.

**Theorem.** For every such q and τ,
                Reach_q(τ)= A²(D)|_I .                      (1)
In particular, for an arbitrary finite interval (a,b) and original entire potential Q(x), shift by c=(a+b)/2, set R=(b−a)/2 and q(x)=Q(x+c). Then reachable states are exactly Bergman functions on the open square whose real diagonal is (a,b). The Hermite case Q=x², including source (0,π) and symmetric interval, is fully covered. For real q, real-valued restrictions can be achieved by real controls (take real part of complex solution). No restrictions on entire potential growth at infinity are necessary because all estimates use finite compact disks and intervals. This is exact finite-time boundary control reachability, not just approximation/density.

We prove an operator `T` giving `Reach_q=T Reach_0` in X, and an automorphism of A²(D) by the same local integral formula; then invoke known ordinary heat theorem. We do not infer reachability merely from dense smooth profiles; the control-norm trace argument is essential.

## 2. Entire transmutation kernel and intertwining identity

Construct K(x,s), entire in both complex variables, solving
 K_{xx}−K_{ss}=q(x)K,
 K(x,x)=½∫₀ˣ q(r)dr,   K(x,−x)=0.                       (2)
Explicitly write ξ=(x+s)/2, η=(x−s)/2, K(x,s)=H(ξ,η). Then H_{ξη}=q(ξ+η)H, boundary H(ξ,0)=g(ξ)=½∫₀^ξ q, H(0,η)=0. The integral equation is
 H(ξ,η)=g(ξ)+∫₀^ξ∫₀^η q(u+v)H(u,v)dv du.
Starting with g, iterate its integral operator and sum. On each polydisk |ξ|,|η|≤r, coefficient q(u+v) uniformly bounded by M_r (|u+v|≤2r), g bounded, nth iterated integral absolute ≤||g||∞ M_r^n |ξη|^n/(n!)² by nested straight integrals. Uniform local convergence gives entire H, derivatives by holomorphic convergence, and equation/boundary values by integration. This also proves uniqueness in class by iteration. This is the standard Goursat kernel from classical transmutation, with entire extension demonstrated here.

For smooth real functions or holomorphic f define V,T by oriented integral
 (Vf)(x)=∫_{−x}^x K(x,s)f(s)ds,  T=I+V.                 (3)
For x<0 the orientation is reversed; for complex x in diamond take straight line segment from −x to x, staying inside D.
For f∈C²(I closure), direct differentiation gives
 (Vf)''−V(f'') =
 2(K_x+K_s)(x,x) f(x)+2(K_x−K_s)(x,−x) f(−x)
 +∫_{−x}^x (K_{xx}−K_{ss})(x,s) f(s) ds.
One obtains this by differentiating variable-endpoint integrals and integrating twice by parts in s; f'(±x) endpoint terms cancel. By (2) the first coefficient is q(x), the second zero, and integrand q(x)K f. Consequently
              (∂²−q) T f = T ∂² f.                     (4)
This identity uses differential expressions, not their fixed homogeneous Dirichlet operator domains. In fact T does not preserve zero boundary functions; its change of boundary data is precisely used below. T commutes with time differentiation for smooth time-dependent f.

## 3. Volterra inverse and action on three spaces

Write M=max |K(x,s)| for |x|,|s|≤R, finite because entire. For x along real interval or z in D, put F_z(t)=|f(tz)|+|f(−tz)|, 0≤t≤1. For each integer m≥1, iterating the oriented integrals gives
 |V^m f(z)| ≤ (2^{m−1} M^m |z|^m/(m−1)!) ∫₀¹(1−t)^{m−1} F_z(t)dt.       (5)
To prove induction start m1 by parametrization s=±tz. For next,
 |V^{m+1}f(z)| ≤ M|z|∫₀¹(|V^m f(rz)|+|V^m f(−rz)|)dr.
Insert (5); both use same F_z(rt). Substitute y=rt, giving integral factor r^{m−1}(1−y/r)^{m−1}=(r−y)^{m−1}; integrate r from y to1 to obtain (1−y)^m/m. This proves (5). Bound also valid a.e. for L² real f by integral approximation, and uniformly on continuous functions.

### Bergman A²(D)
For λ∈[1/2,1], by change of variables λD⊂D, ||f(λ·)||_{A²(D)}≤λ^{-1}||f||≤2||f||. For λ∈[0,1/2], λD lies in compact (1/2) closure D; the holomorphic disk submean bound gives sup on that compact≤C_R||f||, hence ||f(λ·)||_{A²(D)}≤C'_R||f|| uniformly. Same for minus λ since D symmetric. Thus ∫₀¹||F_z(t)||_{L²(D,dA(z))}dt≤C||f||. Formula (3) holomorphic on D by analytic parametrization z∫_{−1}^1 K(z,rz)f(rz)dr and local differentiation under integral. Minkowski and (5) imply
 ||V^m||_{A²→A²} ≤ C (2MR)^m/(m−1)!.
Therefore inverse series T^{-1}=∑_{m≥0}(-V)^m converges absolutely in operator norm, and multiplying partial sums by I+V gives identity in the limit. T is a bounded automorphism of Bergman space. No unjustified raw dilation integral at t=0: the submean compact estimate handles it.

### Real L²(I) and continuous/smooth functions
Here ||f(t·)||_{L²(I)}≤t^{-1/2}||f|| for t>0; its integral on [0,1] finite. Minkowski in (5) gives same factorial norm bound. Thus T invertible bounded on L². On C(I closure) the uniform norm likewise, and inverse series valid. Furthermore V sends C^k to C^{k+1} via endpoint differentiation in (3) (smooth K), so T^{-1} maps C∞ to C∞ by bootstrapping f=g−Vf starting continuous. For smooth g=T f, (4) gives T^{-1}(∂²−q)g=∂² T^{-1}g. Time differentiation commutes also with inverse via bounded continuous operator and smooth parameter dependence.

### Negative state space X=H^{-1}(I)
The apparent distributional integral in (3) is interpreted by dual extension. The L² adjoint V^* acts on φ∈L²(I) as
 (V^*φ)(s)=∫_{|s|}^R overline{K(x,s)}φ(x)dx
             −∫_{−R}^{−|s|} overline{K(x,s)}φ(x)dx.        (6)
This follows Fubini, reversing orientation for negative x. Both terms vanish at |s|=R, continuous in s. Each term has weak derivative bounded in L² norm by C||φ||₂: away from 0 use Leibniz derivative of the moving endpoint (bounded K times φ(±|s|) and sign), plus integral of bounded K_s against φ; continuity at 0 precludes a distributional point jump. This can first be checked for smooth φ and extended by L² density. Thus V^*:L²→H¹_0 bounded. By duality V:X→L² bounded, agrees with original on L². In particular V:X→X bounded. For m≥1, apply one V from X to L² then m−1 V's on L² and embedding to X; factorial bound above proves inverse series converges in X as well. T and T^{-1} are bounded automorphisms of X, consistent on L².

Local consistency matters if terminal Bergman function is not L² on I: for φ compactly supported in I, V^*φ is supported in |s|≤r<R, since (6) only integrates |x|≥|s|. Its H¹_0 pairing with an X state that equals a holomorphic function on compact subinterval is therefore equal to the ordinary local integral (smooth compactly supported approximants through H¹_0 density inside the subinterval justify this). Consequently the real restriction of the holomorphic T f agrees with the X-extension T wherever f's restriction represents an X element. Likewise if g=Tf represents X and f holomorphic, one can use local Volterra invertibility on each (-r,r) (same proof) to identify inverse; in the proof of reachability we only require T forward consistency. No endpoint boundary value of a singular terminal Bergman function is assumed.

## 4. L² boundary inputs and spacetime state estimates

We provide estimates explicitly to make the trajectory transmutation legitimate for all source controls, not just smooth approximants.

For ordinary heat with zero initial state and Dirichlet L² inputs at ±R, let A0=−∂² with homogeneous Dirichlet BC. Eigenfunctions e_n normalized sines, eigenvalues λ_n=(nπ/(2R))². For smooth boundary inputs vanishing near time0, integration by parts gives nth coefficient derivative
 w_n'=−λ_n w_n + e_n'(−R) u_−(t)−e_n'(R)u_+(t).
The derivative coefficients magnitudes ≤C_R n. Thus input kernel B(t):C²→L²(I) has norm ≤ C(∑ n² e^{-2c n²t})^{1/2}≤C_T(1+t^{-3/4}) for 0<t≤τ, by integral comparison (for finite τ). Its norm into X is ≤C(∑ e^{-2c n²t})^{1/2}≤C_T(1+t^{-1/4}); X norm equivalent to weighting squared coefficients by (1+λ_n)^{-1} from Dirichlet H¹_0 norm. Hence B∈L¹((0,τ); operators into L²), and B∈L²((0,τ); operators into X). Young convolution gives
 ||w||_{L²_t L²_x}≤C||u||_{L²_t C²}.
 Cauchy–Schwarz convolution gives ||w||_{C_t X}≤C||u||, first for smooth and then by uniform convergence in X as controls approximate. This defines the unique ordinary mild/transposition state with these inputs (also follows standard source well-posedness). 

For bounded smooth q, subtract the ordinary boundary-driven solution and solve
 w(t)=w_0(t)−∫₀ᵗ S_0(t−s) q w(s)ds,
where S0 is homogeneous Dirichlet semigroup and w0 here denotes ordinary trajectory with same boundary inputs and zero initial, not initial state. The Volterra operator on L²_t L²_x has iterates bounded by (||q||∞ τ)^m/m! by semigroup contraction and Young (kernel t^{m−1}/(m−1)!). Thus inverse by convergent Neumann series, gives ||w||_{L²_tL²_x}≤C_{q,τ}||u||. The integral convolution term is continuous in L² (in fact C_t L²) for this L² forcing, by Cauchy–Schwarz/strong semigroup continuity and approximation, hence continuous in X with bound. Thus ||w||_{C_t X}≤C||u|| as well. It is the unique mild/transposition solution with bounded potential and source input, by standard Duhamel/weak uniqueness (same Volterra estimate on differences). These estimates prove that smooth controls compactly supported in (0,τ), dense in L², give trajectory convergence in both spaces. For smooth controls, classical PDE regularity on closed spatial interval away initial corner (initial zero, inputs vanish near0) allows differentiation, (4), and ordinary boundary traces. We need no uniform derivative norm of approximate controls.

## 5. Exact transformation of controlled trajectories and their final states

Let ordinary heat trajectory z solve from zero initial under u∈L²(C²). Approximate by smooth compactly time-supported u_j→u. Smooth heat trajectories z_j→z in L²_t L²_x and C_t X by §4. By (4) the smooth w_j=T z_j solve perturbed PDE from zero with boundary controls
 v_{j,±}(t)=u_{j,±}(t)+(V z_j(t))(±R).
For x=±R, V evaluation in (3) is a fixed full-interval integral with bounded continuous kernel (orientation accounted), so |(V z)(±R)|≤C_R M||z||₂ by Cauchy–Schwarz. Thus v_j→v in L² controls, with v defined by same ordinary integral for a.e. t (spacetime L² trajectory). Perturbed w_j converge to the actual controlled state w for v by §4. On the other hand T bounded on X gives w_j→T z in C_t X. Hence w=T z exactly, and Reach_q contains T Reach_0 at duration τ. We obtained an actual L² control, not merely a limit of attainable final states without controlled inputs.

Conversely take arbitrary perturbed trajectory w under v, approximate controls similarly by smooth. The smooth inverse z_j=T^{-1}w_j solves ordinary heat by inverse differential identity and zero initial. Its boundary control is
 u_{j,±}=v_{j,±}−(V T^{-1} w_j)(±R),
because T^{-1}=I−V T^{-1}. Since T^{-1} bounded on L² and endpoint evaluation after V bounded on L², these controls converge in L² as w_j→w in spacetime. Boundedness T^{-1} on X gives z_j→T^{-1}w in C_t X, identified as actual ordinary heat state by §4. Thus Reach_q⊂T Reach_0. This reverse step does not require a formula for the inverse kernel or standalone boundary traces of nonsmooth final states.

Combining gives
                         Reach_q(τ)= T Reach_0(τ)             (7)
as exact subsets of X. The argument also works for any fixed initial f∈X whenever using the standard homogeneous evolution in X (or reduce by heat null controllability and transform), but (7) from zero already proves source reachable-space claim.

Finally known Hartmann–Orsoni 2021 ordinary heat theorem identifies Reach_0(τ)=restrictions of A²(D) for every τ>0 (scale/translate general finite interval). For each f∈A²(D), its restriction is such an X state, hence T f restriction equals transformed state by local consistency §3. Since holomorphic T is an automorphism of A²(D), their transformed set is again exactly all A²(D) restrictions. Equation (7) proves (1). Entire potential is used for holomorphic kernel control, not a claim every merely smooth potential has this same analytic reachable space.

## Scope and significance
Exact source open inclusion closed for both Hermite intervals, stronger arbitrary stationary entire potential on any finite one-dimensional interval. Uses prior exact ordinary heat Bergman theorem and classical transmutation; new argument is complex-area automorphism plus actual L² boundary/spacetime mapping on negative state space. No first-priority claim on transmutation or completeness of heat polynomials; credit prior above. No assertions constrained/positive controls, multidimensional domains, time-dependent potentials, quantitative optimal control cost, experimental thermal devices, or formal verification. Two independent internal mathematical reviews have passed. 
