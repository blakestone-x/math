# Pure-target comparison of general linear bosonic channels at singular relative defect: a complete symplectic block classification

Research manuscript, January 2, 2027. Companion to the full-defect theorem [1].

## 1. Result

Consider two s-mode linear bosonic channels
\[
\chi_{\Phi_i(\rho)}(z)=\chi_\rho(X_i z)\chi_{\sigma_i}(Y_i z),\quad
X_i^TJ_sX_i+Y_i^TJ_sY_i=J_s,\quad i=1,2,                               \tag{1}
\]
where X_i,Y_i real invertible, \(J_s=\bigoplus_{j=1}^s\begin{pmatrix}0&1\\-1&0\end{pmatrix}\), Weyl convention \(W(z)W(w)=e^{-iz^TJ_sw/2}W(z+w)\). The normal source environmental state \(\sigma_1\) can be arbitrary mixed and the normal target environmental state \(\sigma_2\) is pure; no finite-energy or other moment assumption. Keep the full nonsingular source and target defects of [1], but now allow **every rank of the relative defect**
\[
K=X_1^{-1}X_2,\qquad D_K=J_s-K^T J_s K,\qquad \operatorname{rank}D_K=2r,\quad0\le r\le s.
\]
Factor the real skew form by a full-row-rank \(F:\mathbb R^{2s}\to\mathbb R^{2r}\) with \(F^T J_r F=D_K\). Choose \(L:\mathbb R^{2s}\to\mathbb R^{2(s-r)}\) so that \(\binom FL\) is invertible. Such a pair is obtained by the real congruence normal form for an alternating form. In the extreme cases omit the empty component. Put
\[
A=Y_1 K Y_2^{-1},\qquad B=F Y_2^{-1},\qquad T=L Y_2^{-1}.
\]
Then A invertible, B surjective, \(\binom BT\) invertible, and
\[
A^T J_s A+B^T J_r B=J_s.                                                 \tag{2}
\]
Define
\[
M=J_s^{-1}A^T J_s A,\qquad
\widehat M=(J_s-X_2^T J_s X_2)^{-1} K^T(J_s-X_1^T J_s X_1)K.              \tag{3}
\]
By [1, §5], \(M=Y_2\widehat M Y_2^{-1}\). Real eigenvalues and diagonalizability can thus be checked directly on the gains.

**Theorem 1 (complete geometry).** The following are equivalent:

(a) For these prescribed gains some normal pure target noise and some normal source noise yield a CPTP comparison \(\Phi_2=\mathcal D\Phi_1\).

(b) M is diagonalizable over \(\mathbb R\) with all eigenvalues in \((0,1]\). Its eigenvalue-1 multiplicity is exactly \(2(s-r)\).

(c) There are real symplectic matrices \(S_s,S_t\) on s modes and \(S_e\) on r modes such that, with inactive \(s-r\) modes first,
\[
S_s A S_t^{-1}=I_{2(s-r)}\oplus H,\qquad
S_e B S_t^{-1}=(0,\ G),                                                   \tag{4}
\]
where \(H=\bigoplus_{j=1}^r a_j I_2\), \(G=\bigoplus_{j=1}^r\sqrt{1-a_j^2}I_2\), \(0<a_j<1\). Every eigenvalue of M has even multiplicity. The numbers \(a_j^2\) are exactly its eigenvalues below 1, paired according to multiplicity.

**Theorem 2 (actual environmental states).** Assume the geometric condition holds. Fix any simultaneous symplectic normalization (4) and define
\(\chi_{\widetilde\sigma_1}(z)=\chi_{\sigma_1}(S_s^{-1}z)\),
\(\chi_{\widetilde\sigma_2}(z)=\chi_{\sigma_2}(S_t^{-1}z)\).
A CPTP comparator exists if and only if:

1. The source is pure, and both transformed states factor over inactive modes and the active mode groups of equal a_j (each group may have arbitrarily many internally correlated modes).
2. On the inactive sector their pure states coincide up to a Weyl displacement, and can be entirely non-Gaussian with no moment assumptions.
3. On each active group each state is pure Gaussian (arbitrary means), with identical covariance in the two states.

The existence of a comparator is independent of the choice of simultaneous normalization (4). When the conditions hold there is an explicit **Gaussian comparator** even if the unchanged environments are non-Gaussian, whose multiplier is of the form
\[
\psi(z)=e^{i\lambda^TLz}\chi_\eta(F z)                                    \tag{5}
\]
for a deterministic classical radical vector \(\lambda\) and a normal pure Gaussian auxiliary density \(\eta\) on r modes. In particular mixed source → pure target comparison is impossible throughout this entire nonsingular-source/target regime, not just at full relative defect.

**Theorem 3 (global uniqueness and strong stability).** In every admissible case the Gaussian comparator constructed in (5) is the only normal CPTP comparator on the entire intermediate receiver state space, even at intermediate relative-defect rank with arbitrary non-Gaussian inactive environment and open characteristic zero sets. If arbitrary normal CPTP maps approximate its composition on one fixed positive initial signal energy budget, they converge strongly on trace class and in every positive intermediate energy-constrained diamond norm. Conversely strong convergence implies vanishing composition error uniformly on the given budget. If the comparison conditions fail, that infimal composition error over all normal CPTP maps is strictly positive on every positive signal energy budget.

For r=0 the state condition is only displacement and symplectic transformation of the same arbitrary pure environment; r=s recovers the full-defect theorem [1]. Theorem 3 covers the remaining intermediate ranks without a Gaussian source requirement.

Theorem 1 allows all noncommuting real gain matrices of equal finite mode count subject to full source and target defects; the possible failure of simultaneous mode-wise gain diagonalization is not a restriction. It is their **environmental** comparison mixer that acquires the exact passive-block form.

## 2. Covariant reduction with classical radical

Use §3 of [1] to twirl an arbitrary comparator to a pointwise ultraweak UCP limit, without assuming the limit normal. This argument uses only invertibility of X_1, exact composition, Weyl covariance and Følner boxes, and before any use of full relative defect establishes
\[
T^*(W(z))=\psi(z)W(Kz),\quad
\chi_{\sigma_2}(Y_2 z)=\chi_{\sigma_1}(Y_1 K z)\psi(z),
\]
together with complete-positivity matrix condition
\[
[\psi(z_j-z_i)e^{\,i z_i^TD_K z_j/2}]_{i,j}\ge0,\qquad \psi(0)=1.
\]
The characteristic ratio gives continuity of \(\psi\) at zero.

We use the regular mixed symplectic defect Bochner disintegration proved in [2, Lemma 1]. It applies to the present arbitrary skew form by the real linear coordinates \((F,L)\), putting it in block form \(J_r\oplus0\). It gives a probability measure \(\mu\) on the classical radical dual \(\mathbb R^{2(s-r)}\) and a measurable family of normal quantum densities \(\eta_\lambda\) on r modes such that
\[
\psi(z)=\int e^{i\lambda^T Lz}\chi_{\eta_\lambda}(Fz)\,\mu(d\lambda).       \tag{6}
\]
Briefly, the positive kernel builds a regular cyclic Weyl GNS representation. The nondegenerate CCR part is the Schrödinger representation with multiplicity by Stone–von Neumann; the commuting radical unitaries act in its multiplicity space and have a joint spectral measure. Partial tracing that measure against the cyclic vector gives a positive trace-class-valued measure, whose scalar trace and countable matrix-entry Radon–Nikodym derivatives give the measurable density family. The full measure is normalized and no moment condition imposed. Conversely (6) defines a normal multiplier channel by the actual symplectic coupling of quantum part and classical random shifts; in particular the deterministic case (5) is normal. The quantum coupling realizes the symplectic embedding \(\binom KF\), equivalently \(K^T J_s K+F^T J_r F=J_s\), as part of a finite-dimensional symplectic transformation. The phase \(e^{i\lambda^TLz}\) is an output displacement (nondegeneracy of \(J_s\)).

Substitute \(v=Y_2 z\) into the comparison identity to obtain
\[
\chi_{\sigma_2}(v)=\int e^{i\lambda^T Tv}
\chi_{\sigma_1}(Av)\chi_{\eta_\lambda}(Bv)\,\mu(d\lambda).                \tag{7}
\]
For each lambda, the integrand is a normal state's characteristic function: by (2), the embedding \(\binom AB\) extends to a symplectic transformation on s+r modes and the product environmental state mixes to a first marginal, followed by the radical displacement. The integral is the characteristic function of their normal convex mixture. Measurability follows from the trace-class-valued density family, linear continuous channel maps and strong continuity of displacements.

By target purity every conditional marginal of positive measure is exactly \(\sigma_2\) for almost every lambda. Indeed test the positive projection \(I-\sigma_2\); zero integral of nonnegative expectations forces zero almost surely, which implies equality to the pure target. Fix one lambda in this full-measure set and undo its radical phase. Then
\[
\chi_{\sigma_2'}(v)=\chi_{\sigma_1}(Av)\chi_{\eta_\lambda}(Bv),              \tag{8}
\]
where \(\sigma_2'\) pure displaced target. Select arbitrary positive-weight pure spectral components of \(\sigma_1\) and \(\eta_\lambda\). By the same rank-one marginal argument as above every pair of components has first marginal \(\sigma_2'\), so the corresponding pure joint output is product. The proof below shows the auxiliary pure component Gaussian and identifies the non-Gaussian unchanged source block exactly. Once that is shown, keeping one Gaussian auxiliary component fixed and comparing (8) for every source spectral component gives identical source characteristic functions (A invertible, auxiliary characteristic nowhere zero). Thus \(\sigma_1\) must be pure. For r=0 the auxiliary is the trivial state and (8) is already a symplectic unitary, since \(A^TJ_sA=J_s\). All the conclusions in that case follow directly. We assume \(1\le r<s\) below; r=s covered by [1], or by the same argument.

## 3. Partial matrix product rigidity

Complete the embedding (2) symplectically:
\[
\mathcal S=\begin{pmatrix}A&C\\ B&D\end{pmatrix}
\quad\text{on }\mathbb R^{2s}\oplus\mathbb R^{2r}.
\]
Here C has dimension \(2s\times2r\), D square size \(2r\).
Symplectic orthogonality \(A^TJ_s C+B^T J_r D=0\) with A invertible implies that D has trivial kernel (otherwise C has the same kernel vector, contradicting invertibility of \(\mathcal S\)). Hence D invertible. Since B is surjective, the same identity implies C injective. No nondegeneracy of \(C^T J_s C\) is assumed at this stage.

Take one pure component pair from §2, represented by input vectors \(u\in\mathcal H_s, v\in\mathcal H_r\) and pure product outputs \(u'\in\mathcal H_s,v'\in\mathcal H_r\). The characteristic functions satisfy the product identity
\[
\chi_u(Az+Cw)\chi_v(Bz+Dw)
=\chi_u(Az)\chi_v(Bz)\chi_u(Cw)\chi_v(Dw).                               \tag{9}
\]
Let \(f=\log\chi_u\), \(g=\log\chi_v\) be continuous local logs vanishing at zero. Set \(x=Az,\ t=Dw,\ P=BA^{-1},\ Q=CD^{-1}\). Then P surjective, Q injective. The local additive equation becomes
\[
f(x+Qt)+g(Px+t)=f(x)+g(Px)+f(Qt)+g(t).                                  \tag{10}
\]
Apply mixed finite differences in x,t in directions a,b:
\[
(\Delta_a\Delta_{Qb} f)(x+Qt)+(\Delta_{Pa}\Delta_b g)(Px+t)=0.            \tag{11}
\]
The map \((x,t)\mapsto (x+Qt,Px+t)\) is invertible, by invertibility of \(\mathcal S\) and A,D. Its image of a neighborhood contains a product neighborhood. Thus each summand in (11) is constant in its independent position variable on a fixed small ball, uniformly for small increments a,b. Surjectivity of P (using any bounded linear right inverse to realize small increments) makes every third difference of g vanish locally. As in [1, §2.1] its local logarithm is quadratic. Restricting a to range Q shows that third differences of \(w\mapsto f(Qw)\) also vanish locally, hence it too is quadratic (even if range Q is not yet known to be symplectic).

The complementary output characteristic is
\(\chi_{v'}(w)=\chi_u(Cw)\chi_v(Dw)\). Since \(C=QD\), its local logarithm is quadratic as well. By the exact local-to-global quadrature moment argument of [1, §2.2], both v and v' are globally Gaussian. That argument applies because each one-dimensional restriction is an ordinary probability characteristic, with even finite moments obtained by Fatou from \((2\sin(tX/2)/t)^{2k}\), and all exponential moments then by summing the cosh series; thus no moment assumption is required. Both v,v' are pure Gaussians, since the selected pair and outputs are pure.

So far the active part of u is not described: it is precisely the next annihilator argument that gives a **symplectic** active subsystem and an actual factorization, rather than just Gaussian quadrature data.

## 4. Pure output vacuum induces an active source symplectic subsystem

### 4.1 Centering and domain issues

Apply local Gaussian transformations on the auxiliary input and complementary output to bring their pure Gaussian covariances to the identity. Their means may then be centered by local input displacements: all source quadrature distributions along range C have finite second moments. To justify this before any manipulation of unbounded fields, for every w the complementary quadrature spectral distribution is the law of the sum of the independent source and auxiliary quadratures \(R_s(Cw)\) and \(R_r(Dw)\) in the product input (\(W(tz)=e^{itR(z)}\)). The sum and the auxiliary term are Gaussian, hence have finite second moments, and \(x^2\le2(x+y)^2+2y^2\) under their product spectral measure gives finite second moment for the source along Cw. In vector terms this means \(u\in\operatorname{Dom}R_s(Cw)\). Its mean is a linear functional on range C: on the common domain the sum of two such fields agrees with the closed field of the summed coefficient vector (the standard Schrödinger first-order differential fields, equality in distributions and hence on maximal field domain). Equivalently the linear mean along C follows immediately from the local quadratic logarithm of \(f(Cw)\) shown in §3. Since C injective, any such linear functional on range C extends to all source coordinates and can be realized by a Weyl displacement. Choose the source displacement to cancel these means, and center the auxiliary input. Output complementary means then vanish by linearity. The target output is changed only by a displacement. We henceforth work in these whitened and centered coordinates, still writing A,B,C,D for the transformed blocks; invertibility and symplectic conditions persist. The auxiliary input and complementary output are now the exact vacuum vectors.

For any w, pullback of the output complementary field under the Gaussian unitary is
\[
R_s(Cw)\otimes I+I\otimes R_r(Dw).
\]
This is the strongly commuting tensor sum of selfadjoint operators by the product Weyl representation. The product input lies in both individual domains: the auxiliary vacuum trivially so, the source by the preceding spectral law argument. Thus the following linear combinations act as unbounded operators on the actual vectors, not just formal symbols.

### 4.2 Source annihilators and their positive Gram matrix

Let \(e_{q_j},e_{p_j}\) denote the standard real phase-space basis of the complementary r modes. Its annihilator \(a_j=(R_r(e_{q_j})+iR_r(e_{p_j}))/\sqrt2\) kills the complementary vacuum. Pulling back yields
\[
0=(L_j\otimes I+I\otimes M_j)(u\otimes|0\rangle),\quad
L_j={R_s(Ce_{q_j})+iR_s(Ce_{p_j})\over\sqrt2},\quad
M_j={R_r(De_{q_j})+iR_r(De_{p_j})\over\sqrt2}.                            \tag{12}
\]
Here \(M_j|0\rangle\) is orthogonal to vacuum, since a linear centered field applied to vacuum has only one-photon component. Projecting (12) onto the orthogonal ancillary subspace forces \(M_j|0\rangle=0\); thus \(M_j\) is a linear combination of ordinary auxiliary annihilators alone. The remaining vacuum component gives \(L_j u=0\). All formal adjoints \(L_j^\dagger\) act on u because their two real fields do.

We give an explicit rigorous CCR form calculation for these domain vectors. For a,b real and a unit vector u in the domains of both real fields, with inner product conjugate linear in the first variable, take
\[
(st)^{-1}\langle u,\{[W(sa)-I][W(tb)-I]-[W(tb)-I][W(sa)-I]\}u\rangle.
\]
For the first term move the left factor to the first slot. Its adjoint difference divided by s converges in norm to \(-iR(a)u\), the right difference divided by t to \(iR(b)u\); hence the limit of the first term equals \(-\langle R(a)u,R(b)u\rangle\). Similarly the second term equals \(-\langle R(b)u,R(a)u\rangle\). On the other hand the Weyl product difference is exactly \(-2i\sin(st a^T J b/2) W(sa+tb)\), giving limit \(-i a^TJ b\). This proves the unambiguous formula
\[
\langle R(a)u,R(b)u\rangle-\langle R(b)u,R(a)u\rangle=i a^T J b.          \tag{13}
\]
No domain of products of two unbounded fields is needed.

Extend this form identity by sesquilinearity to our complex annihilator combinations. The formal commutator constants (computed by the symplectic coefficient pairing) satisfy
\[
[L_i,L_j]=0,\qquad
\Gamma_{ij}:=[L_i,L_j^\dagger]=\delta_{ij}-[M_i,M_j^\dagger].
\]
Indeed the full complementary annihilators have canonical CCR because the full embedding is symplectic; the auxiliary annihilators commute. In these formulas brackets denote scalar CCR bilinear constants, not an assertion of product domains. By (13),
\[
\Gamma_{ij}
=\langle L_i^\dagger u,L_j^\dagger u\rangle-\langle L_j u,L_i u\rangle
=\langle L_i^\dagger u,L_j^\dagger u\rangle .
\]
Hence \(\Gamma\ge0\). In fact \(\Gamma>0\). If singular, there are nonzero coefficients \(c_j\) with \(L=\sum_j c_j L_j\) both \(Lu=0\) and \(L^\dagger u=0\), choosing the conjugate coefficient vector in the nullspace of \(\Gamma\). Then the real and imaginary parts of L are real fields killing u. At least one is a nonzero real field: the \(2r\) vectors \(Ce_{q_j},Ce_{p_j}\) are independent because C injective, so a nonzero complex combination of the annihilator coefficients cannot have both real and imaginary parts zero. But no nonzero normal vector is an eigenvector of a nonzero quadrature field. By a real symplectic change of basis such a field is proportional to ordinary position; its spectral measures in \(L^2(\mathbb R^s)\) are absolutely continuous. This contradiction proves strict positivity of \(\Gamma\). This is the key fact excluding isotropic or mixed-sign active parts, without assuming finite source energy.

### 4.3 Exact factorization

Define the column of normalized source annihilators \(L^{(0)}=\Gamma^{-1/2}L\). Their c-number brackets are \([L_i^{(0)},L_j^{(0)}]=0\), \([L_i^{(0)},L_j^{(0)\dagger}]=\delta_{ij}\), and all annihilate u. Their selfadjoint real and imaginary field coefficients
\[
{L_j^{(0)}+L_j^{(0)\dagger}\over\sqrt2},\qquad
{L_j^{(0)}-L_j^{(0)\dagger}\over i\sqrt2}
\]
therefore form a standard symplectic embedded r-mode canonical field, by the scalar CCR computation from (13). These real coefficient vectors span range C because complex normalization is invertible and the original C columns are independent. In particular range C is **nondegenerate** for \(J_s\).

Extend this symplectic basis to the full source phase space, and use the corresponding Gaussian unitary to put the normalized fields into standard r-mode annihilation form, with inactive \(s-r\) modes as symplectic complement. The transformed source u is in the domains of the active annihilators and all annihilate it. Expanding in the standard active number basis and arbitrary inactive Hilbert space, \(\|a_j u\|^2=\sum_{\mathbf n}n_j\|u_{\mathbf n}\|^2=0\) forces every coefficient except \(\mathbf n=0\) to vanish. Thus the source is exactly
\[
|0\rangle_{\mathrm{active}}\otimes \varphi_{\mathrm{inactive}}
\]
for arbitrary pure inactive \(\varphi\). This Hilbert-space factorization is obtained from actual domain action, not from formal moment algebra. The auxiliary r modes are vacuum too.

## 5. The target split and passive normal form

In the transformed source coordinates let \(V_{\rm inact}\) be its inactive symplectic subspace (symplectic complement of range C). The full image of the complementary output columns \(\binom CD\) lies in active source \(\oplus\) auxiliary. Its symplectic orthogonal complement, the image of the target embedding \(\binom AB\), contains the entire inactive subspace \(V_{\rm inact}\oplus0\). Since the latter is nondegenerate, the target image splits symplectically as this inactive subspace plus a \(2r\)-dimensional nondegenerate piece in active source \(\oplus\) auxiliary. Pull this splitting back to the target variable space by the symplectic isomorphism \(\binom AB\). Choose target symplectic coordinates so its inactive part maps identically into the already chosen source inactive coordinates, and its active part maps into source active \(\oplus\) auxiliary. The resulting A,B have block form
\[
A'=\begin{pmatrix}I&0\\0&A_0\end{pmatrix},\qquad B'=(0,B_0),             
\]
with A_0,B_0 square and invertible (A invertible, B surjective). Thus the target state, from its exact characteristic formula, factors into the same inactive \(\varphi\) and an active Gaussian marginal (all active inputs vacuum). The active marginal must be pure because the target is pure. Whiten it by a local target active symplectic transformation, so covariance identity gives \(A_0^T A_0+B_0^TB_0=I\); the symplectic identity gives \(A_0^T J_r A_0+B_0^TJ_r B_0=J_r\). As in [1, §5], the stacked isometry intertwines the complex structures by exact projection norm equality. Thus A_0,B_0 are complex-linear invertible contractions.

In complex coordinates, polar decomposition and diagonalization of \(A_0^*A_0\) give unitary matrices on the active target and each of the two active input factors, bringing A_0 and B_0 simultaneously to positive diagonal a_j and \(\sqrt{1-a_j^2}\): if a target unitary diagonalizes \(A_0^*A_0\), it also diagonalizes \(B_0^*B_0=I-A_0^*A_0\), and left unitary polar factors remove the two remaining unitary matrices. These unitary mode transformations are real orthogonal symplectic, preserve all active vacua, and leave inactive state untouched. We have obtained exactly (4), with source and target active vacua and same arbitrary inactive pure state after the allowed input/output displacements.

Recall §2: fixing the auxiliary Gaussian pure component in this construction, all positive source spectral components give the same target via (8). Since A invertible and the Gaussian characteristic nowhere zero, all the source components coincide (trace-class Fourier-Weyl injectivity), so \(\sigma_1\) is pure. This recovers the claimed actual source purity, not merely the purity of one selected component. State-adapted symplectic coordinates and displacements obtained above are therefore for the **actual** source, and the actual target up to a displacement. They need not apply simultaneously to each auxiliary conditional component; for comparison existence one component suffices.

## 6. Fixed geometric coordinates, necessity and sufficiency

The symplectic normal form (4) implies the spectral condition (b) by the similarity rule \(M\mapsto S_t M S_t^{-1}\), giving \(I_{2(s-r)}\oplus H^2\). Conversely if (b) holds, \(M^T J_s=J_s M\) makes distinct real eigenspaces symplectically orthogonal; the diagonalizable direct sum and nondegeneracy of \(J_s\) imply every eigenspace nondegenerate, hence even-dimensional. Choose a symplectic coordinate map \(S_t\) arranging the eigenspaces into
\(\Delta=I_{2(s-r)}\oplus H^2\).
The multiplicity of the 1-eigenspace must be \(2(s-r)\) because \(I-M=J_s^{-1}B^T J_r B\) has rank \(2r\) (B surjective and \(B^T\) injective). Write \(A_0=A S_t^{-1}\), \(B_0=B S_t^{-1}\); then
\[
A_0^T J_s A_0=J_s\Delta,\qquad B_0^T J_r B_0=J_s(I-\Delta).
\]
Thus \(\ker B_0\) equals the inactive sector, by the same surjectivity/injectivity; its restriction \(B_a\) to the active part is invertible. Set \(S_s=\Delta^{1/2}A_0^{-1}\), \(S_e=G B_a^{-1}\), both symplectic by their direct congruences. This gives (4). Choosing source/target noises as their normalized vacua yields comparison via auxiliary vacuum, deterministic zero radical; more generally choose any identical inactive pure state. This proves (b)⇒(a) and completes Theorem 1.

To verify Theorem 2 in **any fixed** normal form (4), compare it with the state-adapted normal form in §5. Up to relabeling equal-dimension eigenvalue blocks, the target coordinate difference \(R_t=S_t^{\rm fixed}(S_t^{\rm adapted})^{-1}\) commutes with \(\Delta\), because both conjugate M to same eigenvalue-diagonal \(\Delta\). It is therefore block diagonal by distinct eigenvalues, with symplectic restrictions. The source difference \(R_s=S_s^{\rm fixed}(S_s^{\rm adapted})^{-1}\) satisfies \(R_s \Delta^{1/2}=\Delta^{1/2}R_t\). Since \(R_t\) commutes with \(\Delta^{1/2}\), this gives \(R_s=R_t\). Hence the same symplectic transformation acts on each block of the state-adapted source and target. Active vacua become pure Gaussians with identical covariance in their respective equal-a block; inactive arbitrary pure states remain identical up to transformed Weyl displacement. The source/target states still factor across these blocks and active means can be arbitrary from the prior centering displacements. This proves necessity in any fixed geometric normal form, without asserting a unique choice of coordinates.

Conversely in a fixed normal form, assume the pure factorization, inactive displacement equivalence, and common pure Gaussian covariance V_j in each active equal-a group. Choose the auxiliary pure Gaussian on r active modes with exactly these covariances in the normalized auxiliary coordinates. In characteristic equality, each active group's covariance is
\(a_j^2 V_j+(1-a_j^2)V_j=V_j\), and the inactive state is unchanged by the identity source factor. The means of the auxiliary and the classical radical vector can jointly realize any needed target displacement: before normalization, their contribution to the target characteristic is the linear functional \(m^T Bv+\lambda^T Tv\), whose coefficient spans all target linear functionals because \(\binom BT\) invertible. The intrinsic source/target displacements (including the inactive equivalence) can therefore be matched exactly. Restoring the inverse symplectic coordinates produces a normal pure Gaussian \(\eta\), deterministic radical \(\lambda\), and (7) with char multiplier (5) gives the CPTP comparator. This proves sufficiency and Theorem 2.

The full rank case r=s agrees with [1]: in the geometric simultaneous normalization the actual Gaussian covariance must split into equal-alpha groups and coincide for source and target; equivalently its transformed A' is complex-linear strict contraction. The new singular proof covers also defective M eigenvalue1 cases by **ruling them out**, and derives the actual inactive subsystem without assuming the relative-defect nullspace is symplectic in the original channel coordinates.

## 7. Gaussian comparator uniqueness without Gaussian source

**Lemma 2 (Gaussian comparator uniqueness on an arbitrary displacement orbit).** Let \(\rho,\omega\) be two arbitrary finite-mode normal states and \(K\) any invertible real phase-space matrix. Put \(\rho_x=W(x)\rho W(x)^*,\ \omega_y=W(y)\omega W(y)^*\) and \(K^\#=J^{-1}K^TJ\). Suppose a normal Gaussian CPTP channel D_0 has characteristic rule \(\chi_{D_0(a)}(u)=\chi_a(Ku)\psi_0(u)\) with Gaussian multiplier \(\psi_0(u)=e^{i m^Tu-u^T V u/4}\), and \(D_0(\rho_x)=\omega_{K^\#x}\) for every x. Then any normal CPTP D satisfying \(D(\rho_x)=\omega_{K^\#x}\) for every x is exactly D_0 on all normal states, even if \(\chi_\rho\) vanishes on open sets.

**Proof.** Write \(k=|\det K|=|\det K^\#|>0\) and \(d\mu(x)=dx/(2\pi)^s\). The standard weak resolution
\[
\int\rho_x\,d\mu(x)=I,\qquad
\int\omega_{K^\#x}\,d\mu(x)=k^{-1}I
\]
holds by Weyl orthogonality and the real invertible linear change of variables. In particular for every bounded positive operator Q,
\[
\int\operatorname{Tr}(Q\rho_x)\,d\mu(x)=\operatorname{Tr}Q\in[0,\infty],
\]
by monotone finite-rank approximation \(Q^{1/2}P_j Q^{1/2}\uparrow Q\), and likewise for the output orbit. If \(P\ge0\) finite rank, the exact orbit identity yields
\[
\operatorname{Tr}D^*(P)
=\int\operatorname{Tr}(D^*(P)\rho_x)\,d\mu(x)
=k^{-1}\operatorname{Tr}P .
\]
Normality of \(D^*\) and increasing finite-rank spectral approximation give the same identity for all positive trace-class P. The restriction \(H=k D^*|_{\mathcal T_1}\) is therefore a bounded completely positive trace-preserving map on trace class. Complete positivity follows by restriction of every finite matrix amplification, which preserves trace-class matrix entries. Its normal UCP dual F on bounded operators agrees with \(kD\) on trace class because for trace-class A,B,
\[
\operatorname{Tr}(A F(B))=\operatorname{Tr}(H(A)B)=k\operatorname{Tr}(D^*(A)B)
=k\operatorname{Tr}(A D(B)).
\]
Exactly the same construction gives \(H_0,F_0\) for D_0. Holevo [10, Lemma 2] gives the inverse-gain, determinant-scaled adjoint identity for a linear bosonic channel. We do not claim that identity as new; here the corresponding trace scaling for an arbitrary, not assumed covariant D follows from its exact orbit action, which is then sufficient to recover its full Weyl rule.

For a normal state a define its bounded weak operator Fourier integral
\[
L_a(z)=\int e^{-i x^TJz}\, W(x)a W(x)^* d\mu(x)=\chi_a(z)W(-z).         \tag{U1}
\]
The existence (absolute matrix-element integration with bound \(\|u\|\|v\|\)), ultraweak convergence of uniformly bounded truncated integrals, and Weyl Plancherel formula are proved in [3, Lemma 1]: trace-class tests give an L1 function in x and its inverse Fourier integral with integrable product \(\chi_C(-z)\chi_a(z)\), enabling inversion pointwise by continuity.

As F is normal and agrees with \(kD\) on trace class,
\[
\begin{aligned}
F(L_\rho(z))
&=k\int e^{-i x^TJz} D(\rho_x)\,d\mu(x)\\
&=k\int e^{-i x^TJz}\omega_{K^\#x}\,d\mu(x)\\
&=\int e^{-i y^TJK^{-1}z}\omega_y\,d\mu(y)=L_\omega(K^{-1}z).
\end{aligned}                                                               \tag{U2}
\]
The substitution \(y=K^\#x\) cancels k and uses \(((K^\#)^{-1})^\#=K^{-1}\). Equation (U1) and \(\omega=D_0(\rho)\) imply
\[
\chi_\rho(z) F(W(-z))=\chi_\omega(K^{-1}z)W(-K^{-1}z)
=\chi_\rho(z)\psi_0(K^{-1}z)W(-K^{-1}z).
\]
Since \(\chi_\rho(0)=1\) continuously, the scalar \(\chi_\rho(z)\ne0\) near 0, so locally
\[
F(W(u))=\psi_0(-K^{-1}u)W(K^{-1}u)=F_0(W(u)).                            \tag{U3}
\]
Fix any Gaussian input state \(\xi\) to H. By (U3), its actual output characteristic satisfies
\[
\chi_{H(\xi)}(u)=\psi_0(-K^{-1}u)\chi_\xi(K^{-1}u)
\]
in an open neighborhood of zero, an exponential quadratic. Since \(H(\xi)\) is a normal positive trace-one state, its restriction to each line is an ordinary real quadrature probability law. The local-to-global normal-state Gaussian lemma in [1, §2.2] says its characteristic must then be exactly this Gaussian on all phase space: nonnegative even sine finite differences give all even moments by Fatou, dominated convergence identifies moments, the cosh series gives all exponential moments, and analyticity gives global equality. Apply the same argument to \(H_0(\xi)\). Their local characteristics agree by (U3), hence their global Gaussian characteristics and states agree. Thus H and H_0 agree on every Gaussian normal state, in particular all displaced vacuum projectors. Their linear span is trace-norm dense by Werner/Kiukas quantum Wiener theorem, or the coherent-state diagonal Taylor expansion argument in [3, §3]. Bounded extension gives \(H=H_0\), so \(D^*|_{\mathcal T_1}=D_0^*|_{\mathcal T_1}\). Equivalently \(F=F_0\) and agreement of these maps with scaled original maps on trace class yields \(D=D_0\). ∎

Apply Lemma 2 to \(\rho=\Phi_1(|0\rangle\langle0|)\), \(\omega=\Phi_2(|0\rangle\langle0|)\). Given invertible X_1, every displacement \(\rho_x\) is an actual source output on a displaced vacuum input, with corresponding target output \(\omega_{K^\#x}\) by the gain covariance formula in [1, §3]. The deterministic-radical and pure Gaussian quantum noise comparator (5) is Gaussian with gain K. Thus it is the unique normal CPTP comparator, regardless of relative defect rank. The proof does not assume the comparison map covariant or the source Gaussian, and source characteristic zeros cause no difficulty: the local rule of the normalized adjoint is extended globally using Gaussian **test inputs** to that adjoint, not by claiming linear totality of an arbitrary source orbit.

## 8. Strong stability and scope

If comparisons on a fixed positive source energy budget approach zero error, [1,3]'s compactness argument still applies regardless of relative defect. The source has invertible gain and is displacement-covariant, so its displaced vacuum outputs contain a full Weyl orbit; a countable convex mixture of this orbit is faithful by weak resolution of identity, and is itself in the source channel range. Approximate composition error converges on every state by vacuum mixture and dense number cutoffs. Candidate comparators thus have convergent outputs on that faithful state. This gives trace-norm output precompactness for every input (dominate states on finite spectral subspaces by a multiple of the faithful state, use positivity, uniform trace tightness, gentle projections, and approximate arbitrary states). A diagonal strong limit subsequence then yields a normal CPTP exact comparator. If Theorem 2 fails this is impossible; thus the infimal error is strictly positive. In every admissible case §7 gives uniqueness, so all approximate maps converge to it strongly by the subsequence argument. They converge in every intermediate constrained diamond norm by [3] (finite number projection and matrix-unit expansion bounded uniformly over arbitrary references). Conversely, strongly convergent maps of uniformly bounded norm converge uniformly on the compact image of the fixed signal energy ball under the normal channel \(\Phi_1\), by a finite-net argument. Thus Theorem 3 follows. We construct a Gaussian comparator deterministically, not merely a covariant conditional mixture, and prove it is the only normal comparator.

We classify all equal-mode, invertible gains with full source and target environment defects, allowing every rank of relative defect. We do not include singular source gain, source or target defect, different mode counts, or a general mixed target. Normal state purity is actual Hilbert-space purity throughout. Quantum capacities are not determined, nor are quantitative recovery rates. In particular the absence of a comparator does not alone prove positive quantum capacity.

The new mathematical mechanism is the partial two-function quantum independence equation together with the pure Gaussian complementary-output annihilator argument forcing a symplectic active source subspace. The normalized-adjoint orbit argument additionally gives global comparator uniqueness for arbitrary non-Gaussian source orbit, a distinct mechanism from informational completeness. Its unbounded-field domain proof uses only individual quadratic moments along pulled-back complement fields that are derived from Gaussian complementary output, not assumed on the source. Cuesta's quantum Darmois–Skitovich theorem, Zhao–Zhuang's passive network theorem, classical Ghurye–Olkin and the full matrix nondegenerate version [1] are explicit antecedents; no claim of first Gaussian comparison theory or first passive quantum DS is made.

## References

[1] General linear bosonic channels with pure target noise: exact full-defect comparison, symplectic contraction criterion, and a matrix quantum Darmois–Skitovich theorem, Jan. 2, 2027, companion manuscript. https://github.com/blakestone-x/math/blob/3894ac2fee2f461827d49c32c8e6c6e6199376f0/Mathematical-Physics/CarusoGiovannettiHolevo-Cuesta-GhuryeOlkin-GeneralLinearBosonicChannels-FullDefectPureTargetComparison-ExactSymplecticContractionCriterion-20270102/proof.md .

[2] Complete anisotropic postprocessing order for pure-environment bosonic attenuation, Jan. 2, 2027, mixed symplectic defect disintegration Lemma 1. https://github.com/blakestone-x/math/blob/fbbb52f6ccc2c056ec98f3b0042bae555f33aab1/Mathematical-Physics/CarusoGiovannettiHolevo-CuestaHe-AnisotropicPureBosonicAttenuators-ExactPostprocessingPreorder-ModeDependentDegradabilityBlockRigidity-20270102/proof.md

[3] Unique canonical bosonic channel comparators and their strong energy-constrained stability, Jan. 2, 2027. https://github.com/blakestone-x/math/blob/a8a7d107e3735730a7786c7538ca895fc5530b4a/Mathematical-Physics/CarusoGiovannettiHolevo-CuestaHe-CanonicalBosonicChannelComparators-ExactUniqueness-StrongEnergyConstrainedStability-20270102/proof.md

[4] Complete canonical linear bosonic channel order with pure target noise: attenuators, amplifiers and conjugators, Jan. 2, 2027. https://github.com/blakestone-x/math/blob/5c418ebfa4cd7f738248da2dc47498c14687d719/Mathematical-Physics/CarusoGiovannettiHolevo-CuestaHe-CanonicalPureTargetLinearBosonicChannels-FullPostprocessingPreorder-MixedSourceMaximality-AmplifierConjugator-20270102/proof.md

[5] J. Cuesta, A stable quantum Darmois-Skitovich theorem, arXiv:1902.05298, Theorem 7. https://arxiv.org/abs/1902.05298

[6] X. Zhao, Q. Zhuang, Efficient learning of bosonic unitaries beyond the Gaussian class, July 30, 2026, arXiv:2607.27534v1. Passive-network quantum independence theorem. https://arxiv.org/abs/2607.27534

[7] S. G. Ghurye, I. Olkin, A characterization of the multivariate normal distribution, Ann. Math. Statist. 33 (1962), 533–541. https://www.jstor.org/stable/2237532

[8] L. Lami, K. K. Sabapathy, A. Winter, All phase-space linear bosonic channels are approximately Gaussian dilatable, New J. Phys. 20 (2018), 113012. https://arxiv.org/abs/1806.11042

[9] F. Caruso, J. Eisert, V. Giovannetti, A. S. Holevo, Multi-mode bosonic Gaussian channels, New J. Phys. 10 (2008), 083030. https://doi.org/10.1088/1367-2630/10/8/083030

[10] A. S. Holevo, On extreme Bosonic linear channels, arXiv:1111.3552, Lemma 2, printed pp. 5–6; Theor. Math. Phys. 174 (2013), 288–297. https://arxiv.org/abs/1111.3552

**Audit record.** Independent root, prior and discovery cold HARD on the singular base 31,314B and generalized Gaussian-comparator uniqueness delta 6,245B; discovery independently reconstructed the fully integrated 37,502B math as well. Prior full live WRS14,045/AIRR5,340 cached broad aliases zero for partial matrix DS, general pure-target comparator and arbitrary-orbit Gaussian uniqueness; exact current prior Cuesta/Zhao–Zhuang passive, Caruso Gaussian normal forms, Holevo2011 Lemma 2 linear-adjoint identity all credited. Root full own broad general linear/singular aliases clear apart published parents. Final edits are prior citation pin, explicit Holevo scaled-adjoint antecedent, and this receipt. Diagnostic exact 25 noncommuting gain pairs (9 admissible, 5 singular relative), nonreal/Jordan exclusions, and all relative-rank pure covariance checks PASS; supplemental not proof dependency. No external peer-review claim.
