# Quantitative calibration-free sandpile convergence for Hölder initial densities

27 December 2026. Two independent internal mathematical audits passed. Companion to the exact 13377-byte SHA-256 6ff58fbd3ce269a19361383206efeae8229b6092f8ae221a253fc3c95973d685 main strict-barrier/translation-comparison theorem. Same source Frómeta–Jara arXiv:1507.03624 Thm1.2/1.3 and introductory conjecture. Main proves qualitative convergence without calibration for C_c initial densities. Here we give an explicit global rate for all bounded nearest-neighbor corrections (after correcting harmless generator scalar), any dimension d>=1, 0<alpha<2, and initial density rho in C_c^{0,gamma}, 0<gamma<=1, including all their C_c² data. No sharpness claim and no new Green-function rate claim.

Let c be any fixed positive normalization, and define

A_n f = c n^alpha Σ_{y≠0} [ k_n 1_{|y|=1/n} + F_n(y)/(n^{d+alpha}|y|^{d+alpha}) ] [f(x+y)-f(x)],

A f=(c/2)∫_{|y|<M} [f(x+y)+f(x-y)-2f(x)] |y|^{-d-alpha}dy.

The sum is meaningful on all of R^d for bounded f. Use U_n=(c_n/c)u_n where u_n=n^{-alpha} total mass emitted, c_n the actual probability normalizer. Then nu_n=rho+A_n U_n, and least action holds for A_n as for the original positive multiple. Let U denote unique limiting continuum solution with A. The main construction/proof applies directly to A_n since its consistency, positive convergent isotropic second moment and bounded range/fourth moments hold even if the bounded nonnegative k_n fail to converge. In particular U_n→U uniformly, common strict barrier w and common support; constants independent of the sequence when sup k_n bounded. We prove

||U_n^square-U||∞ ≤ C n^{-gamma(2-alpha)/2}.

For uncalibrated k_n=0 the actual physical u_n tends to u=(c/c_uncal)U; the same inequality for u_n holds with extra O(n^{-alpha}) if c=c_uncal, because |c_n-c_uncal|=O(n^{-alpha}) by the truncation tail bound. In the source case alpha∈(1,2), gamma=1, this extra term is smaller than the stated rate. More generally actual u_n relative to fixed normalization c_k=lim c_n acquires O(|c_n-c_k|) error. Correct normalization of emitted mass n^{-alpha}, not literal arXiv Eq(1.21) n^{-2}, as discussed in main.

The source Frómeta–Jara Lemma 4.3 (printed p. 13; proof pp. 30–32) already proves the same-order calibrated generator consistency in dimension two using centered-cell estimates. The distinct contribution is the global actual odometer convergence rate without calibration, by two-way strict-barrier feasibility, on the stated general dimensions, α and Hölder data. The basic generator consistency mechanism/rate is prior.

## 1. Second-order cell consistency requiring only two derivatives

For f in C_b² let D=||D²f||∞. Define E_x(y)=f(x+y)+f(x-y)-2f(x), G_x(y)=E_x(y)|y|^{-d-alpha}. The elementary bounds

|E_x(y)|≤D|y|², |grad_y E_x(y)|≤2D|y|, ||D²_y E_x(y)||≤2D

hold for all x,y (constant may depend on tensor norm). Product differentiation gives

|G_x(y)|≤C D |y|^{2-d-alpha},
|grad_y G_x(y)|≤C D |y|^{1-d-alpha},
||D²_y G_x(y)||≤C D |y|^{-d-alpha}.

All uniform in x. In symmetric form the long-range sum is precisely the centered-cell quadrature of (c/2)∫_{r/n<|y|<M} G_x(y)dy, with each cell weighted by its intersection volume. Missing inner ball, missing central cell, and all cells whose centers lie within C_0/n of the origin contribute O(D n^{alpha-2}) to both integral and sum, by the first bound and fixed finite shell count; choose C_0>r+2sqrt d. The zero-center term is omitted by definition, not evaluated singularly.

For completely contained remaining cells (not crossing truncation spheres), centered cell symmetry cancels the linear Taylor term; error per cell is ≤ C D n^{-d-2}|y_center|^{-d-alpha}, because |y| comparable to |y_center| throughout each such cell. Summing over centers gives

Σ error ≤ C D n^{alpha-2} Σ_{z∈Z^d\{0}} |z|^{-d-alpha} ≤ C D n^{alpha-2}.

Inner partial cells already included in the first near-origin estimate. Outer partial cells have |center|≥M/2 for all large n and total volume ≤C/n, being contained in a shell of thickness C/n. The first derivative estimate yields pointwise quadrature error O(D/n) in these cells, total O(D/n²). The nearest-neighbor correction contributes ≤C k_n D n^{alpha-2} by the symmetric second difference. Therefore

||A_n f - A f||∞ ≤ C n^{alpha-2} ||D² f||∞.                (Q)

No higher derivatives or regularity of f beyond C_b² needed, and C uniform for bounded k_n, all large n. The proof uses actual partial-cell F_n convention; the obvious unweighted sharp truncation has a first-order outer error instead, not claimed here.

## 2. Uniform smoothing estimates and continuum comparison

The main least-action shift comparison gives |U_n(x+h)-U_n(x)|≤C |h|^gamma for lattice shifts and |U(x)-U(y)|≤C|x-y|^gamma. Extend U_n by centered-cell constants, W_n=U_n^square. Then

|W_n(x)-W_n(y)|≤C(|x-y|+sqrt d/n)^gamma.

Let psi be a nonnegative radial C_c∞ unit-integral test function supported in B_1 and write psi_delta(x)=delta^{-d}psi(x/delta). For delta>=1/n, denote W_n,delta=W_n*psi_delta and U_delta=U*psi_delta. Uniformly,

||W_n,delta-W_n||∞+||U_delta-U||∞≤C delta^gamma,
||D²W_n,delta||∞+||D²U_delta||∞≤C delta^{gamma-2}.

Indeed convolution averages translation differences over |h|≤delta. For derivatives use ∫ D²psi_delta=0 and subtract the function value before integrating; L¹ norm of D²psi_delta is O(delta^-2). Both mollified functions remain nonnegative smooth compactly supported.

We also need only the following continuum least-action comparison, which is an immediate consequence of the already-proven qualitative convergence, not an additional obstacle regularity theorem. If v>=0 smooth compact and rho+Av<=1, consistency gives rho+A_n v<=1+epsilon_n where epsilon_n→0. With w the main fixed strict barrier satisfying rho+A_n w<=1/2, the convex mixture (1-theta_n)v+theta_n w with theta_n=epsilon_n/(epsilon_n+1/2) is feasible. Discrete least action gives U_n≤ this mixture on lattice. Uniform convergence and interpolation imply U≤v everywhere. In particular this applies to any smooth feasible mixture with w used below, for each fixed n and delta; comparison theorem does not require v independent of n since it is proved for every individual v.

## 3. Transfer in both directions and balance

Since A U=nu-rho distributionally, convolution commutes with A, and

rho+A U_delta=(nu*psi_delta)+(rho-rho*psi_delta)≤1+C delta^gamma.

By (Q),

rho+A_n U_delta≤1+e,   e=C [delta^gamma+n^{alpha-2} delta^{gamma-2}].

Choose theta=e/(e+1/2). Mixing nonnegative U_delta with strict barrier w makes it discrete-feasible. Hence least action gives U_n(x)≤U_delta(x)+theta||w||∞ on lattice. Smoothing and cell modulus control yield W_n≤U+C e globally (absorbing n^-gamma into delta^gamma).

For the reverse direction, the discrete equation on centered-cell extensions is literally

A_n W_n=nu_n^square-rho_n^square,

because every jump is a lattice vector, and translating the cell extension commutes with the corresponding cell-index shift except irrelevant boundaries. Hence A_n W_n,delta=(nu_n^square-rho_n^square)*psi_delta. Since 0<=nu_n<=1 and rho_n^square differs from rho by O(n^-gamma), we obtain

rho+A_n W_n,delta≤1+C delta^gamma.

Use (Q) again to get rho+A W_n,delta≤1+e. The continuum version rho+Aw<=1/2 holds by consistency of the main barrier. Therefore mix W_n,delta with w by theta to obtain smooth nonnegative continuum-feasible function. Continuum comparison gives U≤W_n,delta+theta||w||∞≤W_n+C e. This proves the two-sided bound.

Take delta=n^{-(2-alpha)/2}. It is ≥1/n for alpha>0; n^{alpha-2}delta^-2=1. Then e≤C delta^gamma, giving the rate. All support and uniform norm bounds come from the fixed w constructed before, and no Green values, Fourier asymptotics or unproved discrete elliptic estimates enter.

## 4. Final mass test rate

For f smooth compact, discrete summation by parts, corresponding cell-integral approximation, and (Q) imply

|∫ (nu_n^square-nu) f| ≤ C_f (n^{-gamma(2-alpha)/2}+n^{alpha-2}+n^{-1}).

Indeed replace f by its cell-center values at cost O(n^-1) on the uniformly supported nu_n and rho_n; compare rho_n with rho at cost O(n^-gamma); compare U_n against U with the sup bound; and A_n f against A f at cell centers by (Q). Finally A f is Lipschitz for C_c∞ f by differentiating the symmetric integral, so cell-center quadrature for the U_n term costs O(n^-1). Since n^-gamma≤n^{-gamma(2-alpha)/2}, all errors are of the stated order. This is a quantitative smooth-test convergence result, not L^1 density convergence or occupied-set Hausdorff convergence.

Prior and exact source scope as main. No assertion of optimal rate (indeed calibrated source obtains sharper Green asymptotics; different object), no arbitrary nonsymmetric kernel claim, and no first priority claim. Two independent internal mathematical audits passed; no external peer review.
