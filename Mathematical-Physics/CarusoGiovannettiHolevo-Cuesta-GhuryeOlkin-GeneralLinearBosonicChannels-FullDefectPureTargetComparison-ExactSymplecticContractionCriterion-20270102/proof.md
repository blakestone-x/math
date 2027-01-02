# General linear bosonic channels with pure target noise: exact full-defect comparison, symplectic contraction criterion, and a matrix quantum Darmois–Skitovich theorem

Research manuscript, January 2, 2027.

## Abstract

We classify postprocessing comparisons between two finite-mode phase-space linear bosonic channels with arbitrary invertible real gain matrices and full nonsingular source, target and relative symplectic defects. The source noise may be any normal mixed state, and the target any normal pure state, without moment assumptions. A comparator exists exactly when both noises are pure Gaussian states and a precise transformed environmental gain is a complex-linear strict contraction. The comparator is then unique and Gaussian, and every approximate comparator on one fixed positive signal energy budget converges strongly and in every intermediate energy-constrained diamond topology. The existence of **some** compatible pure environments for a given gain pair is completely characterized by a symplectically self-adjoint matrix being diagonalizable with all eigenvalues strictly between zero and one. We prove a matrix quantum Darmois–Skitovich theorem for arbitrary symplectic transformations whose four square blocks are nonsingular; it includes active transformations and arbitrary internal correlations. The proof uses local characteristic-function differences and reconstructs Gaussianity globally from one-dimensional quadrature moments, so no finite-energy assumption is made. This extends our preceding diagonal canonical comparison program to genuinely general gains in the full-defect regime. Singular relative defects and unequal mode counts are not included.

## 1. Setup and results

Write \(J=\bigoplus_{j=1}^s\begin{pmatrix}0&1\\-1&0\end{pmatrix}\) on real phase space of s modes, and \(W(z)W(w)=e^{-iz^TJw/2}W(z+w)\). For any normal state \(\rho\), let \(\chi_\rho(z)=\operatorname{Tr}(\rho W(z))\). A linear bosonic channel is specified here by
\[
\chi_{\Phi_i(\rho)}(z)=\chi_\rho(X_i z)\chi_{\sigma_i}(Y_i z),\qquad
X_i^TJX_i+Y_i^TJY_i=J,\quad i=1,2.                                    \tag{1}
\]
The source and target each have s input and output modes, and s environment modes. The matrices \(X_i,Y_i\) are real invertible. Equivalently the gain \(X_i\) and its defect \(J-X_i^TJX_i\) are invertible, and one chooses any real invertible Y_i realizing that defect by congruence. Existence follows by the usual real symplectic basis construction for a nondegenerate alternating form. Formula (1) gives an actual normal channel by extending the embedding \((X_i,Y_i)\) to a finite-dimensional symplectic transformation, realizing it by a metaplectic unitary, and tracing out the other output. The environmental state \(\sigma_i\) need not be Gaussian or finite energy. We assume \(\sigma_2\) pure; \(\sigma_1\) arbitrary normal.

The putative comparison gain is \(K=X_1^{-1}X_2\). Assume its defect is also nonsingular:
\[
D_K=J-K^TJK\ \text{is invertible}.                                        \tag{2}
\]
Choose any real invertible F with \(F^TJF=D_K\). Define
\[
A=Y_1 K Y_2^{-1},\qquad B=F Y_2^{-1}.
\]
These are invertible, and direct substitution into (1) yields
\[
A^TJA+B^TJB=J.                                                             \tag{3}
\]
This is the relevant environmental symplectic embedding. There is no assumption of simultaneous block diagonalization of X_1 and X_2, of being phase insensitive, or of independence of the environmental modes.

For pure Gaussian states we use the normalization
\[
\chi_{\sigma_i}(z)=\exp(i m_i^Tz-z^TV_i z/4),\quad
V_i>0,\quad V_i J V_i=J.                                                  \tag{4}
\]
Thus vacuum has \(V=I\). The positive square root \(S_i=V_i^{1/2}\) of a positive symmetric symplectic matrix is symplectic: \(VJ=JV^{-1}\) implies \(V^{1/2}J=JV^{-1/2}\) by spectral functional calculus.

**Theorem 1 (exact comparison for actual environments).** A normal CPTP map \(\mathcal D\) with \(\Phi_2=\mathcal D\Phi_1\) exists if and only if both environmental states in (1) are pure Gaussian and, using (4),
\[
A'=S_1 A S_2^{-1}\quad\text{satisfies}\quad
A'J=JA',\qquad I-A'^TA'>0.                                                \tag{5}
\]
No condition on the means is necessary. The comparator is unique, Gaussian, and explicitly given by
\[
\chi_{\mathcal D(\rho)}(z)=\chi_\rho(Kz)\chi_\eta(Fz),                      \tag{6}
\]
where the pure Gaussian \(\eta\) has
\[
m_\eta=B^{-T}(m_2-A^T m_1),\qquad
V_\eta=B^{-T}(V_2-A^TV_1A)B^{-1}.                                        \tag{7}
\]
In particular mixed sources and non-Gaussian pure sources admit no comparison of this full-defect type into a pure target. Strict positivity in (5) is essential and follows from the assumed full comparator defect whenever comparison exists.

**Theorem 2 (geometric comparison).** For fixed gain matrices satisfying the nonsingularity assumptions, some compatible normal pure target state and some source state permit comparison if and only if
\[
M=J^{-1}A^TJA
\ \text{is diagonalizable over }\mathbb R\ \text{with all eigenvalues in }(0,1). \tag{8}
\]
Equivalently there are symplectic matrices \(S_s,S_t,S_e\) such that
\[
S_s A S_t^{-1}=\bigoplus_j a_j I_2,\qquad
S_e B S_t^{-1}=\bigoplus_j\sqrt{1-a_j^2}\, I_2,\quad 0<a_j<1.             \tag{9}
\]
Every real eigenvalue of M then has even multiplicity. The criterion is independent of the arbitrary congruence choice Y_i, F because changing each by left multiplication by a symplectic matrix only changes M by symplectic similarity on the target coordinates. This geometric theorem allows off-diagonal, mixed-mode gains; it is the environmental mixer, not in general the pair of original gains, that becomes passive under (9).

**Theorem 3 (matrix quantum Darmois–Skitovich).** Let \(S=\begin{pmatrix}A&C\\B&D\end{pmatrix}\) be a symplectic transformation on two s-mode parties, all four blocks real invertible. If two arbitrary normal states \(\rho_1,\rho_2\) are input in product and the output under its Gaussian unitary is product, both inputs are Gaussian, and both outputs are Gaussian. Conversely for Gaussian inputs the product condition is exactly \(A^TV_1C+B^TV_2D=0\). Means are arbitrary. No moments are assumed until Gaussianity is proved. For pure inputs with pure product output the transformation is equivalent under local Gaussian unitaries on the two parties before and after to a complex-linear orthogonal passive transformation.

**Theorem 4 (strong comparison stability).** In every admissible case of Theorem 1, if arbitrary normal CPTP maps \(\mathcal D_n\) have
\[
\sup_{\rho:\operatorname{Tr}N\rho\le E}
\|\Phi_2(\rho)-\mathcal D_n\Phi_1(\rho)\|_1\longrightarrow0
\quad\text{for one }E>0,
\]
then \(\mathcal D_n\) converge strongly on trace class to the unique \(\mathcal D\), and in every intermediate energy-constrained diamond norm. The converse holds as well. If Theorem 1's conditions fail, the infimum of this error over all CPTP comparators is strictly positive for every \(E>0\).

The main proof is §2's finite difference lemma independent of symplectic coordinates. The full relative defect excludes an arbitrary unchanged block, thus genuinely all source environmental modes are forced Gaussian. No claim about arbitrary quantum capacity or singular relative gain comparison follows.

## 2. Product rigidity without moments

We prove Theorem 3 independently of a particular passive network.

### 2.1 A local two-function difference lemma

Suppose continuous complex-valued functions f,h near zero in \(\mathbb R^n\), f(0)=h(0)=0, satisfy for sufficiently small x,y
\[
f(x+y)+h(x+Ry)=f(x)+f(y)+h(x)+h(Ry),                                      \tag{10}
\]
where real R and \(R-I\) are invertible. Then both f and h are quadratic polynomials locally (including possible linear terms).

Indeed apply mixed finite differences \(\Delta_a^x\Delta_b^y\) to (10):
\[
(\Delta_a\Delta_b f)(x+y)+(\Delta_a\Delta_{Rb}h)(x+Ry)=0.                 \tag{11}
\]
All differences are defined uniformly on small balls in x,y,a,b. Since \(R-I\) is invertible, the map from (x,y) to \((u,v)=(x+y,x+Ry)\) is invertible. Its image of any sufficiently small product neighborhood contains another product neighborhood in (u,v). Thus for all sufficiently small a,b, the first summand in (11) is constant in u on a fixed small ball, and the second constant in v on a fixed small ball. Taking a further small difference gives \(\Delta_c\Delta_a\Delta_b f(u)=0\), and similarly for h (as R is invertible). This implies all third distributional derivatives vanish on a fixed smaller ball: divide by three step sizes in each chosen coordinate and pass to zero against compactly supported smooth tests, using continuity. One can equivalently mollify on a still smaller ball and take ordinary derivatives. Each local mollification is a polynomial of degree at most two; the finite-dimensional space of such polynomials is closed under local uniform convergence (or recover coefficients by evaluation at a fixed unisolvent finite set). Thus f and h themselves are locally quadratic. ∎

### 2.2 Quadrature characteristic functions extend local Gaussian laws globally

A normal state has continuous characteristic function equal to 1 at 0, and \(\chi(-z)=\overline{\chi(z)}\). A local continuous logarithm can therefore be chosen uniquely near zero with value zero. If this logarithm is quadratic, the symmetry implies
\[
\chi(z)=\exp(i m^T z-z^T V z/4)
\quad\text{near zero}
\]
for real m and real symmetric V. Also \(V\ge0\) by \(|\chi|\le1\). Fix any real phase-space direction z. Stone's theorem for the one-parameter Weyl group \(W(tz)\) identifies \(t\mapsto\chi(tz)\) with the ordinary characteristic function of a real probability variable \(X_z\) under the spectral law of its selfadjoint quadrature. Locally it is a Gaussian law, possibly degenerate.

We check why this determines the real law globally even without any assumed moments. For every integer \(k\ge1\) and nonzero t, consider the nonnegative expression
\[
\mathbb E\left[\left(\frac{2\sin(tX_z/2)}{t}\right)^{2k}\right].
\]
It is a finite linear combination of \(\chi(jtz)\), \(|j|\le k\), divided by \(t^{2k}\), by the binomial expansion of the exponential difference. For sufficiently small t it is exactly the corresponding expression for the local Gaussian law. That expression converges to its finite \(2k\)-th moment by dominated convergence. Fatou gives \(\mathbb E|X_z|^{2k}<\infty\). A second dominated-convergence application implies equality of the even moments; ordinary differentiation of the characteristic function (now justified by these moments) gives equality of every odd moment as well. Monotone convergence in the even power series for \(\cosh(aX_z)\) now gives
\[
\mathbb E\cosh(aX_z)=\mathbb E\cosh(aG)<\infty
\]
for every real a and the Gaussian G. Since \(e^{a|x|}\le2\cosh(ax)\) for \(a\ge0\), the probability law has exponential moments of all orders. Its moment-generating function and characteristic function are thus entire and their Taylor coefficients agree with the Gaussian. Equality holds for every real t. Applying this separately to every direction proves the multivariate Gaussian characteristic identity globally, which is the definition of a Gaussian normal state. This step uses only ordinary quadrature probability, not positivity of the Wigner function.

### 2.3 Matrix independence

For a Gaussian unitary in the stated convention, the product input transforms to characteristic
\(\chi_1(Az+Cw)\chi_2(Bz+Dw)\) on the two output parties. If output is product, its two marginals give the exact equality
\[
\chi_1(Az+Cw)\chi_2(Bz+Dw)
=\chi_1(Az)\chi_2(Bz)\chi_1(Cw)\chi_2(Dw).                               \tag{12}
\]
Take the local continuous logarithms \(f=\log\chi_1,g=\log\chi_2\) near zero. The resulting additive equality holds exactly near zero (the possible \(2\pi i\) integer is continuous and zero at the origin). Set \(x=Az\), \(y=Cw\), \(P=BA^{-1}\), \(Q=DC^{-1}\), \(R=P^{-1}Q\), and \(h(u)=g(Pu)\). All the blocks are invertible, making P,Q,R invertible. Also \(R-I\) is invertible: block matrix S is invertible, and its Schur complement \(D-BA^{-1}C=(Q-P)C\) is invertible. Then (12) becomes (10). §2.1 and §2.2 force \(\chi_1,\chi_2\) globally Gaussian. The outputs are Gaussian by the linear formula; product is exactly vanishing covariance off-diagonal block, as claimed. For pure inputs and pure product output, write covariance identities using symplectic positive square roots \(S_{\rm in,1},S_{\rm in,2},S_{\rm out,1},S_{\rm out,2}\). The matrix
\[
\widetilde S=(S_{\rm in,1}\oplus S_{\rm in,2})S
(S_{\rm out,1}^{-1}\oplus S_{\rm out,2}^{-1})
\]
is symplectic and by the covariance equality orthogonal; hence it commutes with the block complex structure, i.e. is passive. This proves Theorem 3. ∎

The classical Ghurye–Olkin (1962) theorem [8] generalizes Skitovich–Darmois to nonsingular matrix coefficients on independent classical vectors. Here the characteristic functions are quantum and do not have to be joint classical characteristic functions on the full symplectic space. Our proof combines the elementary two-input finite-difference argument with the fact that each one-dimensional restriction is classical. Cuesta [5, Thm. 7] gives the isotropic beam-splitter quantum version (and a quantitative stability theorem); Zhao–Zhuang [6] give a multimode mode-spreading **passive** network version. We credit these direct antecedents. The result here allows arbitrary real symplectic mixing, including active matrices, with four invertible equal-size blocks and internally correlated input states. We do not claim it is a stability improvement on Cuesta or a network result allowing singular subblocks.

## 3. From arbitrary comparison map to environmental factorization

The covariant comparison reduction follows the scalar and canonical parent proofs [1,2], but we reproduce all gain and symplectic signs for arbitrary matrices.

For any matrix X define the symplectic adjoint \(X^\#=J^{-1}X^TJ\). It obeys
\((AB)^\#=B^\# A^\#\) and \(\omega(X^\#x,z)=\omega(x,Xz)\). Since \(\operatorname{Ad}_{W(x)}\) on states gives the characteristic phase \(e^{i\omega(x,z)}\), equation (1) implies
\[
\Phi_i\operatorname{Ad}_{W(x)}
=\operatorname{Ad}_{W(X_i^\#x)}\Phi_i.
\]
If an arbitrary comparator \(\mathcal D\) exists, let
\[
D_y=\operatorname{Ad}_{W(-K^\# y)}\mathcal D \operatorname{Ad}_{W(y)}.
\]
For every y, \(D_y\Phi_1=\Phi_2\), because \(K^\#=X_2^\#(X_1^\#)^{-1}\). On bounded operators D_y^* is UCP. Average over boxes \(Q_R=[-R,R]^{2s}\) with normalized volume; operator matrix elements are measurable by strong continuity of Weyls and normality of D*. The integral defines UCP maps in the ultraweak sense (matrix positivity integrated), and their composition with \(\Phi_1\) remains exact. By compactness of norm-bounded ultraweak balls and Tychonoff take a subnet pointwise ultraweak limit T*. It is linear UCP by closedness, not assumed normal. The shifted-box normalized symmetric difference tends to zero for every fixed shift and bounds the resulting operator-norm difference by \(2\|L\|\) times the fractional symmetric difference on input test L. Thus T* is exactly covariant:
\[
T^*(W(K^\#x)^*LW(K^\#x))=W(x)^*T^*(L)W(x)
\]
for all x and bounded L. Moreover \(\Phi_1^*T^*=\Phi_2^*\), passing through the normal \(\Phi_1^*\).

Apply covariance to \(L=W(z)\). It says \(T^*(W(z))\) transforms under conjugation by every W(x) with the same phase as \(W(Kz)\). Multiplication by \(W(Kz)^*\) leaves an operator commuting with all Weyls. Irreducibility yields the scalar multiplier
\[
T^*(W(z))=\psi(z)W(Kz),\quad \psi(0)=1,\quad |\psi(z)|\le1.              \tag{13}
\]
The exact comparison identity gives
\[
\chi_{\sigma_2}(Y_2z)=\chi_{\sigma_1}(Y_1Kz)\psi(z),                      \tag{14}
\]
e.g. by testing a vacuum source input, whose Gaussian characteristic never vanishes, and cancelling that factor. Therefore \(\psi\) is continuous near zero by the ratio of the two continuous characteristic functions with denominator nonzero there.

Complete positivity of T* implies the positive semidefinite scalar matrix
\[
\big[\psi(z_j-z_i)e^{\,i z_i^T(J-K^TJK) z_j/2}\big]_{i,j}\ge0.           \tag{15}
\]
To verify the sign, apply complete positivity to the positive matrix \([W(z_i)^*W(z_j)]\); the image equals
\([e^{iz_i^TJz_j/2}\psi(z_j-z_i)W(K(z_j-z_i))]\). Conjugating this matrix on the left and right by the block diagonal unitaries \(W(K z_i)\) and their adjoints cancels the Weyl products and leaves (15) tensored with I. Choose F from (2). The function \(\psi(F^{-1}u)\) is thus positive of quantum Weyl type for J, normalized and continuous at zero. The regular quantum Bochner theorem [4, Lemmas 2–3] says it is the characteristic function of a normal density \(\eta\) in finite-mode Schrödinger/Fock representation. Alternatively the twisted positive kernel constructs a cyclic projective Weyl GNS representation, continuity at zero makes it regular on the cyclic span, and Stone–von Neumann with multiplicity makes its vector state a normal density after partial trace. This does not postulate normality of T* in advance.

Substitute \(v=Y_2z\) in (14). We obtain
\[
\chi_{\sigma_2}(v)=\chi_{\sigma_1}(Av)\chi_\eta(Bv),\qquad
A=Y_1 K Y_2^{-1},\quad B=F Y_2^{-1}.                                    \tag{16}
\]
The signed commutator sum (3) is verified directly:
\[
\begin{aligned}
A^TJA+B^TJB
&=Y_2^{-T}\{K^T(J-X_1^T J X_1)K+J-K^T J K\}Y_2^{-1}\\
&=Y_2^{-T}(J-X_2^T J X_2)Y_2^{-1}=J.
\end{aligned}
\]
Thus (16) is exactly the marginal of a symplectic mixing of \(\sigma_1\otimes\eta\). Conversely any normal density \(\eta\) satisfying (16) gives the CPTP comparator (6) by the embedding \((K,F)\). No argument so far has assumed the original comparator covariant, Gaussian or energy limited.

## 4. Purity implies both environmental inputs are Gaussian

The symplectic embedding \(\binom AB\) has a symplectic orthogonal complement of dimension \(2s\), nondegenerate because the image itself is nondegenerate by (3). Choose its symplectic basis, writing the remaining columns as \(\binom CD\). Then \(S=\begin{pmatrix}A&C\\B&D\end{pmatrix}\) is symplectic on the two parties. In our full-defect case A,B invertible. Symplectic orthogonality gives \(A^TJC+B^TJD=0\); hence Dv=0 implies Cv=0, which is impossible for nonzero v since S invertible. Thus D invertible and so is C by the same relation. The hypotheses of Theorem 3 hold.

Write both normal densities \(\sigma_1,\eta\) as countable positive spectral sums of orthonormal pure states (ignore zero weights). Their product is a convex mixture of pure product terms. Under the Gaussian unitary, (16) says that the first output marginal of the mixture equals the prescribed pure \(\sigma_2\). Every summand of positive weight has the same pure marginal: test the projection onto its orthogonal complement, whose zero total expectation forces zero in every positive term. A pure bipartite vector with pure first marginal is product. Thus each pure spectral-component pair yields pure product output, and Theorem 3 forces both component inputs pure Gaussian. It also forces the common target \(\sigma_2\) pure Gaussian.

Fix any one spectral component \(\eta_b\) of \(\eta\). It is Gaussian, hence \(\chi_{\eta_b}(Bv)\) never vanishes. For every component \(\sigma_{1,a}\) the same target identity (16) holds with \(\sigma_1,\eta\) replaced by \(\sigma_{1,a},\eta_b\). Since A invertible, division shows that all \(\sigma_{1,a}\) have identical characteristic functions. Fourier-Weyl injectivity of trace class implies the states identical. Distinct positive components in a spectral expansion are orthogonal, so there is only one: the source is pure Gaussian. Fix it and repeat the argument using B invertible and its nowhere-zero Gaussian characteristic to see that \(\eta\) itself is pure Gaussian. Thus arbitrary mixed-source noise has been ruled out, not merely Gaussian mixed sources.

## 5. Exact covariance and geometric criteria

The Gaussian means and covariance of (16) give exactly (7). For necessity write \(S_1=V_1^{1/2}\), \(S_2=V_2^{1/2}\), \(S_\eta=V_\eta^{1/2}\), all symplectic. Let \(A'=S_1 A S_2^{-1}\), \(B'=S_\eta B S_2^{-1}\). Equations (3) and (7) become
\[
A'^TA'+B'^TB'=I,\qquad A'^TJA'+B'^TJB'=J.                                \tag{17}
\]
The Euclidean isometric embedding \(U=\binom{A'}{B'}\) satisfies \(U^T\mathcal J U=J\) where \(\mathcal J=J\oplus J\) is an orthogonal complex structure. For each v, \(\|\mathcal J Uv\|=\|v\|=\|UJv\|\) and \(U^*\mathcal J Uv=Jv\), so the orthogonal projection of \(\mathcal J Uv\) onto \(\operatorname{im}U\) equals UJv and has its full norm. Thus \(\mathcal J Uv=UJv\). In particular \(A'J=JA'\), \(B'J=JB'\); invertibility of B' gives \(I-A'^TA'=B'^TB'>0\). This proves (5).

Conversely assume both states pure Gaussian and (5). Put \(L=I-A'^TA'>0\). It commutes with J since A' and its transpose do. Set \(B_0=B S_2^{-1}\). The symplectic relation gives
\[
B_0^T J B_0=J-A'^T J A'=JL .
\]
Thus \(S_\eta=L^{1/2}B_0^{-1}\) is real symplectic:
\[
S_\eta^T J S_\eta
=B_0^{-T}JL B_0^{-1}=J.
\]
It follows that \(S_\eta^T S_\eta=B^{-T}S_2^T L S_2 B^{-1}\) is a positive pure Gaussian covariance, precisely (7). Choose this Gaussian and the mean in (7); characteristic equality (16) follows, producing the actual comparator. This completes the existence and formula in Theorem 1.

For Theorem 2, \(M=J^{-1}A^TJA\) satisfies \(M^T J=JM\), i.e. symplectic self-adjointness. Under \(A'=S_s A S_t^{-1}\) with symplectic S_s,S_t, its transformed value is \(M'=S_t M S_t^{-1}\). If comparison occurs, (5) gives \(M'=A'^TA'\), real positive definite with all eigenvalues <1; hence (8). Conversely if (8) holds, distinct real eigenspaces are symplectically orthogonal because \(M^TJ=JM\). Since their direct sum is the whole phase space and J nondegenerate, J restricts nondegenerately to each eigenspace; each therefore has even dimension. Choose symplectic bases there and express their coordinates by \(S_t\), so
\[
S_t M S_t^{-1}=\Delta=\bigoplus_j\lambda_j I_2,\qquad0<\lambda_j<1.
\]
Then \(A_0=A S_t^{-1}\), \(B_0=B S_t^{-1}\) obey \(A_0^TJA_0=J\Delta\) and \(B_0^TJB_0=J(I-\Delta)\). Set
\[
S_s=\Delta^{1/2}A_0^{-1},\qquad S_e=(I-\Delta)^{1/2} B_0^{-1}.
\]
Both are symplectic by direct congruence. This is exactly (9), \(a_j=\sqrt{\lambda_j}\). Choose source/target pure Gaussian covariances \(S_s^T S_s,S_t^T S_t\) (zero means suffice). They satisfy (16) with pure Gaussian \(\eta\) of covariance \(S_e^T S_e\), proving existence of some environments. Conversely (9) implies (8).

A useful form independent of congruence factors: \(M\) is similar to \(\widehat{M}=(J-X_2^TJX_2)^{-1} K^T(J-X_1^TJX_1)K\) by conjugacy with Y_2 (an ordinary similarity, not necessarily symplectic). Precisely
\[
M=Y_2\widehat M Y_2^{-1}.                                                  \tag{18}
\]
This follows since \(Y_2^T J Y_2=J-X_2^TJX_2\), so \(J^{-1}Y_2^{-T}=Y_2(J-X_2^TJX_2)^{-1}\). Thus (8)'s eigenvalues and diagonalizability can be checked directly on the gain matrices, and no choice of Y_2 changes the criterion.

## 6. Uniqueness and strong stability

In every admissible case both environmental noises are Gaussian, and \(\Phi_1\) is Gaussian. Its vacuum output \(\omega=\Phi_1(|0\rangle\langle0|)\) is a normal Gaussian state. The gain is invertible, so the channel's range contains the full displacement orbit of \(\omega\). By Werner's quantum Wiener theorem [7 and prior companion 3, §3], this orbit's linear span is trace-norm dense because the characteristic function is Gaussian and nowhere zero. Any two bounded linear CPTP comparators agree on the range of \(\Phi_1\) by their comparison identities, hence agree on every trace-class operator. In particular the explicit Gaussian (6) is the only normal comparator, without claiming uniqueness of physical dilations.

We recall the short strong compactness proof from [3, §5], whose hypotheses here are exactly an invertible-gain displacement-covariant source, composition convergence on one positive number budget, and uniqueness of any exact limiting comparator. If composition error tends uniformly to zero on one positive energy budget, mixing any finite-energy input with enough vacuum yields pointwise trace-norm convergence on every finite-energy input. Approximation by normalized finite number projections and the uniform bound two for the CPTP difference maps then gives convergence on all states. For any source output \(\rho=\Phi_1(|0\rangle\langle0|)\) choose a countable dense family of Weyl displacements and positive weights summing to one, and mix their displaced-vacuum *input* preimages. The resulting state \(\zeta_*\) has faithful output \(\rho_*=\Phi_1(\zeta_*)\): a vector orthogonal to all displaced output support vectors is zero by the weak resolution \(\int W(x)\rho W(x)^* dx/(2\pi)^s=I\). Thus candidate images \(\mathcal D_n(\rho_*)\) converge in trace norm to \(\Phi_2(\zeta_*)\). Every state supported on a finite spectral subspace of \(\rho_*\) is dominated by a fixed multiple of \(\rho_*\), so positivity gives uniform trace tightness of its candidate outputs. Gentle finite-rank projection and finite-dimensional compactness give total boundedness. Every state is approximated by such finite spectral-cutoff states, yielding precompactness for every candidate output. A diagonal argument on a countable dense set and trace-norm contractivity then produce, on every subsequence, a further subsequence of normal CPTP maps strongly convergent on all trace-class operators. Positivity of each finite matrix amplification passes to the limit in trace norm; the limit is CPTP. All-state composition convergence makes it an exact comparator. Thus if none exists the original supposition is impossible, proving strict positive infimal error; when admissible its uniqueness makes the whole sequence converge strongly.

Finally the intermediate finite-number cutoff \(P_{\le M}\) leaves tail mass at most \(E'/(M+1)\) uniformly on states with arbitrary reference and constrained intermediate energy E'. The gentle estimate and CPTP contractivity bound the difference discarded by compression by \(4\sqrt{E'/(M+1)}\); on the finite input block strong convergence is uniform in diamond norm by expanding in matrix units. Taking first the sequence limit then \(M\to\infty\) gives convergence in every constrained diamond norm. Conversely the input signal energy ball is trace-norm compact, hence so is its image under \(\Phi_1\); uniformly bounded maps converging pointwise converge uniformly on that compact image. This establishes Theorem 4 with no constraint on intermediate output energy or approximating maps. Faithful-state compactness and the general strong/ECD equivalence are known to Shirokov; [3] provides the specific comparison recovery argument. No new general compactness theorem or rate is claimed.

## 7. Limits and antecedents

Theorem 1 imports the normal linear channel framework and covariant-twirl mechanism but does not assume a covariant comparator. Theorem 3 is a matrix quantum analogue of the two-input Ghurye–Olkin characterization; the proof does not import a stronger full-symplectic version from prior work. Pure-target comparison in the full-defect regime is fully decided by finite-dimensional Gaussian covariances once both states are shown Gaussian. The matrix condition (8) also decides whether any suitable pure noise pair exists for arbitrary prescribed gain matrices, without simultaneous mode assumptions. In particular it rules out real eigenvalues outside (0,1), nonreal eigenvalues, and nontrivial Jordan blocks. The pure-input/target covariance admissibility is more restrictive than the geometric existence test because the actual given Gaussian covariances need not be the compatible ones.

The zero or singular comparator defect (which can contain actual unchanged degrees of freedom, plus classical radical noise), singular source gains/defects, and different input/output mode counts require separate analysis. The canonical predecessor [1] covers many of those singular comparator cases under diagonal canonical assumptions; our current theorem does not replace that part. No universal capacity formula, arbitrary multimode anti-degradability classification without assumptions on both relative gains, or finite-energy estimates on candidate channel outputs follow.

## References

[1] Complete canonical linear bosonic channel order with pure target noise: attenuators, amplifiers and conjugators, Jan. 2, 2027. https://github.com/blakestone-x/math/blob/5c418ebfa4cd7f738248da2dc47498c14687d719/Mathematical-Physics/CarusoGiovannettiHolevo-CuestaHe-CanonicalPureTargetLinearBosonicChannels-FullPostprocessingPreorder-MixedSourceMaximality-AmplifierConjugator-20270102/proof.md

[2] Complete anisotropic postprocessing order for pure-environment bosonic attenuation, Jan. 2, 2027. https://github.com/blakestone-x/math/blob/fbbb52f6ccc2c056ec98f3b0042bae555f33aab1/Mathematical-Physics/CarusoGiovannettiHolevo-CuestaHe-AnisotropicPureBosonicAttenuators-ExactPostprocessingPreorder-ModeDependentDegradabilityBlockRigidity-20270102/proof.md

[3] Unique canonical bosonic channel comparators and their strong energy-constrained stability, Jan. 2, 2027. https://github.com/blakestone-x/math/blob/a8a7d107e3735730a7786c7538ca895fc5530b4a/Mathematical-Physics/CarusoGiovannettiHolevo-CuestaHe-CanonicalBosonicChannelComparators-ExactUniqueness-StrongEnergyConstrainedStability-20270102/proof.md .

[4] L. Lami, K. K. Sabapathy, A. Winter, All phase-space linear bosonic channels are approximately Gaussian dilatable, New J. Phys. 20 (2018), 113012, arXiv:1806.11042, Lemmas 2–3. https://arxiv.org/abs/1806.11042

[5] J. Cuesta, A stable quantum Darmois-Skitovich theorem, J. Math. Phys. 61 (2020), arXiv:1902.05298, Thm 7. https://arxiv.org/abs/1902.05298

[6] X. Zhao and Q. Zhuang, Efficient learning of bosonic unitaries beyond the Gaussian class, July 30 2026, arXiv:2607.27534v1, multimode passive-network quantum Darmois–Skitovich theorem. https://arxiv.org/abs/2607.27534

[7] R. F. Werner, Quantum harmonic analysis on phase space, J. Math. Phys. 25 (1984), 1404–1411; J. Kiukas, P. Lahti, J. Schultz, R. F. Werner, Characterization of informational completeness for covariant phase space observables, J. Math. Phys. 53 (2012), 102103, Prop. 4(1). https://arxiv.org/abs/1204.3188

[8] S. G. Ghurye and I. Olkin, A characterization of the multivariate normal distribution, Ann. Math. Statist. 33 (1962), 533–541 (matrix-coefficient classical antecedent). https://www.jstor.org/stable/2237532

[9] F. Caruso, J. Eisert, V. Giovannetti and A. S. Holevo, Multi-mode bosonic Gaussian channels, New J. Phys. 10 (2008), 083030. General Gaussian channel normal forms and weak complements. https://doi.org/10.1088/1367-2630/10/8/083030

**Audit record.** Root, prior and discovery independently cold HARD on the complete 31,501-byte mathematical manuscript. Current primary direct searches revealed Cuesta2019 isotropic Theorem 7, Zhao–Zhuang2026 passive multimode Proposition S7, Caruso–Eisert–Giovannetti–Holevo Gaussian normal forms, and Lami–Sabapathy–Winter general linear CP representation; none matches the full-block arbitrary-symplectic matrix quantum independence theorem or actual arbitrary-gain pure-target comparator classification. Classical Ghurye–Olkin matrix characterization is credited explicitly. Prior fresh cached live WRS14,045/AIRR5,340 exact broad titles/abstract aliases zero for general linear pure-target, nonpassive DS, or Ghurye–Olkin comparison; root fresh full own broad aliases zero apart our published canonical parents. Final edits are immutable parent citation and this receipt only. No externally refereed priority claim.
