# Sharp mode–energy–accuracy phase diagram for discrete bosonic displacement noise

## Abstract

For additive bosonic displacement channels with a nontrivial purely discrete law of finite second moment, we determine the joint cost of ordinary ancillary oscillators and initial ancillary photon energy under strong quantitative approximation by Gaussian unitaries. If \(k\) is the dimension of the law's smallest affine support and \(E_{\rm s}>0\) is the fixed signal-input mean-photon budget, then fewer than \(\lceil k/2\rceil\) ancillary modes give a positive energy-constrained diamond error floor. With \(\lceil k/2\rceil\le m<k\) allowed modes, the optimal initial ancillary energy grows as \(\epsilon^{-2}\); with \(m\ge k\), it grows only as \(\epsilon^{-1}\). The lower bounds allow arbitrary error-dependent affine active Gaussian hardware and arbitrary normal ancillary states, and do not require the approximating channels to be additive. The new scarce-mode lower bound combines near-unit Weyl expectations at large repeated characteristic values with a Weyl-commutator obstruction, forcing the compressed symplectic defect to be \(O(\epsilon^2)\), and a dimension-dependent symplectic intersection inequality. The matching upper uses a small joint Gaussian unitary with only cross-system–environment quadratic generator and a displaced-vacuum mixture, with exact noise and signal-block matching. It uses the optimal \(\lceil k/2\rceil\) modes and energy \(O(\epsilon^{-2})\). This joins the previously known qualitative ancillary-mode minima and energy divergence to sharp quantitative joint resource costs.

## 1. Resource model and precise inherited results

Use the finite bosonic Weyl convention
\[
\Omega_a=\bigoplus_{j=1}^a
\begin{pmatrix}0&1\\-1&0\end{pmatrix},\quad
W_a(u)W_a(v)=e^{-iu^{\mathsf T}\Omega_av/2}W_a(u+v),\quad
\langle0|W_a(u)|0\rangle=e^{-\|u\|^2/4}.
\]
The signal has \(n\) modes and excitation Hamiltonian \(N_n=\frac12\sum_{j=1}^n(Q_j^2+P_j^2-1)\), with vacuum energy zero. The target is the additive displacement channel
\[
\Phi_\mu(\rho)=\int W_n(s)\rho W_n(s)^*\,\mu(ds),\qquad
\Phi_\mu^*(W_n(u))=\varphi(u)W_n(u),\quad
\varphi(u)=\int e^{is^{\mathsf T}\Omega_n u}\,\mu(ds).
\tag{1}
\]
Assume throughout that \(\mu\) is a non-point-mass purely discrete probability law (finite or countably infinite support) with finite second moment. The dimension of its smallest full-measure affine support is \(k\ge1\).

An approximating channel is realized by an independent normal state \(\sigma\) on at most \(m\) ancillary oscillator modes, an arbitrary affine Gaussian unitary on the joint system, and discarding the ancillary output. In particular the hardware may be active and change with the requested error; no extra classical random source is allowed in the interaction. For any such realized channel the Weyl rule is
\[
\Lambda^*(W_n(u))
=f(u)W_n(Xu),\qquad f(u)=e^{ib(u)}\chi_\sigma(Bu),\qquad
X^{\mathsf T}\Omega_n X+B^{\mathsf T}\Omega_{m'}B=\Omega_n,
\tag{2}
\]
where \(m'\le m\) is its actual mode count, \(b\) is real linear and \(\chi_\sigma(w)=\operatorname{tr}\sigma W_{m'}(w)\). The cost is \(E_{\rm a}=\operatorname{tr}(\sigma N_{m'})\), not the energy of the interaction. We measure approximation by the full energy-constrained diamond norm with fixed \(E_{\rm s}>0\):
\[
\|\Lambda-\Phi_\mu\|_{\diamond,E_{\rm s}}
=\sup_{\rho_{AR}:\operatorname{tr}(\rho_A N_n)\le E_{\rm s}}
\|((\Lambda-\Phi_\mu)\otimes\operatorname{id}_R)(\rho_{AR})\|_1.
\tag{3}
\]
The reference is unrestricted. Write \(\mathcal E_m(\epsilon)\) for the infimum of initial ancillary energy over all realizations (2) with at most \(m\) modes satisfying (3) at most \(\epsilon\), with the infimum \(+\infty\) if none exists.

The historical source Lami–Sabapathy–Winter [1] established strong approximation of every linear bosonic channel and asked about ancillary mode and energy resource optimization. He [2, Theorems 1–3] gives optimal exact and approximate mode counts, normal exact-additive-law characterization, and common finite ancillary-energy closure. We explicitly credit those results. In the additive target subclass, [2, Theorem 2] supplies the minimal varying-hardware approximation count \(\lceil k/2\rceil\) and fixed-hardware count \(k\); its qualitative energy divergence does not determine a rate. Our companion [3] determines the exact energy of a fixed additive displacement law from its covariance and Fisher matrix, and [4] proves sharp \(1/\epsilon\) energy approximation for arbitrary variable hardware when there is an atomic projection, without a restrictive mode budget; its fixed-hardware rate is \(1/\epsilon^2\). The present paper fills the remaining joint question in this purely discrete class: **what is the energy cost if the varying unitary is required to use fewer modes than the exact or fixed-hardware minimum \(k\)?**

## 2. The joint phase theorem

**Theorem.** Under these assumptions, for every fixed \(E_{\rm s}>0\) and nonnegative integer mode cap \(m\), as \(\epsilon\downarrow0\) the following exact phase diagram holds:
\[
\boxed{\begin{array}{ll}
m<\lceil k/2\rceil: &
\mathcal E_m(\epsilon)=+\infty\ \text{for all sufficiently small }\epsilon;\\[1mm]
\lceil k/2\rceil\le m<k: &
\mathcal E_m(\epsilon)\asymp\epsilon^{-2};\\[1mm]
m\ge k: &\mathcal E_m(\epsilon)\asymp\epsilon^{-1}.
\end{array}} \tag{4}
\]
Here the implicit positive constants may depend on the law, signal budget and dimension, and thresholds and constants may depend on the mode cap. The scarce-mode upper bound uses exactly \(\lceil k/2\rceil\) modes with an allowed normal mixture of coherent ancillary states, not necessarily pure. The abundant-mode upper bound uses \(k\) modes with a pure state as given in [3,4]. We do not claim purity of the scarce-mode optimum or extend its squared lower exponent to all laws merely having an atomic marginal.

The first and third rows already follow from the earlier exact varying-mode minimum in [2] and the sharp energy theorem in [4]. We rederive the relevant dimension obstruction as part of the new lower bound. The essential new content is the middle row and its dependence on the mode cap.

## 3. Consequences of closeness: uniform active variance

Define the deterministic subspace of signal output labels
\[
D=\{u:s^{\mathsf T}\Omega_n u\ \text{is constant }\mu\text{-almost surely}\}.
\]
It is the annihilator (under the nondegenerate symplectic pairing) of the direction space of the smallest affine support, so \(\dim D=2n-k\). Let \(A=D^\perp\) be its Euclidean orthogonal complement, of dimension \(k\). Every nonzero \(v\in A\) has a nonconstant scalar projection \(s^{\mathsf T}\Omega_n v\).

We need two estimates independent of the mode cap. First, as the approximation error tends to zero, the matrices \(X\) in (2) converge to \(I\) and the functions \(f\) converge locally uniformly to \(\varphi\). This follows from the permitted low-energy coherent inputs and vacuum as in [4, Sec. 4], or can be verified briefly as follows. On vacuum input the approximating output characteristic is \(g(u)=e^{-\|Xu\|^2/4}f(u)\). Closeness implies uniform convergence of that scalar function to \(e^{-\|u\|^2/4}\varphi(u)\), as Weyl operators have norm one. This is bounded away from zero on a small fixed ball around zero, so \(|f|\le1\) bounds \(\|Xu\|\) on that ball, hence bounds \(X\). The characteristic ratio for the input \(W(a)|0\rangle\) and the vacuum input is \(e^{ia^{\mathsf T}\Omega_n Xu}\) there. All \(a\) in a small open ball have photon number at most \(E_{\rm s}>0\), so the ratio converges to \(e^{ia^{\mathsf T}\Omega_n u}\). Every subsequential matrix limit \(X'\) thus satisfies \(a^{\mathsf T}\Omega_n(X'-I)u=0\) on two open balls by varying \(a\) continuously. This forces \(X'=I\), and proves convergence of the matrices. Dividing the vacuum characteristic by its nonzero Gaussian factor gives the locally uniform convergence of \(f\), including at its zeros. These are conclusions about **every** sequence with approximation errors tending to zero, so failure of the corresponding uniform small-error statements would produce a contradicting sequence. In particular
\[
\Sigma_{\rm a}:=B^{\mathsf T}\Omega_{m'}B
=\Omega_n-X^{\mathsf T}\Omega_n X\to0
\tag{6}
\]
uniformly for close approximants, without a prescribed rate.

Second, there is a number \(V_*>0\) such that for any sufficiently close approximant and every Euclidean unit \(v\in A\), the scalar sampled ancillary law with characteristic \(t\mapsto f(tv)\) has variance at least \(V_*\), provided its initial ancillary energy is finite. To see this, for each such \(v\) nonconstancy supplies some \(t_v>0\) with \(|\varphi(t_v v)|<1\). Continuity of \(\varphi\) in \(v\) gives the same deficit, perhaps halved, on a neighborhood of that direction in the compact unit sphere of \(A\). Take a finite cover by such neighborhoods and let \(t_*\) be the maximum of the finitely many frequencies and \(\delta_*>0\) a common lower bound on their deficits. Local uniform convergence of \(f\) then ensures that for every unit \(v\in A\) at least one of these frequencies satisfies \(|f(t_i v)|\le1-\delta_*/2\), uniformly over all sufficiently close approximants.

The function \(f(tv)\) is the ordinary characteristic of one ancillary quadrature in (2), with a translation from the phase \(b\). For a real scalar law of variance \(V\) the bound \(1-|\mathbb E e^{itZ}|\le t^2V/2\) follows by centering and using \(\cos x\ge1-x^2/2\). It proves the claimed uniform variance bound, for example \(V_*=\delta_*/t_*^2\). If \(Bv=0\), the scalar characteristic has modulus one everywhere; this contradicts the observed deficit even without an energy assumption. Thus \(B|_A\) is injective at all sufficiently small errors. This alone proves the error-floor row of (4) when \(2m<k\).

If \(E_{\rm a}<\infty\), rotate the single Weyl label \(Bv\) to a position axis by a passive orthogonal symplectic transformation, as in [3,4]. Its sampled scalar variance is
\(\|Bv\|^2\operatorname{Var}Q\), since the affine phase has no effect on variance. Taking the partial trace to that mode, the expectation of its number operator is at most \(E_{\rm a}\). Thus \(\operatorname{Var}Q\le \langle Q^2\rangle\le2E_{\rm a}+1\), because \(P^2\ge0\). We obtain the universal active singular value bound
\[
s_{\min}(B|_A)^2
=\min_{\substack{v\in A\\\|v\|=1}}\|Bv\|^2
\ge\frac{V_*}{2E_{\rm a}+1}.
\tag{7}
\]
No total apparatus-size factor enters this bound. Infinite-energy candidates already satisfy the energy lower bounds trivially.

## 4. Repeated near-unit noise values force a quadratic symplectic-defect bound

The crucial refinement over the single-projection result [4] is that the target is purely discrete. Its characteristic along each fixed direction has values arbitrarily close to modulus one with bounded gaps in the real line.

### 4.1 Relative density of near-unit returns

For every fixed \(v\) and every \(\eta>0\) there is an \(L=L(v,\eta)<\infty\) such that every real interval \([t-L,t+L]\) contains some \(s\) with
\[
|\varphi(sv)|\ge1-\eta.
\tag{8}
\]
This is the elementary almost-periodic recurrence of a discrete probability characteristic. For a direct proof, choose finitely many projected atoms \(z_1,\dots,z_\ell\) of total weight at least \(1-\eta/4\). In the finite torus, consider the continuous homomorphism
\[
g(s)=(e^{is(z_j-z_1)})_{j=1}^\ell.
\]
Its orbit closure \(G\) is a compact subgroup. Take a neighborhood \(U\) of the identity in \(G\) sufficiently small that all chosen phases have real part at least \(1-\eta/4\). Since the orbit is dense in \(G\), finitely many sets \(g(s_i)U\) cover \(G\) (shrink the initial neighborhood if needed and use compactness). For any \(t\), some \(g(t)\in g(s_i)U\), hence \(g(t-s_i)\in U\), with \(|(t-s_i)-t|\le\max_i|s_i|\). At that time the finite atom contribution, after the irrelevant common phase, has real part at least \((1-\eta/4)^2\), and the remaining atom contribution has magnitude at most \(\eta/4\). For \(0<\eta\le1\) this gives modulus at least \(1-\eta\). For larger tolerance the claim is trivial. Thus (8) holds with a fixed gap bound for each prescribed direction. We shall use only finitely many fixed directions, an orthonormal basis of \(A\), so no uniform recurrence over all possible projections is needed.

### 4.2 Energy-constrained high-frequency test

The rare coherent-reference probe of [4] gives, for every unit \(v\) and \(t\) sufficiently large that \(p=2E_{\rm s}/t^2\le1/2\),
\[
|f(tv)|\ge|\varphi(tv)|-\frac{\epsilon t}{\sqrt{E_{\rm s}}}.
\tag{9}
\]
For self-containedness, the input is the normalized vector
\[
\sqrt{1-p}\,|0\rangle|0\rangle_R
+\sqrt p\,W_n(-tv)|0\rangle|1\rangle_R,
\]
whose mean input photon number is \(p t^2/2=E_{\rm s}\). Testing the output difference against \(W_n(tv)\otimes|0\rangle_R\langle1|\), of norm one, selects its single off-diagonal coefficient \(\sqrt{p(1-p)}\). For the target, the system factor equals \(\varphi(tv)\) because \(W_n(tv)W_n(-tv)=I\). For the approximant, it is \(f(tv)\) times a coherent Weyl matrix element of modulus at most one, regardless of \(X\). Trace-norm duality gives the first error term \(\epsilon/\sqrt{p(1-p)}\le\epsilon t/\sqrt{E_{\rm s}}\), proving (9). The reference coherence is crucial; the high-displacement state alone is not a permitted input budget, but this coherent superposition is.

### 4.3 Weyl commutator obstruction

If \(U,V\) are unitary and \(\sigma\) a normal state with
\[
|\operatorname{tr}\sigma U|\ge1-\eta,\qquad
|\operatorname{tr}\sigma V|\ge1-\eta,
\]
then in a Hilbert-space purification \(\xi\) of \(\sigma\), after tensoring the unitaries with identity, there are unit scalars \(a,b\) such that
\[
\|(U-a)\xi\|,\ \|(V-b)\xi\|\le\sqrt{2\eta}.
\]
This is the identity for the squared norm after choosing the phase of the nonzero expectation. It yields
\(\|(UV-ab)\xi\|\le2\sqrt{2\eta}\) and the same bound with \(VU\). In particular if \(UV=e^{i\theta}VU\), then
\[
|e^{i\theta}-1|=\|(UV-VU)\xi\|
\le4\sqrt{2\eta}.
\tag{10}
\]
The bound uses the full normal state and holds for any number of oscillator modes and arbitrary entanglement within them.

Let \(v_1,\ldots,v_k\) be a fixed Euclidean orthonormal basis of \(A\). We claim that for all sufficiently close approximants,
\[
|v_i^{\mathsf T}\Sigma_{\rm a}v_j|\le C_0\epsilon^2
\quad(1\le i,j\le k),
\tag{11}
\]
with a finite target-dependent constant. It suffices to prove this for each fixed pair; diagonal entries vanish by skew-symmetry.

Suppose for a pair it fails. Then there is a sequence of approximants of errors \(\epsilon_l\to0\) such that, writing \(g_l=v_i^{\mathsf T}\Sigma_{{\rm a},l}v_j\),
\[
|g_l|/\epsilon_l^2\longrightarrow\infty .
\]
By (6), \(g_l\to0\). Put \(\tau_l=\sqrt{\pi/|g_l|}\), so \(\tau_l\to\infty\) and \(\epsilon_l\tau_l\to0\). Fix a small tolerance \(\eta\), for example \(1/256\). Use (8) separately for the two fixed directions to find \(t_l,s_l=\tau_l+O(1)\) with
\[
|\varphi(t_l v_i)|,\ |\varphi(s_l v_j)|\ge1-\eta/2.
\]
Both parameters go to infinity, and \(\epsilon_l t_l,\epsilon_l s_l\to0\). By (9), for large \(l\),
\[
|f_l(t_l v_i)|,\ |f_l(s_l v_j)|\ge1-\eta .
\]
The affine phase in \(f_l\) does not change these moduli. Apply (10) to the two actual ancillary Weyl unitaries
\(U_l=W_{m_l'}(t_l B_l v_i)\), \(V_l=W_{m_l'}(s_l B_l v_j)\).
Their commutation phase is \(-t_l s_l g_l\), which tends in absolute value to \(\pi\) because both parameters are \(\sqrt{\pi/|g_l|}+O(1)\). Therefore
\(|e^{-it_l s_l g_l}-1|\to2\).
But (10) bounds it by \(4\sqrt{2\eta}<1\), a contradiction. This proves (11) for each fixed pair, and a finite maximum supplies the common \(C_0\). In particular
\[
\|\Sigma_{\rm a}|_A\|_{\rm op}\le k C_0\epsilon^2 .
\tag{12}
\]
Here the notation denotes the skew form restricted to \(A\) in its orthonormal coordinates.

The order \(\epsilon^2\) uses the purity of the **displacement law's discreteness** in the sense of (8), not purity of the ancillary quantum state. Merely having an atomic component gives recurring characteristic values bounded below as in [4], but not necessarily near one, and does not justify this commutator step. We therefore keep the theorem scoped to purely discrete target laws.

## 5. Scarce-mode energy lower bound

Suppose \(\lceil k/2\rceil\le m<k\). At a sufficiently small approximation error, (7) makes \(W=B(A)\) a \(k\)-dimensional subspace of the actual ancillary real symplectic space of dimension \(2m'\), \(m'\le m\). Since \(k>m'\), dimension counting gives
\[
\dim(W\cap\Omega_{m'}W)\ \ge\ 2k-2m'>0 .
\]
Choose a Euclidean unit \(w\in W\cap\Omega_{m'}W\). Then \(z=-\Omega_{m'}w\) also belongs to \(W\) and is unit, since \(\Omega_{m'}\) is orthogonal with square \(-I\). Moreover \(w^{\mathsf T}\Omega_{m'}z=1\). Let \(x,y\in A\) be their preimages under the injective \(B|_A\), so \(\|x\|,\|y\|\le1/s_{\min}(B|_A)\). It follows that
\[
1=|x^{\mathsf T}B^{\mathsf T}\Omega_{m'} B y|
\le\|\Sigma_{\rm a}|_A\|_{\rm op}\,
s_{\min}(B|_A)^{-2},
\]
or
\[
\|\Sigma_{\rm a}|_A\|_{\rm op}\ge s_{\min}(B|_A)^2.
\tag{13}
\]
This elementary symplectic intersection lower bound is specific to \(k>m'\); a \(k\)-dimensional isotropic subspace is possible when \(m'\ge k\) and then (13) need not hold.

Combining (7), (12) and (13) gives
\[
\frac{V_*}{2E_{\rm a}+1}\le kC_0\epsilon^2,\qquad
E_{\rm a}\ge\frac{V_*}{2kC_0\,\epsilon^2}-\frac12.
\tag{14}
\]
All constants are independent of the varying unitary and ancillary state, and actual mode count may be any \(m'\le m\). This proves the sharp-order lower half of the middle row of (4), including arbitrarily large squeezing, active interactions, and approximants with linear matrix not equal to identity. It also shows in what sense additional available modes can change the exponent: above the isotropic dimension threshold, this particular commutator-versus-dimension obstruction disappears.

## 6. Matching upper with the fewest ancillary modes

Set \(m_0=\lceil k/2\rceil\), and \(d'=2m_0\) so \(d'=k\) if \(k\) is even and \(d'=k+1\) if \(k\) is odd. Because the signal dimension \(2n\) is even, \(d'\le2n\). Choose a subspace \(D'\subseteq D\) of dimension \(2n-d'\): take \(D'=D\) in the even case, or a codimension-one subspace of \(D\) in the odd case. The latter is possible because \(k\) odd implies \(k<2n\). We will leave these deterministic directions exactly fixed by our small coupling.

Choose any real surjective map \(B_0:\mathbb R^{2n}\to\mathbb R^{2m_0}\) with kernel \(D'\). Put \(\Omega_{\rm tot}=\Omega_n\oplus\Omega_{m_0}\) and the joint real matrix
\[
K=\begin{pmatrix}
0&\Omega_n B_0^{\mathsf T}\Omega_{m_0}\\
B_0&0
\end{pmatrix}.
\tag{15}
\]
A direct calculation gives \(K^{\mathsf T}\Omega_{\rm tot}+\Omega_{\rm tot}K=0\), so \(S_t=e^{tK}\) is a real symplectic transformation on the combined label space. Its signal block column \(\binom{X_t}{B_t}\) satisfies the symplectic Gram relation (2). Expansion at zero, using the off-diagonal form of \(K\), gives
\[
X_t=I+O(t^2),\qquad B_t=tB_0+O(t^3).
\tag{16}
\]
For every \(u\in D'\) one has \(K(u,0)=0\), so \(S_t(u,0)=(u,0)\) exactly. In particular \(D'\subseteq\ker B_t\). For all sufficiently small nonzero \(t\), \(B_t/t\) still has full row rank, hence \(\ker B_t=D'\). Its nonzero smallest singular value is at least a fixed positive constant times \(|t|\), by continuity from the surjective \(B_0\). Therefore its inverse map on the orthogonal complement of \(D'\) has norm \(O(1/|t|)\).

Let \(\bar s=\int s\,\mu(ds)\), and \(\mu_0\) the centered displacement law. Since \(D'\subseteq D\), its displacement character is exactly one on \(D'\): for every basis direction of \(D'\) the centered scalar projection is almost surely zero. Thus for \(\mu\)-almost every \(s\), the functional \(u\mapsto(s-\bar s)^{\mathsf T}\Omega_n u\) vanishes on \(D'\). Consequently there is a unique vector \(y_t(s)\in\mathbb R^{2m_0}\) satisfying
\[
y_t(s)^{\mathsf T}\Omega_{m_0} B_t u
=(s-\bar s)^{\mathsf T}\Omega_n u\quad\text{for every }u,
\tag{17}
\]
and it depends real linearly on \(s-\bar s\). To see existence, the functional on the right factors through the surjection \(B_t\), and the nondegenerate form \(\Omega_{m_0}\) identifies this quotient's dual with ancillary displacement vectors. The inverse bound just proved yields
\[
\|y_t(s)\|\le C_1 |t|^{-1}\|s-\bar s\|.
\tag{18}
\]
The relation holds simultaneously for all \(u\) outside a fixed \(\mu\)-null set by the finite-dimensional linear identities.

Prepare the ancillary state on \(m_0\) modes
\[
\sigma_t=\int |y_t(s)\rangle\langle y_t(s)|\,\mu(ds),
\qquad |y\rangle=W_{m_0}(y)|0\rangle.
\tag{19}
\]
This is a normal density operator defined by a trace-norm integral: the displacement vector is measurable, coherent densities are trace-norm continuous, and each integrand has norm and trace one. It is a mixed state preparation, allowed in the model, not an additional classical variable controlling the subsequent interaction. Its energy, by the coherent-state photon number formula and (18), is
\[
E_{\rm a}(\sigma_t)=\frac12\int\|y_t(s)\|^2\,\mu(ds)
\le \frac{C_2}{t^2}.
\tag{20}
\]
The target finite second moment is used here.

By the Weyl relation and (17), its characteristic under the actual \(B_t\) labels is
\[
\chi_{\sigma_t}(B_tu)
=e^{-\|B_tu\|^2/4}
\int e^{i(s-\bar s)^{\mathsf T}\Omega_nu}\,\mu(ds).
\]
Choose the free signal output displacement by \(\bar s\) to restore its deterministic phase. The resulting implemented channel is exactly
\[
\Lambda_t^*(W_n(u))
=\varphi(u)e^{-\|B_tu\|^2/4}W_n(X_tu).
\tag{21}
\]
Let \(G_t\) denote the Gaussian channel obtained by the same joint symplectic transformation \(S_t\) but a vacuum ancillary input, without the displacement. Its Heisenberg rule is \(G_t^*(W_n(u))=e^{-\|B_tu\|^2/4}W_n(X_tu)\). Therefore (21) gives the exact channel identity
\[
\Lambda_t=\Phi_\mu\circ G_t
\tag{22}
\]
in Schrödinger picture. This is not an implementation requiring an extra physical application of the target; it is an equality of the one implemented channel's Weyl action with that composition, used to bound its error.

### Energy-constrained closeness of the small joint interaction

The ordinary metaplectic implementation of \(S_t=e^{tK}\) can be taken as a one-parameter Gaussian unitary \(U_t=e^{-itH}\) up to the harmless flow sign convention, where \(H\) is a self-adjoint quadratic Hamiltonian with **only signal–ancilla cross terms**. Indeed the Lie correspondence sends a Hamiltonian symplectic generator to its symmetric quadratic coefficient matrix, obtained using multiplication or congruence by the block-diagonal symplectic form; since \(K\) is purely off-diagonal, the quadratic coefficient is purely off-diagonal as well. In canonical quadratures it is of the form
\[
H=\sum_{a=1}^{2n}\sum_{b=1}^{2m_0} h_{ab}R_a S_b
\tag{23}
\]
with real coefficients, where \(R_a\) are signal quadratures and \(S_b\) ancilla quadratures. They commute between the two factors. Equivalently one can derive the off-diagonal linear flow from their canonical commutators on Schwartz vectors. More precisely, the metaplectic one-parameter group implements the given symplectic label flow, and its self-adjoint generator agrees with the corresponding real quadratic expression on finite Fock vectors or Schwartz vectors. We use only this standard representation and its action on a finite-energy signal tensored with vacuum.

For a signal-reference purification \(|\psi\rangle\) with mean signal excitation at most \(E_{\rm s}\), tensor the ancillary vacuum. The vector lies in the domain of the generator in (23), and
\[
\|H(|\psi\rangle\otimes|0\rangle_{\rm a})\|\le C_H\sqrt{2E_{\rm s}+n}.
\tag{24}
\]
Indeed each summand in (23) has norm at most \(|h_{ab}|\|R_a\psi\|\,\|S_b0\|\), with vacuum norm \(\|S_b0\|=1/\sqrt2\); apply the triangle inequality and \(\sum_a\|R_a\psi\|^2\le2E_{\rm s}+n\). To justify the generator domain for an arbitrary finite-energy vector, approximate the signal by finite photon cutoffs; these approximate in the \((N_n+I)^{1/2}\) quadratic-form norm. The bound on the cross expression makes the sequence of generator images Cauchy, and closedness of the self-adjoint generator yields its domain membership and the same inequality. With an unrestricted reference the same argument applies to Hilbert-valued coefficients, by also approximating the reference by finite-rank projections and using the quadratic-form norm convergence. No second moment of the signal photon number is required. This is why we chose a purely cross generator rather than an arbitrary small quadratic signal unitary, whose error under a mean-photon constraint need not have the same simple linear estimate.

By the spectral theorem,
\[
\|(U_t-I)(|\psi\rangle\otimes|0\rangle_{\rm a})\|
\le |t|\,\|H(|\psi\rangle\otimes|0\rangle_{\rm a})\|
\le C_H|t|\sqrt{2E_{\rm s}+n}.
\]
The full trace norm between the associated pure states is at most twice their vector distance. Partial trace over ancilla and any additional purification reference is contractive. Taking the supremum over the budgeted input-reference pairs gives
\[
\|G_t-\operatorname{id}\|_{\diamond,E_{\rm s}}\le C_3|t|.
\tag{25}
\]
Using (22) and channel contractivity, the same upper bound holds for \(\|\Lambda_t-\Phi_\mu\|_{\diamond,E_{\rm s}}\). Choosing \(t\) proportional to \(\epsilon\) proves energy \(O(\epsilon^{-2})\) by (20), with exactly \(m_0=\lceil k/2\rceil\) ordinary modes. If a larger mode cap is allowed, the same implementation remains permitted or can use vacuum spectators. This proves the matching middle-row upper bound of (4).

No estimate for the joint unitary's energy consumption is made; the only resource cost is its prepared ancillary input energy (20). The interaction strength is a parameter of the allowed hardware and can tend to zero.

## 7. Remaining rows, scope, and references

The positive error floor for \(m<\lceil k/2\rceil\) already follows from the target-specific mode-count result of He [2, Theorem 2]. It also follows directly from injectivity of \(B|_A\) in Section 3 for sufficiently small error, independent even of an ancillary-energy bound. This lower argument is compatible with arbitrary sequences of mode-varying approximants below a common cap.

If \(m\ge k\), the pure \(k\)-mode smoothing construction of [3,4] achieves \(O(1/\epsilon)\), while the atomic-projection lower bound of [4] gives \(\Omega(1/\epsilon)\) irrespective of the allowed modes. Those earlier results complete the third row. Thus the proof establishes the whole phase diagram, with the middle exponent and joint resource tradeoff being the new statements.

The scarce-mode proof uses bounded-gap near-unit characteristic values (8), a consequence of pure discreteness. It does not assert the same squared exponent for noise laws with a continuous component even if an atomic projection exists: such projections may maintain a nonzero but strictly subunit characteristic at large frequencies, insufficient for (10) at a phase near \(\pi\). Nor do we give the rate for infinite-variance discrete laws, for which the displaced-vacuum preparation energy in the upper bound may be infinite. The positive mean signal excitation budget and energy-constrained diamond norm are indispensable to the rare-reference probe. No vacuum-only metric, all-input diamond, passive energy-conserving hardware, or pure-state scarce-mode upper bound is claimed.

[1] L. Lami, K. K. Sabapathy, A. Winter, *All phase-space linear bosonic channels are approximately Gaussian dilatable*, New Journal of Physics **20**, 113012 (2018), https://doi.org/10.1088/1367-2630/aae738; https://arxiv.org/abs/1806.11042. Original strong approximation theorem, Weyl dilation formula, and concluding optimal ancillary resource questions.

[2] Z. He, *Mode Counts and Energy Budgets for Gaussian Dilations*, 2026, WRS-P003755, https://worldresearchstate.com/research/papers/WRS-P003755/v/1/paper.pdf. Prior general optimal mode counts and exact additive-law characterization (Theorems 1–2), common energy closure and divergence (Theorem 3 and Corollary 1). Its concluding scope does not determine error-dependent optimal energy costs. We credit these qualitative mode budgets and do not claim a new mode-count threshold alone.

[3] Companion, *Exact minimum ancillary photon energy for additive bosonic noise: a covariance–Fisher formula* (2027). Gives the exact static additive energy and pure optimal ancillary preparation. Immutable manuscript: https://github.com/blakestone-x/math/blob/9e00318ccc318a868e823985073e0cb660200055/Mathematical-Physics/LamiSabapathyWinter-He-AdditiveBosonicNoise-ExactMinimumAncillaryEnergy-CovarianceFisherFormula-20270101/paper.md.

[4] Companion, *Sharp inverse-error ancillary energy for approximate Gaussian-unitary realizations of atomic-projection displacement noise* (2027). Gives the rare coherent-reference Weyl test used in (9), scalar Fisher energy mechanism and the optimal varying-hardware inverse-error rate without a restrictive mode cap, as well as the fixed-hardware inverse-square rate. Immutable manuscript: https://github.com/blakestone-x/math/blob/71b5e7859d6d7b65bea1ad8dd318888eee7f900f/Mathematical-Physics/LamiSabapathyWinter-He-AtomicProjectionBosonicNoise-SharpInverseErrorAncillaryEnergy-GaussianDilationApproximation-20270101/paper.md.

The almost-periodic recurrence of a discrete characteristic, elementary approximate-unitary commutator bound, and canonical quadratic Gaussian unitary construction are standard ingredients. The new quantitative contribution is their combination with the dimension-sensitive symplectic intersection inequality to prove the scarce-mode \(\epsilon^{-2}\) energy lower bound and the matching cross-generator construction with exactly the minimal varying-hardware mode count. Current targeted source checks retrieve [1,2] and distinct passive energy work, no matching joint phase theorem; two independent cold mathematical reviews reconstructed the full proof, including the uniform variance, near-unit Weyl recurrence, symplectic intersection lower bound, and cross-generator upper estimate. Fresh recursive own-repository check at 71b5e7859d6d7b65bea1ad8dd318888eee7f900f (87,022 paths) found no exact prior mode-energy theorem. Diagnostic: the accompanying `LSWDiscreteModeEnergyPhaseDiagnostic-20270101.py` and `.txt` reproduce the finite cross-generator and Weyl recurrence algebra; the analytical argument is the proof.
