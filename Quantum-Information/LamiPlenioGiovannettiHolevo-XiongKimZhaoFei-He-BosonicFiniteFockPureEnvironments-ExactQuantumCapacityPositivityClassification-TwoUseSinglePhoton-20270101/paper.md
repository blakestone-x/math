# Exact quantum-capacity positivity for every finite-Fock pure environment of a bosonic attenuator

## Abstract

A pure environment with finite Fock support allows a complete classification of when a fixed single-mode bosonic attenuator has strictly positive unassisted quantum capacity. For every transmissivity strictly between zero and one and every positive mean-input-photon budget, the answer is as follows: above one half every such environment permits positive transmission; below one half every nonvacuum pure finite-Fock environment permits positive transmission; at one half positive transmission occurs exactly when its Fock expansion contains both parities. Every positive case has positive coherent information in one use, except that our construction for the single-photon environment \(|1\rangle\) below one half uses two uses. That last case is proved for all transmissivities by an explicit symmetric/antisymmetric input pair across two uses, with a closed rational formula for the positive leading entropy coefficient. In particular the fixed single-photon environment suffices for arbitrarily strong attenuation, with the rate permitted to tend to zero as the transmissivity tends to zero. No environment choice depending on transmissivity and no decoder access to the discarded output are needed.

This is distinct from the uniform positive-rate theorem of Lami–Plenio–Giovannetti–Holevo [1], which chooses its environmental state depending on transmissivity, and their balanced parity-symmetry zero-capacity theorem. We also credit the exact discrete-convolution analogue of Xiong–Kim–Zhao–Fei [2, Dec. 31, 2026 revision] and the support-leakage entropy mechanism of Siddhu [6], Singh–Datta [3] and He [4]. The results below concern finite pure bosonic environments, not all infinite-Fock or mixed environments.

## 1. Model and statement

Let \(\mathcal H\) be the single-mode Fock space, with orthonormal basis \(|n\rangle\), \(n\ge0\), photon number Hamiltonian \(H=a^\dagger a\), and normalized fixed pure environment
\[
 |\psi\rangle=\sum_{j=0}^n c_j|j\rangle,\qquad
 \sum_{j=0}^n|c_j|^2=1,\quad c_n\ne0. \tag{1}
\]
The environment is prepared independently in \(|\psi\rangle\) at each use. At transmissivity \(0<\tau<1\), put \(t=\sqrt\tau\), \(r=\sqrt{1-\tau}\). A beam-splitter convention, unitarily equivalent by harmless port phases to that in [1], is
\[
 a^\dagger\longmapsto t b^\dagger+r e^\dagger,\qquad
 f^\dagger\longmapsto r b^\dagger-t e^\dagger, \tag{2}
\]
where \(a,f\) are signal and incident-environment modes, \(b,e\) are receiver and discarded modes. Denote the resulting signal channel by \(N_{\tau,\psi}\) and its complementary channel by \(M_{\tau,\psi}\). The complement consists only of the discarded optical mode since the environment is pure. The coherent information on input density \(\rho\) is
\[
 I_c(\rho,N)=S(N(\rho))-S(M(\rho)).
\]
Entropy is measured in bits. Let \(Q_E(N)\) denote the unassisted quantum capacity subject to mean input photon budget \(E>0\) per channel use, as in [1, Eq. (5)].

**Theorem 1.** For every \(E>0\) and every environment (1):
- If \(1/2<\tau<1\), then \(Q_E(N_{\tau,\psi})>0\).
- If \(0<\tau<1/2\), then \(Q_E(N_{\tau,\psi})>0\) if and only if \(n\ge1\).
- If \(\tau=1/2\), then \(Q_E(N_{\tau,\psi})>0\) if and only if there exist even \(j\) and odd \(k\) with \(c_jc_k\ne0\).

The positive cases above admit one-use finite-rank input witnesses, except possibly the case \(|\psi\rangle=|1\rangle\) (up to phase), \(0<\tau<1/2\), where a two-use witness suffices. For the latter case every rational \(\tau\in(0,1/2)\) also admits a one-use finite-Fock witness, so such one-use positivity already holds on an open dense subset of that interval. We do not claim that two uses are necessary on its complement. In the two-use witness the total input photon number is exactly one, and padding the witnesses with a fixed pure vacuum gives a positive rate at every \(E>0\).

At \(\tau=0\) the receiver channel is constant and at \(\tau=1\) it is the identity. These endpoints are not included in the strict-transmissivity proof. At \(\tau=1\) positive capacity at every positive budget follows already from two distinct input number states and time sharing; at \(\tau=0\) it is zero.

Together the results classify positivity (but not its optimal value) on the full finite-Fock pure environment family. As a particular new qualitative statement, one fixed single photon in the environment suffices for all \(0<\tau<1/2\) even though it gives zero capacity exactly at balance. The theorem does not promise a rate bounded below independently of \(\tau\).

## 2. Entropy leakage at a pure reference input

We recall and prove the elementary finite-dimensional entropy mechanism for clarity. If \(A,B\) are density operators on a finite-dimensional Hilbert space, let \(P_A\) be the orthogonal projection onto the support of \(A\). As \(\epsilon\downarrow0\),
\[
 S((1-\epsilon)A+\epsilon B)
 =
 S(A)+\epsilon\log_2(1/\epsilon)\operatorname{Tr}[(I-P_A)B]+O(\epsilon). \tag{3}
\]
Indeed the eigenvalue branches which are zero at \(\epsilon=0\) have first derivatives equal, with multiplicities, to the eigenvalues \(\mu_j\ge0\) of the compression of \(B\) to \(\ker A\). This follows either from first-order Hermitian analytic perturbation theory or from block diagonalization of the initially positive and zero spectral subspaces by the spectral projection near zero. Their eigenvalues are \(\epsilon\mu_j+O(\epsilon^2)\); those with \(\mu_j=0\) have entropy contribution \(O(\epsilon^2\log(1/\epsilon))\). The old positive eigenvalues contribute their initial entropy plus \(O(\epsilon)\), while each \(\mu_j>0\) contributes \(\epsilon\log_2(1/\epsilon)\mu_j+O(\epsilon)\). The sum of the \(\mu_j\) is the stated trace. This argument also applies to finite-rank \(A,B\) on an infinite Hilbert space, simply by using the finite span of their supports.

For two pure input unit vectors \(g,h\), not necessarily orthogonal, with finite-rank output marginals for both channels, apply (3) to
\(\rho_\epsilon=(1-\epsilon)|g\rangle\langle g|+\epsilon|h\rangle\langle h|\).
The receiver and complement outputs at \(g\) have the same entropy because the joint output is pure. Let \(P_B\) and \(P_E\) be their supports. Then
\[
 I_c(\rho_\epsilon,N)=
 \epsilon\log_2(1/\epsilon)\,\kappa(g,h)+O(\epsilon),
 \quad
 \kappa(g,h)=
 \operatorname{Tr}\bigl[(I-P_B)N(|h\rangle\langle h|)\bigr]
 -
 \operatorname{Tr}\bigl[(I-P_E)M(|h\rangle\langle h|)\bigr]. \tag{4}
\]
A strictly positive \(\kappa\) suffices for positive coherent information given small enough \(\epsilon>0\). We use precisely this leakage condition, known in earlier channel-positivity work [3,6] and used for a mixed two-level bosonic environment in [4]. Pure reference inputs always have zero coherent information, independently of their energy. Consequently a positive witness with finite total photon expectation \(C\) in \(l\) uses gives positive energy-constrained capacity at every \(E>0\): append \(j\) independent vacuum inputs, which add zero coherent information and zero input energy, where \(j\) is finite with \(C/(l+j)\le E\). The energy-constrained Lloyd–Shor–Devetak formula used in [1, Eq. (5)–(6)] bounds that capacity below by the positive coherent information of the padded input divided by \(l+j\). There is no classical side channel, postselection or access to the environment output in this reasoning.

## 3. Exact vacuum-output support and the below-half high-cutoff case

Take \(g=|0\rangle\). By (2) the joint output vector is
\[
 |G\rangle=\sum_{j=0}^n\frac{c_j}{\sqrt{j!}}
            (r b^\dagger-t e^\dagger)^j|0,0\rangle.
\]
Its coefficient matrix in the two cutoffs \(0,\ldots,n\) has no entries beyond the anti-diagonal \(k+l=n\), and all entries on that anti-diagonal are nonzero because \(c_ntr\ne0\) and the binomial coefficients are positive. Reversing one index makes the matrix triangular with nonzero diagonal. It has full rank \(n+1\). Both output marginals therefore have support exactly
\[
 P_n=\sum_{k=0}^n|k\rangle\langle k|. \tag{5}
\]
They are strictly positive on this finite subspace; lower Fock coefficients of \(\psi\) cannot change its rank.

Now take \(h=|1\rangle\). Its joint output has maximum total photon number \(n+1\). In the receiver leakage subspace the only possible component is \(|n+1,0\rangle\); in the discarded leakage subspace it is \(|0,n+1\rangle\). Formula (2) gives their exact amplitudes
\[
 c_n\sqrt{n+1}\,t r^n,\qquad
 c_n\sqrt{n+1}\,r(-t)^n,
\]
respectively. Thus
\[
 \kappa(|0\rangle,|1\rangle)
 =(n+1)|c_n|^2\,[\tau(1-\tau)^n-(1-\tau)\tau^n]. \tag{6}
\]
For \(n\ge2\) and \(0<\tau<1/2\), this number is strictly positive. This proves one-use positivity for every such fixed pure environment at every subhalf transmissivity, with arbitrarily small positive mean input energy simply by choosing \(\epsilon\) small. No dependence of \(n\) on the attenuation is involved. The coefficient can be very small, and it is not a uniform-in-\(\tau\) rate estimate.

For \(n=0\), \(N_{\tau,\psi}\) is the pure-loss channel. Its zero-capacity region \(\tau\le1/2\) is classical and follows from antidegradability; see [1, Eq. (7)]. For \(n=1\), the coefficient in (6) is identically zero. The next two sections resolve this remaining cutoff.

## 4. A vacuum–one-photon superposition

Suppose \(n=1\) and \(c_0c_1\ne0\). With vacuum reference as above, put
\[
 h_z=\frac{|1\rangle+z|2\rangle}{\sqrt{1+|z|^2}} .
\]
Only the total-two-photon sector can contribute a cross term between the two signal components to either leakage. In that sector the input \(|1\rangle\) meets environment coefficient \(c_1\) and the input \(|2\rangle\) meets \(c_0\). At the receiver leakage vector \(|2,0\rangle\), their respective amplitudes are \(\sqrt2\,tr c_1\) and \(t^2 c_0\); at the discarded leakage vector \(|0,2\rangle\) they are \(-\sqrt2\,tr c_1\) and \(r^2c_0\). All other cross terms vanish because the first signal component has no further leakage photons. The \(|1\rangle\) diagonal leakage difference is zero by (6). Hence for a finite real number \(d_2=\kappa(|0\rangle,|2\rangle)\),
\[
 (1+|z|^2)\kappa(|0\rangle,h_z)
 =2\sqrt2\,tr(t^2+r^2)\operatorname{Re}(z\overline{c_1}c_0)
   +|z|^2d_2. \tag{7}
\]
Choose the phase of \(z\) so that the displayed real part is \(|z|\,|c_0c_1|\); choose \(|z|\) sufficiently small and positive. Since \(tr>0\) the linear term is positive and dominates the quadratic term. By (4), all \(0<\tau<1\) admit positive one-use coherent information with this fixed superposition environment. At every positive energy budget the vacuum mixture can be taken small enough to satisfy that budget.

The balanced special case of positive quantum capacity for these superpositions already appears in [1, discussion after Theorem 1]. Our result here uses the same fixed two-level pure state for all strictly positive transmissivities.

## 5. The fixed single-photon environment: a two-use all-transmissivity proof

We now treat \(\psi=|1\rangle\), \(0<\tau<1/2\). The one-use isometry on the first two signal Fock states is
\[
 V_0=r|1,0\rangle-t|0,1\rangle,\quad
 V_1=a(|2,0\rangle-|0,2\rangle)+b|1,1\rangle,\qquad
 a=\sqrt2tr,\quad b=r^2-t^2>0. \tag{8}
\]
We use two independent instances of this isometry. On the two signal modes take
\[
 g=\frac{|1,0\rangle+|0,1\rangle}{\sqrt2},\qquad
 h=\frac{|1,0\rangle-|0,1\rangle}{\sqrt2}. \tag{9}
\]
Let the corresponding joint outputs, grouped into both receiver modes and both discarded modes, be
\[
 G=\frac{V_1\otimes V_0+V_0\otimes V_1}{\sqrt2},\qquad
 H=\frac{V_1\otimes V_0-V_0\otimes V_1}{\sqrt2}.
\]
Every component has exactly three total output photons. The two receiver supports of the pure reference split into orthogonal blocks by their total photon numbers \(j=0,1,2,3\), since the discarded photons have totals \(3-j\). The same holds for the discarded support. We calculate the orthogonal leakage norms of \(H\) in these four blocks without approximation.

**Receiver total 3 and total 0.** For receiver total 3, the reference receiver vector is proportional to \(|2,1\rangle+|1,2\rangle\) with the discarded vacuum. The corresponding \(H\) vector is proportional to their difference and is orthogonal, of squared norm \(a^2r^2\). There is no discarded leakage because its reference support contains the vacuum. Similarly receiver total 0 gives discarded leakage \(a^2t^2\), no receiver leakage. The net contribution is
\[
 a^2(r^2-t^2)=a^2 b. \tag{10}
\]

**Receiver total 2.** In receiver basis \((|2,0\rangle,|1,1\rangle,|0,2\rangle)\) and discarded basis \((|1,0\rangle,|0,1\rangle)\), the coefficient matrices of \(G,H\) are respectively
\[
 G_2=\frac1{\sqrt2}
 \begin{pmatrix}0&-at\\ br&br\\-at&0\end{pmatrix},
 \quad
 H_2=\frac1{\sqrt2}
 \begin{pmatrix}0&-at\\ br&-br\\at&0\end{pmatrix}. \tag{11}
\]
The two columns of \(G_2\) are independent since \(at>0\). The discarded support is full in its two-dimensional block. The receiver support is the column span, with one-dimensional orthogonal complement spanned by \(w_B=(br,at,br)^T\). The receiver leakage is
\[
 \frac{\|w_B^*H_2\|^2}{\|w_B\|^2}
 =\frac{4a^2t^2r^2b^2}{2b^2r^2+a^2t^2}. \tag{12}
\]

**Receiver total 1 (discarded total 2).** To check signs without relying on an implicit symmetry, transpose the coefficient block so the discarded total-2 basis is first, and the receiver total-1 basis second. The matrices of \(G,H\) in these bases are
\[
 \widetilde G_2=\frac1{\sqrt2}
 \begin{pmatrix}0&-ar\\ -bt&-bt\\-ar&0\end{pmatrix},
 \quad
 \widetilde H_2=\frac1{\sqrt2}
 \begin{pmatrix}0&-ar\\ -bt&bt\\ar&0\end{pmatrix}. \tag{13}
\]
Indeed \(V_1\) contributes \(-a|0,2\rangle\) for all-discarded photons and \(V_0\) contributes \(-t|0,1\rangle\) for an additional discarded photon. The receiver total-1 support is full. The discarded null vector is \(w_E=(-bt,ar,-bt)^T\). Its leakage is
\[
 \frac{4a^2t^2r^2b^2}{2b^2t^2+a^2r^2}. \tag{14}
\]
Thus (10), (12) and (14) yield an exact formula for the total leakage difference in (4).

Set \(T=t^2=\tau\) and \(R=r^2=1-\tau\). Then \(a^2=2RT\), \(b=R-T>0\) and
\[
 \begin{split}
 \kappa(g,h)
 &=a^2 b+
     4a^2RTb^2\left[\frac1{2b^2R+a^2T}-\frac1{2b^2T+a^2R}\right]\\
 &=a^2 b\,
   \frac{RT(4b^2+RT)}{(b^2+T^2)(b^2+R^2)}>0. \tag{15}
 \end{split}
\]
For the algebra in the second line, the product of the two first-line denominators is \(4RT(b^2+T^2)(b^2+R^2)\), their reverse difference is \(b(a^2-2b^2)\), and
\((b^2+T^2)(b^2+R^2)+b^2(a^2-2b^2)=RT(4b^2+RT)\)
using \(T+R=1\). Every factor in the final expression is strictly positive for the indicated interval. Formula (4) on the two-use channel now proves positive coherent information of \((1-\epsilon)|g\rangle\langle g|+\epsilon |h\rangle\langle h|\) for every sufficiently small \(\epsilon>0\), with no approximation to the transmissivity or to the environment state. The input has total photon number exactly one, hence average input energy \(1/2\) per use. For lower budgets use finite padding as in §2.

This argument is valid at every irrational as well as rational transmissivity below balance. It does not require an optimized continuous-variable code or an unbounded reference photon number. It also explains why a one-use vacuum/\(|1\rangle\) mixture fails: the balanced cross leakage in (6) for \(n=1\) becomes a strict advantage only after taking the two-use support structure into account.

### 5.1. One-use witnesses at rational transmissivity

For completeness, there is a separate elementary one-use witness at every rational \(\tau\in(0,1/2)\). Write \(\tau=k/(m+1)\) for integers \(m\ge2\), \(1\le k<(m+1)/2\). Take reference input \(g=|m\rangle\) and environment \(|1\rangle\). The amplitude for receiver photon number \(j\), discarded photon number \(m+1-j\), is the coefficient of \((b^\dagger)^j(e^\dagger)^{m+1-j}\) in
\[
 \frac1{\sqrt{m!}}(t b^\dagger+r e^\dagger)^m(r b^\dagger-t e^\dagger)|0,0\rangle.
\]
Accounting for normalization, both binomial terms are nonzero for \(1\le j\le m\), and their ratio before the subtraction is \(j r^2/[(m-j+1)t^2]\). The coefficient vanishes exactly when \(j=(m+1)\tau=k\). Neither endpoint vanishes. Thus the receiver support contains all occupations \(0,\ldots,m+1\) except \(k\), whereas the discarded support misses \(m+1-k\).

Take \(h=|k-1\rangle\). Its joint output has total photon number \(k\), and its amplitude for \(|k,0\rangle\) is \(\sqrt k\,t^{k-1}r\ne0\). The receiver gains strictly positive mass outside its reference support while the discarded mode cannot reach its only missing level \(m+1-k>k\) or any larger level. Formula (4) proves positive one-use coherent information. For every such rational witness, finite-dimensional continuity of its coherent information at a chosen sufficiently small fixed positive \(\epsilon\) gives an open neighborhood of transmissivities with positive coherent information. Rationals are dense; therefore the one-use positive set contains an open dense subregion of \((0,1/2)\). The exact two-use result (15) avoids any issue of whether this open set exhausts all irrational transmissivities.

## 6. Exact parity classification at balance

For a parity-definite \(\psi\), the two channels at \(\tau=1/2\) are exactly equal in the convention (2). Indeed swapping \(b,e\) leaves the signal creation combination unchanged and changes the environment creation combination to its negative. On a definite-parity environment this multiplies the joint vector by a common sign for every pure input and hence leaves its joint density invariant. Both marginals coincide, so the receiver is antidegradable, using the identity simulator (up to the conventional port phases). This is a special case of [1, Theorem 1]. It implies zero unassisted quantum capacity at every input budget.

Conversely let the environment in (1) have both parities. Fix \(j<n\) with \(c_j\ne0\) and \(n-j\) odd, and \(m=n-j+1\ge2\). Use vacuum reference \(g=|0\rangle\) with full support \(P_n\), and
\[
 h_z=(|1\rangle+z|m\rangle)/\sqrt{1+|z|^2}.
\]
For each fixed number-state signal, the receiver and discarded diagonal leakage probabilities at balance are identical: distinct environment photon numbers lead to mutually orthogonal total-photon-number sectors, so the environment parity signs under the swap do not change the leakage norms. The cross term between the signal components is nonzero only if their total output numbers coincide and at least one output exceeds \(n\). The first signal component has only one leakage sector, total \(n+1\) from environment coefficient \(c_n\), and its leakage vector on the receiver side is \(|n+1,0\rangle\). The second signal component has this total exactly when its environment index is \(j=n+1-m\). No other cross term is possible. The real positive all-receiver amplitudes in this sector before multiplying the environment coefficients are
\[
 A_1=2^{-(n+1)/2}\sqrt{n+1},\qquad
 A_m=2^{-(n+1)/2}\sqrt{\frac{(n+1)!}{m!\,j!}} .
\]
The all-discarded amplitudes have the respective signs \((-1)^n,(-1)^j\), which are opposite. Therefore the exact receiver-minus-discarded leakage is
\[
 \kappa(|0\rangle,h_z)=
       \frac{4 A_1 A_m}{1+|z|^2}\operatorname{Re}(z\overline{c_n}c_j).
 \tag{16}
\]
It is positive for a suitable phase of any nonzero \(z\). Formula (4) gives positive one-use coherent information at arbitrarily small positive input energy. This establishes the necessity of parity-definiteness for zero quantum capacity at balance, for every pure environment of finite Fock support. Together with the known sufficiency of parity symmetry, it completes the exact balanced classification in this class.

The general balanced zero-capacity theorem of [1] also covers displacement mixtures of parity-symmetric states, including mixed states. That is not contradicted by our result: for finite pure Fock expansions, (16) explicitly proves positivity whenever both parities are present. We do not make a corresponding necessity claim for unrestricted infinite Fock expansions.

## 7. Above balance: all finite-Fock pure environments

Fix \(1/2<\tau<1\). Use the vacuum reference again and let \(h=|\alpha\rangle\) be a coherent state with \(\alpha\) real. Its output marginals are displacements of the vacuum-input marginals \(\sigma_B=N(|0\rangle\langle0|)\) and \(\sigma_E=M(|0\rangle\langle0|)\), respectively by amplitudes \(t\alpha\) and \(r\alpha\), since (2) transforms signal displacement into output displacements. Both marginals are finite-rank and strictly positive on \(P_n\), as established in §3. Their displaced versions have finite rank as well; the finite-dimensional entropy argument (3) applies on the span of the two relevant supports at each output, even though this span is not in a finite-Fock space.

For either \(\sigma\) let \(F_\sigma(z)=\operatorname{Tr}(P_nD(z)\sigma D(z)^\dagger)\). There are constants \(C,c>0\) depending on \(\sigma,n\) such that for real \(z\),
\[
 c e^{-z^2}\le F_\sigma(z)\le C(1+|z|^{4n})e^{-z^2}. \tag{17}
\]
The lower bound follows from \(\sigma\ge cP_n\) and the vacuum-to-vacuum displacement matrix element \(e^{-z^2/2}\). For the upper bound use \(D(z)=e^{-z^2/2}e^{za^\dagger}e^{-za}\); between any two number states at most \(n\), the resulting matrix element is \(e^{-z^2/2}\) times a polynomial of degree at most \(2n\), because lowering the initial number state and raising to the final number state each require at most \(n\) factors. Squaring and summing the finitely many indices proves (17).

The leakage difference for this coherent probe is
\[
 \kappa(|0\rangle,|\alpha\rangle)=F_{\sigma_E}(r\alpha)-F_{\sigma_B}(t\alpha).
\]
Since \(t^2>r^2\), (17) gives strict positivity for every sufficiently large finite \(\alpha\): the first term decays exponentially more slowly than the second. Equation (4) proves positive one-use coherent information of the rare coherent mixture with the vacuum and finite mean input energy \(\epsilon|\alpha|^2\), which can be made arbitrarily small by decreasing \(\epsilon\). This completes the proof of Theorem 1.

## 8. Consequences and scope

The theorem implies strong nonmonotonicity for **every** fixed nonvacuum finite-Fock pure parity-definite environment: its quantum capacity is zero at \(0\) and \(1/2\), positive on both neighboring nontrivial open intervals, and positive at \(1\). For every finite-Fock pure mixed-parity environment the capacity is positive throughout \((0,1]\). At subhalf transmissivity, the fixed \(|1\rangle\) environment has the lowest possible positive photon cutoff, realized without an environmental superposition and without any channel-dependent environment choice. In particular \(|1\rangle\) is a single fixed state sufficient for all nonzero transmissivities other than balance. The least possible cutoff at balance is also one, but there one must use a genuine mixed-parity superposition, a fact whose existence was already shown in [1].

These are strict positivity statements. Neither \(\kappa\) nor the small-\(\epsilon\) entropy expansion is a sharp rate bound at a fixed energy. In particular the two-use coefficient (15) tends to zero as \(\tau\to0\). The uniform-in-attenuation rate of [1, Theorem 2] cannot be inferred from this proof, and it remains a stronger different assertion. No claim is made about general mixed environmental states, infinite-Fock pure states, optimal codes, additivity of coherent information, or whether one use suffices for all single-photon transmissivities. All receiver and complement entropies in the actual witnesses are finite, and the only infinite-Fock signal used is a single coherent state with finite mean energy and finite-rank output marginals.

## 9. Source and checking record

The original Lami–Plenio–Giovannetti–Holevo paper [1] directly proves a transmissivity-dependent pure environment with a uniform positive rate, balanced zero capacity for mixtures of displaced parity-symmetric environments, and balanced positive capacity for a vacuum–one-photon superposition. Its constructive proof uses Fock environment number \(n\) in an interval of transmissivities roughly \(1/(n+1)\) to \(1/n\). The present theorem is a fixed-environment classification for all finite Fock expansions; we do not claim to replace that uniform-rate result. The Dec. 31, 2026 paper of Xiong–Kim–Zhao–Fei [2] is a related exact theorem for discrete quantum convolution on odd-prime-dimensional qudits, not the continuous bosonic attenuator. Their result decides positivity by single-use coherent information and identifies inversion symmetry at balance. We make no claim to extend that discrete theorem or to prove the same single-use property in the continuous setting. The entropy leakage method is credited to the direct antecedents [3,4,6]. He [4] studies strictly Wigner-positive mixed two-level environments and exact coherent-state mixture conditions; this is not the all-pure finite-Fock classification, and we make no Wigner positivity claim. The related GKP/Fock-environment work [5] provides explicit codes and numerical positive rates for selected environments and transmissivities, not the two-use all-transmissivity fixed single-photon proof above.

Independent numerical diagnostic constructed the full two-mode Fock coefficient matrices from the binomial beam-splitter rule without using the support formula (15), computed the two orthogonal support projections by singular value decomposition, and compared the difference of leakage norms with that rational expression. At \(\tau=10^{-4},10^{-3},10^{-2},0.1,0.2,0.3,0.49\), the maximum absolute discrepancy was \(1.53\times10^{-16}\) and the reference Schmidt rank was exactly six in each numerical calculation. The reproducible script is `BosonicFiniteFock-SinglePhotonTwoUseSupportLeakageDiagnostic-20270101.py`. This is a diagnostic only; the exact algebra in §5 proves all parameters.

Initial registry and own recursive-path searches identified [4] as a nearby direct exact antecedent and the older discrete/continuous source papers. Independent cold mathematical reconstructions passed, including the two-use four-sector coefficient matrices and normalization, rational one-use witness, full parity classification, and displaced-support comparison. Fresh scoped current primary-source and live registry screening (World Research State 14,045 entries, AIRR 5,275 entries), together with the repository path review, found no exact matching fixed-environment classification or all-transmissivity two-use single-photon theorem; nearby prior results remain explicitly credited.

## References

[1] L. Lami, M. B. Plenio, V. Giovannetti, A. S. Holevo, *Bosonic quantum communication across arbitrarily high loss channels*, Phys. Rev. Lett. 125, 110504 (2020), [arXiv:2003.08895](https://arxiv.org/abs/2003.08895). Theorems 1 and 2; energy-constrained coding Eq. (5)–(6), pure-loss threshold Eq. (7), balanced two-level positive examples and Fock proof supplement.

[2] C. Xiong, S. Kim, H. Zhao, S.-M. Fei, *A single-use criterion for positive quantum capacity in discrete quantum convolution with pure environments*, [arXiv:2612.30073v2](https://arxiv.org/abs/2612.30073v2), Dec. 31, 2026. Exact discrete analogue, Theorem 1; distinct from bosonic beam splitters.

[3] S. Singh, N. Datta, *Detecting positive quantum capacities of quantum channels*, npj Quantum Information 8, 50 (2022), [doi:10.1038/s41534-022-00550-2](https://doi.org/10.1038/s41534-022-00550-2). Support/kernel first-entropy-derivative mechanism; alternatively the self-contained finite-rank proof in §2.

[4] Z. He, *Quantum communication through a balanced beam splitter with strictly Wigner-positive environments*, [WRS-P001511-v1](https://worldresearchstate.com/research/papers/WRS-P001511/v/1/paper.pdf), 2026. Directly read mixed two-level environment results and finite-Fock leakage test.

[5] E. Voss, B. Li, Z. Wang, L. Jiang, *Passive environment-assisted quantum communication*, [arXiv:2602.21549](https://arxiv.org/abs/2602.21549), 2026 expanded treatment, §IV (Fock-state environments and GKP encodings).

[6] V. Siddhu, *Entropic singularities give rise to quantum transmission*, Nature Communications 12, 5750 (2021), [doi:10.1038/s41467-021-25954-0](https://doi.org/10.1038/s41467-021-25954-0). Direct antecedent to the logarithmic entropy leakage mechanism, including positivity and nonadditivity.
