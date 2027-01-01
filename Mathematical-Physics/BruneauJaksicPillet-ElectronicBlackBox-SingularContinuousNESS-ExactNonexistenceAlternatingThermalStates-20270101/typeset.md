# Nonexistence of the Cesàro steady state in the electronic black box model with purely singular continuous spectrum

Blake Stone — January 1, 2027

## Abstract

Bruneau, Jakšić and Pillet explicitly leave open, after Theorem 1.1 of *Landauer–Büttiker formula and Schrödinger conjecture* (arXiv:1201.3190), existence of the full Cesàro nonequilibrium steady state when the coupled one-particle Hamiltonian has singular continuous spectrum. We construct a bounded electronic black box with a one-dimensional sample, two infinite cyclic reservoirs, and the two prescribed nonzero rank-two tunneling terms, for which the coupled Hamiltonian is purely singular continuous and the Cesàro state does not converge. The reservoir inverse temperatures may be any two prescribed positive values and the chemical potentials any prescribed pair not giving identical Fermi functions. In fact two deterministic subsequences of the full Cesàro state converge to the two different global quasi-free equilibrium states at the respective reservoir parameters. For the sample occupation the complete scalar cluster interval is given explicitly by its spectral expectations in these two states. The construction uses arbitrarily weak alternating finite spectral replicas of the previous system, whose degenerate first-order splitting is a path graph. It preserves all earlier time observations while placing nearly all of the long averaged mass of the entire previous finite system in one reservoir or the other. The reservoirs can be represented as bounded half-line Jacobi operators with nonzero hoppings. This is a negative answer to removing the no-singular-continuous hypothesis for unique full Cesàro convergence in the general model of the cited theorem, not a nonexistence assertion for all singular continuous systems.

## 1. Exact historical question and result

The source [1, Section 1.1, Eq. (1.1)] uses the one-particle Hilbert space
\[
 {\cal H}={\cal H}_l\oplus{\cal H}_S\oplus{\cal H}_r,
 \qquad h_0=h_l\oplus h_S\oplus h_r,
\]
where the sample space \({\cal H}_S\) is finite dimensional and each reservoir Hamiltonian is selfadjoint. Its particular tunneling is
\[
 h=h_0+h_T,\qquad
 h_T=|\chi_l\rangle\langle\psi_l|+|\psi_l\rangle\langle\chi_l|
       +|\chi_r\rangle\langle\psi_r|+|\psi_r\rangle\langle\chi_r|,
 \tag{1}
\]
with nonzero \(\chi_j\in{\cal H}_j\) and \(\psi_j\in{\cal H}_S\). The initial quasi-free state has density
\[
 \rho_0=f_l(h_l)\oplus \rho_S\oplus f_r(h_r),
 \qquad f_j(x)=\frac{1}{1+\exp(\beta_j(x-\mu_j))},
 \tag{2}
\]
with \(\beta_j>0,\mu_j\in\mathbb R\); [1] takes \(\rho_S=1_S\), harmless for the construction below. The Bogoliubov evolution is \(\tau^t(a^\#(v))=a^\#(e^{ith}v)\). A gauge-invariant quasi-free state with density \(0\leq\rho\leq I\) has its usual determinant correlations of two-point entries \(\langle g,\rho f\rangle\).

The actual Theorem 1.1 on page 5 of the 15-page arXiv PDF [1] (printed page 4) assumes (H): the coupled \(h\) has no singular continuous spectrum. It states pointwise convergence on the entire gauge-invariant CAR algebra of
\[
 \overline\omega_T(A)=\frac1T\int_0^T\omega_0(\tau^t(A))\,dt .
 \tag{3}
\]
Immediately after the theorem the authors explicitly identify existence of this full limit as open if the coupled operator has singular continuous spectrum. The later restriction to nonzero absolutely continuous parts of the two reservoir spectral measures is introduced only in the subsequent scattering/current discussion; it is not a hypothesis of the preceding model or Theorem 1.1's general convergence question. Our counterexample uses purely singular coupled spectrum, not that later nonzero-AC transport regime.

We give the stronger result below.

**Theorem A.** Let \(f_l,f_r\) be the Fermi functions in (2) at any prescribed positive inverse temperatures and real chemical potentials with \(f_l\ne f_r\) as functions. There exist bounded real selfadjoint reservoir Hamiltonians \(h_l,h_r\) on infinite-dimensional separable Hilbert spaces, unit contact vectors cyclic for these Hamiltonians, a one-dimensional sample with energy \(h_S\), and two nonzero real tunneling strengths (the vectors \(\psi_j\) in (1)), such that:

1. The one-particle operator \(h\) is purely singular continuous, with spectrum contained in a compact set of zero Lebesgue measure.
2. There are increasing times \(T_n\to\infty\), independent of the choice of test vector or observable, such that for every \(v\in{\cal H}\),
\[
 \begin{split}
 \frac1{T_{2n-1}}\int_0^{T_{2n-1}}
          \|(I-P_l)e^{ith}v\|^2\,dt&\longrightarrow0,\\
 \frac1{T_{2n}}\int_0^{T_{2n}}
          \|(I-P_r)e^{ith}v\|^2\,dt&\longrightarrow0,
 \end{split}
 \tag{4}
\]
where \(P_l,P_r\) are the reservoir projections.
3. For any \(0\leq\rho_S\leq I_S\), the states (3) have the two distinct subsequential limits on the full gauge-invariant CAR algebra
\[
 \overline\omega_{T_{2n-1}}\ \xrightarrow{w^*}\ \omega_{f_l(h)},
 \qquad
 \overline\omega_{T_{2n}}\ \xrightarrow{w^*}\ \omega_{f_r(h)}.
 \tag{5}
\]
These are the global quasi-free thermal states of the *coupled* Hamiltonian at the corresponding reservoir parameters.
4. Let \(s\) be the unit sample vector. Label the two functions so that \(f_l(h)>f_r(h)\) on the spectrum (or reverse labels if the opposite ordering is used). The cluster set of the single sample occupation average is exactly the interval
\[
 \left[
 \langle s,f_r(h)s\rangle,\ \langle s,f_l(h)s\rangle
 \right],
 \tag{6}
\]
with strictly distinct endpoints. In particular (3) does not converge even on this gauge-invariant quadratic sample observable.

The cyclic reservoir realizations are unitarily equivalent to bounded half-line Jacobi matrices with strictly positive off-diagonal coefficients. Thus this is also a one-dimensional nearest-neighbor hopping realization, with possibly nonuniform hoppings and potentials, and with the finite sample genuinely coupled into both reservoirs.

## 2. A finite spectral-replica lemma

The core is a finite-dimensional construction that moves the long-time average of **every** vector in the old finite system into newly appended sites, using arbitrarily weak interactions.

Let \(B\) be a real symmetric matrix on the finite real Hilbert space \(E\) of dimension \(m\), with simple eigenvalues \(e_i\) and corresponding real orthonormal eigenvectors \(v_i\), \(1\leq i\leq m\). Two designated contact basis vectors \(c_l,c_r\in E\) satisfy
\[
 \langle c_l,v_i\rangle\ne0,\qquad
 \langle c_r,v_i\rangle\ne0 \quad\text{for every }i.
 \tag{7}
\]
Assume the finite system is a sample and its two reservoirs as in (1). Choose either reservoir \(j\in\{l,r\}\). Append \(L\geq1\) new orthonormal basis sites \(w_{i,k}\) to reservoir \(j\), for each old eigenvalue \(i\) and \(1\leq k\leq L\). Write \(F\) for the larger space, \(P_E\) for projection onto the old space and \(P_i^0\) for the projection onto the span of \(v_i,w_{i,1},\ldots,w_{i,L}\). Define the larger block-diagonal matrix
\[
 B^{(0)}=B\oplus\bigoplus_{i=1}^m e_i I_L .
\]
Add \(\epsilon W\), where \(W\) is real symmetric and has exactly the following entries off the existing block:
\[
 \begin{split}
 W={}&\sum_{i=1}^m
 \frac{|c_j\rangle\langle w_{i,1}|+|w_{i,1}\rangle\langle c_j|}
      {\langle c_j,v_i\rangle}\\
 &+\sum_{i=1}^m\sum_{k=1}^{L-1}
 (|w_{i,k}\rangle\langle w_{i,k+1}|
  +|w_{i,k+1}\rangle\langle w_{i,k}|).
 \end{split}
 \tag{8}
\]
All denominators are nonzero by (7). Every added interaction belongs entirely to the chosen reservoir. It does not alter the sample-reservoir tunneling (1) or any old matrix entry. Its norm is finite for the given \(B,L,c_j\) and can be multiplied by an arbitrarily small \(\epsilon>0\).

**Lemma 1.** For every sufficiently small positive \(\epsilon\), \(B_\epsilon=B^{(0)}+\epsilon W\) has simple spectrum and all its normalized real eigenvectors have nonzero overlaps with both designated contacts. Moreover these eigenvectors \(\xi\) satisfy
\[
 \max_{\xi}\|P_E\xi\|^2\leq\frac{3}{L+2}.
 \tag{9}
\]
Consequently, for every \(\eta>0\), by choosing \(L\) sufficiently large and \(\epsilon\|W\|\) arbitrarily small, there is a finite \(T_0\) such that for every \(T\geq T_0\) and every \(v\in F\),
\[
 \frac1T\int_0^T\|P_E e^{itB_\epsilon}v\|^2\,dt
 \leq \eta\|v\|^2.
 \tag{10}
\]

**Proof.** On the degenerate eigenspace \(P_i^0 F\) of \(B^{(0)}\), the compression \(P_i^0 W P_i^0\) is exactly the adjacency matrix of the path of \(L+1\) vertices, in their order \(v_i,w_{i,1},\ldots,w_{i,L}\). Indeed the first matrix element between \(v_i\) and \(w_{i,1}\) is one by the denominator in (8), and all remaining ones join successive chain vertices. Matrix elements to a different old \(v_{i'}\) belong to off-cluster blocks and play no role in the first-order splitting.

The path eigenvalues are \(2\cos(k\pi/(L+2))\), \(1\leq k\leq L+1\), and are all simple. In a normalized real path eigenvector, the square of its first coordinate is
\[
 p_k=\frac{2}{L+2}\sin^2\!\left(\frac{k\pi}{L+2}\right)
 \in\left(0,\frac{2}{L+2}\right].
 \tag{11}
\]
This follows by the elementary sine eigenbasis of a path with zero values at the two exterior sites.

We justify rigorously the first-order block calculation. For fixed \(B,W\), the eigenvalues of \(B_\epsilon\) for sufficiently small \(\epsilon\) split into disjoint clusters around the finitely many distinct \(e_i\), each with multiplicity \(L+1\), by the finite-dimensional eigenvalue perturbation bound. For an eigenvalue \(\lambda=e_i+O(\epsilon)\) with normalized eigenvector \(\xi\), projection of its equation onto \(I-P_i^0\) gives \(\|(I-P_i^0)\xi\|=O(\epsilon)\), because the restriction of \(B^{(0)}-\lambda\) there has inverse bounded by the inverse of half the fixed gap between the old distinct eigenvalues. The projected equation divided by \(\epsilon\) is
\[
 \left(P_i^0 W P_i^0-\frac{\lambda-e_i}{\epsilon}\right)P_i^0\xi
 =O(\epsilon)
\]
in norm. Along any sequence \(\epsilon\downarrow0\), compactness and orthonormality of the \(L+1\) corresponding full eigenvectors yield an orthonormal basis of limiting eigenvectors of the compressed path matrix in this cluster, one for each of its distinct eigenvalues. Hence their scaled eigenvalues are distinct for all sufficiently small \(\epsilon\) and their eigenvectors, up to signs, converge to the corresponding path eigenvectors. This also proves convergence of the maximum over the full finite cluster; no uniform-in-\(L\) perturbation assertion is needed.

In the limiting path eigenvector, the entire old space component is its nonzero first coordinate times \(v_i\). Therefore both contact overlaps are nonzero by (7), and remain nonzero for sufficiently small \(\epsilon\), for all finitely many eigenvectors simultaneously. Formula (11) gives (9). In particular the induction hypothesis is preserved, including for the contact in the reservoir that was not changed.

For the last statement, let \(P_\xi\) be the rank-one eigenprojections of the now simple \(B_\epsilon\). Finite spectral expansion gives the operator-norm limit
\[
 \frac1T\int_0^T e^{-itB_\epsilon}P_Ee^{itB_\epsilon}\,dt
 \longrightarrow \sum_{\xi} P_\xi P_E P_\xi .
 \tag{12}
\]
Every off-diagonal coefficient tends to zero since its two eigenvalues differ; the dimension is finite. The limiting operator is diagonal in the eigenbasis, with norm at most \(3/(L+2)\). Choose \(L\) making this at most \(\eta/2\), and \(T_0\) so large that the norm error in (12) is at most \(\eta/2\). The bound is for all \(v\in F\), not a fixed test vector. This proves (10). \(\square\)

The central feature is the nonzero old coordinate of every path eigenvector, but the arbitrarily small *square* of that coordinate uniformly over the entire cluster when \(L\) is large. The finite old contacts remain available for all subsequent extensions.

## 3. Construction of one bounded Hamiltonian and uniform subsequential dynamics

Start with the real three-site path
\[
 B_0=
 \begin{pmatrix}
 0&1&0\\
 1&0&1\\
 0&1&0
 \end{pmatrix}
\]
ordered \(c_l,s,c_r\), where \(s\) is the unit sample vector and \(c_l,c_r\) are the original reservoir contacts. The three distinct eigenvalues are \(0,\sqrt2,-\sqrt2\); each eigenvector has nonzero overlap with both end sites. There are already exactly the two nonzero sample-reservoir links of (1). The sample never gains further sites or links in what follows.

Inductively let \(E_n\) be the finite space after \(n\) extensions and \(B_n\) its real matrix. All new sites at stage \(n\geq1\) are added to the left reservoir if \(n\) is odd and the right reservoir if \(n\) is even. Set \(\delta_n=2^{-n-3}\). At stage \(n\), apply Lemma 1 to \(B_{n-1}\) with the designated reservoir and choose \(L_n\) so that \(3/(L_n+2)\leq\delta_n/2\). Choose the positive coupling parameter so small that (9) holds and the properties of the simple spectrum and contact overlaps persist. It can additionally obey any prescribed strictly positive upper bound on the perturbation norm. Denote the resulting off-block perturbation \(V_n=\epsilon_n W_n\) and its norm bound by \(\eta_n>0\). Choose \(\eta_n\) sufficiently small to satisfy the recursive conditions specified next, and choose increasing deterministic \(T_n\geq T_{n-1}+1\) such that
\[
 \left\|\frac1{T_n}\int_0^{T_n}
      e^{-itB_n}P_{E_{n-1}}e^{itB_n}\,dt\right\|\leq \delta_n.
 \tag{13}
\]
This is possible by (12) and the choice of \(L_n\). All choices depend on finite matrices alone; no circular choice of \(T_n\) and the already fixed coupling is needed.

We now make the future perturbations sufficiently small for each of these chosen time observations. Require \(\eta_1\leq1/4\), and once stage \(n\) and \(T_n\) are fixed require
\[
 \eta_{n+1}\leq
 \min\left\{\frac{\eta_n}{2},\ 
      \frac{\delta_n}{4(1+T_n)},\
      \frac{2^{-n-4}}{\dim E_n}\right\}.
 \tag{14}
\]
These are finite positive numbers and the arbitrarily small coupling freedom makes every requirement feasible. In particular the total perturbation norm budget is at most \(1/2\). Define
\[
 b_n=\sum_{k>n}\eta_k\leq 2\eta_{n+1}.
 \tag{15}
\]
We retain the value \(e_i\) of the diagonal entry assigned to each new site when it was introduced in Lemma 1; these assignments never change. Let \({\cal H}\) be the completion of the increasing orthogonal spaces \(E_n\), which is the direct sum of the one-dimensional sample and the two countably infinite original reservoir-site spaces. Let \(D\) denote the diagonal operator on all new sites using these assigned values, together with \(B_0\) on the original three sites. It is bounded: at each extension the reference diagonal entries are eigenvalues of the old matrix, so \(\|B_n\|\leq\|B_{n-1}\|+\eta_n\), inductively \(\|B_n\|\leq\sqrt2+1/2\); every assigned value satisfies this bound as well. Extend each finite real \(V_n\) to zero outside \(E_n\) and put
\[
 H=D+\sum_{n\geq1}V_n.
 \tag{16}
\]
This series converges in operator norm to a bounded real selfadjoint operator. Its compression to \(E_n\) is exactly \(B_n\), because every future perturbation has zero old-old block. The truncation in which all later new sites remain isolated is
\[
 H^{(n)}=B_n\oplus D|_{E_n^\perp},\qquad
 \|H-H^{(n)}\|\leq b_n .
 \tag{17}
\]
All the perturbations introduced after \(B_0\) act within one of the reservoir subspaces. Thus \(H\) has exactly the EBB structure (1), with the same two nonzero links from \(B_0\), now to bounded infinite reservoir Hamiltonians.

By the bounded selfadjoint Duhamel inequality,
\[
 \|e^{itH}-e^{itH^{(n)}}\|\leq |t|b_n .
 \tag{18}
\]
If \(\|v\|=1\) and \(v\in E_{n-1}\), under \(H^{(n)}\) the evolution is entirely within \(E_n\). The new part \(E_n\ominus E_{n-1}\) belongs wholly to the chosen reservoir \(j_n\). Consequently (13) bounds the average \(\|(I-P_{j_n})e^{itH^{(n)}}v\|^2\) by \(\delta_n\), as well as the average \(\|P_{E_{n-1}}e^{itH^{(n)}}v\|^2\). For any orthogonal projection \(P\), the squared norms along the two unit evolutions differ by at most \(2|t|b_n\), from (18) and the difference-of-squares inequality. Combining (14),(15) yields, at the single chosen \(T_n\),
\[
 \begin{split}
 \sup_{\substack{v\in E_{n-1}\\\|v\|=1}}
 \frac1{T_n}\int_0^{T_n}
       \|(I-P_{j_n})e^{itH}v\|^2\,dt
 &\leq \delta_n+T_n b_n\leq 2\delta_n,\\
 \sup_{\substack{v\in E_{n-1}\\\|v\|=1}}
 \frac1{T_n}\int_0^{T_n}
       \|P_{E_{n-1}}e^{itH}v\|^2\,dt
 &\leq 2\delta_n.
 \end{split}
 \tag{19}
\]
The construction and estimates apply to both signs of \(t\) (the chosen finite dephasing times can satisfy either sign, and in (18) only \(|t|\) appears).

Every finite-support \(v\) belongs to \(E_{n-1}\) for all sufficiently large \(n\). For arbitrary \(v\), approximate it in norm by such vectors: the difference of the squared projection norms is at most \((\|v\|+\|w\|)\|v-w\|\) uniformly in time and for all projections. Thus the first bound of (19) extends in the limiting statement to every \(v\in{\cal H}\). It proves (4) for \(H\), on a common alternating sequence independent of \(v\).

## 4. Purely singular continuous spectrum

We prove the stated spectral type; it is not just inferred from failure of the steady-state theorem.

First \(H\) has no point spectrum. For a unit vector \(v\) of finite support and sufficiently large \(n\), it lies in \(E_{n-1}\), so
\[
 \frac1{T_n}\int_0^{T_n}|\langle v,e^{itH}v\rangle|^2 dt
 \leq
 \frac1{T_n}\int_0^{T_n}\|P_{E_{n-1}}e^{itH}v\|^2dt
 \leq2\delta_n.
 \tag{20}
\]
If \(\mu_v\) is its scalar spectral measure, the full limit of the left hand expression as \(T\to\infty\) is \(\sum_x\mu_v(\{x\})^2\). For completeness insert the spectral representation and apply dominated convergence to the product measure:
\[
 \frac1T\int_0^T e^{it(x-y)}\,dt\to1_{\{x=y\}},\qquad
 \left|\frac1T\int_0^T e^{it(x-y)}dt\right|\leq1.
\]
Therefore (20) forces \(\mu_v\) to be atomless. Since such \(v\)'s form a dense subspace, every single-energy spectral projection of \(H\) is zero.

Second the spectrum has zero Lebesgue measure. At stage \(k+1\), the block-diagonal reference consists of \(B_k\) and replicas of all its eigenvalues, so its spectrum is exactly \(\sigma(B_k)\). Perturbation by \(V_{k+1}\) moves the finite spectrum by at most \(\eta_{k+1}\) in Hausdorff distance. Fix \(n\). It follows inductively that every diagonal entry of \(D\) assigned at a later stage belongs to the \(b_n\)-neighborhood of the finite set \(\sigma(B_n)\). Indeed the entry is an eigenvalue of some \(B_k\), \(k\geq n\), and the successive spectral distances sum to at most \(b_n\). The spectrum of a bounded diagonal operator is the closure of its entries; hence the spectrum of \(H^{(n)}\) in (17) lies in the closed \(b_n\)-neighborhood of \(\sigma(B_n)\). Another use of the bounded selfadjoint spectral perturbation bound in (17) gives
\[
 \sigma(H)\subset \bigcup_{e\in\sigma(B_n)}[e-2b_n,e+2b_n].
 \tag{21}
\]
The right side has Lebesgue measure at most \(4b_n\dim E_n\leq8\eta_{n+1}\dim E_n\leq2^{-n-1}\) by (14),(15). Letting \(n\to\infty\) proves zero Lebesgue measure. This compact spectrum thus supports no absolutely continuous spectral measure. With the absence of atoms proved above, \(H\) is purely singular continuous.

## 5. Cyclic reservoirs and arbitrary prescribed reservoir parameters

There is no need to assert that the initial coordinates chosen for a reservoir exhaust its cyclic subspace. Let \(H_l,H_r\) be the two bounded reservoir restrictions of the construction (16), and let
\[
 {\cal K}_j=\overline{\operatorname{span}}\{H_j^k c_j:k\geq0\},
 \qquad j=l,r.
\]
These spaces reduce \(H_j\), and the full space
\({\cal K}={\cal K}_l\oplus\mathbb C s\oplus{\cal K}_r\) reduces \(H\), because the two sample links use only \(c_l,c_r\). Restrict to \({\cal K}\). Property (4), which was established for every vector in the original space, remains valid on this reducing subspace. Pure singular continuity also remains valid.

Each \({\cal K}_j\) is infinite-dimensional. Otherwise its projection on this subspace would be finite rank, and for a purely continuous bounded selfadjoint operator the average of its norm square along any fixed vector tends to zero. To see this directly, for a rank-one projection and arbitrary \(v,w\), the Fourier representation of \(\langle w,e^{itH}v\rangle\) uses the complex cross-spectral measure \(\langle w,E_H(dx)v\rangle\), with no atoms since \(H\) has no eigenprojections. The same product-measure argument as in (20) gives time-averaged squared magnitude tending to zero. Sum over a finite orthonormal basis. But (4) for the sample vector gives subsequential average mass tending to one in each respective reservoir. This contradiction proves both are infinite-dimensional.

By construction the contact \(c_j\) is cyclic in \({\cal K}_j\). The cyclic spectral representation and Gram–Schmidt on \(1,x,x^2,\ldots\) in its compactly supported scalar spectral measure yields the usual bounded Jacobi matrix representation with strictly positive subdiagonal entries. Indeed the spectral support is infinite because the cyclic space is infinite-dimensional, so each polynomial degree gives a new nonzero vector; take positive leading coefficients, and orthogonality yields the three-term recurrence with positive adjacent coefficient. The contact corresponds to the initial vector of this half-line basis. This is a unitary equivalence within each reservoir separately and preserves the single-sample links.

Finally the two prescribed Fermi functions are continuous and not identical. There is an energy \(E_*\) where they differ and an open bounded interval \(I\) around it on which their difference has a fixed sign and positive absolute lower bound \(c_*>0\), after shrinking \(I\) if necessary. Since the constructed \(H\) and its reservoir restrictions are bounded, choose \(\lambda>0\) sufficiently small and an energy shift \(E_*\) so that the affine transform
\[
 h=E_* I+\lambda H|_{\cal K}
 \tag{22}
\]
and the corresponding affine reservoir and sample operators have spectra in \(I\). The tunneling strengths are multiplied by the positive \(\lambda\), so both remain nonzero. Pure singular continuity and zero Lebesgue measure of the spectrum are preserved under an affine map with nonzero slope. Property (4) is preserved by replacing the old \(T_n\) by \(T_n/\lambda\): the scalar evolution phase cancels in projection norms. Relabel these times \(T_n\). We have now obtained the exact first two properties of Theorem A for the prescribed reservoir parameters, with both Fermi functions strictly ordered on the entire coupled and decoupled spectra.

## 6. Two different subsequential global thermal states

Let \(h_0=h_l\oplus h_S\oplus h_r\) after (22) and define the actual initial density (2). The perturbation \(h-h_0\) is finite rank, exactly the two sample links. For each \(j=l,r\), the operator
\[
 C_j=f_j(h_0)-f_j(h)
 \tag{23}
\]
is compact: approximate \(f_j\) uniformly by polynomials on a common compact interval containing both spectra. The difference of the two evaluations of any polynomial is compact by telescoping powers and using that \(h-h_0\) is finite rank. Pass to the norm limit.

For the purely continuous \(h\) and any compact operator \(C\), the same time-averaged correlation estimate used in Section 5 implies
\[
 \frac1T\int_0^T
  |\langle e^{ith}v,C e^{ith}w\rangle|\,dt\longrightarrow0
 \qquad(v,w\in{\cal K}).
 \tag{24}
\]
For finite-rank \(C\) this follows from Cauchy–Schwarz and the vanishing time mean of squared cross spectral amplitudes just proved. Approximate a compact \(C\) in norm by finite-rank operators; the remaining integrand is uniformly bounded by the norm error times \(\|v\|\|w\|\). Thus (24) holds without needing an absolutely continuous spectrum or a pointwise decay assertion.

On reservoir \(j\), the initial density \(\rho_0\) and \(f_j(h_0)\) coincide exactly. Their difference is block diagonal and
\[
 (\rho_0-f_j(h_0))P_j=P_j(\rho_0-f_j(h_0))=0.
\]
Along the subsequence corresponding to this reservoir, (4) and Cauchy–Schwarz therefore imply
\[
 \frac1{T_n}\int_0^{T_n}
 |\langle e^{ith}v,(\rho_0-f_j(h_0))e^{ith}w\rangle|\,dt
 \longrightarrow0,\qquad j=j_n.
 \tag{25}
\]
Combining (23)–(25), and using that \(f_j(h)\) commutes with the evolution, gives
\[
 \frac1{T_n}\int_0^{T_n}
 \left|\langle v,\rho(t)w\rangle-\langle v,f_j(h)w\rangle\right|\,dt
 \longrightarrow0,\qquad \rho(t)=e^{-ith}\rho_0e^{ith},\quad j=j_n.
 \tag{26}
\]
This is an \(L^1\)-in-time averaged convergence of every matrix element on the respective subsequences, not merely convergence of signed time integrals. It holds for every choice of the allowed sample density.

To obtain the full CAR state conclusion, fix a finite gauge-invariant monomial of creation and annihilation operators. Its time-dependent expectation in \(\omega_0\) equals the determinant of a matrix of two-point entries of \(\rho(t)\), by the quasi-free formula in [1, Section 1.1]. The entries are bounded uniformly in time by the products of the norms of their fixed test vectors, and the determinant is a fixed finite polynomial. On this bounded domain its absolute difference from the determinant with density \(f_j(h)\) is bounded by a constant times the sum of the absolute entry differences. Take the time mean and apply (26). Thus (5) holds on every such monomial and every finite linear combination. They are norm dense in the gauge-invariant CAR algebra, and all the functionals are states of norm one, so convergence extends to the full algebra. This proves the claimed two subsequential global quasi-free thermal states.

## 7. Exact scalar cluster interval and nonexistence

Suppose first that \(f_l(x)-f_r(x)\geq c_*>0\) throughout the chosen interval \(I\); the other ordering merely interchanges labels. By functional calculus,
\[
  \langle s,f_l(h)s\rangle-\langle s,f_r(h)s\rangle\geq c_*>0.
 \tag{27}
\]
Thus the two subsequential limits in (5) are distinct already on \(a^*(s)a(s)\). In particular the full weak-* Cesàro limit (3) does not exist. This is not the vacuous failure of pointwise time limits that can occur with discrete eigenvalues: our entire coupled Hamiltonian is purely singular continuous, and even the time average fails.

We also verify (6). With \(P_S\) the sample projection and functions evaluated on \(h_0\), the block structure of (2), \(0\leq\rho_S\leq I\), and the chosen Fermi ordering imply the bounded operator inequalities
\[
 f_r(h_0)-P_S\ \leq\ \rho_0\ \leq\ f_l(h_0)+P_S.
 \tag{28}
\]
The sample projection is finite rank. Apply these inequalities to \(e^{ith}s\), average over \(t\in[0,T]\), and use (23),(24) for \(j=l,r\) and for \(P_S\). It follows that every subsequential scalar limit of the sample occupation lies in the interval (6). Both endpoints are attained by (26). Finally the scalar time average is a continuous function of \(T>0\), by continuity and boundedness of its integrand. The alternating endpoint subsequences \(T_{2n-1}\), \(T_{2n}\) show by the intermediate value theorem that every strict intermediate number is attained along an unbounded sequence of times (or is the limit of such values). The exact cluster interval is therefore (6). All assertions of Theorem A are proved.

The two-point and full CAR conclusions show nonuniqueness in the convention where a NESS means a weak-* cluster state rather than a unique limit: there are at least the two indicated subsequential steady states. This terminology matters because existence of *some* cluster state is automatic by weak-* compactness, as described in [2]. It is uniqueness and actual convergence of (3), the explicit conclusion of [1, Theorem 1.1], that fail here.

## 8. Relation to other results and scope

[1] L. Bruneau, V. Jakšić and C.-A. Pillet, *Landauer–Büttiker formula and Schrödinger conjecture*, arXiv:1201.3190, https://arxiv.org/pdf/1201.3190 . Actual source model Section 1.1, reservoir quasi-free density Eq. (1.1), rank-two tunneling terms and evolution; Theorem 1.1 and the immediately following singular-continuous existence question on PDF page 5. Section 1.1 later introduces the nonzero reservoir AC components only for scattering current analysis. We answer the general NESS limit question posed at Theorem 1.1, not the additional AC-reservoir regime.

[2] W. Aschbacher, V. Jakšić, Y. Pautrat and C.-A. Pillet, *Transport properties of quasi-free Fermions*, J. Math. Phys. 48, 032101 (2007), https://web.ma.utexas.edu/mp_arc/c/06/06-300.pdf . Actual Section 3.1, Theorem 3.2 establishes uniqueness under the stated absence-of-singular-continuous spectral condition and uses the weak-* cluster-state NESS convention. The present negative example concerns removal of that spectral condition from the full uniqueness/convergence theorem.

The classical finite-dimensional spectral perturbation facts used in Lemma 1, Wiener spectral atom identity, compact correlation mean decay for continuous spectral vectors, and the cyclic Jacobi representation are standard. The construction uses them to give a single bounded, static, finitely coupled EBB Hamiltonian with alternating-reservoir time-average subsequences and exact full CAR limits. In particular no time-dependent external control, repeated quench, changing reservoir parameters or varying Hamiltonian after the infinite construction is used. All experiments in the proof are properties of a single completed operator; finite approximants only establish those properties.

An adjacent result, H. Cornean, H. Neidhardt, L. Wilhelm and V. Zagrebnov, *The Cayley transform applied to non-interacting quantum transport*, J. Funct. Anal. 266 (2014), 1421–1475, WIAS preprint 1876 (2013), DOI 10.20347/WIAS.PREPRINT.1876 (direct primary institutional record), concerns steady currents, including the noncontribution of pure point and singular continuous decoupled spectral subspaces. This is not a claim of full Cesàro state convergence for all CAR observables and is distinct from the negative result here. We do not claim to disprove any current formula. The repeated source questions on singular-continuous steady-state uniqueness and the later AC conductance/Thouless problems have different scope.

Targeted current/historical searches for nonunique or nonexistent full EBB Cesàro states caused by singular continuous Hamiltonians found the actual 2012 question, the earlier no-singular-continuous uniqueness theorem, related discussions of singular-continuous transport and current observables, and general spectral constructions, but no matching explicit counterexample with two fixed finite junctions and the precise thermal subsequences (5). Raw recent registries and own repository exact-source and semantic checks showed no match. No first general singular-continuous spectral construction or first failure of ordinary quantum time convergence is claimed.

This is a counterexample for arbitrary bounded cyclic reservoirs, equivalently certain bounded variable-hopping half-line Jacobi reservoirs. It does not establish the same effect for fixed nearest-neighbor hopping amplitudes with only a varying onsite potential, for a prescribed physical reservoir, or in the presence of an absolutely continuous transport channel. Those are distinct restrictions. No practical device preparation or experimental prediction is claimed.
