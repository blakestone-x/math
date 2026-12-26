# Order one, not one half: uniform-state error for optimal periodic impulse control

**Review status:** Independent internal mathematical audits passed; original frozen source SHA256 `58d0c71b9ed4a2ab96be0701ac7c69178b97a8d2e40f0058162e8ce4b5fef6e8`. No external review or settled priority.

Independent internal mathematical audits passed; no human peer review or first-priority claim.

## 1. Primary source and scope

Trélat, Wang, Zhang, *Impulse and sampled-data optimal control of heat equations, and error estimates*, SIAM J Control Optim 54 (2016) 2787–2819, DOI10.1137/15M1040670, arXiv:1509.05932, Remark 4 (preprint p6) conjectures that the uniform L²-space state error of their exact impulse optimal control approximation is O(h^{1/2}) on proper control subsets and that exponent 1/2 in the full-domain case is sharp. Theorem2 gives dimension-dependent smaller exponents in proper domains. §1.4 asks extension to general analytic-semigroup evolution and bounded control operators. Primary preprint and author-hosted final https://www.ljll.fr/trelat/fichiers/TrelatWangZhang_SICON2016.pdf available.

We establish the stronger sharp order O(h) for exactly their impulse convention, even for arbitrary bounded control operator on Hilbert spaces and any exponentially stable analytic semigroup. It both proves the proper-domain proposed bound and disproves half-order sharpness in uniform state norm. The L²-time control error still has sharp O(sqrt h) because their absent impulse at the first interval is a genuine convention-specific discontinuity. We distinguish state error from source Lemmas2/5 arbitrary-forcing approximation (their sharpness claim there not disputed). General analytic semigroup assertion is in this explicit stable setting, not arbitrary generator with periodic resonance or unbounded controls.

## 2. Setup and periodic operators

Let H,U be Hilbert spaces, S(t)=exp(-tL) a strongly continuous analytic semigroup with ||S(t)||≤M exp(-ωt), ω>0. Let B:U→H bounded. Fix T>0, n≥2, h=T/n. Let t_i=ih, i=0,...,n, I_i=[t_i,t_{i+1}), i=0,...,n−1. All functions extended periodically. Source cost J(y,u)=1/2(||y−d||²_{L²_tH}+||u||²_{L²_tU}), d∈L²_tH, and differential equation y'+Ly=Bu with y(0)=y(T).

Define R_A f(t)=∫_0^∞ S(s) f(t−s) ds, periodic mild solution, and R u=R_A Bu. Convolution with integrable semigroup kernel yields bounded L²→L², and splitting past into T-length intervals with exponential decay also gives R_A:L¹ per period→L∞ and R:L²→L∞. In particular continuous representative for L² input, by approximation with continuous periodic data and uniform operator bound. The adjoint R_A^* f(t)=∫_0^∞ S(s)^* f(t+s)ds. Both satisfy periodic maximal regularity
    ||R_A f||_{H¹_tH}+||L R_A f||_{L²_tH}≤C||f||_2,
and analogous adjoint form. Here is a direct proof avoiding additional general theorem assumptions. Complexify real spaces if necessary. In Fourier frequency ν=2πk/T, R_A multiplier (L+iν)^-1 by Laplace integral (also at ν=0 by stability). Analytic semigroup sectorial resolvent gives sup_ν ||ν(L+iν)^-1||<∞ and stability gives sup_ν||(L+iν)^-1||<∞ (integral bound M/ω). Parseval gives H¹ and L multiplier bound since L(L+iν)^-1=I−iν(L+iν)^-1. Closedness of L and Fourier truncation justify domain-valued convergence. Same for adjoint and time reversal. Consequently R^* f=B^* R_A^* f maps L² into H¹_tU.

Let E_h be step controls on all n cells, E_h^0 those zero on I_0. Let P_h and P_h^0 be orthogonal average projections onto them. For v∈E_h, define full periodic impulse state
    D_h v(t)=h Σ_{j∈Z:jh≤t} S(t−jh) B v_j,
where v_j repeats modulo n. Right-limit convention; modifying countable jump times does not affect essential sup. Restrict D_h to E_h^0 for source impulse scheme: h v_i is impulse at t_i for i=1,...,n−1, none at0. Thus y_h(0)=y_h(T) with no jump there, matching source Eqs1.6–1.8, reconstructed control v_i=u_{i,n}/h. Series converges and uniformly
    ||D_h v||_∞≤C||v||_{L¹_tU}≤C√T||v||_2
by grouping into past periods and bounding hΣ||v_i|| in each. Adjoints satisfy for f∈L²_tH
    (D_h^* f)_i=B^* R_A^* f(t_i)
in E_h, and zero i=0 for restricted operator. Indeed integrate over t per period, exchange absolutely convergent past translations, and collect each impulse's forward propagation for all future times. Thus at all retained cells,
    ||(D_h^*−R^*)f||_{L²(retained)}≤h||(R^*f)'||_2≤Ch||f||_2,
by fundamental theorem and Cauchy-Schwarz on each cell. In particular
    ||D_h^* f−P_h R^* f||_2≤Ch||f||_2
for full scheme; same with P_h^0 for restricted.

Continuous unique minimizer u satisfies (I+R^*R)u=R^*d, y=Ru. Coercivity and strict convexity give ||u||_2+||y−d||_2≤2||d||_2 by comparing zero control. The equation u=R^*(d−Ru) yields ||u||_{H¹}≤C||d||_2; hence ||u||_∞+Var_per(u)≤C||d||_2. Here variation ≤∫_0^T||u'|| and u periodic continuous. Discrete minimizer v∈E_h^0 likewise uniquely solves (I+D_h^*D_h)v=D_h^*d. This is identical to source periodic impulse optimization because for any finite impulse array unique periodic mild state follows from invertibility of I−S(T), and its exact objective is ||D_h v−d||²+||v||² (source cost h^-1 sum actual jump²). Mild states on each subinterval have usual energy regularity for Dirichlet Laplacian, thus match source admissible class.

## 3. Central sharp analytic quadrature lemma

For u∈H¹_per(0,T;U), with v=P_h u or P_h^0 u, prove
    ||D_h v−Ru||_{L∞_tH}≤C h ||u||_{H¹}.          (A)
This is a direct Abel summation and second derivative estimate, not a pointwise spatial regularity argument. For any periodic step v with supremum M_v and periodic discrete total variation V_v=Σ_{i modulo n}||v_i−v_{i−1}||, compare D_h v to Rv at t=t_j+a, 0≤a<h. Current partial cell gives impulse h S(a)Bv_j minus ∫_0^a S(s)Bv_j ds, norm≤2Mh||B||M_v. Older full cells length h, k=0,1,..., correspond age ranges [a+kh,a+(k+1)h], value v_{j−1−k}. Put S_k=S(a+kh). Their differences are
    E_k=[h S_{k+1}−∫_{a+kh}^{a+(k+1)h} S(s)ds]Bv_{j−1−k}
       =(h/2)(S_{k+1}−S_k)Bv_{j−1−k}+T_k Bv_{j−1−k},
where T_k=h(S_k+S_{k+1})/2−∫S is trapezoid error. For k=0 its norm≤2Mh. For k≥1, analytic semigroup gives ||S''(s)||≤C/s² uniformly s>0: near0 standard analytic bound, large s split S(s/2) and L² S(s/2) (here L² denotes square of generator) and stability. The norm trapezoid error ≤C h³/(kh)²=Ch/k², by integrating two derivatives with scalar Green kernel, or Taylor twice. Thus absolute sum of T_k contributions ≤Ch||B||M_v.

For main term, Abel summation for finite K shows
    Σ_{k=0}^K (S_{k+1}−S_k)Bv_{j−1−k}
       = S_{K+1}Bv_{j−1−K}−S_0Bv_{j−1}
         +Σ_{k=1}^K S_k B(v_{j−k}−v_{j−1−k}).
First term vanishes K→∞. Weighted total variation sum ≤C V_v: partition k into n-length blocks; each block has total successive differences V_v and ||S_k||≤M e^{-ω kh}, geometric sum over periods bounded by M/(1−e^{-ωT}). Thus main norm ≤Ch||B||(M_v+V_v). This proves sharp uniform quadrature bound
    ||D_h v−Rv||∞≤Ch(M_v+V_v).                    (B)

For v=P_h u, M_v≤||u||∞, and periodic sum of differences is bounded by ∫||u'||: write v_i−v_{i−1}=h^-1∫_0^h [u(t_i+s)−u(t_{i−1}+s)]ds, insert derivative, sum for fixed s gives one full period. For v=P_h^0u, first value set to zero, variation increases by at most 2||u||∞. Finally ||v−u||_1≤h Var(u)+h||u||∞ using cell mean integral inequality and missing first cell, if any. R:L¹→L∞ gives (A). All constants uniform h, no assumption B preserves generator or form domain.

## 4. Optimal-state error and retained-control error

Write w=P_h^0 u and e=v−w in E_h^0. Since continuous u=R^*(d−Ru), subtract equations:
    (I+D_h^*D_h)e
      =D_h^*(d−D_hw)−w
      =(D_h^*−P_h^0 R^*)(d−Ru)+D_h^*(Ru−D_hw).
The first term has norm ≤Ch||d−Ru||₂ by adjoint sampling estimate. The second ≤C||Ru−D_hw||₂≤Ch||d||₂ from (A) and uniform D_h bound. The inverse of I+D_h^*D_h has norm at most1. Hence
    ||v−P_h^0 u||₂≤Ch||d||₂.
In particular retained cells give ||v−u||_{L²([h,T])}≤Ch||d||₂. Missing first interval yields full ||v−u||₂≤C√h||d||₂ (sharp generally), but stronger ||v−u||₁≤Ch||d||₂ by Cauchy-Schwarz on e and approximation w. Uniform state follows
    ||D_h v−Ru||∞≤||D_h e||∞+||D_h w−Ru||∞≤Ch||d||₂.      (C)
This is the exact source Remark4 bound improved from h^(1/2) to h. In all L^p_tH the rate is h as a consequence. 
Optimal values differ O(h)||d||²: state costs differ ≤ (||y−d||₂+||y_h−d||₂)||state diff||₂/2=O(h)||d||². Control norms² differ by comparing v to w, O(h)||d||², and ||u||²−||w||²=||u−w||²≤O(h)||d||² because projection and missing first cell. This improves source Theorem1 value bound. If one also permits impulse at0 on periodic circle, use E_h, P_h instead and all the same arguments prove order h for control L², state uniform, and values. Continuous terminal constraint under that convention includes jump at identification point; this is a separately specified alternative, not source scheme.

## 5. Sharpness in the original full-domain heat problem

Let B=I, L positive Dirichlet Laplacian, choose normalized real eigenfunction φ with eigenvalue λ>0, take d(t)=φ constant. Continuous optimum by Fourier/eigenmode decoupling has u(t)=cφ, c=λ/(1+λ²)>0, state λ^-1 cφ. The retained discrete control satisfies ||v−cφ||_{L²([h,T])}≤Ch√T from theorem, so for all sufficiently small h there is some retained i with ||v_i||≥c/2 (otherwise squared integral ≥(T−h)c²/4). At t_i the state jump equals h v_i, so essential supremum of difference from continuous y is at least h||v_i||/2≥ch/4. One-sided limits imply this lower bound for essential sup, not merely isolated boundary values. This shows sharp O(h) in exactly the full-domain source setting, refuting half-order sharpness. On missing first cell v=0, control difference is exactly c√h in L² norm there, so half-order control rate sharp. If desired the state lower argument extends any fixed d with nonzero optimal control and B u not identically zero: retained convergence implies some actual Bv_i norm bounded away from zero. No such stronger claim needed for source conjecture.

## 6. Sample-and-hold and generality

For completeness, with w∈E_h minimizing same continuous R objective (source SOCP), normal equation is (I+P_h R^*R)|_{E_h} w=P_hR^*d. Compare to P_hu: residual P_hR^*R(u−P_hu)=O(h)||d||₂, so ||w−u||₂≤Ch||d||₂. Periodic maximal regularity gives O(h) state in H¹_tH and L²_tD(L); trace norm H^{1/2} via usual interpolation under self-adjoint positive generator recovers source H¹_0 spatial. Objective gap is actually O(h²)||d||² by exact quadratic expansion around continuous minimizer and test P_hu. No arbitrary nonstable analytic generator, semilinear or unbounded B claim. For Neumann zero eigenvalue, periodic equation not uniquely solvable without mean constraint; our stable theorem does not silently cover that resonance, but shifted/strictly positive Neumann realizations, coercive Robin/elliptic and stable Stokes do fall under it. Source general §1.4 also mentions hyperbolic and fixed-terminal, not addressed here.

## 7. Prior and checks

Direct source exact repo search 1509.05932 returned zero before deriving. Conventional title/author “Remark4 sharp convergence state”, “periodic impulse optimal control state order” and indexed WRS/aiXiv/TrueTuring ID search yielded original paper and adjacent finite-element impulsive-control/time-optimal and sampled-data Riccati work, no exact sharper O(h) theorem located; specialist coverage incomplete so priority provisional. Standard periodic maximal regularity, resolvent, quadratic LQR, Abel summation and trapezoid error are not claimed new. Specific mechanism is analytic second-derivative summability plus variation of optimal control, eliminating source's spatial cutoff regularization entirely, and exact two-sided sharp state rate in source formulation. No external contacts, edits or submissions.