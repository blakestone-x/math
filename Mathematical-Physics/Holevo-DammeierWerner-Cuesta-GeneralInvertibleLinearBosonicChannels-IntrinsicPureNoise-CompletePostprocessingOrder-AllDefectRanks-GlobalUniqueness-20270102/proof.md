# Complete postprocessing order for invertible linear bosonic gains with intrinsically pure target noise

Research manuscript, January 2, 2027.

## Abstract

For two finite equal-mode linear bosonic channels with arbitrary invertible gains and arbitrary symplectic defect ranks, we characterize exactly when a normal CPTP postprocessing exists into a target with intrinsically pure regular noise. The target noise is a pure state on the possibly degenerate defect CCR algebra: deterministic classical radical and pure normal quantum factor. The source may be arbitrary regular hybrid noise. The geometric criterion is an inclusion of defect radicals and a symplectically self-adjoint pencil having semisimple spectrum in [0,1]. The target quantum noise splits into inherited, new and genuinely mixed modes. The inherited noise is an arbitrary pure state that passes unchanged up to displacement; the new noise is arbitrary pure; the mixed modes are pure Gaussian, with matching covariance in equal-ratio groups. Both source and comparator noise must be intrinsically pure. The explicit comparator is unique globally among arbitrary CPTP maps, even with non-Gaussian characteristic zero sets, and every sequence of approximate comparators on one positive source-energy budget converges strongly and in every intermediate energy-constrained diamond norm. This removes all defect-nonsingularity assumptions of our earlier arbitrary-gain results. The question is postprocessing, not full-convex-set channel extremality (the latter was independently characterized by He [9] and is credited).

## 1. Main theorem

Write \(J_d=\bigoplus_{j=1}^d\begin{pmatrix}0&1\\-1&0\end{pmatrix}\), \(W_d(z)W_d(w)=e^{-iz^TJ_dw/2}W_d(z+w)\). Fix s physical modes on each input and output. Normal regular linear channels have
\[
\chi_{\Phi_i(\rho)}(z)=\chi_\rho(X_i z)f_i(z),\qquad
\Delta_i=J_s-X_i^TJ_sX_i,\quad i=1,2,                                    \tag{1}
\]
where both real gains X_i are invertible. The multiplier is normalized, continuous at zero and of twisted positive type for the skew form \(\Delta_i\) (ordinary linear-channel CP condition [4,5,6]). For any such form of rank \(2r\), choose quantum factor \(F:\mathbb R^{2s}\to\mathbb R^{2r}\) full row rank with \(F^TJ_r F=\Delta\) and classical-coordinate L with \(\binom FL\) invertible. Consequently \(\ker F=\ker\Delta\). The regular noise has hybrid state representation
\[
f(z)=\int e^{i\lambda^T Lz}\chi_{\sigma_\lambda}(Fz)\,\mu(d\lambda),       \tag{2}
\]
where \(\mu\) is a probability and \(\sigma_\lambda\) a measurable family of normal r-mode densities (Dammeier–Werner [4, Lemma 2, Theorem 3, Prop.24]; specific trace-class disintegration [2, Lemma 1]). Empty factors are omitted. A pure regular state of the defect CCR algebra is exactly \(\mu=\delta_\lambda\), \(\sigma_\lambda\) rank one; call this **intrinsic pure noise**. This is not synonymous with extremality of the full channel or purity of an arbitrary enlarged environment. We assume \(f_2\) intrinsic pure, \(f_1\) arbitrary.

Set
\[
K=X_1^{-1}X_2,\quad\Delta_c=J_s-K^T J_s K,\qquad
\Delta_2=K^T\Delta_1K+\Delta_c,                                           \tag{3}
\]
\(r_i=\operatorname{rank}\Delta_i/2,\ r_c=\operatorname{rank}\Delta_c/2\). Choose quantum/classical factors \(F_i,L_i,F_c,L_c\).

**Geometric criterion G.** First require
\[
\ker\Delta_2\subseteq\ker(F_1K)\cap\ker F_c.                               \tag{4}
\]
The reverse inclusion follows automatically from (3). If (4) holds there are unique surjections
\[
A:\mathbb R^{2r_2}\to\mathbb R^{2r_1},\ B:\mathbb R^{2r_2}\to\mathbb R^{2r_c},
\qquad AF_2=F_1K,\quad BF_2=F_c.
\]
Then \(A^TJ_{r_1}A+B^TJ_{r_c}B=J_{r_2}\). Put \(M=J_{r_2}^{-1}A^TJ_{r_1}A\). Require that
\[
M\text{ diagonalizable over }\mathbb R,\quad\operatorname{spec}M\subseteq[0,1]. \tag{5}
\]
For zero-dimensional quotient this is vacuous. G is invariant under the choice of quotient coordinates, and equivalently computed on the symplectic quotient by \(\ker\Delta_2\) from the pair of induced forms \(K^T\Delta_1K,\Delta_2\).

When G holds, write \(u=r_2-r_c,\ v=r_2-r_1,\ q=r_1+r_c-r_2\). These are nonnegative; the eigenspaces for 1 and 0 have dimensions \(2u,2v\), and the rest dimension \(2q\). There are symplectic normalizations \(S_1,S_2,S_c\) on the three quantum noise phase spaces such that for target coordinates inherited u, new v, active q,
\[
\begin{aligned}
S_1 A S_2^{-1}(z_o,z_n,z_a)&=(z_o,H z_a),\\
S_c B S_2^{-1}(z_o,z_n,z_a)&=(z_n,G z_a),\\
H&=\bigoplus_{j=1}^q a_j I_2,\quad G=\bigoplus_{j=1}^q\sqrt{1-a_j^2}I_2,\quad0<a_j<1 ,
\end{aligned}                                                            \tag{6}
\]
where \(a_j^2\) are the eigenvalues of M in (0,1), paired with even multiplicity.

**State criterion P.** Source noise is intrinsic pure. Normalize its quantum state \(\sigma_1\) and the target quantum state \(\sigma_2\) by \(\chi_{\widetilde\sigma_i}(z)=\chi_{\sigma_i}(S_i^{-1}z)\) in any (6). They factor over inherited, new (target only), and the groups of active modes with equal \(a_j\), with:
* inherited: source and target same arbitrary pure normal state up to Weyl displacement;
* new target: arbitrary pure normal state;
* each active equal-ratio group: both pure Gaussian, same covariance, arbitrary means.

Classical deterministic radical values and displacement differences can all be matched by the comparator.

**Theorem 1 (complete order).** A normal CPTP comparator \(\mathcal D\) with \(\Phi_2=\mathcal D\Phi_1\) exists iff G and P both hold. For prescribed gains, some intrinsically pure target and some source permit comparison iff G holds.

**Theorem 2 (actual comparator and global uniqueness).** In every admissible case there is a regular linear comparator of gain K,
\(\chi_{\mathcal D_0(\rho)}(z)=\chi_\rho(Kz)f_c(z)\).
Its intrinsic noise is pure; its normalized quantum factor is the new target pure state (up to displacement) tensor pure Gaussian active groups with the common covariances. Its classical radical phase and quantum displacement match all remaining phases. This is the **only** normal CPTP comparator globally, even if the inherited and/or new non-Gaussian states have characteristic zero sets with interior. The comparator can be non-Gaussian precisely when the new target noise block is non-Gaussian.

**Theorem 3 (strong stability).** On any fixed positive initial signal-energy budget, the infimum composition error over all normal CPTP comparators is zero exactly in admissible cases. Every sequence approaching zero error converges strongly to the unique comparator, and in every finite intermediate energy-constrained diamond norm. Conversely strong convergence gives uniform composition convergence on that signal-energy budget.

No comparison of singular physical gains, different mode counts, mixed target noise, or capacity formula is claimed. The earlier arbitrary-gain full-defect [1] and singular relative-defect [3] results are exact subcases. The new part is singular source/target defects including creation of new non-Gaussian noise modes, and global uniqueness even when the comparator itself is non-Gaussian.

## 2. Arbitrary comparator to hybrid multiplier factorization

For a real matrix \(X\), set \(X^\#=J_s^{-1}X^TJ_s\). The characteristic displacement rule from (1) is
\(\Phi_i\operatorname{Ad}_{W(x)}=\operatorname{Ad}_{W(X_i^\# x)}\Phi_i\).
If an arbitrary normal comparator exists, all shifted maps
\(\operatorname{Ad}_{W(-K^\# y)}\mathcal D\operatorname{Ad}_{W(y)}\)
are comparators since \(X_1\) invertible. Average their UCP adjoints over boxes and take a pointwise ultraweak subnet limit. Følner symmetric-difference estimates give exact shift covariance, hence irreducibility gives \(T^*(W(z))=f_c(z)W(Kz)\); this limit need not be assumed normal. This is exactly [1, §3] before the step using nonsingular relative defect. Exact comparison yields
\[
f_2(z)=f_1(Kz)f_c(z).                                                     \tag{8}
\]
Cancel the nowhere-zero characteristic of a vacuum source input to obtain it. The ratio near zero gives continuity of \(f_c\) at zero, and CP of Weyl matrices gives its twisted positive type for \(\Delta_c\), with the phase sign as in [1, §3]. Thus (2) represents this regular multiplier, and conversely any such multiplier satisfying (8) gives a normal CPTP comparator. We first classify multiplier factorizations, then prove global uniqueness.

For every \(z\in\ker\Delta_2\), \(|f_2(tz)|=1\) for every real t by intrinsic purity. Equation (8) makes both factors modulus one. The modulus-one lemma for twisted positive-type functions [4, Lemma 32] says a vector where modulus one is achieved lies in the radical of its twisted form; its elementary proof uses the three-point PSD determinant to force \(f(\xi+\eta)=f(\xi)f(\eta)e^{i\xi^T\Delta\eta/2}\) and comparison of conjugate negative arguments (scaling \(\xi\)) to force \(\Delta\eta=0\). Thus \(F_1Kz=0,\ F_cz=0\), proving (4).

Moreover the two classical radical phases are separately deterministic on \(\ker\Delta_2\). For fixed z there, each \(t\mapsto f_1(Ktz),f_c(tz)\) is by (2) an ordinary characteristic function of a real classical random variable with modulus one for every real t. An independent-copy difference has characteristic identically one, hence is zero almost surely, so the variable is constant. Take a finite real basis of the radical for simultaneous full-measure sets of classical parameters with deterministic phase restrictions. Their restrictions sum to the target radical phase by (8). This does not yet imply either distribution is globally point mass.

Under (4) the identity (3) yields
\[
A^TJ_{r_1}A+B^TJ_{r_c}B=J_{r_2}                                          \tag{9}
\]
by substituting \(F_1K=AF_2,F_c=BF_2\) and using surjectivity of \(F_2\). Thus \(\binom AB\) symplectically embeds the target noise quotient into the two input noise spaces, giving \(r_2\le r_1+r_c\). Surjectivity of A,B gives \(r_1,r_c\le r_2\), so u,v,q are already nonnegative.

## 3. Pure component selection

Choose the linear right inverse S of \(F_2\) with \(L_2 S=0\). Decompose physical z uniquely as \(z=S w+t\) with \(t\in\ker F_2\). On z=Sw, (8) becomes
\[
\chi_{\sigma_2}(w)=\int e^{i(\lambda^T L_1KS+\gamma^TL_cS)w}
\chi_{\sigma_\lambda}(Aw)\chi_{\eta_\gamma}(Bw)\,\mu_1(d\lambda)\mu_c(d\gamma).
                                                                            \tag{10}
\]
Each integrand is the characteristic of a normal state on the target quotient: by (9) mix the two normal quantum states through a symplectic completion, then implement the phase by Weyl displacement. The measurable families give a normal mixture (trace-class-valued disintegration [2,4], and displacement action continuous). The target state is pure, so its test \(I-\sigma_2\) forces almost every conditional pair's marginal identical to \(\sigma_2\).

By Fubini choose a pair \((\lambda_*,\gamma_*)\) in this full-measure set with both sections good (fixing either parameter gives equality for almost every other parameter), also satisfying deterministic radical restrictions from §2. At a fixed good pair, decompose each conditional quantum density into pure spectral components of positive weight. Since their mixture has the same pure marginal, every pure component pair has that identical marginal after the prescribed phase. Undo that phase; the corresponding pure joint output under a symplectic unitary is product. This applies to every positive-weight component without needing a measurable spectral choice across classical parameters. We first use a single selected component pair to obtain the exact geometry and state normal form, then show the source and comparator **whole** intrinsic noises pure in §6.

## 4. Partial matrix quantum independence and actual active subspaces

Complete (9) symplectically:
\[
\mathcal S=\begin{pmatrix}A&C\\B&D\end{pmatrix}:
\mathbb R^{2r_2}\oplus\mathbb R^{2q}\longrightarrow
\mathbb R^{2r_1}\oplus\mathbb R^{2r_c}.
\]
Here \(A^TJ_{r_1}C+B^TJ_{r_c}D=0\). Since A and B are surjective, both C,D inject: if either block annihilates w, transpose injectivity of the other source gain and the orthogonality identity force the other block to annihilate w, contradicting invertibility of \(\mathcal S\). The case q=0 has empty complement.

Take a pure component input pair \(x_1,x_c\) with pure product output \(y_2,y_e\) from §3. The exact characteristic identity is
\[
\chi_{x_1}(Az+Cw)\chi_{x_c}(Bz+Dw)
=\chi_{x_1}(Az)\chi_{x_c}(Bz)\chi_{x_1}(Cw)\chi_{x_c}(Dw).               \tag{11}
\]
Let f,g be the two continuous local logs equal zero at zero. Their additive identity is exact locally (continuous integer discrepancy vanishing at zero). Apply mixed finite differences in z and w:
\[
(\Delta_{Aa}\Delta_{Cb} f)(Az+Cw)
+(\Delta_{Ba}\Delta_{Db}g)(Bz+Dw)=0.                                     \tag{12}
\]
The two position variables independently range over a common product neighborhood by invertibility of \(\mathcal S\). Thus both difference terms are locally constant in their own positions, for arbitrary sufficiently small a,b. Surjectivity of A and B (bounded right inverses) allows any first input increment, in particular increments in range C or D respectively. Restricting to these subspaces makes every third difference vanish locally for the logs \(f(Cw)\), \(g(Dw)\); the local polynomial lemma of [1, §2.1] by distributional differences or mollification implies both restricted logs quadratic. Thus the complementary output \(\chi_{y_e}(w)=\chi_{x_1}(Cw)\chi_{x_c}(Dw)\) has locally quadratic logarithm. Global Gaussianity follows from [1, §2.2]'s exact quadrature continuation: in each direction apply Fatou and dominated convergence to even sine differences, recover all Gaussian moments, sum the cosh series for all exponential moments, and then identify global characteristic by analyticity. Consequently \(y_e\) is **pure Gaussian**, with no moments assumed of either input.

### 4.1 Domains and centering

For each real complement direction w, its quadrature distribution is the independent product sum \(X+Y\) of real quadrature variables with laws in \(x_1,x_c\) for fields \(R_{r_1}(Cw),R_{r_c}(Dw)\). Because the complement is Gaussian, the sum has finite second moment. Each summand does too, even without assuming either moment: take R with \(\mathbb P(|Y|\le R)>0\); on this event \(X^2\le2(X+Y)^2+2R^2\), and independence/Tonelli gives \(\mathbb E[X^2]\mathbb P(|Y|\le R)<\infty\). Interchange X,Y for the other. Thus the actual vectors belong to the domains of all real fields on their C,D subspaces. Their means on these subspaces are linear, from the local quadratic logs. Apply source and comparator Weyl shifts realizing extensions of these linear means to their full spaces, to center both sets of fields. The complement mean is then zero; a local complement symplectic transform whitens its pure Gaussian covariance to vacuum. These transformations change the target state only by a Weyl displacement and merely transform the symplectic blocks. We keep their notation.

### 4.2 Vacuum annihilators on each input and their strict Gram matrices

Pullback of the complementary output real field under the Gaussian unitary is the strongly commuting tensor sum of the real C,D fields, from one-parameter Weyl groups. In the actual product vector those individual field domains are valid by §4.1. Thus pulling back each complementary annihilator, with basis vectors \(e_{q_j},e_{p_j}\), gives
\[
(L_j\otimes I+I\otimes N_j)(x_1\otimes x_c)=0,\quad
L_j={R_{r_1}(Ce_{q_j})+iR_{r_1}(Ce_{p_j})\over\sqrt2},\quad
N_j={R_{r_c}(De_{q_j})+iR_{r_c}(De_{p_j})\over\sqrt2}.                  \tag{13}
\]
Centering makes \(L_j x_1\perp x_1,\ N_j x_c\perp x_c\). The summands in (13) are orthogonal, so \(L_j x_1=N_j x_c=0\).

To calculate CCR scalar constants without assuming domains of products, recall the weak commutator formula in [3, §4]:
\[
\langle R(a)\psi,R(b)\psi\rangle-\langle R(b)\psi,R(a)\psi\rangle=i a^TJ b. \tag{14}
\]
For a unit vector \(\psi\) in both individual real-field domains, apply the two Weyl differences \(\langle\psi,[(W(ta)-I)(W(sb)-I)-(W(sb)-I)(W(ta)-I)]\psi\rangle/(ts)\), moving the left factor to the first slot (inner product conjugate-linear first). Strong generator derivatives give the negative of the left side. The Weyl difference is \(-2i\sin(ts a^TJb/2)W(ta+sb)\), giving limit \(-i a^TJb\). This proves (14). Complex linear combinations extend the corresponding form identities.

The total complementary annihilator CCR are canonical. Moreover the individual scalar commutators \([L_i,L_j]\) and \([N_i,N_j]\) vanish: their weak expectations are
\(\langle L_i^\dagger x_1,L_j x_1\rangle-\langle L_j^\dagger x_1,L_i x_1\rangle=0\)
and similarly, since the annihilators kill the actual vectors; (14) identifies these expectations as scalar CCR constants. For the mixed adjoint commutators, (14) gives
\[
\Gamma^1_{ij}=[L_i,L_j^\dagger]
=\langle L_i^\dagger x_1,L_j^\dagger x_1\rangle,\qquad
\Gamma^c_{ij}=[N_i,N_j^\dagger]
=\langle N_i^\dagger x_c,N_j^\dagger x_c\rangle .
\]
Both are positive semidefinite with sum I (the total CCR). Each is strictly positive for q>0, as in [3]: a nonzero null Gram vector would give a nonzero complex linear combination L of the L_j with \(Lx_1=L^\dagger x_1=0\). Its real and imaginary parts are real quadrature fields killing \(x_1\). At least one coefficient is nonzero because the real columns of C are independent. A nonzero quadrature has no nonzero normal eigenvector by a symplectic change to ordinary position. Contradiction, and similarly for N using D injective. This domain argument uses only individual field actions, not their products.

Normalize the annihilator columns by \((\Gamma^1)^{-1/2}\), \((\Gamma^c)^{-1/2}\), respectively. Each now has canonical scalar CCR, and still kills the appropriate vector. Their real and imaginary coefficient pairs form standard symplectic q-mode embedded bases, spanning range C and range D because the complex normalizations are invertible. Extend to symplectic bases of the full source and comparator noise spaces and implement local Gaussian transformations. Each vector is in the actual domains of the active annihilators and they kill it; number-basis expansion on the active tensor factor then gives the exact factorization
\[
x_1=\varphi_o\otimes|0\rangle_{\rm act,1},\qquad
x_c=\varphi_n\otimes|0\rangle_{\rm act,c}
\]
up to the earlier means. The inactive pure vectors \(\varphi_o,\varphi_n\) are arbitrary normal (u and v modes). This is an actual tensor factorization and a nondegenerate active subsystem, not merely a collection of Gaussian quadrature laws.

### 4.3 The target split is passive on the active block

In these coordinates the full complement columns lie in active-source ⊕ active-comparator. Their symplectic orthogonal complement, the target image by \(\binom AB\), contains the two inactive subspaces, both nondegenerate and mutually symplectically orthogonal. Their remaining symplectic complement *within the target image* is of dimension \(2q\) and lies in active+active. Pull this splitting back to the target quotient and choose target symplectic coordinates so its inherited/new spaces map identically to the corresponding input inactive spaces. The target active blocks \(A_a,B_a\) now map into active source/comparator respectively; both are square invertible by the surjectivity of A and B. The target state's characteristic factors into the inherited and new pure states, unchanged, and the active Gaussian marginal of two vacuum inputs. This marginal is pure by target purity. Whiten its covariance to I by a target local symplectic transform. Then
\[
A_a^T A_a+B_a^TB_a=I,\quad A_a^T J_q A_a+B_a^TJ_qB_a=J_q.
\]
The stacked isometric embedding intertwines the complex structures by equality in the orthogonal projection norm, as in [1, §5]. Thus both active blocks are complex linear. Diagonalize \(A_a^*A_a\) by a target unitary in complex coordinates; it simultaneously diagonalizes \(B_a^*B_a=I-A_a^*A_a\). Remove their respective left unitary polar factors. These are passive real symplectic transformations, preserving the active vacua. By invertibility the singular values of \(A_a\) belong strictly to (0,1), and the final blocks are H,G in (6). q=0 simply passes both pure inactive factors into separate target spaces. This proves the normal form with active vacua for the selected pair, after mean changes. It did not assume A,B simultaneously mode-wise diagonal before analysis.

## 5. Geometry, and states in a fixed normal form

The matrix \(M=J_{r_2}^{-1}A^TJ_{r_1}A\) is symplectically self-adjoint \(M^TJ_{r_2}=J_{r_2}M\). The simultaneous normal form §4 implies \(M\) is conjugate by \(S_2\) to \(I_{2u}\oplus0_{2v}\oplus H^2\), proving (5). Conversely, if G holds, distinct real eigenspaces are symplectically orthogonal; their diagonalizable direct sum and the nondegenerate ambient symplectic form make each nondegenerate, thus even-dimensional. Since A surjective, \(\ker M=\ker A\); similarly \(\ker(I-M)=\ker B\). Hence the eigenspaces for 0 and 1 have dimensions \(2v,2u\). Choose a target symplectic basis with
\(\Delta_M=I_{2u}\oplus0_{2v}\oplus H^2\).
Then \(A_0=A S_2^{-1},B_0=B S_2^{-1}\) satisfy
\[
A_0^T J_{r_1} A_0=J_{r_2}\Delta_M,\qquad
B_0^T J_{r_c} B_0=J_{r_2}(I-\Delta_M).
\]
A_0 vanishes on new, is an isomorphism on inherited+active; B_0 vanishes on inherited and is an isomorphism on new+active. The matrices
\(S_1=(I_{2u}\oplus H)(A_0|_{\rm old,act})^{-1}\),
\(S_c=(I_{2v}\oplus G)(B_0|_{\rm new,act})^{-1}\)
are symplectic by these exact congruences, giving (6). Any compatible inherited/new pure states and active vacua realize some comparison (zero classical phases suffice, see §7). This proves the geometric existence criterion.

Two simultaneous choices of (6), after aligning their eigenvalue block order, have target coordinate difference commuting with \(\Delta_M\), hence block diagonal with symplectic restrictions over the distinct eigenvalues. On each block where A is nonzero its normal form is scalar, so the corresponding source coordinate difference equals its target block. Similarly the comparator coordinate difference equals the target block wherever B is nonzero. Thus in any fixed geometric coordinates the selected pure states still factor over these blocks. Active vacua become pure Gaussians with identical covariance for the source/target/auxiliary within each equal-a group; both inactive states pass unchanged up to the prior Weyl displacements. This proves the precise state conditions on the selected pair in any fixed form, not merely in convenient state-dependent coordinates.

## 6. Whole intrinsic noises are pure

The classical averaging/spectral selection in §3 only proved a pure component result. We now prove the actual source and comparator hybrid noise are both intrinsically pure, even with non-Gaussian characteristic zero sets.

Take the selected classical pair \((\lambda_*,\gamma_*)\) and pure spectral pair of §3. Denote their complete component multipliers \(f_{1,*},f_{c,*}\); each has deterministic classical phase and pure quantum factor. By (10) and the deterministic radical restrictions from §2,
\[
f_{1,*}(Kz) f_{c,*}(z)=f_2(z)
\]
for **all** physical z, not just the chosen quotient section. The same holds with fixed \(f_{c,*}\) and every positive-weight pure spectral component \(f_{1,\lambda,j}\) of \(\sigma_\lambda\) for almost every \(\lambda\); also with fixed \(f_{1,*}\) and positive-weight pure spectral components of \(\eta_\gamma\) for almost every \(\gamma\), by the two-sided Fubini choice and pure marginal argument. No measurable spectral selection across parameters is required.

Use the fixed geometric coordinates (6), and on physical z write \((z_o,z_n,z_a)=S_2 F_2 z\). The selected \(f_{c,*}(z)\) is a linear phase times the characteristic of its pure new state at \(z_n\), times the common active Gaussian characteristic at \(G z_a\). It is therefore nowhere zero on the linear subspace \(z_n=0\). Every other source-component multiplier \(f_{1,\lambda,j}(Kz)\), whether or not its quantum part initially known factored, depends quantum-mechanically only on \((z_o,H z_a)\), by \(F_1K=AF_2\) and (6). Its classical phase is linear on physical z. Hence equality with fixed \(f_{c,*}\) gives
\[
f_{1,\lambda,j}(Kz)=f_{1,*}(Kz)\quad(z_n=0).
\]
Choose a linear physical section for the new target coordinates with other quotient coordinates zero. Every z splits \(z=z_0+z_{\rm new}\) with \(z_n(z_0)=0\) and \(z_{\rm new}\) from that section. Adding the latter leaves the source quantum argument unchanged, so each source-component multiplier at z is its value at \(z_0\) times its linear phase at \(z_{\rm new}\). On the section near zero the fixed comparator char is nonzero by continuity, so the two linear phases agree there. They agree globally (two linear real forms whose exponentials agree on a neighborhood are equal). Thus the source-component multipliers agree on all physical z. K invertible gives \(f_{1,\lambda,j}=f_{1,*}\) as complete noise functions.

Evaluate on \(\ker F_1\), where \(L_1\) is an invertible coordinate map: every component must have identical classical radical value. Hence \(\mu_1=\delta_{\lambda_*}\). Equality of quantum characteristic functions by F_1 surjective and trace-class Fourier-Weyl injectivity gives equality of all pure spectral states; there is only one distinct positive pure state in the spectral expansion. Therefore the whole source noise is intrinsic pure.

Exchange source and comparator in this reasoning, using fixed \(f_{1,*}(Kz)\) nonzero when \(z_o=0\), and a section of the inherited target coordinates. The same reasoning gives \(\mu_c=\delta_{\gamma_*}\) and its quantum density pure. Thus **any regular comparator multiplier** satisfying (8) has intrinsically pure noise, not merely one of its decomposed components. The selected source and comparator states from §4 now are the actual pure noise factors, and the target factorization holds up to a displacement. Together with §5 this proves necessity of P and the comparator's structural claim. In particular arbitrary classical noise on either side cannot produce intrinsic pure target noise by postprocessing under invertible gain.

## 7. Sufficiency and explicit comparator

Assume G and P. In fixed coordinates (6), choose comparator quantum factor as the pure new target state tensor the active Gaussian groups with the common pure covariances. Without displacements the quantum contribution to the target has exactly the desired structure: inherited passed identically, new passed identically from comparator, each active covariance \(a_j^2 V_j+(1-a_j^2)V_j=V_j\). Arbitrary Gaussian means mix linearly, and the inherited displacement difference is itself a linear phase in the target characteristic. The deterministic source and target radical phases likewise are linear. Consequently the residual factor to match the actual target characteristic is exactly a deterministic real linear phase on physical z. Any such phase is realized by the comparator classical character \(e^{i\gamma^T L_c z}\) plus quantum displacement phase \(e^{i m^T F_c z}\), since \(\binom{F_c}{L_c}\) invertible. Thus choose these means to match it. This is a pure regular comparator noise \(f_c\), satisfying (8) exactly; the CP framework gives a normal linear comparator. Theorem 1 and the actual comparator construction of Theorem 2 follow.

If \(r_2=0\), (4) forces \(F_1K=F_c=0\), so \(r_1=r_c=0\). All three gains symplectic and comparison of point target ordinary characteristic with product forces source and comparator classical deterministic. All quantum blocks in our argument are empty, as required. If one of \(r_1,r_c\) vanishes while \(r_2>0\), \(q=0\) and all quantum noise is inherited only or new only respectively. No hidden square-matrix inverse on empty or singular active spaces is used.

## 8. Global comparator uniqueness, even non-Gaussian comparator

We cannot simply invoke the Gaussian-comparator lemma from [3, §7] when the new target block is non-Gaussian. Extend its normalized-adjoint Fourier argument by analytic continuation along only those directions where the source characteristic may vanish.

Let \(\rho_0=\Phi_1(|0\rangle\langle0|),\ \omega_0=\Phi_2(|0\rangle\langle0|)\). Invertible \(X_1\) makes the source outputs on displaced vacua fill the entire Weyl orbit \(\rho_{0,x}\), with corresponding target outputs \(\omega_{0,K^\# x}\). Any normal comparator satisfies
\[
\mathcal D(\rho_{0,x})=\omega_{0,K^\#x}\quad\text{for all }x.              \tag{16}
\]
Let \(k=|\det K|>0\). Integrating the weak Weyl resolutions:
\(\int\rho_{0,x}dx/(2\pi)^s=I\),
\(\int\omega_{0,K^\#x}dx/(2\pi)^s=k^{-1}I\).
Testing positive finite-rank P gives
\(\operatorname{Tr}\mathcal D^*(P)=k^{-1}\operatorname{Tr}P\);
the orbit identity integrates any positive bounded operator by monotone finite-rank approximation, and normality of \(\mathcal D^*\) extends the trace scaling to all positive trace class. Thus
\(\mathscr H=k\mathcal D^*|_{\mathcal T_1}\)
is CPTP on trace class. Its normal UCP dual \(\mathscr F\) agrees with \(k\mathcal D\) on trace class by trace duality. Define \(\mathscr H_0,\mathscr F_0\) similarly for the explicit linear comparator \(\mathcal D_0\). The determinant-scaled inverse-gain dual identity for actual linear channels is Holevo's [7, Lemma 2]; here trace scaling of the arbitrary candidate comes from the orbit, exactly as [3, §7].

For a normal state \(\rho\), the weak Fourier integral
\[
\mathcal L_\rho(z)=\int e^{-ix^TJ_s z}W(x)\rho W(x)^*\,{dx\over(2\pi)^s}
=\chi_\rho(z)W(-z)
\]
exists by absolute matrix element estimates and Weyl Plancherel with uniformly bounded truncations and ultraweak convergence [10, Lemma 1]. Normality of \(\mathscr F\), scaled trace-class action and (16) imply
\[
\begin{aligned}
\mathscr F(\mathcal L_{\rho_0}(z))
&=k\int e^{-ix^TJ_s z}\omega_{0,K^\#x}{dx\over(2\pi)^s}\\
&=\mathcal L_{\omega_0}(K^{-1}z),
\end{aligned}
\]
where change \(y=K^\#x\) cancels k and \(((K^\#)^{-1})^\#=K^{-1}\) transforms the phase. Hence, since \(\omega_0=\mathcal D_0(\rho_0)\),
\[
\chi_{\rho_0}(z)\mathscr F(W(-z))
=\chi_{\rho_0}(z)f_c(K^{-1}z)W(-K^{-1}z).
\]
Thus at every frequency u with \(\chi_{\rho_0}(-u)\ne0\),
\[
\mathscr F(W(u))=\mathscr F_0(W(u))
=f_c(-K^{-1}u)W(K^{-1}u).                                                \tag{17}
\]
For the linear comparator \(\mathscr F_0\) the last identity holds everywhere by Holevo [7, Lemma 2]. Notice that we do not divide by a possibly zero characteristic globally.

Define the inherited-noise frequency coordinate
\(L_o(u)=\pi_o S_2 F_2 K^{-1}u\).
By P the actual source noise characteristic consists of deterministic phase exactly times inherited arbitrary pure characteristic and active Gaussian characteristics. The vacuum signal characteristic is nowhere-zero Gaussian. Thus \(\chi_{\rho_0}(-u)\) never vanishes when \(L_o(u)\) is sufficiently close to zero, regardless of the other frequency coordinates. (If inherited dimension zero, it is everywhere nonzero.)

Fix an arbitrary Gaussian normal test state \(\xi\) to \(\mathscr H\), and put \(\alpha=\mathscr H(\xi),\ \alpha_0=\mathscr H_0(\xi)\). Their actual output characteristics agree at all frequencies in (17). Given arbitrary u, choose w with the same inherited coordinate as u but zero new/active quotient coordinates:
\[
S_2 F_2 K^{-1}w=(L_o(u),0,0).
\]
Such w exists by surjectivity and the invertible factors. If inherited coordinate is zero take w=0. Write \(u_0=u-w\), so \(L_o(u_0)=0\). For real t sufficiently near zero, \(L_o(u_0+t w)=t L_o(u)\) and therefore (17) implies
\[
\chi_\alpha(u_0+t w)=\chi_{\alpha_0}(u_0+t w).                            \tag{18}
\]
Need propagate to t=1.

On the separate line \(tw\), the comparator quantum argument \(F_c K^{-1}tw=B F_2K^{-1}tw=0\) because B annihilates the inherited block. Thus its characteristic on that line is only deterministic phase, not the potentially non-Gaussian new noise. Near t=0, by (17),
\(\chi_\alpha(tw)=f_c(-K^{-1}tw)\chi_\xi(K^{-1}tw)\)
is an ordinary one-dimensional Gaussian characteristic. The exact quadrature moment lemma [1, §2.2] now proves that the spectral distribution of \(R(w)\) under \(\alpha\) is globally Gaussian with all exponential moments. Same for \(\alpha_0\). These moments are **derived for the competing arbitrary map's normalized adjoint output**, not assumed.

If a normal state a has all exponential moments of a particular real quadrature \(R(w)\), its shifted characteristic \(t\mapsto\chi_a(u_0+tw)\) extends to an entire scalar function. Indeed purify a by a unit vector \(\Psi\); the spectral law of \(R(w)\otimes I\) on \(\Psi\) has the same exponential moments. Then \(e^{it(R(w)\otimes I)}\Psi\) is an entire Hilbert-space vector in complex t (norm bound on compact domains by \(\int e^{2C|x|}d\mu(x)\); differentiation/power series justified in norm by any slightly larger exponential moment). For real t the Weyl relation gives
\[
\chi_a(u_0+tw)=e^{it u_0^TJ_s w/2}
\langle\Psi,(W(u_0)\otimes I)e^{it(R(w)\otimes I)}\Psi\rangle .
\]
The right side extends entire, with no commutation of the state and w needed. Apply to \(\alpha,\alpha_0\). Equation (18) and the identity theorem give equality at t=1, hence \(\chi_\alpha(u)=\chi_{\alpha_0}(u)\). For every u this holds, so the states are equal. Thus \(\mathscr H,\mathscr H_0\) coincide on all Gaussian test inputs, in particular the displaced vacuum projectors. These linearly span a trace-norm dense subspace by Werner/Kiukas quantum Wiener regularity or coherent-state diagonal expansion [8,10]. Bounded linear extension gives \(\mathscr H=\mathscr H_0\), hence \(\mathscr F=\mathscr F_0\), and their scaled trace-class action gives \(\mathcal D=\mathcal D_0\). Theorem 2 is proved. This propagation uses only Gaussian quadrature analyticity in the **inherited-source directions**, where comparator noise deterministic, so it works even if the comparator has new non-Gaussian zero sets. It does not assume source orbit informational completeness.

## 9. Strong stability

The faithful-state compactness proof of [1,3,10] depends only on invertible source gain, normal displacement covariance and uniqueness of an exact comparator; it imposes no defect rank or noise energy conditions. Briefly suppose composition error tends to zero uniformly on a fixed source positive total-number budget. Mixing any finite-energy state with enough vacuum fits that budget, and linearity gives pointwise composition convergence on it. Density by normalized finite-number truncations and contractivity extend to all normal states. A faithful state in the source range is the output of a countable mixture of displaced vacuum inputs whose outputs fill a dense displacement orbit; Weyl resolution proves faithfulness. Candidate maps have convergent outputs on this faithful state. Every normal input of these maps supported on a finite spectral subspace of the faithful state is dominated by its fixed multiple, giving uniform trace tightness of candidate outputs via positivity. Gentle finite-rank projection and finite-dimensional compactness give precompactness, extended to arbitrary inputs by normalized finite spectral projections and contractivity. A diagonal strong subsequence exists out of every subsequence on all trace class; the limit is normal CPTP by trace and finite-amplification positivity convergence, and all-state composition convergence makes it an exact comparator. If inadmissible this is impossible, yielding strictly positive infimal error; if admissible uniqueness gives the full strong convergence.

Finite intermediate number projections give arbitrarily small uniform discarded mass on energy-bounded joint inputs with arbitrary reference. The gentle estimate bounds this contribution to the output trace-norm difference, and on the finite number block strong convergence is uniform in diamond norm by the finite matrix-unit expansion. Hence convergence in all intermediate constrained diamond norms. Conversely the initial signal energy ball is compact in trace norm, so is its image under the continuous source channel; strong convergence of uniformly bounded maps is uniform on this compact image. This proves Theorem 3. Shirokov's general faithful-state compactness and strong/ECD topology equivalence are explicitly credited [10].

## 10. Scope and examples

For symplectic source gain (source defect zero), admissibility forces its classical noise deterministic and comparator can reproduce the entire arbitrary target pure noise in the new block. If target defect zero, (4) forces source and comparator defects zero and deterministic phases: only unitary/displaced comparisons. More generally r_2≥r_1,r_c necessary. With all source/target defects full, new block absent, recovering [3]; if relative defect also full recovering [1]. Singular source/target defect allows non-Gaussian comparator exactly through a new target block.

**Corollary 4 (postprocessing factorization of extreme linear channels).** Suppose the target is extreme among all normal CPTP maps (or among all UCP CCR maps) and both linear gains are invertible. If any normal CPTP comparison exists, its comparator is the unique linear channel of Theorem 2, and both the source and comparator are extreme. Indeed extremality first forces intrinsic noise purity by the affine noise correspondence of [4, Corollary 25(1)] (otherwise a distinct fixed-gain decomposition exists). He [9, Theorem 1] then gives the exact invertible-gain specialization for pure noise: a nowhere-zero quantum noise characteristic. The target's noise factorization in P then forces its inherited and new pure quantum factors to have nowhere-zero characteristics individually (restrict to the corresponding block), while every active Gaussian factor is automatically nowhere zero. The source and comparator have exactly those inherited/new factors respectively together with the matching Gaussian groups, and have intrinsic pure noise by Theorems 1–2. Applying He again yields their extremality. This short corollary combines He’s established extreme-point result with our comparison theorem; it is not a new extremality criterion or a claim that composing arbitrary extreme channels remains extreme.

The work concerns comparison, **not** convex extremality. He [9] gives the exact intrinsic pure-noise extremality criterion from complementary sampled zero sets, resolving Holevo Remark2 and Sabapathy–Winter Conj17; this is fully distinct from the comparison theorem here. Intrinsic pure noise may fail full-channel extremality, yet remains in the scope of our comparison theorem. Dammeier–Werner [4] supply the fixed-gain affine hybrid noise correspondence, pure hybrid states, modulus-one radical Lemma 32 and noiseless factorization. The present results add arbitrary-gain comparison rigidity, exact spectral/state criterion on quotient noise spaces, source purity forced by intrinsic pure target, partial product-to-product factorization, and global uniqueness from normalized-adjoint partial analytic continuation. Cuesta [11], Zhao–Zhuang [12] and Ghurye–Olkin [13] are direct independence antecedents. No capacity claim or comparison beyond invertible equal physical gain matrices is made.

## References

[1] *General linear bosonic channels with pure target noise: exact full-defect comparison, symplectic contraction criterion, and a matrix quantum Darmois–Skitovich theorem*, Jan. 2, 2027. https://github.com/blakestone-x/math/blob/3894ac2fee2f461827d49c32c8e6c6e6199376f0/Mathematical-Physics/CarusoGiovannettiHolevo-Cuesta-GhuryeOlkin-GeneralLinearBosonicChannels-FullDefectPureTargetComparison-ExactSymplecticContractionCriterion-20270102/proof.md

[2] *Complete anisotropic postprocessing order for pure-environment bosonic attenuation*, Jan. 2, 2027, Lemma 1. https://github.com/blakestone-x/math/blob/fbbb52f6ccc2c056ec98f3b0042bae555f33aab1/Mathematical-Physics/CarusoGiovannettiHolevo-CuestaHe-AnisotropicPureBosonicAttenuators-ExactPostprocessingPreorder-ModeDependentDegradabilityBlockRigidity-20270102/proof.md

[3] *Pure-target comparison of general linear bosonic channels at singular relative defect: a complete symplectic block classification*, Jan. 2, 2027. https://github.com/blakestone-x/math/blob/830051b59412cc780da9fe138ea1784b95e4b039/Mathematical-Physics/CarusoGiovannettiHolevo-Cuesta-GeneralLinearBosonicChannels-SingularRelativeDefect-PureTargetCompleteSymplecticBlockClassification-20270102/proof.md .

[4] L. Dammeier, R. F. Werner, *Quantum-Classical Hybrid Systems and their Quasifree Transformations*, Quantum 7 (2023), 1068, arXiv:2208.05020v3; Lemma 2, Thm.3, Prop.24/Cor.25, Lemma 32, Thm.34 and composition eq.88. https://arxiv.org/abs/2208.05020

[5] B. Demoen, P. Vanheuverzwijn, A. Verbeure, *Completely positive quasi-free maps of the CCR-algebra*, Rep. Math. Phys.15 (1979), 27–39. DOI 10.1016/0034-4877(79)90049-1.

[6] L. Lami, K. K. Sabapathy, A. Winter, *All phase-space linear bosonic channels are approximately Gaussian dilatable*, NJP20 (2018), 113012. https://arxiv.org/abs/1806.11042

[7] A. S. Holevo, *On extreme Bosonic linear channels*, TMP174 (2013), 288–297, arXiv:1111.3552; Lemma 2 scaled inverse-gain dual for linear channels and equations 11–12 CP criterion. https://arxiv.org/abs/1111.3552

[8] R.F. Werner, *Quantum harmonic analysis on phase space*, JMP25 (1984), 1404–1411; J. Kiukas, P. Lahti, J. Schultz, R.F. Werner, *Characterization of informational completeness for covariant phase space observables*, JMP53 (2012), 102103, Prop.4(1). https://arxiv.org/abs/1204.3188

[9] Z. He, *Bosonic channel extremality from the noise read by the complementary output*, Dec.5 2026, University of Glasgow, WRS-P003754-v1, exact pure-noise sampled characteristic-zero extreme-point criterion, resolving Holevo Remark2. https://worldresearchstate.com/research/papers/WRS-P003754/v/1/paper.pdf

[10] *Unique canonical bosonic channel comparators and their strong energy-constrained stability*, Jan. 2, 2027. https://github.com/blakestone-x/math/blob/a8a7d107e3735730a7786c7538ca895fc5530b4a/Mathematical-Physics/CarusoGiovannettiHolevo-CuestaHe-CanonicalBosonicChannelComparators-ExactUniqueness-StrongEnergyConstrainedStability-20270102/proof.md . Shirokov strong/energy-constrained diamond and faithful-state compactness antecedents arXiv:1706.00361, 2307.13694 are credited there.

[11] J. Cuesta, *A stable quantum Darmois-Skitovich theorem*, arXiv:1902.05298, Thm.7. https://arxiv.org/abs/1902.05298

[12] X. Zhao, Q. Zhuang, *Efficient learning of bosonic unitaries beyond the Gaussian class*, July 30 2026, arXiv:2607.27534v1, passive network quantum independence. https://arxiv.org/abs/2607.27534

[13] S.G. Ghurye, I. Olkin, *A characterization of the multivariate normal distribution*, Ann. Math. Statist.33 (1962), 533–541. Classical matrix independence antecedent.

**Verification and prior-art record.** Fresh live WRS14,045/AIRR5,340 at05:19 UTC broad comparison/gain/noise/DS title+abstract scan yielded WRS P006989 conditional Gaussian information, P004360 strong-dephasing AD, P001513 balanced He and unrelated finite Weyl transpose/decoherence AIRR. Separate extremality alias hit WRS-P003754 actual body read, complete STOP of extremality candidate, fully credited as distinct problem. Earlier general and singular comparison parents fully independently audited and immutably cited above. Director's fresh own-corpus gate at main 723c2dead returned no matching intrinsic all-defect comparator. No external peer review.

Final independent mathematical audit receipts, 2027-01-02: prior HARD exact 43,876B, §§1–10 incl He extremality attribution; discovery independent cold HARD exact 43,876B, no gap; Director cold HARD exact 43,876B, independently reconstructed hybrid pure decomposition, two good Fubini sections, strict field-domain Gram, block normal form and global comparator uniqueness via Fourier/entire continuation. No mathematical changes following these audits.
