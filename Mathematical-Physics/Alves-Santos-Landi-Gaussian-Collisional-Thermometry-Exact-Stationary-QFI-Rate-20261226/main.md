# Gaussian collisional thermometry: exact all-stable stationary QFI rate, sharp density convergence order and finite passive model

**Review status:** Independent internal mathematical audits passed. Original frozen source SHA256 `18a6276ba4625bad144259a5215d97e3f81d8f44a5b52dcc13c190100a43766f`. No external peer review or settled priority.

Independently internally audited mathematical proof, 26 Dec 2026. Gabriel O. Alves, Marcelo A. F. Santos, Gabriel T. Landi, *Collisional thermometry for Gaussian systems*, Phys. Rev. A 110, 052421 (2024), DOI 10.1103/PhysRevA.110.052421, arXiv:2405.12030v2. Actual published PDF from coauthor https://www.pas.rochester.edu/~gtlandi/download/physreva.110.052421.pdf and https://arxiv.org/pdf/2405.12030. Primary §II Eq(10)–(19) specifies bath thermalization then arbitrary fixed two-mode symplectic collision beginning at steady mediator state. §IV Eq(32) defines QFI rate f∞=lim F_N/N, stated as analytically out of reach and estimated using large finite N; Eq(33) sigmoid phenomenological fit and Eq(35) small-error sample scaling conditional on that fit; §IV A/B explicitly leave breakdown of fit as open. Here the actual all-fixed stable stationary model with one mediator and one ancilla mode per step has a closed integral of a 2×2 rational Fourier symbol, rigorously F_N=N f∞+O(1). No Hilbert-space or growing-size symplectic diagonalization needed for asymptotic rate. Its 1/N density convergence rate is sharp, including vacuum ancilla example in the source's own passive model. The sigmoid can fit finite data but is not a universally exact far-tail approximation. No numerical re-analysis of authors' implementation, accepted erratum or device demonstration.

Prior checks: live blakestone-x/math exact arXiv ID search zero, private notes exact ID zero. Conventional searches of title, Alves/Santos/Landi, exact QFI rate, Toeplitz/spectral density, and direct author page, indexed exact ID in aiXiv/WRS/TrueTuring/trureturing found the primary source and prior frameworks but no exact corresponding integral or finite-size theorem. Prior source Ref. [73] Monras, arXiv:1303.3682, *Phase space formalism for quantum estimation of Gaussian states* gives Gaussian SLD/QFI formula; standard Toeplitz compression calculus and bath attenuator dilation are not claimed novel. Author separate general Gaussian measurement ref [29] is not the collective QFI rate theorem here. Another related thermometry additivity conjecture Cenni et al. arXiv:2110.02098 already has TrueTuring counterexample and is NOT claimed here. Priority remains provisional; no comprehensive direct specialist archive claim.

## 1. Model, notation and statements

Use source's half-anticommutator covariance and real canonical commutator J=[[0,1],[-1,0]], [r_i,r_j]=iJ_ij, with vacuum covariance I/2. Let fixed bath frequency ε>0 and T>0,
v(T)=1/2 coth(ε/(2T)), d(T)=v'(T)>0.
The source dissipative step Eq(10) has X=q I, Y=(1−q²)v I, q=exp(−γτ_SE/2) in [0,1) (q=0 full thermalization may be taken as endpoint). Let V_a be any fixed physical 2×2 covariance of a centered fresh Gaussian ancilla, independent of unknown T, V_a±iJ/2≥0. Fixed collision symplectic matrix
U=[[P,Q],[R,S]] ∈ Sp(4,R)
with 2×2 blocks; includes all actual beam splitter, two-mode squeezing and combined symplectic evolutions of source Eq(6), irrespective of representation of the Hamiltonian. Assume strict stable mediator A=qP, spectral radius ρ(A)<1, the ordinary stable regime in source Appendix. The source starts the mediator in its stationary Gaussian covariance at each T, uncorrelated with new ancillas/baths; all means zero. Keep collision/gap/damping and ancilla covariance fixed when differentiating temperature.

On unit circle z=e^{iφ} define
K_b(z)=sqrt(1−q²) R(I−zA)^−1,
K_a(z)=S+qR z(I−zA)^−1 Q,
V(z)=v K_b(z)K_b(z)^* + K_a(z)V_a K_a(z)^*,
B(z)=d K_b(z)K_b(z)^*.
Here * is complex conjugate transpose, V,B are Hermitian matrix symbols with real Fourier coefficients and V(−φ)=conj V(φ). For a symbol M, T_N(M) is the block Toeplitz compression of its two-sided Laurent operator to N consecutive sites. The physical covariance and derivative of N output ancillas are exactly V_N=T_N(V) and B_N=T_N(B).

If R=0, output temperature-independent and F_N=0. Otherwise V(z)±iJ/2≥δI uniformly z on circle for some δ>0. Define linear operator on complex 2×2 matrices
D_z(X)=V(z) X V(z)+ (1/4) J X J.
It is invertible positive definite in Hilbert–Schmidt geometry. Set L(z)=D_z^−1(B(z)). All symbols V,B,L are rational Laurent functions without unit-circle pole, hence analytic in an annulus and have exponentially decaying coefficients. Then the actual quantum Fisher information of the N-ancilla state (source Eq21) satisfies
F_N = N f∞ + O(1),
f∞ = (1/(4π)) ∫_0^{2π} tr[B(e^{iφ}) L(e^{iφ})] dφ.
The integrand real nonnegative, rate strictly positive iff R≠0, q<1 and T>0 as assumed. Constants may depend on fixed parameters and temperature; no uniform claim as stability gap disappears, temperature approaches zero, q approaches 1, or physical gap closes.

The rate integral is computable from 2×2 transfer and 4×4 fixed-size scalar linear solve at each frequency, rational in z at fixed numeric parameters, so no large N covariance diagonalization or large tensor linear systems. Standard quadrature or contour residues evaluate it; no promise of uniform condition-independent complexity. Moreover the explicit error bound in §4 below is finite and effectively computable from exponential Fourier bounds and positive covariance margin. A thermometric resource bound is 0≤f∞≤d²/(v²−1/4), the QFI of one bath thermal mode per collision; finite-size F_N≤N d²/(v²−1/4)+F_mediator. This is a bound per supplied thermal environment mode, not a claim about experiments with different resource accounting.

## 2. Careful QFI normalization and printed source correction

Published PDF p4 Eq(22)–(23), as well as arXiv, literally prints D(C)=C⊗C+Ω⊗Ω, while Eq(2) covariance uses half anticommutator, and §II explicitly defines real Ω=⊕J with [r_i,r_j]=iΩ_ij. With these conventions the correct Gaussian zero-mean QFI formula (Monras prior) is
F_N=(1/2) vec(B_N)^* [V_N⊗V_N−(1/4) J_N⊗J_N]^−1 vec(B_N),
J_N=I_N⊗J.
In matrix-action notation on real symmetric matrices D_N(X)=V_N X V_N+(1/4)J_N X J_N, since J_N^T=−J_N. This equals the standard Gaussian symmetric logarithmic derivative covariance expression. For example direct independent derivation is given in the prior published supplement https://link.aps.org/pdf/10.1103/PhysRevLett.128.040502#page=14 Eq(B10), with the identical real canonical normalization and denominator Γ⊗Γ−Ω⊗Ω/4. Thus the printed source Eq(23) is inconsistent with its own Eq(21) physical QFI and Eq(2). A decisive single-mode test: thermal vI, derivative dI, true F=d²/(v²−1/4), from geometric photon number law mean n=v−1/2 and variance n(n+1). Literal printed Eq(22)–(23) instead gives d²/(v²+1) because (J⊗J)vec(I)=vec(I). At v=1,d=1 the exact QFI is 4/3 versus printed 1/2. The source Eq(26) additionally prints overall factor 1/2 in a pure symplectic-congruence identity, inconsistent with its Eq(23) and SΩS^T=Ω; we do not use it. This is a textual mathematical correction, not evidence that the authors' numerical code used that literal erroneous expression. We solve source Eq(21) physical QFI and no accepted erratum is claimed.

The formula can also be recovered by taking quadratic SLD L_phys=(r^T Xr−tr(XV))/2 with symmetric X in the centered Gaussian model, applying symmetrically ordered Gaussian Wick relations with canonical commutator. Covariance derivative equation is V'=VXV+JXJ/4, QFI=(1/2)tr(V'X); this fixes the sign of imaginary commutator term. We use this established identity only at full-rank covariance (strict uncertainty margin proved below).

## 3. Stationary covariance and strict quantum margin

The thermal attenuator has an exact Gaussian unitary dilation using fresh bath quadratures b_n of covariance vI:
s_pre,n=q s_(n−1)+sqrt(1−q²)b_n.
Let a_n be fresh ancilla quadratures of covariance V_a. Here time indices are discrete collisions, and all inputs at every time are initially independent canonical modes. After fixed symplectic U,
s_n=A s_(n−1)+sqrt(1−q²)P b_n+Q a_n,
y_n=qR s_(n−1)+sqrt(1−q²)R b_n+S a_n.
All matrices real. Strict stability implies the linear recursion has a unique stationary second-moment solution: infinite-past series s_(n−1)=Σ_{j≥0} A^j[sqrt(1−q²)P b_(n−1−j)+Q a_(n−1−j)], converging in L² for each quadrature (using exponentially decaying matrix norms and finite input variances), with positive physical covariance because limit of finite-past physical covariance maps. Independent future inputs and this stationary mediator state produce exactly the finite source covariance from Eq(16)–(19), including differentiated steady covariance. Substituting series gives transfer polynomials (with z delay variable) K_b and K_a above. Specifically direct bath term and feedback-memory term sum R+qR z(I−zA)^−1P=R(I−zA)^−1, since A=qP commutes with its resolvent. Fourier of lag covariance is V by independent input cross-covariance multiplication; derivative B because only bath v depends on T and A,K fixed. This establishes exact Toeplitz compression, not just an asymptotic covariance approximation.

Every y_n is a separate outgoing canonical mode, commuting with all other y_m and future mediator immediately after its collision, since each time step uses a symplectic dilation and never interacts with earlier output modes. In infinite-past expansion its commutator remains [y_n,y_m^T]=iJ δ_nm (can pass limit at coefficient level since absolutely summable transfers; alternatively finite-past canonical recursion and decay of initial term). Taking Fourier yields identity
K_b(z) J K_b(z)^*+K_a(z) J K_a(z)^*=J.
Therefore exact physical uncertainty decomposition:
V(z)±iJ/2 = K_b(z)(vI±iJ/2)K_b(z)^* +K_a(z)(V_a±iJ/2)K_a(z)^* ≥0.

For T>0, v>1/2, bath factor strictly positive definite. If rank R=2, K_b invertible for every unit z (q<1 and A stable), hence strict. If rank R=1, K_b has constant complex column space equal to the complexification of real range R, because resolvent invertible. A nonzero vector w in its adjoint kernel is a complex scalar multiple of a nonzero real vector w0∈ker R^T. As K_a^*w=S^T w (memory term annihilated), this is complex scalar times real S^T w0. It is nonzero because the lower block row [R S] of invertible symplectic U has full row rank. For any nonzero real p, p^T(V_a±iJ/2)p=p^T V_a p>0 (physical one-mode covariance V_a strictly PD, including pure squeezed). Thus w cannot annihilate the ancilla contribution. Both signs are positive definite for every z. Compactness gives common δ>0. This rank-one argument explicitly includes nonzero QND limiting collision couplings, not just invertible transfer. If R=0, y_n=S a_n independent of temperature, F_N=0, including pure ancilla.

Compression of Laurent operator with symbol ≥δI preserves this bound, so V_N±iJ_N/2≥δI. In particular all finite output states are faithful mixed Gaussian, and the QFI formula in §2 valid. For complex Hermitian V (in Fourier fibers), same decomposition holds. With M_+=V+iJ/2 and M_−=V−iJ/2, the local superoperator is
D_z(X)=(M_+ X M_− + M_− X M_+)/2.
Indeed cross terms cancel and mixed products yield +JXJ/4. Both left and right factors Hermitian ≥δI. For arbitrary complex matrix X, inner product tr(X^* M_+ X M_−)=||M_+^{1/2}X M_−^{1/2}||_HS²≥δ²||X||_HS². Therefore D_z≥δ²I on the full 4-dimensional complex matrix space; inverse norm ≤δ^−2. The identical reasoning applies to D_N on all complex (2N)×(2N) matrices. D_z preserves Hermitian matrices, and reality symmetry under z reflection, hence its unique solution L(z) is Hermitian and L(−φ)=conj L(φ). Rationality follows from transfer formulas with z and z^−1, finite-dimensional inverse and no poles along circle, extending to some annulus. Norm and positive definiteness are with fixed T; no claim of complex-z positivity away from circle.

## 4. Finite-size QFI estimate and exact rate

We provide the Toeplitz estimate explicitly to avoid an unproved generalized Szegő theorem for inverses of tensor products. For any matrix-valued analytic Laurent functions U,W with coefficients U_j,W_j, define finite section T_N(U)=P_N L(U)P_N, with L the Laurent multiplication operator (under Fourier transform) and P_N projection on sites 0,...,N−1. Then ||T_N(U)||≤sup||U(z)||. Product defect
T_N(U)T_N(W)−T_N(U W)=−P_N L(U)(I−P_N)L(W)P_N.
The two crossing operators have uniformly bounded Hilbert–Schmidt norms, since for each fixed lag j the number of pairs crossing either boundary is at most |j| and their entry blocks all equal U_j (or W_j). In particular a conservative bound
h(U)²=2Σ_j |j| ||U_j||_HS²
for crossing in either direction, independent N. Thus nuclear norm of product defect ≤h(U) h(W). This also applies to product symbols UV and constant J (for constant h=0). All sums finite due to exponential coefficients. The finite traces have exact tr T_N(G)=N tr G_0 for any integrable symbol G, G_0=(2π)^−1∫G.

Write L_N=T_N(L), B_N=T_N(B), and residual E_N=B_N−D_N(L_N). Since D_z(L)=B, and J constant multiplies blocks exactly, E_N equals negative product defect from V_N L_N V_N compared to T_N(V L V). Therefore
||E_N||_1 ≤ h(V)h(L)||V||_∞+ h(VL)h(V)=:C_E.
Here ||·||_1 nuclear norm and ∞ sup operator norm of symbol. In particular ||E_N||_HS≤C_E. All finite sections Hermitian and real symmetric by symbol symmetry. Let Y_N=D_N^−1(B_N), unique physical SLD matrix. We have Y_N=L_N+D_N^−1 E_N. For Hilbert–Schmidt inner product <X,Y>=tr(X^*Y), self-adjoint D_N gives the quadratic variational identity
<B_N,Y_N> = <B_N,L_N> + <L_N,E_N> + <E_N,D_N^−1 E_N>.
Check: expand B=D L+E and Y=L+D^-1 E, and use self-adjointness. This identity avoids a naive O(√N) error bound from direct inverse application.

The middle term bounded by ||L_N|| ||E_N||_1≤||L||_∞ C_E. The final term bounded by δ^−2 C_E². First term differs from N (2π)^−1∫tr(BL) by at most h(B) h(L), from product defect and exact finite section trace. Thus
|F_N − N/(4π)∫tr(B L)| ≤ (1/2)[h(B)h(L)+||L||_∞ C_E+δ^−2 C_E²].
This is an explicit computable constant for fixed strictly stable parameters, using a chosen lower bound on δ and Fourier coefficient bounds (can use Cauchy bound on smaller compact annulus). No stochastic independence falsely assumed between selected outputs; their exact correlations contained in Toeplitz symbol. This proves existence Eq(32), exact rate and uniform-in-N additive error. Strict rate positivity if R≠0 because B=d K_b K_b^* nonzero for every frequency and D_z positive definite. If q=1 and stable map possible but no new bath signal, temperature input absent; steady state independent T, rate0, not part of q<1 argument.

Per-bath upper: the source channel at each step is a temperature-independent passive dilation interacting with one fresh thermal oscillator of covariance vI. Together with N fresh temperature-independent ancilla states and initial mediator stationary state, total input QFI is N times thermal bath oscillator QFI plus mediator QFI. Under the finite sequence of temperature-independent unitaries and partial tracing, QFI cannot increase (standard measurement/data processing characterization). Mediator QFI is finite at T>0: its steady covariance affine in v, derivative positive semidefinite, smooth, finite. If mixed there is a strict one-mode symplectic gap, if pure at an interior v>1/2 its affine derivative in v must vanish, since a nonzero PSD derivative would strictly increase determinant and moving v slightly downward would make det<1/4; contradiction physicality of steady covariance throughout v>1/2. Therefore finite or zero. Divide by N and pass limit. This does not deny useful transient advantage over a probe with limited thermalization or other resource definitions.

## 5. Exact finite-N formula for all passive beam splitter parameters

Take source pure beam splitter case, no TMS, with
P=S=c I, Q=s I, R=−s I,
c=cos(gτ), s=sin(gτ) (other phase convention equivalent by fixed local rotations). Let a=q c, |a|<1. Then K_b scalar times I, and the scalar magnitude squared is
b(z)=(1−q²)s² / |1−az|²,
with Fourier b_j=β a^|j|, β=(1−q²)s²/(1−a²). Real β≥0. From canonical or ordinary orthogonal passivity, |K_a|²+b=1. Thus V_N=T_N(b)⊗vI+[I_N−T_N(b)]⊗V_a. Derivative d T_N(b)⊗I. Orthogonal diagonalization of the real symmetric scalar Toeplitz matrix B0_N=T_N(b), denoting eigenvalues λ_i, gives a fixed passive Gaussian mode transform O⊗I independent T. The output is then a product of centered one-mode Gaussian states with covariances λ_i v I+(1−λ_i)V_a. All λ between min b and max b, in [0,1]. For s≠0, min b>0. Independently fixed rotation diagonalizes physical V_a with eigenvalues x0,y0>0 (choose determinant+1 rotation). Put x(u)=u v+(1−u)x0, y(u)=u v+(1−u)y0.
The true exact QFI in passive source is
F_N=Σ_{i=1}^N G(λ_i),
G(u)=(d²u²/2) [x(u)²+y(u)²+1/2]/[x(u)² y(u)²−1/16].
To verify, set V=diag(x,y), derivative du I. D on diagonal variables maps (l1,l2) to (x² l1−l2/4, y² l2−l1/4); inverse 2×2 determinant and QFI formula give G. No off-diagonal SLD because derivative diagonal and invariant diagonal subspace with unique solution. Thus all source passive squeezed vacuum parameters have exact finite-N expression requiring only scalar symmetric Toeplitz eigenvalues, and rate becomes (2π)^−1∫ G(b). This exact simplification is not claimed as new Kac–Murdock–Szegő matrix theory. We can now prove sharp failure of universally O(N^−2) convergence for the source's density fit, even within vacuum model.

## 6. Sharp 1/N discrepancy in two genuine Gaussian families

(a) Vacuum fresh ancillas V_a=I/2, actual source r=0, h=0 passive model. Choose q∈(0,1), s≠0, c≠0, so β>0 and a≠0. Let Δ=v−1/2>0. One-mode formula reduces to
G(u)=d² u/[Δ(1+Δ u)].
Therefore F_N=(d²/Δ²)[N−tr(I_N+Δ B0_N)^−1].
Let H be the positive bounded Laurent operator on ℓ²(Z) with symbol 1+Δ b(z), H≥I. Its finite compression H_N=I_N+Δ B0_N. The limiting rate is (d²/Δ²)(1−h_inv,0) where h_inv,0=(2π)^−1∫(1+Δ b)^−1. Compression of inverse satisfies P H^−1P≥H_N^−1. More quantitatively split Hilbert space P and Q projections, denote B=P H Q and Schur complement S_Q=Q H Q−B^* H_N^−1 B. Because H≥I, S_Q≥I on Q (minimize quadratic form over P), and S_Q≤||H|| I. Standard block inverse identities (bounded invertible blocks) yield
P H^−1P−H_N^−1=H_N^−1 B S_Q^−1 B^* H_N^−1.
Its trace is at least ||H||^−3 ||B||_HS² (since H_N≤||H||I and S_Q≤||H||I), and at most ||B||_HS² since both inverses norms≤1. ||B||_HS² is uniformly bounded by crossing Fourier energy, but it is bounded below by the square of a single nearest cross-boundary entry Δ² b_1²>0 for every N≥1. Consequently
0<C_low≤ F_N−N f∞ ≤ C_high<∞
for all N. Hence f_N−f∞=Θ(1/N) with strictly positive sign. This is in the source's own vacuum/beam splitter family without any alternate physical convention. The source notes vacuum passive models need no superlinear enhancement, so no contradiction to that qualitative observation. It does prove Eq(33) sigmoid cannot universally have its stated 1/N² density far-tail form even here.

(b) General Gaussian model §II Eq(18), fresh ancillas mixed thermal at a fixed preparation v0>1/2. At the parameter T0 with v(T0)=v0, the ancillas' preparation remains fixed during differentiation. Then every output covariance at T0 is v0 I and derivative d B0_N⊗I. Exact finite N:
F_N=(d²/(v0²−1/4)) tr(B0_N²)
=K [N β²(1+a²)/(1−a²) − 2β² a²(1−a^(2N))/(1−a²)²],
K=d²/(v0²−1/4).
This follows from tr B0_N²=Nβ²+2β² Σ_{j=1}^{N−1}(N−j)a^(2j) and exact geometric sum. Thus f∞=K β²(1+a²)/(1−a²), with
f∞−f_N= [2K β² a²/(1−a²)²] (1−a^(2N))/N >0
when s,c,q all nonzero. This is a genuine strict superlinear-to-linear transition in the sense density increases to its finite rate (f1<f∞). The family lies in the general Gaussian model but not the special pure-squeezed simulation subset, as stated explicitly. It supplies opposite sign sharp correction from (a).

For either example, to obtain relative accuracy ε→0 in f_N vs f∞, precisely asymptotic absolute relative error Θ(1/N), hence N*=Θ(ε^−1), not ε^−1/2 predicted by applying fit Eq(33) to the far tail. In family (b) the exact leading coefficient gives N*∼(2 a²/[(1−a²)(1+a²)]) ε^−1. The paper explicitly treats its fit as phenomenological and Eq(35) conditional on its validity, so this is a rigorous limitation/answer to the source's open question of fit breakdown, not a refutation of its plotted finite-data approximation. No claim that their particularly strongly squeezed subsets always have this same sign or exact asymptotic coefficient, though universal upper O(1/N) proved.

## 7. Scope summary

All fixed strictly stable one-mediator/one-fresh-ancilla centered Gaussian collisions, physical arbitrary V_a including mixed and pure, T>0, fixed temperature-independent damping/collision parameters, source's exact stationary initialization. Exact spectral rate integral, finite-size bound and passive closed form; sharp order examples and physical QFI printed formula correction separate from implementation. No claim for unstable dynamics, joint limits N and parameters, zero-temperature singular limits, non-Gaussian inputs, multi-mode rank-deficient generalization (would require new margin analysis), or measured instrument. The new contribution is explicit full model stationary rate and sharp finite-density order using transfer and quantum Toeplitz SLD localization, with source physical QFI normalization, not first general Gaussian QFI formula or generic Toeplitz algebra.