# Primitive abelian voltage covers: exact cyclic Kirchhoff indices, all-dimensional spectral zeta phases

29 December 2026. Source Mednykh–Mednykh–Tamura, Kirchhoff Indices for Circulant Foliations, arXiv:2612.43232v1, https://arxiv.org/html/2612.43232v1, Theorems 5.2,6.2 assume simple finite zeros of a rational function and circulant foliation (base-copy edges voltage zero, nonzero shifts fiber loops). Their finite-term Chebyshev formula and cubic plus exponential error in this model are prior. Here arbitrary primitive weighted multivertex abelian voltage covers, no simple-pole assumption, all positive ranks and real spectral-zeta exponents. No first Floquet, effective-mass, lattice-sum, generic spectral-zeta or scalar toroidal resistance claim.

## 1. Model

Finite connected undirected multigraph H on m>=1 vertices; orient each undirected edge once, conductance c_e>0, voltage s_e in Z^d (d>=1), reversal negates voltage. Loops allowed, counted once. Closed-walk voltage sums generate all Z^d (primitive connected infinite cover; individual edge voltages spanning alone insufficient). H_n has vertices (u,a), a in (Z/nZ)^d; for each reference edge e:u->v and each a place one undirected weight-c_e edge (u,a)--(v,a+s_e). Retain multiplicities; loops have zero energy, valid even small n with coincident endpoints. H_n connected: projected closed walks give all displacements mod n, fixed base paths reach all base vertices.

For theta in T^d=R^d/(2pi Z)^d define Hermitian PSD L(theta) via
 x*L(theta)x=sum_e c_e |x_v exp(i s_e dot theta)-x_u|².
A voltage loop contributes c_e(2-2cos(s_e dot theta)). Pure discrete character x(u,a)=n^-d/2 x_u exp(i a dot theta) has exactly fiber energy; parseval and orthogonality split full Laplacian into these matrices for theta=2pi k/n, k in (Z/nZ)^d. L(0) ordinary base Laplacian with simple constants kernel. Nonzero vector in ker L(theta) satisfies x_u=exp(i s_e dot theta)x_v on each edge; modulus constant positive by connectedness; around all closed walks exp(i theta dot voltage)=1; primitive implies theta=0 in T^d. Hence PD elsewhere.

For s>0 set Z_s(n)=sum positive eigenvalues lambda^-s of full Laplacian with multiplicities. B_s=tr((L(0)^+)^s), plus Moore-Penrose pseudoinverse, zero if m1. F_s(theta)=tr L(theta)^(-s) off0. Then
 Z_s(n)=B_s+sum_{theta grid, theta!=0} F_s(theta). (1)
Kirchhoff index Kf(H_n)=m n^d Z_1(n) follows resistance R_ij=(e_i-e_j)^T L_n^+(e_i-e_j) and sum_{i<j}(e_i-e_j)(e_i-e_j)^T=N I-11^T for N=m n^d. Conductance convention.

## 2. Effective quadratic form and expansion

Q(xi)=min_phi in R^m sum_e c_e (s_e dot xi+phi_v-phi_u)². Fix sum phi=0, minimizer unique and linear in xi because Hessian in phi is twice base Laplacian positive definite there (m1 trivial). Q is quadratic and PD: if zero, sum edge equations around closed walks makes their voltages perpendicular to xi, so xi=0. Let M positive definite with q(xi)=xi^T M xi=Q(xi)/m.

Near0 unique small eigenvalue lambda(theta) analytic, lambda(theta)=q(theta)+O(|theta|⁴). Proof determinant implicit-function theorem at simple root0; separated remaining eigenvalues. Analytic normalized eigenvector x(theta) near m^-1/2 1: invert constants-perpendicular block of L(theta)-lambda I and solve for complement component at prescribed positive constant projection, normalize. For direction xi and t real, x(t xi)=m^-1/2 1+t w+O(t²). Energy coefficient t² is sum_e c_e |w_v-w_u+i(s_e dot xi)/sqrt(m)|² >=Q(xi)/m separating real and imaginary gradients. Conversely trial x_u=m^-1/2 exp(i t phi_u) using minimizing phi has norm1 and Rayleigh quotient t²Q(xi)/m+O(t⁴) by 2-2cos expansion. Min-max identifies quadratic term all directions; L(-theta)=conjugate L(theta) makes analytic small branch even, hence error order>=4. m1 same directly. Remaining eigenvalues separated. Consequently every s>0:
 F_s(theta)=q(theta)^(-s)+O(1+|theta|^(2-2s)). (2)
Indeed lambda/q=1+O(|theta|²), q comparable to |theta|². Throughout [-pi,pi)^d excluding0, F_s<=C_s |theta|^-2s via continuity away from0.

## 3. Exact spectral zeta phase theorem

Let D=[-pi,pi]^d, C_M=|S^{d-1}|/sqrt(det M).
(a) 2s<d: Z_s(n)/n^d -> (2pi)^-d integral_D F_s(theta)dtheta, finite positive.
(b) 2s>d: Z_s(n)/n^(2s) -> (2pi)^-2s sum_{k in Z^d\{0}} q(k)^-s, finite positive Epstein sum.
(c) 2s=d: define absolutely convergent
 D_M=sum_{k in Z^d\{0}}[q(k)^-s - integral_{k+[-1/2,1/2]^d} q(x)^-s dx].
 Then
 Z_s(n)/n^d = (2pi)^-d [C_M log n + D_M + integral_D(F_s(theta)-q(theta)^-s)dtheta] + o(1). (3)
All coefficients explicit in fixed voltage data; critical lattice constant depends only on M.

Proof (a): infinity-norm integer shell j<=||k||_infty<j+1 counts O_d((j+1)^{d-1}). Centered representatives -n/2<=k_i<n/2 and bound after(2) show normalized sum over 0<||theta||_infty<=delta <= C n^{2s-d} sum_{j=1}^{floor(delta n/(2pi))+1} j^{d-1-2s} <=C(delta^{d-2s}+n^{2s-d}). Integral similarly. On complement continuous bounded Riemann sums. Take n->infty then delta->0; B_s/n^d->0.

(b) Extend finite grid summand by zero to all nonzero integer k. From(2), fixed k gives n^-2s F_s(2pi k/n)->(2pi)^-2s q(k)^-s, and global bound C|k|^-2s summable. Dominated convergence, B_s negligible.

(c) G(theta)=F_s(theta)-q(theta)^-s continuous off0 and O(1+|theta|^{2-d}); same shell argument with exponent max(d-2,0)<d proves integral convergence and normalized G-sum -> (2pi)^-d integral_D G, including d1/2 bounded cases. Cube boundary discontinuity of G harmless (not required periodic). Homogeneity gives n^-d sum_{k grid,k!=0}q(2pi k/n)^-s=(2pi)^-d sum_{k grid,k!=0}q(k)^-s. Compare each term to integral over its unit centered cell. Distant-cell gradient of q^-d/2 is O(|k|^-d-1), summable error; each nonzero cell away from0. Discrepancy sum over grid ->D_M. Integral over union of nonzero grid cells when n odd equals integral over [-n/2,n/2]^d minus central [-1/2,1/2]^d. Polar coordinates: every ray has upper radius n times lower; integral = log n times angular integral q(omega)^-d/2 on S^{d-1}. Angular integral C_M follows comparing volume {q<=1} under M^{1/2} transform and radial volume formula. For n even large cube translated (-1/2,...,-1/2) from centered one; symmetric difference volume O(n^{d-1}) near radius n/2, integrand O(n^-d), error O(1/n); excluded central cell exactly same. This proves(3).

Corollary Kirchhoff: d1 leading Kf~m n³/(12 M_11) since sum_{k!=0}k^-2=pi²/3. d2 exact Kf=m n⁴[(2pi sqrt(det M))^-1 log n+(2pi)^-2(D_M+integral_D(F_1-q^-1))]+o(n⁴). d>=3 Kf~m n^(2d)(2pi)^-d integral_D F_1. Ordered-pair average resistance including diagonal is 2Kf/(m n^d)², d2 coefficient 1/(pi m sqrt(det M)) reducing to 1/pi for standard square grid; d1 standard ring M_11=m=1.

## 4. Exact cyclic formula with repeated poles

d=1. For z=e^{i theta}, Laurent-polynomial L(z) substitutes z^s and z^-s for phases/conjugates. L(z)^T=L(z^-1) and det nonzero generically by PD on circle except1. Reciprocal rational T(z)=tr L(z)^-1. Put a=1/M_11=m/Q(1). From(2) s1, T(e^{i theta})=a/theta²+O(1). Since 2-z-z^-1=theta²+O(theta⁴),
 f(z)=T(z)-a/(2-z-z^-1)                                      (4)
has removable rational singularity at1 (bounded along approaching unit arc excludes a pole), no other unit-circle poles. Hence holomorphic on annulus R^-1<|z|<R, R>1, and reciprocal.

All n>=1 exact:
 Kf(H_n)=m n[B_1+a(n²-1)/12+sum_{j=1}^{n-1}f(exp(2pi i j/n))].    (5)
From(1),(4) and csc² sum identity sum_{j=1}^{n-1}1/(2-2cos(2pi j/n))=(n²-1)/12. This identity also follows logarithmic derivative at w=1 of Chebyshev product below after dividing w-1: sum_j!=0 1/(1-cos)=T_n''(1)/(2T_n'(1))=(n²-1)/6 via Chebyshev differential equation; divide2. n1 trivial empty sum/base Kf. No restriction on poles.

f_0=(2pi)^-1 integral_{-pi}^{pi}f(e^{i theta})dtheta, Laurent constant. For R0 in(1,R), Laurent coefficients |f_l|<=C R0^-|l| by Cauchy on R0,R0^-1. Finite Fourier orthogonality gives sum_{j=0}^{n-1}f(exp(2pi i j/n))=n sum_{l in Z} f_{ln}=n f_0+O(n R0^-n). Thus
 Kf(H_n)=(m a/12)n³+m f_0 n²+m[B_1-f(1)-a/12] n+O(n²R0^-n).   (6)
Exact cubic coefficients arbitrary weighted primitive cyclic graph.

Fixed-number Chebyshev formula: reciprocal rational f(z)=G(w) rational with w=(z+z^-1)/2. All rational expressions reduce to A(w)+z B(w) over R(w) via z²-2wz+1=0; inversion z->2w-z forces B=0. G has no finite poles on [-1,1], because such a pole produces nonremovable unit-circle pole of f even at ±1. Partial fractions G(w)=P(w)+sum_alpha sum_{r=1}^{r_alpha} c_{alpha,r}(alpha-w)^-r; finite complex poles and orders independent of n. Expand polynomial P(w)=sum_{l=0}^D p_l T_l(w); sum_{j=0}^{n-1}P(cos 2pi j/n)=n sum_{0<=l<=D,n|l}p_l. Product
 prod_{j=0}^{n-1}(w-cos(2pi j/n))=2^(1-n)(T_n(w)-1)
valid including n1,2 and multiplicities: T_n(cos t)=cos(nt), interior paired cos values double roots, endpoints simple, leading coefficient 2^(n-1). Log derivative gives sum_j1/(alpha-cos(2pi j/n))=n U_{n-1}(alpha)/(T_n(alpha)-1). Differentiate r-1 times in alpha times (-1)^(r-1)/(r-1)! to sum (alpha-cos)^-r. Thus entire grid sum j0..n-1 in(5) equals n sum_{n|l}p_l + sum_{alpha,r} c_{alpha,r}(-1)^(r-1)/(r-1)! (d/dalpha)^(r-1)[n U_{n-1}(alpha)/(T_n(alpha)-1)]. Subtract G(1)=f(1) to exclude j0. Fixed number of terms arbitrary repeated poles/canceled factors; eigenvalue crossings away from origin irrelevant.

## 5. Priority

Mednykh–Mednykh–Tamura 2612.43232v1 Theorems5.2/6.2 prior exact circulant foliation under simple zeros. Earlier A.D. and I.A. Mednykh, Cyclic coverings of graphs. Counting rooted spanning forests and trees, Kirchhoff index, and Jacobians, Russian Math Surveys78(3)(2023)501-548 DOI10.4213/rm10098e, survey §4 exact Kirchhoff cubic+exponential for circulant graphs, general cyclic spanning tree numbers. Mednykh et al1811.03801 general cyclic complexity (spanning trees) prior. Korotyaev–Saburova1502.02989 Effective masses for Laplacians on periodic graphs and 1802.00686 Invariants for Laplacians on periodic graphs prior fiber/effective mass methods. Rossi–Frasca–Fagnani, Average Resistance of Toroidal Graphs, SIAM J Control Optim(2015) DOI10.1137/130936117 prior exact scalar nearest-neighbor grid scales including rectangular. Chinta–Jorgenson–Karlsson, Zeta functions, heat kernels, and spectral asymptotics on degenerating families of discrete tori, Nagoya Math J, prior scalar lattice spectral zeta/Epstein asymptotics. Da Xu2511.22360 quadratic-growth irregular graph DIRICHLET balls leading critical N log N with heat-kernel hypothesis, not periodic quotient explicit M and D_M. Generic scalar exponents and effective mass prior; proposed distinct scope arbitrary weighted multi-vertex voltage graphs, explicit critical second term and non-simple cyclic exact formulas.

Own exact source ID zero. WRS live 13,749 papers source2612.43232 zero, Kirchhoff index cyclic coverings zero, Kirchhoff index voltage graphs one unrelated hub-biased resistance. Conventional historical/recent exact search above not equivalent full theorem. Source HTML no author repo link identified. Priority provisional; no external review/formalization claim.
