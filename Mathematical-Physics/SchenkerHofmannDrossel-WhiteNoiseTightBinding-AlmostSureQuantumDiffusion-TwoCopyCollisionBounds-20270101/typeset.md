# Almost-sure diffusion of white-noise quantum waves and dimension-dependent centre motion

Blake Stone — 1 January 2027

## Abstract

The ensemble-averaged spreading of a tight-binding quantum particle in a fluctuating potential is well understood, but the probability distributions of individual random wave functions need not in general behave like the ensemble distribution. Schenker's 2015 Conjecture 1.3 asks for almost-sure diffusion without averaging in a bounded colored random potential model. We establish the almost-sure diffusive profile in the canonical spatially independent diagonal **white-noise** tight-binding dynamics, in every lattice dimension, for every initial normalized square-summable state, simultaneously on one probability-one set. This is an analogue of Schenker's conjecture in a distinct noise class, not a solution of his colored-potential conjecture. The key estimate is a quantitative bound on the time integral of the expected inverse participation ratio, obtained from the exact two-copy common-noise evolution in a bosonic occupation basis. Simultaneous-translation quotienting and a zero/nonzero-dephasing Schur complement yield the relative random-walk resolvent bound: \(O(\sqrt t)\) in dimension one, \(O(\log t)\) in dimension two, and finite total integral for \(d\ge3\). A corrected characteristic-function martingale then gives the deterministic Gaussian probability profile along individual random evolutions, uniformly over compact macroscopic time intervals. In addition, the centre of mass of a compactly supported initial wave has mean-square displacement at most \(O(\sqrt t)\) in one dimension and \(O(\log t)\) in two, and converges almost surely and in \(L^2\) in dimensions at least three. The one-dimensional estimate supplies a rigorous upper half of the numerical subdiffusive centre-motion law discussed by Hofmann and Drossel; it does not establish their matching lower exponent.

## 1. Model, results and exact scope

Let \(H=J\sum_{|e|_1=1}T_e\) on \(\ell^2(\mathbb Z^d)\), where \(J\in\mathbb R\setminus\{0\}\), \((T_e f)(x)=f(x+e)\), and \(P_x=|\delta_x\rangle\langle\delta_x|\). Fix \(\gamma>0\). We study the norm-preserving stochastic Schrödinger equation
\[
 d\psi_t=-iH\psi_t\,dt-\frac{\gamma}{2}\psi_t\,dt
                   -i\sqrt\gamma\sum_{x\in\mathbb Z^d}P_x\psi_t\,dW_x(t),
 \qquad \psi_0\in\ell^2(\mathbb Z^d),\ \|\psi_0\|_2=1,
\tag{1}
\]
where \(W_x\) are independent standard real Brownian motions. This is diagonal spatially independent white-noise **potential** dynamics (a Stratonovich stochastic Hamiltonian equation, written in Itô form), not a state-collapse measurement unraveling. In one dimension with \(J=1\), it is exactly the white-noise-potential model of Hofmann and Drossel [2, §2, Eqs. (2)–(8)], with units \(\hbar=1\). The ensemble density operator satisfies the familiar dephasing Lindblad equation [2]. Here the scaling result concerns the random intensity of each solution of (1), not merely its expectation or another unraveling of that equation.

Define
\[
 \mu_{L,t}^{\psi_0}=\sum_{x\in\mathbb Z^d}
               |\psi_{Lt}(x)|^2\ \delta_{x/\sqrt L},\quad t\ge0,\quad
 D_0=\frac{2J^2}{\gamma}.
\tag{2}
\]
Let \(G_t\) be the centered Gaussian probability with covariance \(2D_0t\,I_d\), and \(G_0=\delta_0\). The conventional position variance per coordinate grows asymptotically as \(4J^2 t/\gamma\), which agrees with the classical ensemble result in [2, Eq. (19)] for their \(J=1\) convention. That constant and the ensemble diffusion are not claimed new.

**Theorem 1 (quenched heat profile).** On a probability-one set of the common Brownian noises, simultaneously for every normalized \(\psi_0\in\ell^2(\mathbb Z^d)\) and every \(A<\infty\),
\[
 \sup_{0\le t\le A}d_{\rm BL}(\mu_{L,t}^{\psi_0},G_t)
                              \longrightarrow0\qquad (L\to\infty).
\tag{3}
\]
Here \(d_{\rm BL}\) is the bounded-Lipschitz metric on probability measures. Thus the actual random wave intensity, without averaging, has the deterministic heat-equation profile at diffusive scales. In particular for each bounded continuous \(f\), the expectation of f against the measures in (3) converges uniformly in macroscopic time on compact intervals.

For a wave define \(\operatorname{IPR}(t)=\sum_x|\psi_t(x)|^4\). For compactly supported normalized initial states (and more generally \(\ell^1\cap\ell^2\) initial states), we prove quantitative estimates.

**Theorem 2 (collision bound).** There are constants depending on the fixed initial state's \(\ell^1\) norm, d,J,\(\gamma\), such that for \(T\ge2\),
\[
 \int_0^T\mathbb E\operatorname{IPR}(s)\,ds\le C
 \begin{cases}
 \sqrt T,&d=1,\\
 1+\log T,&d=2,\\
 1,&d\ge3 .
 \end{cases}
\tag{4}
\]
In particular \(\int_0^\infty\mathbb E\operatorname{IPR}(s)\,ds<\infty\) for \(d\ge3\). For a compactly supported initial state, fixed \(\theta\), and \(A<\infty\) the squared expected uniform-in-\(t\le A\) characteristic-function error in (3) is at most \(C_{A,\theta,\psi_0} L^{-1/2}\); in \(d=2\) and \(d\ge3\) the collision contribution can respectively be sharpened to \(O((1+\log L)/L)\) and \(O(1/L)\).

**Theorem 3 (centre of mass).** Write \(m_t=(\langle X_j\rangle_t)_{j=1}^d\) with \(X_j\) multiplication by \(x_j\), for compactly supported normalized \(\psi_0\). Then
\[
 \mathbb E|m_T-m_0|^2\le C
 \begin{cases}
 1+\sqrt T,&d=1,\\
 1+\log(2+T),&d=2,\\
 1,&d\ge3 .
 \end{cases}
\tag{5}
\]
For \(d\ge3\), \(m_t\) converges almost surely and in \(L^2\) as \(t\to\infty\).

The 2015 source [1, Conjecture 1.3] explicitly asks exactly the almost-sure probability-profile convergence in a different dynamics (a time-continuous Schrödinger equation with bounded spatially independent colored Markov potentials and possibly static disorder). Their theorem is annealed and their conjecture is not implied by it. We establish (3) in the white-noise diagonal, translation-invariant-hopping model, without a static potential. This is a substantive solvable analogue and does not imply the original conjecture. In the actual white-noise model, [2, §3.3] reports numerical centre-of-mass variance scaling \(t^{1/2}\) and a phenomenological argument; (5) gives a rigorous subdiffusive upper bound and its higher-dimensional analogue. No lower \(t^{1/2}\) bound, limiting Gaussian law of the centre itself, or finite-temperature material prediction is claimed.

## 2. Well-posed stochastic unitary evolution

Identify the independent Brownian motions with a cylindrical noise on \(\ell^2(\mathbb Z^d)\). Its Hilbert-Schmidt coefficient in (1) is the map with columns \(-i\sqrt\gamma P_x\psi\). Its squared Hilbert-Schmidt norm is \(\gamma\|\psi\|_2^2\), because the P_x are orthogonal projections resolving the identity. The coefficient is linear globally Lipschitz and so is the bounded drift \(-iH-\gamma I/2\). The standard Hilbert-space Itô existence and uniqueness argument (Picard iteration with stochastic isometry and the maximal martingale estimate) therefore gives a continuous global solution; all stochastic sums converge in the Hilbert stochastic integral. Applying Itô's formula to the squared norm, the noise cross term is purely imaginary, the Hamiltonian has zero real expectation, the drift contributes \(-\gamma\|\psi\|^2dt\), and the Itô noise correction contributes \(+\gamma\sum_x\|P_x\psi\|^2dt\). Thus the norm is identically constant. The same calculation applied to the difference of two coupled solutions proves pathwise norm preservation of their difference. By linearity and polarization, on a common probability-one set of a countable dense rational complex linear subspace, this defines a norm-preserving linear evolution for all initial states; it extends by isometry uniformly in time on every finite interval, agreeing with the unique stochastic solution of each prescribed initial state. We use this common version below.

For any bounded deterministic operator O on one-particle space, Itô's formula gives
\[
 d\langle\psi_t,O\psi_t\rangle
 =\langle\psi_t,({\cal A}-\gamma(1-\mathcal P))O\,\psi_t\rangle\,dt
 + i\sqrt\gamma\sum_x
          \langle\psi_t,[P_x,O]\psi_t\rangle\,dW_x(t),
\tag{6}
\]
where \({\cal A}O=i[H,O]\) and \(\mathcal P O\) denotes the diagonal of O. The complex scalar martingale is read by its real and imaginary parts. Indeed the dissipator is \(-\gamma O+\gamma\sum_xP_xOP_x\) with the last sum in the strong sense. The stochastic coefficient square summability follows, for bounded O, by bounding the two terms with \(P_x\) by \(\|O\|^2\|\psi\|^4\) after summing x; hence the stochastic integral and formula are justified. We need precise stronger bounds for specific off-diagonal finite-range operators in §5.

## 3. Two-copy common-noise evolution and translation quotient

We first prove (4) for \(\psi_0=\delta_0\). Work in the symmetric tensor square of the one-particle Hilbert space. Its orthonormal occupation basis is indexed by unordered multisets \(a=\{x,y\}\) of two sites (allowing equality). For \(x\ne y\) the vector is \((\delta_x\otimes\delta_y+\delta_y\otimes\delta_x)/\sqrt2\), and for equality it is \(\delta_x\otimes\delta_x\). Let \(\mathcal X\) denote this countable set. On it define the occupation number \(n_z(a)\in\{0,1,2\}\). Put
\[
 H_2=H\otimes I+I\otimes H,\qquad N_z=P_z\otimes I+I\otimes P_z
\]
restricted to the symmetric subspace. Then \(N_z\) is diagonal with the occupation numbers, and \(H_2\) is a bounded real symmetric hopping matrix: an edge connects two occupations if one particle moves to a neighboring site. Each nonzero matrix element has magnitude \(|J|\) or \(\sqrt2|J|\), according to whether entering/leaving a doubly occupied site; signs are the common sign of J, and row degrees are uniformly bounded in d. These facts follow by applying the two one-particle shifts to the normalized symmetric basis. In particular no nonzero nearest-neighbor occupation move has zero coefficient.

The tensor wave \(\Psi_t=\psi_t\otimes\psi_t\) evolves with the same Brownian noises and noise operators \(N_z\), rather than independent noises for its two factors. Itô's product formula gives
\[
 d\Psi_t=\left(-iH_2-\tfrac{\gamma}{2}\sum_zN_z^2\right)\Psi_t\,dt
                  -i\sqrt\gamma\sum_z N_z\Psi_t\,dW_z(t).
\]
The sum of \(N_z^2\) is a bounded diagonal operator (eigenvalues 2 or 4), and these stochastic columns are square summable. For the averaged two-copy density
\(\mathcal R_t=\mathbb E|\Psi_t\rangle\langle\Psi_t|\), Itô/expectation gives the bounded matrix generator
\[
 \partial_t\mathcal R_t=\mathcal L_2\mathcal R_t,\qquad
 \mathcal L_2 R=-i[H_2,R]-\Gamma R,
 \qquad (\Gamma R)_{ab}=\frac{\gamma}{2}
                    \sum_z(n_z(a)-n_z(b))^2 R_{ab}.
\tag{7}
\]
The multiplier Γ is bounded and nonnegative. Crucially it vanishes exactly on \(a=b\) and is at least \(\gamma\) on every off-diagonal pair: each occupation vector is integer valued with total sum 2, so any nonzero difference has at least one positive and one negative integer coordinate. The permutation degeneracy seen on the labeled tensor space has been removed by the symmetric occupation representation. Equation (7) can be justified componentwise by Itô, followed by uniqueness of its bounded generator on ordinary Hilbert–Schmidt space. In more detail the actual \(\mathcal R_t\) has trace one and Hilbert–Schmidt norm at most one; integrating each matrix-entry differential equation identifies its weak Hilbert–Schmidt integral equation against finitely supported matrices, and boundedness gives uniqueness of the solution. The generator acts also boundedly on the \(\ell^1(\mathcal X^2)\) entry space because the two hopping multiplications have uniformly bounded absolute row and column sums, and Γ is a bounded multiplier. Starting at the single occupation \(\{0,0\}\) diagonal matrix, this entry-\(\ell^1\) solution agrees with the Hilbert–Schmidt solution by the continuous \(\ell^1\subset\ell^2\) embedding and uniqueness. This provides absolute summability at each finite time, allowing the quotient below without formal divergent trace operations.

Translate both occupations simultaneously by \(\mathbb Z^d\), and let
\(\mathcal O=(\mathcal X\times\mathcal X)/\mathbb Z^d\) be the set of orbits. The action is free: a nonzero translation cannot preserve a finite nonempty multiset. Define the pushforward of an entry-\(\ell^1\) matrix by
\[
 (\mathfrak q R)([a,b])=\sum_{x\in\mathbb Z^d} R_{a+x,b+x}.
\tag{8}
\]
It does not depend on the orbit representative and is a contraction into entry-\(\ell^1(\mathcal O)\). Translation invariance of (7) induces a bounded finite-degree matrix on orbit entries with \(\mathfrak q\mathcal L_2 R=\widetilde L\mathfrak q R\), by reindexing absolutely summable finite-neighbor sums. On \(\ell^2(\mathcal O)\) it has the decomposition
\[
 \widetilde L=\widetilde A-\widetilde\Gamma ,
\quad \widetilde A^*=-\widetilde A,\quad
 \widetilde\Gamma=\Gamma([a,b])\ge0.
\tag{9}
\]
To see the skew claim in the quotient, take representatives u and v of two orbits: the coefficient from u to v is the sum of coefficients from a representative of u to all adjacent translates of the representative of v. Each such term reverses uniquely to a term from v to a translate of u by the inverse translation, preserving conjugate negative sign by the skewness of the original commutator in ordinary Hilbert–Schmidt norm. Freeness ensures each term counted once. Absolute row and column sums are bounded by the original finite-degree bounds and the same symmetry, so the induced bounded matrix is indeed skew-adjoint. The induced diagonal Γ preserves its exact kernel and gap.

Let \(o_0=[\{0,0\},\{0,0\}]\) and \(\eta=\delta_{o_0}\) in the orbit space. From (7),(8), the entry-\(\ell^1\) quotient of the physical solution is \(e^{t\widetilde L}\eta\), also the unique orbit \(\ell^2\) evolution. Its collision entry is
\[
 \langle\eta,e^{t\widetilde L}\eta\rangle
    =\sum_x(\mathcal R_t)_{\{x,x\},\{x,x\}}
    =\mathbb E\sum_x|\psi_t(x)|^4
    =\mathbb E\operatorname{IPR}(t)\ge0 .
\tag{10}
\]
The left scalar uses the standard complex Hilbert product. The semigroup is contractive on orbit \(\ell^2\) by (9). This is the exact two-copy identity; there is no independence assumption on the two copies and no replacement by a classical random walk at the trajectory level.

## 4. Diagonal relative-coordinate resolvent bound

Let P project to diagonal orbits \([a,a]\), and \(Q=I-P\). The dissipator is zero on P and at least \(\gamma I\) on Q. The diagonal part of the Hamiltonian commutator is zero as a map from diagonal matrices to diagonal matrices: \(P\widetilde A P=0\). We need a lower bound on the off-diagonal Hamiltonian coupling from diagonal orbit fields.

Identify a diagonal orbit with an unoriented displacement r, i.e. \(a=\{0,r\}\) and r identified with \(-r\). For \(f\in P\ell^2(\mathcal O)\) write its even extension \(\widehat f(r)=f([\{0,r\},\{0,r\}])\) on all \(r\in\mathbb Z^d\), including r=0. Then \(\|f\|^2\le\|\widehat f\|_2^2\le2\|f\|^2\). The exact commutator applied to a diagonal field has off-diagonal entry at adjacent occupations \(a,b\) equal, up to a fixed sign \(i\) or \(-i\), to \((H_2)_{ab}(f([a,a])-f([b,b]))\). Indeed this is the only contribution to that entry from diagonal matrices; in the quotient the same formula holds because translation covariance of \(f\) determines those two values. Consequently
\[
 \|Q\widetilde A P f\|^2\ge c \sum_{r\in\mathbb Z^d,\,|e|_1=1}
                         |\widehat f(r+e)-\widehat f(r)|^2 .
\tag{11}
\]
For a direct count, the directed occupation pair \((\{0,r\},\{0,r+e\})\) is always a valid nearest-neighbor move, including a move into/out of r=0. It contributes an absolute square at least \(J^2|\widehat f(r+e)-\widehat f(r)|^2\). The map from (r,e) to its pair orbit is at most four-to-one, since a translating equivalence must send one of the at most two sites of the first occupation to zero and thereafter determines the two multisets, with at most two choices of endpoint. The distinct input sites do not introduce any sign cancellation in an individual commutator entry. Summing these directed contributions proves (11). The argument applies first to finitely supported f and then by continuity (both sides are bounded quadratic forms) to all f.

For \(0<z\le1\), let \(u=(z-\widetilde L)^{-1}\eta\), whose existence follows from contraction. The Q block \(K=z+Q\widetilde\Gamma Q-Q\widetilde A Q\) is invertible with \(\|K^{-1}\|\le\gamma^{-1}\): its real part is at least \(\gamma I\), as is that of its adjoint, which gives both closed range/lower bound and dense range. Moreover \(\|K\|\le C\) uniformly for \(0<z\le1\). Eliminating the Q component of u, since \(\eta\) is in P, gives
\[
 u_Q=K^{-1}Q\widetilde A P u_P,\qquad
 z u_P-P\widetilde A Q K^{-1}Q\widetilde A P u_P=\eta .
\tag{12}
\]
Taking the real product with \(u_P\), using skew-adjointness and
\[
 \operatorname{Re}\langle x,K^{-1}x\rangle
   =\operatorname{Re}\langle K y,y\rangle\ge\gamma\|y\|^2
            \ge(\gamma/\|K\|^2)\|x\|^2,\quad y=K^{-1}x ,
\]
yields
\[
 E_z:=\operatorname{Re}\langle\eta,u\rangle
 =z\|u_P\|^2+\operatorname{Re}\langle
        Q\widetilde A P u_P,K^{-1}Q\widetilde A P u_P\rangle
 \ge c\left(z\|\widehat u_P\|_2^2+
               \sum_{r,e}|\widehat u_P(r+e)-\widehat u_P(r)|^2\right).
\tag{13}
\]
Both real parts are independent of the convention of linear Hilbert argument. The coefficient c depends on d,J,\(\gamma\), not z.

The standard discrete Fourier estimate for point evaluation at zero is
\[
 |\widehat u_P(0)|^2\le C F_d(z)
       \left(z\|\widehat u_P\|_2^2+
        \sum_{r,e}|\widehat u_P(r+e)-\widehat u_P(r)|^2\right),
\quad
 F_d(z)=\int_{[-\pi,\pi]^d}\frac{d\theta}{(2\pi)^d}
      \frac1{z+\sum_{j=1}^d(1-\cos\theta_j)} .
\]
It follows by Fourier inversion and Cauchy–Schwarz with the indicated multiplier; the numerator's weighted integral is the displayed lattice Dirichlet form up to an absolute factor by Parseval. Since \(E_z\le|\widehat u_P(0)|\), (13) implies \(E_z^2\le C F_d(z)E_z\), hence
\[
 0\le \langle\eta,(z-\widetilde L)^{-1}\eta\rangle=E_z
                    \le C F_d(z).
\tag{14}
\]
The equality to its real part and positivity follow also directly from (10) and the Laplace transform. On the compact integration torus the denominator's nonconstant part vanishes only at zero and is comparable there to \(|\theta|^2\). Integrating radially near zero gives \(F_1(z)\le C z^{-1/2}\), \(F_2(z)\le C(1+\log(1/z))\), \(F_d(z)\le C\) for d≥3. Since the physical function in (10) is nonnegative, for \(T\ge2\)
\[
 \int_0^T\mathbb E\operatorname{IPR}(t)\,dt
 \le e\int_0^\infty e^{-t/T}\mathbb E\operatorname{IPR}(t)\,dt
 \le e C F_d(1/T).
\tag{15}
\]
This proves (4) for an initial delta. In d≥3 the total unweighted integral is finite by monotone convergence as \(T\to\infty\).

For any normalized \(\ell^1\) initial state \(\psi_0=\sum_x a_x\delta_x\), the common pathwise isometry and linearity of §2 imply (denoting \(A_1=\sum_x|a_x|\))
\[
 |\psi_t(y)|^2\le A_1 \sum_x |a_x|\,|\psi_t^{\delta_x}(y)|^2,\qquad
 \sum_y|\psi_t(y)|^4\le A_1^3\sum_x|a_x|
                                      \sum_y|\psi_t^{\delta_x}(y)|^4 .
\]
The first is weighted Cauchy–Schwarz; the second follows by another weighted Cauchy–Schwarz and summing. The iid noise law is spatially translation invariant, so each delta-start expectation on the right equals that of \(\delta_0\). Tonelli implies (4) for these initial states with factor \(A_1^4\). No independence between the coupled delta solutions is needed.

## 5. Corrected characteristic and quantitative quenched martingale

Let \(D_k\) be multiplication by \(e^{ik\cdot x}\) for \(k\in\mathbb R^d\). In the finite-range Fourier fiber of operators \(\sum_r a_rD_k T_r\), the commutator \({\cal A}=i[H,\cdot]\) acts by convolution on the shift index:
\[
 {\cal A}(D_k T_r)=iJ\sum_{|e|_1=1}(e^{ik\cdot e}-1)D_k T_{r+e}.
\]
This follows from \(T_eD_k=e^{ik\cdot e}D_kT_e\) and commutation of the shifts. Its action has coefficient-sum norm at most \(C|k|\) for \(|k|\le1\). For any such fiber expression, \(\mathcal P\) picks out r=0. In particular \(\mathcal P{\cal A}D_k=0\), and the diagonal part of the second commutator is
\[
 \mathcal P{\cal A}^2D_k=-4J^2\sum_{j=1}^d(1-\cos k_j)D_k.
\tag{16}
\]
This uses the ordered opposite pairs e and \(-e\), whose product \((e^{ik\cdot e}-1)(e^{-ik\cdot e}-1)=2(1-\cos(k\cdot e))\); the factor \(i^2=-1\) gives the sign.

Define the finite second-order corrector
\[
 O_k=D_k+\gamma^{-1}\mathcal A D_k+
                 \gamma^{-2}(1-\mathcal P)\mathcal A^2D_k ,
 \qquad m(k)=-\frac{4J^2}{\gamma}\sum_j(1-\cos k_j)\le0 .
\]
The off-diagonal part of \(O_k\) is supported on shifts of range at most two with coefficient-sum magnitude \(O(|k|)\). Inserting it in the actual Heisenberg drift \({\cal L}^*={\cal A}-\gamma(1-\mathcal P)\) of (6) cancels the first-order and off-diagonal second-order terms exactly:
\[
 \|O_k-D_k\|\le C|k|,\qquad
 {\cal L}^*O_k=m(k) O_k+R_k,\quad\|R_k\|\le C|k|^3 .
\tag{17}
\]
Indeed the uncanceled drift after the first two cancellations is \(m(k)D_k+\gamma^{-2}{\cal A}(1-\mathcal P){\cal A}^2D_k\); the latter and \(m(k)(D_k-O_k)\) are \(O(|k|^3)\). All bounds follow from the finite shift-coefficient sums and the commutator bound above, without a formal asymptotic generator limit.

For a normalized wave ψ and any fixed nonzero shift r,
\[
 \sum_x|\langle\psi,[P_x,D_kT_r]\psi\rangle|^2
       \le C\sum_x|\psi_x|^2|\psi_{x+r}|^2
       \le C\operatorname{IPR}(\psi).
\]
The commutator has only the two terms selecting row x or column x; their absolute values are products at x and one shifted site, with phase of modulus one. The first inequality follows by expanding the squared two-term sum, and the second by Cauchy–Schwarz on the two translated populations. The diagonal part commutes exactly with every \(P_x\). By the finite coefficient-sum bound for \(O_k\), Minkowski in the x-\(\ell^2\) sum gives
\[
 \sum_x|\langle\psi,[P_x,O_k]\psi\rangle|^2
                             \le C|k|^2\operatorname{IPR}(\psi).
\tag{18}
\]
This is the precise way in which delocalization of the **same trajectory** controls its macroscopic noise, rather than assuming independent intensity cells.

Let \(Z_t^k=\langle\psi_t,O_k\psi_t\rangle\). From (6),(17),
\(dZ_t^k=m(k)Z_t^kdt+r_t^kdt+dM_t^k\), with
\(|r_t^k|\le C|k|^3\) and the complex continuous martingale satisfying, by (18),
\(\mathbb E|M_t^k|^2\le C|k|^2\int_0^t\mathbb E\operatorname{IPR}(s)ds\).
For \(m(k)\le0\), the integrating-factor martingale convolution obeys
\(\sup_{t\le S}|\int_0^t e^{m(k)(t-s)}dM_s^k|\le2\sup_{s\le S}|M_s^k|\), by deterministic integration by parts and \(|m|\int_0^t e^{m(t-s)}ds\le1\). Doob's inequality for its real and imaginary parts therefore yields
\[
 \mathbb E\sup_{t\le S}|Z_t^k-e^{m(k)t}Z_0^k|^2
 \le C S^2 |k|^6+
            C|k|^2\int_0^S\mathbb E\operatorname{IPR}(s)ds .
\tag{19}
\]
Use the scale \(S=AL\) and \(k=\theta/\sqrt L\); for \(A=0\) the statement is immediate. The first term is \(\le C_A|\theta|^6/L\), and the second from (4) is \(C_A|\theta|^2\) times \(L^{-1/2}\), \((1+\log L)/L\) or \(1/L\) according to dimension (for small AL absorb constants). For compact initial data \(|Z_0^k-1|\le C_{\psi_0}|k|\), since the characteristic initial displacement has bounded first absolute moment and \(\|O_k-D_k\|\le C|k|\). Also for \(|k|\le1\),
\(|Lm(k)+D_0|\theta|^2|\le C|\theta|^4/L\). The two exponential rates are nonpositive, so their difference uniformly on \(0\le t\le A\) is bounded by A times the absolute rate difference. Finally \(|\langle\psi,O_k\psi\rangle-\langle\psi,D_k\psi\rangle|\le C|k|\) identically. Writing
\(\widehat\mu_{L,t}(\theta)=\langle\psi_{Lt},D_{\theta/\sqrt L}\psi_{Lt}\rangle\),
we obtain for \(|\theta|\le\sqrt L,\ L\ge2\)
\[
 \mathbb E\sup_{0\le t\le A}
        |\widehat\mu_{L,t}(\theta)-e^{-D_0t|\theta|^2}|^2
 \le C_{A,\psi_0}
 \left[\frac{|\theta|^2+|\theta|^6}{L}
       +\frac{|\theta|^8}{L^2}
       +|\theta|^2
       \begin{cases}
         L^{-1/2},&d=1,\\
         (1+\log L)/L,&d=2,\\
         L^{-1},&d\ge3
       \end{cases}\right].
\tag{20}
\]
The diffusion constant \(D_0=2J^2/\gamma\) is the coefficient in the heat equation, i.e. one half of the per-coordinate linear variance coefficient, not the total mean-square displacement across all d directions.

## 6. Almost-sure uniform probability-profile limit on all time scales

We give the almost-sure upgrade explicitly rather than infer it from the annealed limit or convergence in probability. Fix first any compactly supported normalized initial state. At dyadic scales L=\(2^n\), (20) is summable in n for each fixed theta and A. By Markov's inequality and Borel–Cantelli, intersecting the countably many rational \(\theta\in\mathbb Q^d\) and positive integer A gives, almost surely,
\[
 \sup_{t\le A}|\widehat\mu_{2^n,t}(\theta)-e^{-D_0t|\theta|^2}|
                       \longrightarrow0
              \quad(\theta\in\mathbb Q^d,\ A\in\mathbb N).
\tag{21}
\]
To extend to all frequencies uniformly, we must establish tightness uniformly in macroscopic time; we do not assume it from countable characteristic convergence.

For \(\delta>0\) let \(w_\delta(\theta)\) be the Gaussian probability density on frequency space satisfying
\[
 e^{-\delta|r|^2}=\int_{\mathbb R^d}e^{i\theta\cdot r}
                                     w_\delta(\theta)d\theta .
\]
For any fixed \(\delta>0\), bounded-time A, integrate (20) against \(w_\delta\) on \(|\theta|\le\sqrt L\), and bound the error by 2 on the complement. Gaussian polynomial moments are finite and the latter tail is exponentially small in L. It follows that
\[
 \sum_{n\ge1}\mathbb E\int_{\mathbb R^d}
 w_\delta(\theta)\sup_{t\le A}
 |\widehat\mu_{2^n,t}(\theta)-e^{-D_0t|\theta|^2}|^2d\theta<\infty .
\tag{22}
\]
All suprema and integrals are measurable: the wave is continuous in Hilbert norm, so these scalar characteristic functions are continuous jointly in time and theta (the latter by dominated convergence of the probability weights). Thus one can use rational time suprema. By Tonelli, the integral of the squared error in (22) tends to zero almost surely along the dyadics; Cauchy–Schwarz using the unit-mass weight proves
\[
 \sup_{t\le A}\left|
 \int e^{-\delta|r|^2}d\mu_{2^n,t}(r)-
 \int e^{-\delta|r|^2}dG_t(r)\right|\to0 .
\tag{23}
\]
Take the common probability-one intersection for \(\delta=1,1/2,1/3,\ldots\) and integers A. The inequality
\[
 \mu_{2^n,t}(|r|>R)
 \le \frac{1-\int e^{-\delta|r|^2}d\mu_{2^n,t}(r)}
            {1-e^{-\delta R^2}}
\]
and (23) show tightness uniformly in \(t\le A\) as \(n\to\infty\): first choose \(\delta\) small so that
\(\sup_{t\le A}(1-\int e^{-\delta|r|^2}dG_t)\) is arbitrarily small (Gaussian moment bound suffices), then choose R large enough that the denominator is at least \(1/2\). This gives the required tail estimate for all sufficiently large n. On the same event the Gaussian family is also uniformly tight.

Uniform tightness plus (21) gives convergence of the characteristic functions uniformly in theta on each compact frequency set and time on each \([0,A]\): on \(|r|\le R\), \(|e^{i\theta r}-e^{i\theta' r}|\le R|\theta-\theta'|\); outside use twice the uniformly small tail; then use a finite rational frequency net. It follows that
\(\sup_{t\le A}d_{\rm BL}(\mu_{2^n,t},G_t)\to0\). One direct argument is to suppose otherwise and choose offending times \(t_n\), pass to a subsequence \(t_n\to t_*\), use probability tightness to extract a weakly convergent subsequence of \(\mu_{2^n,t_n}\), and identify its characteristic function as that of \(G_{t_*}\) by the just-proved uniform convergence. This contradicts the weak-distance separation because \(G_{t_n}\to G_{t_*}\) weakly. The same argument would work with pointwise convergence at all rational theta once tightness is known.

Now let L be arbitrary large, write \(L=2^n\alpha\) with \(1\le\alpha<2\). The identity
\[
 \widehat\mu_{L,t}(\theta)
       =\widehat\mu_{2^n,\alpha t}(\theta/\sqrt\alpha)
\]
and the uniform compact-frequency/macroscopic-time convergence along the dyadics give convergence for every L→∞, uniformly on compact theta sets and t≤A:
the target \(e^{-D_0\alpha t|\theta/\sqrt\alpha|^2}\) is exactly \(e^{-D_0t|\theta|^2}\). The same pushforward by spatial scaling \(r\mapsto r/\sqrt\alpha\) transfers the uniform tightness. Thus the weak-metric argument above proves (3) for all L.

Finally choose a countable dense subset of normalized compactly supported states with rational complex coordinates, and intersect all their probability-one events above with the common pathwise isometry event of §2. For any two normalized coupled initial states, at any time
\[
 \sum_x\left||\psi_t(x)|^2-|\varphi_t(x)|^2\right|
 \le(\|\psi_t\|_2+\|\varphi_t\|_2)\|\psi_t-\varphi_t\|_2
 =2\|\psi_0-\varphi_0\|_2 .
\tag{24}
\]
The bound is pathwise uniform in time and unchanged by pushforward. Approximating an arbitrary normalized \(\ell^2\) initial state by the countable subset then proves (3) simultaneously for every such state on that common event. The uniform bounded-continuous test version follows from tightness and the same subsequence weak-convergence argument. This completes Theorems 1–2.

## 7. Centre of mass: an exact martingale corrector and dimensional bounds

Let \(X_j(x)=x_j\) and let \(V_j=i[H,X_j]\), a bounded finite sum of nearest-neighbor shifts with zero diagonal. The notation V_j here denotes the velocity observable, not the random external potential. Because H and \(V_j\) are both translation-invariant sums of shifts, \({\cal A}V_j=0\). Since \(\mathcal P V_j=0\), the bounded observable obeys
\({\cal L}^*V_j=-\gamma V_j\). Also \([P_x,X_j]=0\) and \({\cal L}^*X_j=V_j\) in the quadratic-form sense; we justify the unbounded observable next.

For compactly supported initial states \(X_j\psi_0\in\ell^2\). The same pathwise noise and isometry bounds also give \(X_j\psi_t\in\ell^2\) at every finite time and the identity
\[
 \langle X_j\rangle_t-\langle X_j\rangle_0=\int_0^t\langle V_j\rangle_s\,ds.
\tag{25}
\]
Here is one direct proof. Let \(X_j^{(R)}\) be coordinate multiplication clipped to \([-R,R]\). The equation for \(X_j^{(R)}\psi_t\) is (1) with the additional bounded forcing \(-i[X_j^{(R)},H]\psi_t\,dt\); the diagonal noise commutes. The commutator is uniformly bounded in R because nearest-neighbor differences of the clipped coordinate are at most one. Applying Itô to the norm squared, or the same-noise variation-of-constants norm bound, gives
\(\|X_j^{(R)}\psi_t\|_2\le\|X_j\psi_0\|_2+C t\) pathwise (use a smooth approximation to the norm to avoid division by zero). This is valid on all t by continuity, and a common event for integer R. Letting R→∞, monotone convergence gives the full second coordinate moment finite, uniformly on bounded times by the bound. Apply (6) to the bounded \(X_j^{(R)}\) to get an ordinary time integral of \(i[H,X_j^{(R)}]\); the stochastic and dissipative terms vanish since it is diagonal. Strong convergence of the bounded commutator to \(V_j\), by its explicit finite-range entries and dominated convergence, and convergence of the position mean by the just-proved moment bound, yield (25) on every finite time interval. This also ensures continuity of the mean.

The bounded observable \(v_j(t)=\langle V_j\rangle_t\) obeys exactly
\[
 dv_j(t)=-\gamma v_j(t)dt+dN_j(t),\quad
 dN_j(t)=i\sqrt\gamma\sum_x\langle\psi_t,[P_x,V_j]\psi_t\rangle dW_x(t).
\tag{26}
\]
The same finite-shift commutator estimate as (18), now with fixed coefficients, gives \(\mathbb E|N_j(T)|^2\le C\int_0^T E\operatorname{IPR}(s)ds\). Combining (25),(26) proves the exact corrected-centre martingale identity
\[
 m_j(t)-m_j(0)=\gamma^{-1}(v_j(0)-v_j(t))+\gamma^{-1}N_j(t).
\tag{27}
\]
Since \(V_j\) is bounded, (4) proves (5) after summing the d coordinates.

In \(d\ge3\) the martingale N_j has uniformly bounded expected quadratic variation by (4), and hence converges almost surely and in \(L^2\). Formula (26) gives
\[
 v_j(t)=e^{-\gamma t}v_j(0)
                      +\int_0^t e^{-\gamma(t-s)}dN_j(s).
\]
The convolution converges to zero almost surely: integration by parts writes it as \(N_j(t)-\gamma\int_0^t e^{-\gamma(t-s)}N_j(s)ds\), since \(N_j(0)=0\); any convergent continuous function N_j(s) makes this difference tend to zero by splitting its integral at a large fixed time and using exponential weights. The same convergence holds in \(L^2\), either by this deterministic convolution inequality in \(L^2\) and convergence of N_j, or by the stochastic isometry and its integrable expected quadratic variation tail. Consequently (27) proves almost-sure and \(L^2\) convergence of the unscaled centre itself in high dimensions. This does not mean the wave packet localizes: by Theorem 1 its full intensity continues to broaden on the \(\sqrt t\) scale.

## References and novelty scope

[1] J. Schenker, *Diffusion in the mean for an ergodic Schrödinger equation perturbed by a fluctuating potential*, Commun. Math. Phys. 339 (2015), DOI 10.1007/s00220-015-2432-7, https://arxiv.org/abs/1406.4932 . Actual Conjecture 1.3 p.4–5 asks almost-sure unaveraged diffusion of the quantum probability profile, with uniform macroscopic-time interpretation, for the spatial iid bounded time-dependent potential in their Eq. (1.1). We prove its analogue for white-noise diagonal potentials and translation-invariant hopping only, with a different generator, and make no claim that the colored model is solved.

[2] M. Hofmann, B. Drossel, *Dephasing versus collapse: lessons from the tight-binding model with noise*, New J. Phys. 23 (2021), 103025, DOI 10.1088/1367-2630/ac2ae2, https://arxiv.org/abs/2109.08533 . Actual §2 defines the white-noise potential unraveling; Eq. (19) identifies the ensemble variance coefficient, and actual §3.3 gives the numerical/phenomenological one-dimensional subdiffusive centre-motion law. We credit these directly, and prove the upper estimate and full almost-sure wave-intensity diffusion for this potential unraveling, not for the measurement-induced collapses considered separately by [2].

[3] H. Haken, G. Strobl, *An exactly solvable model for coherent and incoherent exciton motion*, Z. Physik 262 (1973), 135–148. Classical dephasing ensemble-moment model, not a claim of novelty for its coefficient.

The two-copy collision estimate, exact pathwise martingale bound, simultaneous almost-sure intensity profile, and dimensional centre-motion theorem constitute the proved content. Current and own-repository exact semantic checks found Schenker's colored-model conjecture, the white-noise ensemble/moment literature and Hofmann–Drossel's numerical and phenomenological individual-wave results; no exact matching common-noise two-copy collision upper bound or almost-sure uniform white-noise profile theorem was located. Raw WRS/AIRR title checks found one unrelated dark-space purification title and no exact target. No statement about the static-disorder case, colored bounded noise, nonlinear state-collapse unraveling or material realization follows from the present argument.


Independent mathematical audit: two independent reviewers reconstructed the full mathematical theorem, including common-noise bosonic occupation kernel and free translation quotient, relative Dirichlet Schur coercivity, corrected-characteristic Taylor and martingale bound, uniform Gaussian tightness and dyadic-to-all-scale passage, common isometry initial-state extension, and dimension-dependent centre convergence. No substantive mathematical blocker. Source exact Haken–Strobl / Hofmann–Drossel white-noise model and Schenker colored conjecture scope checked separately; no colored or static claim in this white-noise theorem.

Reproducible finite checks: `SchenkerHofmannDrossel-WhiteNoiseQuantum-OrbitCorrector-NumericalDiagnostic-20270101.py` (2682 bytes, SHA-256 a4ab2d1a5222409d1cb3b2202878e850a9d0b4be4322b98470fad5708846df30) and reference output `SchenkerHofmannDrossel-WhiteNoiseQuantum-OrbitCorrector-NumericalDiagnostic-20270101.txt` (613 bytes, SHA-256 7d8fb1d5bb2565990acacabee5d1d2a9d2faa9eb50cba8ad79f9f97c65f31443). Run `OPENBLAS_NUM_THREADS=1 python SchenkerHofmannDrossel-WhiteNoiseQuantum-OrbitCorrector-NumericalDiagnostic-20270101.py`. The actual finite common-noise bosonic quotient with 225, 1377 and 4225 orbits has exactly skew Hamiltonian matrix and minimum nonzero dephasing multiplier one at γ=1. The Fourier corrector leading symbol errors are below 8.5e-15 and residual/k³ bounded on the tested mesh; the direct centre martingale coefficient and occupation calculation agree to twelve printed decimals (0.049968561920). These finite numerical diagnostics are checks of algebra and conventions only; all infinite-volume claims use the proof.
