# Sharp trace-continuity classification of the three information metrics for unitary circuits near low-rank states

**Review status:** Independent internal mathematical audits passed; original frozen source SHA256 `f2f933ef83f2312a0d07a21f8f8fd81d33530caa3088dcc1353441f829ed3f9e`. No external review or settled priority. The dimension-free Bures/trace-square-root bound quoted in Oszmaniec et al. Eq(A17) explicitly cites Augusiak–Kołodyński–Streltsov–Bera–Acín–Lewenstein, Phys. Rev. A 94, 012339 (2016); credit both sources. Source Eq51 pointwise Loewner comparison remains valid; continuity of differences is the issue.

Internally audited mathematical proof, 26 December 2026; specialist priority remains provisional. Primary Michele Minervini, Dhrumil Patel, Mark M. Wilde, Quantum natural gradient with thermal-state initialization, arXiv:2502.19487v2 (https://arxiv.org/pdf/2502.19487), Phys. Rev. A DOI10.1103/49b1-fbc3. Section VI printed p10 explicitly asks for trace-norm proximity estimates between rank-k input rho and full-rank Gibbs input rho_G for their information-matrix elements, and suggests linear epsilon scaling. We give a sharp dimension-dependent linear bound for Fisher–Bures (FB), dimension-free sharp square-root order for Wigner–Yanase (WY), and prove that Kubo–Mori (KM) has no trace-continuity modulus, even at rank-deficient inputs with finite metric. Thus one cannot use the three interchangeably for trace-small low-rank approximations. The result concerns fixed same unitary parameterized circuits, not arbitrary different parameterizations or actual hardware. No claim of estimating all metrics efficiently on hardware.

Prior: source Eqs24,37,38 and Lemmas1–2 give spectral and commutator formulas; standard symmetric logarithmic derivative (SLD) and variational formula are classical, e.g. Liu–Chen–Jing–Wang arXiv1501.04290 J.Phys.A49 275302 (2016). Rezakhani–Hassani–Alipour arXiv1507.01736 Phys.Rev.A100 032317 (2019) give extended continuity estimates involving state derivatives and inverse minimal positive eigenvalues. Oszmaniec et al arXiv1602.05407 Phys.Rev.X6 041044 (2016), Appendix A Eq(A17) already prove dimension-free Bures-distance Lipschitz QFI for fixed Hermitian generator, giving O(sqrt(epsilon)) in trace distance. We explicitly credit that result and combine it with the new sharp finite-dimensional linear order, not claim prior QFI continuity unknown. Hansen metric-adjusted skew information PNAS105 (2008)9909–9916, Gibilisco–Isola JMP44 (2003)3752–3762 and Powers–Størmer square-root inequality provide classical metric and Hölder methods. The WY elementary bound is prior-derived; contribution here is sharp exponent classification in the exact source setting, and sharp logarithmic dimension dependence of FB linear modulus. Classical triangular projection logarithmic bound and discrete Hilbert transform used with elementary self-contained proofs below. Conventional source/title and exact QFI trace Lipschitz logarithmic dimension searches found no direct matching theorem; live internal exact source 2502.19487 query zero. Specialist archive priority not settled, no first claim or external acceptance.

## 1. Model and statement

Fix dimension d and Hermitian generators A,B; write ||A|| for operator norm. In the source circuit state rho(phi)=U(phi)rho U(phi)^*, each tangent after conjugating back is i[rho,A_j(phi)] with A_j=U_Rj^*(H_j), from the source Lemmas1–2. At a fixed phi these generators are identical for both initial states, independent of rho, and ||A_j||=||H_j||. It suffices to compare information quadratic forms for arbitrary one generator A and then polarize. In an orthonormal eigenbasis of rho with eigenvalues p_i, write a_ij=<i|A|j>. Define
\[
 F(\rho,A)=2\sum_{i,j:p_i+p_j>0}\frac{(p_i-p_j)^2}{p_i+p_j}|a_{ij}|^2,\quad
 W(\rho,A)=4\sum_{i,j}(\sqrt{p_i}-\sqrt{p_j})^2|a_{ij}|^2,
\]
\[
 K(\rho,A)=\sum_{i,j}(p_i-p_j)(\log p_i-\log p_j)|a_{ij}|^2
\]
for positive definite rho in the last expression. Equal eigenvalues contribute zero. The FB and WY formulas remain valid at fixed deficient rank and match the Hessians of the source divergences on the unitary orbit. For FB, fixed rank avoids any ambiguity due to rank-changing parameter families. For KM at deficient rank, relative entropy along the orbit can be infinite if support moves; when generator preserves support, the orbit has finite KM metric defined on that support by the same sum over positive eigenvalues (zero support/kernel terms).

Let epsilon=||rho-sigma||_1, and L_d=ceil(log_2(2d)), b_d=2(2L_d+1). Then:
- All states rho,sigma: |F(rho,A)-F(sigma,A)| <= (4b_d+b_d^2)||A||^2 epsilon. In addition prior dimension-free bound <=32||A||^2 sqrt(epsilon) by Oszmaniec et al Eq A17 and Fuchs–van de Graaf. Take minimum.
- The optimal global linear trace-Lipschitz coefficient over ||A||<=1 is Theta((log d)^2) as d→∞, even restricting rho to rank d−1 and sigma full rank. Its dependence on epsilon is optimal already for a two-level example. Constants in displayed upper not claimed sharp.
- All states |W(rho,A)-W(sigma,A)| <=32||A||^2 sqrt(epsilon), and exponent 1/2 is optimal already in d=2 rank-one vs faithful comparison. In particular the source suggested uniform linear order is false for WY.
- KM has no modulus tending to zero, even for a fixed pure rho and generator commuting with rho (finite metric zero), and faithful Gibbs approximations arbitrarily trace-close for which KM diverges to infinity. In fact for any fixed rank-deficient rho and any non-scalar A, KM is unbounded on every neighborhood of rho among faithful states; if A is scalar all three forms identically zero. At faithful reference, local trace-Lipschitz bound holds with dependence on spectral floor, as below.

For matrix elements define F(rho;A,B) and similarly W,K by real polarization from these quadratic forms. FB element difference is at most 2(4b_d+b_d^2)||A||||B||epsilon and prior O(sqrt epsilon); WY element difference <=32||A||||B||sqrt epsilon. For parameter direction x real apply scalar quadratic bound to A=Σ x_j A_j; with S=Σ ||H_j||², the spectral norm of the information-matrix difference is bounded by S times the scalar constants without the polarization factor. Hence these directly address source matrix question. KM no bound follows even for one fixed parameter, one qubit and arbitrary Hermitian Hamiltonian defining faithful Gibbs approximations.

## 2. FB linear upper via triangular Schur decomposition

For Hermitian L put dotrho=i[rho,A]. Classical SLD variational identity
\[
 F(\rho,A)=\sup_{L=L^*}\{2\mathrm{Tr}(L\dot\rho)-\mathrm{Tr}(\rho L^2)\}
 =\sup_L\mathrm{Tr}\rho(2i[A,L]-L^2).
\tag{1}
\]
Indeed choose Hermitian L_rho in eigenbasis by (L_rho)_{ij}=2i (p_i-p_j)/(p_i+p_j) a_ij if denominator positive, zero otherwise. It satisfies (rho L+L rho)/2=dotrho, including zero-zero block since dotrho zero there. Completing square in trace-weighted norm gives variational expression attained at L_rho, and value Tr rho L_rho²=F. This argument covers singular rho directly.

We bound ||L_rho|| <= b_d ||A|| uniformly in eigenvalues, with logarithmic dimension rather than inverse condition number. For positive p_i let s_i=log p_i. Scalar multiplier (p_i-p_j)/(p_i+p_j)=tanh((s_i-s_j)/2). Let T be a real random variable with CDF (1+tanh(t/2))/2, then E sign(s_i-s_j-T)=tanh((s_i-s_j)/2). Each threshold sign mask has norm as Schur multiplier on d×d operator norm at most 2 L_d+1. To see this, write sign(s_i-s_j-t)=2 1_{s_i>s_j+t}-1 apart from ties (T continuous, a finite set of tie values irrelevant). Order the 2d labeled numbers consisting of row s_i and column s_j+t, with ties ordered row before column to keep strict condition. Embed A as a matrix from the column-coordinate subspace to row-coordinate subspace in 2d dimensional space, zeros elsewhere; same operator norm. The strict lower triangular truncation in this total order retains exactly desired entries. For any N×N matrix, pad to next power of 2 by zero rows/cols. Partition strict lower triangle recursively into the rectangles with rows in right half and columns in left half at every dyadic subblock. At each of at most ceil(log_2 N) levels, the retained rectangles have pairwise orthogonal row and column coordinate subspaces. Their direct sum has norm <=||A|| because each is a compression. Sum levels by triangle inequality, giving norm <=ceil(log_2 N)||A||. Extract selected row and column coordinate blocks. Thus threshold norm <=2 L_d+1. Averaging random T preserves this bound. For zero p_i, replace all p_i by p_i+eta and let eta↓0, entrywise limit assigns zero to zero-zero block; finite-dimensional norms continuous. Multiply by 2i as in SLD. This proves b_d bound.

Expression (1) is a maximum of linear witness functions of rho (where A fixed). Compare at maximizers for rho and sigma in the two directions:
\[
 |F(\rho,A)-F(\sigma,A)|\le\epsilon\max_{\tau=\rho,\sigma}\|2i[A,L_\tau]-L_\tau^2\|
 \le (4b_d+b_d^2)\|A\|^2\epsilon.
\]
No inverse eigenvalue floor. The separate Oszmaniec Bures-distance bound applies to all states and fixed A, with d_B²<=epsilon, as credited. Not asserting either term in their minimum is optimal jointly in d,epsilon.

## 3. FB matching dimension lower

For m>=2 set p_j=c_m e^{-j}, j=1,...,m, c_m normalizes mass. Let rho_m=diag p and set Hermitian A_m with diagonal zero and (A_m)_{ij}=i/[pi(i-j)] for i≠j (here i in numerator means imaginary unit, subscripts integer indices). Then ||A_m||<=1: it is a finite Toeplitz compression of multiplication by the real sawtooth (theta-pi)/pi on L²([0,2pi],dtheta/(2pi)), whose Fourier coefficients for nonzero k are i/(pi k) under convention exp(-iktheta), and which has sup norm 1. Orthogonal projection to the span of the first m consecutive characters preserves bound. Reversing sign convention only changes A_m sign, not norm.

The SLD L of preceding section has zero diagonal and positive real symmetric entries
\[
 L_{ij}=2\tanh(|i-j|/2)/(\pi |i-j|)\quad(i\ne j).
\]
(Direct sign check: p_i>p_j for i<j, and A_ij negative imaginary.) Test all-ones unit vector to obtain largest eigenvalue ell >= (4 tanh(1/2)/pi)(sum_{k=1}^{m-1}1/k-(m-1)/m), so ell>=c log m. Also ||L||_2²<=4||A_m||_2²<=4m by entrywise ratio <=1.

At full-rank rho_m, F differentiable: (1) gives derivative in Hermitian trace-zero direction X as Tr G X, G=2i[A_m,L]-L². One can verify via differentiation of Sylvester equation (positive eigenvalue floor at this fixed rho guarantees inverse continuous) or sandwiching with maximizing L_{rho+tX} converging in norm to L, since the equation linear in L has bounded inverse near rho. For L eigenvector with eigenvalue ell, commutator expectation is zero, so <v,Gv>=-ell². Meanwhile lambda_max(G)>=Tr G/m=−TrL²/m>=−4. Thus spectral diameter G >=ell²−4>=c' (log m)^2 for large m. Choose normalized top and bottom eigenvectors of G and X their rank-one projection difference, trace zero, trace norm2. For small t>0, rho_m+tX remains positive definite and
\[
 \lim_{t\downarrow0}\frac{|F(\rho_m+tX,A_m)-F(\rho_m,A_m)|}{\|tX\|_1}=\tfrac12(\lambda_{\max} G-\lambda_{\min}G)\ge c''(\log m)^2.
\]
This is a rigorous lower on any uniform linear Lipschitz coefficient, not just an unbounded SLD norm (whose significance by itself need not imply a gradient lower).

To obtain the rank-deficient comparison in dimension d=m+1 exactly as source, embed rho=rho_m directsum 0 and A=A_m directsum 0, sigma_t=(1-t²)(rho_m+tX) directsum t², faithful for small positive t. Both A and its norm are unchanged except zero block. The scalar F is homogeneous on the first block and vanishes on last and cross blocks; thus F(sigma_t,A)=(1-t²)F(rho_m+tX,A_m), F(rho,A)=F(rho_m,A_m). Trace distance <=2t+2t², derivative magnitude as above. Every sigma_t is Gibbs for finite Hermitian G_t=−log sigma_t. This proves the same lower growing as log²(d−1), with rho fixed rank d−1 for each d. Together with Section 2 proves sharp dimension order. No claim generator local on a fixed tensor lattice; the source mathematical model allows arbitrary Hermitian layer generator. If insist d power of two, take m=d−1, argument unchanged.

## 4. WY square-root order (dimension-free)

Use source Eq37,
W(rho;A,B)=4 Re Tr([A,sqrt rho]^*[B,sqrt rho]).
Powers–Størmer inequality ||sqrt rho−sqrt sigma||_2² <= ||rho−sigma||_1. For any matrix C, ||[A,C]||_2<=2||A||||C||_2; ||sqrt rho||_2=||sqrt sigma||_2=1. Difference of the two bilinear products bounded via one factor difference each, giving 4 times (2||A||sqrt epsilon 2||B|| + 2||A|| 2||B||sqrt epsilon)=32||A||||B||sqrt epsilon. Thus dimension-free, using classical inequality. Scalar case A=B.

Sharpness: qubit, A Pauli X, rho=diag(1,0), sigma_t=diag(1−t,t), 0<t<1/2, epsilon=2t. Direct W(rho,A)=8; W(sigma_t,A)=8(1−2sqrt(t(1−t))). Difference exactly16sqrt(t(1−t))~8sqrt2 sqrt epsilon. Hence no O(epsilon^alpha) uniform with alpha>1/2, even fixed state and generator; this disproves proposed linear WY scaling. In same example F(rho,A)=4 and F(sigma_t,A)=4(1−2t)^2, difference 16t(1−t)~8epsilon, so fixed-dimensional linear exponent optimal.

## 5. KM failure at rank-deficient states

On faithful states, K(rho,A)=−Tr([rho,A][log rho,A]), verified from spectral basis. With rho rank-deficient and support moving under e^-i phi A, the source relative entropy-based metric generally infinite; comparison then not meaningful as finite bound. Stronger: even if A commutes with rho, so K on orbit exactly zero, no continuity near that state. Take rho=|0><0|, A=Pauli Z, sigma_t=V_t diag(1−eta_t,eta_t)V_t^*, eta_t=exp(−t^-4), V_t real plane rotation by angle t. Trace distance <=2 sin t+2eta_t→0 (triangle between pure rotation and mixture). In sigma eigenbasis, offdiagonal magnitude of A is |sin2t|. Thus
\[
 K(\sigma_t,A)=2(1-2\eta_t)\log[(1-\eta_t)/\eta_t]\sin^2(2t)\sim8t^{-2}\to\infty.
\]
The generator is fixed and state orbit rho constant. Arbitrarily close Gibbs-input metric diverges.

Actually for arbitrary fixed rank-deficient rho, any non-scalar Hermitian A yields arbitrarily large K near rho among faithful states. Let P support, Q=I-P nonzero. If PAQ≠0, approximate by sigma_eta=(1−eta)rho+eta I/d; fixed eigenbasis and one nonzero matrix element between eigenvector of positive eigenvalue and kernel eigenvector gives positive divergence logarithmic. If PAQ=0, diagonalize A on kernel, choose any rho-eigenbasis on support, and choose kernel unit eigenvector v with A v=c v. If a support eigenvector u has <u,Au>≠c, rotate u with v by angle t: in rotated basis support/kernel A matrix element magnitude = |<u,Au>−c| sin t cos t. If no such diagonal inequality for any u,v, all support diagonals equal c and all kernel eigenvalues equal c; non-scalar A then forces some nonzero off-diagonal A_wu within support. Rotate its u with any kernel eigenvector v; A element between unrotated support eigenvector w and rotated kernel vector is exactly magnitude |A_wu| sin t. In either case choose faithful sigma_t=V_t[(1−eta_t)rho+eta_t I/d]V_t^*, eta_t=exp(−t^-4); at least one term K >=C t² log(1/eta_t) tends infinity. As V_t→I, sigma_t→rho trace. This argument also works when support rank one and A non-scalar solely on kernel (some kernel eigenvalue differs). If A scalar, commutators vanish identically. Consequently no general modulus even with constants depending on fixed rank-deficient rho and A, unless A scalar (or impose additional approximation structure controlling kernel and rotations). No claim no continuity along every specially aligned sequence: e.g. if A preserves support and approximation keeps eigenbasis block, convergence may hold.

For faithful rho,sigma with spectra in [m,1], m>0, integral formula for log yields ||log rho−log sigma||<=||rho−sigma||/m<=epsilon/m. And ||[rho−sigma,A]||_1<=2||A||epsilon, ||[rho,A]||_1<=2||A||, ||[log rho,A]||<=2||A||log(1/m). Subtract the two products in K; bound by 4||A||² epsilon(log(1/m)+1/m). This is local Lipschitz at every faithful reference; not claimed sharp spectral-floor scaling.

## 6. Matrix translation and limits

For fixed circuit parameters, real quadratic information along direction x equals scalar F/W/K for A=Σ x_j A_j. Hence matrix operator norm difference via sup unit real x and ||A||²<=Σ||H_j||². Mixed element bounds by real polarization using normalized A,B (zero cases trivial), yielding factor2 for FB and the direct WY estimate above. No dependence on circuit parameter beyond known generator norms.

The three metrics are not uniformly equivalent for state approximation in trace norm. FB linear continuity with optimal squared-log dimension factor (plus prior sqrt bound), WY only sharp half-Hölder, KM no finite trace-only upper continuity modulus at rank boundary in general. This answers the source precise continuity question under same fixed PQC and general finite-dimensional Hamiltonian/Gibbs inputs; it does not construct practical estimators, establish optimization convergence, assume local Gibbs structure in lower example, or claim hardware advantage. External priority provisional and independent audit required.
