# Exact quantum-capacity threshold of the noisy qutrit Werner–Holevo channel, and a universal support-block activation criterion

Abstract. We prove that the unassisted quantum capacity of the noisy qutrit Werner–Holevo channel
\[
 \Lambda_x(X)=(1-x)X+\frac{x}{2}\big(\operatorname{Tr}(X)I_3-X^{\mathsf T}\big)
\]
is strictly positive for every \(0\le x<1/2\) and is zero for every \(1/2\le x\le1\). Hirche's recent theorem already determined the exact private-capacity threshold \(1/2\) and gave zero quantum capacity above it; the new step is positivity of quantum capacity throughout the remaining low-noise interval, using self-application of an extension of Zhu–Wang's recent activation mechanism. More generally, a channel with a nonzero coherent matrix block from the support of one pure-input output to its kernel universally activates every channel of positive private capacity. This gives equivalence of positivity of private and quantum capacity for all such channels. Every noisy Werner–Holevo channel in dimension \(d\ge3\) and noise \(x>0\) satisfies this support-block condition. An explicit binary diagonal private-information test proves \(P,Q>0\) for **every** \(d\ge3\), \(x<1/2\), strengthening prior high-dimensional achievable-noise results beyond near-half one-use witnesses. The qutrit upper threshold is exact by the prior private-capacity theorem; we make no claim about zero-capacity thresholds of the higher-dimensional channels at or beyond \(1/2\). Our positive-Q constructions may use large but finite blocklength and assert no numerical capacity rate at threshold.

## 1. Main results and exact recent inputs

All logarithms in entropies use base 2. Quantum and private capacities denote the usual unassisted capacities, \(Q(N)\) and \(P(N)\), respectively; no free classical communication from sender to receiver or back, preshared entanglement, or other assistance is assumed. We use the usual optimized coherent-information lower bound on the quantum capacity and the private coding theorem.

Let \(N:L(A)\to L(B)\) be a finite-dimensional quantum channel. Say that \(N\) has a **coherent support block** if there are orthonormal vectors \(|g\rangle,|h\rangle\in A\), and with
\[
 S=\operatorname{supp}N(|g\rangle\langle g|),\qquad
 X=N(|g\rangle\langle h|)
\]
one has
\[
                            P_S X P_{S^\perp}\ne0. \tag{1}
\]
Here the support is the range of the positive output matrix. This condition requires a coherent matrix block reaching the missing output subspace, not merely that some pure input has deficient-rank output.

**Theorem 1 (support-block universal activation).** If \(N\) satisfies (1), then for every finite-dimensional channel \(M\) with \(P(M)>0\),
\[
                                Q(M\otimes N)>0. \tag{2}
\]
In particular, taking \(M=N\),
\[
                           P(N)>0\quad\Longleftrightarrow\quad Q(N)>0 .
 \tag{3}
\]
No assumption is made that \(N\) itself has zero capacity; (2) is a positivity implication and is superactivation when both separate quantum capacities vanish.

For \(d\ge3\), write the noisy Werner–Holevo family
\[
 \Lambda_{d,x}(X)=(1-x)X+\frac{x}{d-1}
                   \big(\operatorname{Tr}(X)I_d-X^{\mathsf T}\big),
                      \qquad 0\le x\le1 .
 \tag{4}
\]
The transpose is in the fixed coordinate basis. This is exactly the noise convention in Roofeh–Karimipour [1], Zhu–Wang [2, with \(d=3,x=1/2\)], and Hirche [3, Eq. (5.1), \(d=3\)].

**Theorem 2 (all-dimensional positivity and qutrit exact threshold).**

(i) For every \(d\ge3\) and \(0<x\le1\), \(\Lambda_{d,x}\) satisfies (1) and is a universal activator in the sense of (2). Consequently its private and quantum capacities have the same zero/nonzero status.

(ii) In all dimensions \(d\ge3\), \(P(\Lambda_{d,x})>0\) and \(Q(\Lambda_{d,x})>0\) for every \(0\le x<1/2\).

(iii) In dimension three,
\[
 \boxed{\quad Q(\Lambda_{3,x})>0\ \Longleftrightarrow\ x<1/2,\qquad
             Q(\Lambda_{3,x})=0\ \Longleftrightarrow\ x\ge1/2.\quad} \tag{5}
\]
The same threshold holds for \(P\), already proved by Hirche. For \(1/2\le x<4/7\) this is the previously established non-antidegradable NPT zero-capacity interval (not our new priority claim). We do not decide the higher-dimensional zero-capacity threshold for \(d>3\).

The exact source relationship is important. Roofeh–Karimipour [1, §6.3, after Fig.2 and Eq. (89)] ask whether \(Q\) must vanish above the zero of the full maximally mixed coherent information. Prior real-rank restricted coherent-information formulas already yield counterexamples, and He [4] supplies stronger biased-qubit one-use lower bounds close to one half in large dimension; these counterexamples are not claimed first here. Zhu–Wang [2, arXiv:2607.24693v3, Theorem S13] prove \(P=Q=0\) for the single qutrit member \(x=1/2\), with an exact completely positive observable-shadowing certificate, and their Theorem S17 proves its universal activation via a damped-dephasing restriction and single-excitation encoding (Propositions S18–S19, Lemma S20). Hirche [3, arXiv:2610.03706v1, Theorem 5.1] proves the exact full qutrit private-capacity threshold \(P=0\) iff \(x\ge1/2\), and its zero-Q consequence on that half interval, by complete signed lifting and an explicit diagonal information test. Bhalerao–Bhatia–Leditzky's December 15, 2026 preprint [5, §8.3, Eq. (8.11) and following discussion] explicitly credits that private-capacity result and its zero-Q half interval; it does not assert the exact Q-positive threshold for this family. Our new contribution links the private-positive half interval to quantum positivity using a universal support-block criterion extending [2], and extends the diagonal private-information lower threshold to all \(d\ge3\).

For readers who want just the qutrit threshold: apply the criterion in §2 to (4), obtaining activation by **every** \(x>0\) member. For \(0<x<1/2\), Hirche's theorem gives \(P>0\), so this member paired with itself has positive quantum capacity and hence it already has positive quantum capacity individually. For \(x\ge1/2\), his theorem gives \(P=0\) and \(Q\le P\). At \(x=0\) the channel is the identity. Sections 2–4 provide the complete explicit activation proof and the all-dimensional lower bound.

## 2. From a coherent support block to a dephased-erasure channel

### 2.1 An exact qubit restriction without extra resources

Suppose (1). Write
\[
 \sigma_0=N(|g\rangle\langle g|),\quad
 \sigma_1=N(|h\rangle\langle h|),\quad X=N(|g\rangle\langle h|).
\]
The restriction to the two-dimensional input subspace \(\operatorname{span}\{g,h\}\) is a channel by isometric preencoding. Its unnormalized Choi block is positive:
\[
                  \begin{pmatrix}\sigma_0&X\\ X^\dagger&\sigma_1\end{pmatrix}
                         \succeq0. \tag{6}
\]
For any \(w\in S^\perp=\ker\sigma_0\), the vector \(w\oplus0\) has zero expectation against (6). A positive semidefinite matrix annihilates every vector of zero expectation. Thus \(X^\dagger w=0\), equivalently \(P_{S^\perp}X=0\). By (1) there are unit \(v\in S\), \(w\in S^\perp\) with
\[
                              c=\langle v|X|w\rangle\ne0.
\]
These are orthogonal. Complete them to an orthonormal output basis \(\{v,w,e_j\}\). Define a trace-preserving two-level output decoder \(R\) with Kraus operators
\[
            R_0=|0\rangle\langle v|+|1\rangle\langle w|,\qquad
            R_j=|0\rangle\langle e_j|.
 \tag{7}
\]
Their squared adjoint products sum to the output identity, so this is CPTP. Let \(V|0\rangle=g,\ V|1\rangle=h\) be the isometry and \(C=R\circ N\circ(V\,\cdot\,V^\dagger)\). Using \(P_{S^\perp}X=0\) and the support of \(\sigma_0\), direct matrix entries give
\[
 \begin{split}
 C(E_{00})&=E_{00},\\
 C(E_{01})&=c E_{01},\qquad C(E_{10})=\bar c E_{10},\\
 C(E_{11})&=(1-q)E_{00}+qE_{11}+rE_{01}+\bar rE_{10},
 \end{split} \tag{8}
\]
where \(q=\langle w|\sigma_1|w\rangle\) and \(r=\langle v|\sigma_1|w\rangle\). In the cross calculation, the output \(11\) and \(10\) entries vanish from \(P_{S^\perp}X=0\); the output \(00\) entry is the sum of all other diagonal entries of \(X\), namely \(\operatorname{Tr}X=0\) by trace preservation and \(\langle h|g\rangle=0\). Its \(01\) entry is exactly \(c\). The support of \(\sigma_0\) gives output ground state with no coherences. This proves (8) without discarding a possible coherence in \(C(E_{11})\).

By the principal \(2\times2\) minor of the Choi matrix of \(C\) corresponding to \(|0\rangle_A|0\rangle_B\) and \(|1\rangle_A|1\rangle_B\), one has \(q\ge|c|^2\). Hence
\[
                         0<q\le1,\qquad
                         \eta=|c|^2/q\in(0,1] . \tag{9}
\]
The parameters may be extremely small, but are fixed strictly positive real numbers depending only on the channel and selected vectors.

### 2.2 Arbitrarily large logical dimension by one excitation

For every integer \(D\ge1\), encode a \(D\)-dimensional system into \(D\) uses of the qubit input of \(C\) by the isometry
\[
 W_D|j\rangle=|e_j\rangle
   =|0\rangle^{\otimes(j-1)}|1\rangle|0\rangle^{\otimes(D-j)},
        \quad 1\le j\le D,\qquad |{\rm vac}\rangle=|0\rangle^{\otimes D}.
\]
Equation (8) gives, for diagonal code matrix units,
\[
 C^{\otimes D}(|e_j\rangle\langle e_j|)
     =q|e_j\rangle\langle e_j|+(1-q)|{\rm vac}\rangle\langle{\rm vac}|
       +r|{\rm vac}\rangle\langle e_j|
       +\bar r|e_j\rangle\langle{\rm vac}|.
\]
For \(i\ne j\), the offdiagonal unit has one factor \(E_{10}\) and one factor \(E_{01}\); all other inputs are \(E_{00}\), so
\[
       C^{\otimes D}(|e_i\rangle\langle e_j|)
                         = |c|^2 |e_i\rangle\langle e_j|.
\]
Consequently every output lies in the direct sum of the single-excitation sector and the vacuum. Apply the receiver-local pinching between these two sectors, eliminating just the unwanted \(r\)-terms in the diagonal images and leaving the offdiagonal images unchanged. This is CPTP (orthogonal projections onto the two sectors, with an arbitrary completion on their unused orthogonal complement). Identify the excitation sector with \(\mathbb C^D\) and the vacuum with an orthogonal erasure symbol \(|e\rangle\). The exact resulting channel is the dephased-erasure channel
\[
 T^{(D)}_{q,\eta}(\rho)
   =q\big(\eta\rho+(1-\eta)\Delta_D(\rho)\big)
                          \oplus(1-q)\operatorname{Tr}\rho\,|e\rangle\langle e|,
 \tag{10}
\]
where \(\Delta_D\) is complete dephasing in the \(|j\rangle\) basis and \(\eta\) is (9). Indeed this agrees on every matrix unit as computed above. All operations are a local preencoding isometry and a local postdecoding channel using \(D\) independent copies of \(N\). There is no shared randomness, interparty side communication or auxiliary quantum link. This extends the exact damped-dephasing/single-excitation construction of [2, Propositions S18–S19] from their fixed qutrit example to every channel satisfying (1), including the extra coherence allowed in the excited-state output.

## 3. Private codes yield positive coherent information with the helper

We include the entire activation argument for (10), following Zhu–Wang [2, Lemma S20 and Theorem S17], so that strict positivity for arbitrary fixed small \(q,\eta>0\) and the finite resource count are explicit.

Let \(M:A\to B\) be a channel with environment \(E\) in a Stinespring isometry. For a finite ensemble \(\{p_x,\rho_x\}\) of input states (omit zero probabilities), let \(\omega_{XB},\omega_{XE}\) be the corresponding cq output states, \(X\) the classical message label. Set
\[
       a=H(X|E)_{\omega}=H(X)-I(X:E)_{\omega},\qquad
       b=H(X|B)_{\omega}=H(X)-I(X:B)_{\omega}.
\]
Choose a spectral decomposition
\(\rho_x=\sum_{j=1}^{r_x}\lambda_{j|x}|\psi_{xj}\rangle\langle\psi_{xj}|\)
with \(r_x=\operatorname{rank}\rho_x\), positive weights. Let \(C\) be an auxiliary space of dimension \(D=\sum_x r_x\) with basis \(|x,j\rangle\), and put
\[
 |\phi_x\rangle_{AC}=\sum_{j=1}^{r_x}\sqrt{\lambda_{j|x}}\,
                          |\psi_{xj}\rangle_A |x,j\rangle_C,\qquad
                 \rho_{AC}=\sum_x p_x|\phi_x\rangle\langle\phi_x|.
\]
A purification is \(|\Phi\rangle_{XAC}=\sum_x\sqrt{p_x}|x\rangle_X|\phi_x\rangle_{AC}\), where \(X\) is now a quantum reference before the channel. Consider the coherent information of this input through \(M\otimes T_{q,\eta}^{(D)}\), computed as \(S(BC')-S(XBC')\) for its output \(BC'\).

The transmitted and erased outputs of \(T\) have orthogonal flags. Their entropy mixing terms cancel in this difference, so coherent information is the weighted sum of the two branch coherent informations. In the erasure branch \(C\) is traced out, removing every cross term between the distinct \((x,j)\); the remaining \(XB\) state is the classical-quantum \(\omega_{XB}\), giving branch coherent information \(-b\).

In the transmission branch, the channel on \(C\) is \(\eta\operatorname{id}+(1-\eta)\Delta_D\). Denote the states \(XBC\) resulting from \(M\otimes\operatorname{id}\) and \(M\otimes\Delta_D\) by \(\theta_{\rm id}\), \(\theta_{\rm dep}\). In the identity component the full \(XBEC\) state is pure (include the environment \(E\) of \(M\)), and tracing \(C\) removes the cross terms between distinct \(x\)'s in its \(XE\) marginal; that marginal is exactly \(\omega_{XE}\). Its coherent information is therefore
\[
 S(BC)_{\theta_{\rm id}}-S(XBC)_{\theta_{\rm id}}
                    =S(XE)_\omega-S(E)_\omega=a .
\]
In the dephased component \(C\) records \((x,j)\) classically:
\[
 \theta_{\rm dep}
  =\sum_{x,j} p_x\lambda_{j|x}
        |x\rangle\langle x|_X\otimes M(|\psi_{xj}\rangle\langle\psi_{xj}|)_B
                                      \otimes |x,j\rangle\langle x,j|_C.
\]
The label \(X\) is already determined by \(C\), so \(S(BC)=S(XBC)\) and this coherent information is zero.

Entropy concavity on \(BC\) and the upper mixing bound on \(XBC\) give for \(\theta_s=\eta\theta_{\rm id}+(1-\eta)\theta_{\rm dep}\)
\[
 S(BC)_{\theta_s}-S(XBC)_{\theta_s}
     \ge \eta a-h_2(\eta),
\]
where \(h_2\) is the binary entropy in bits, with the continuous endpoint values. Hence the chosen input has
\[
        I_c(\rho_{AC},M\otimes T_{q,\eta}^{(D)})
                  \ge q\eta a-q h_2(\eta)-(1-q)b. \tag{11}
\]
This is precisely the conversion bound of [2, Lemma S20], reproduced here. Its penalty \(h_2(\eta)\le1\) is dimension-independent because it is the entropy bound for the entire binary channel mixture \(\operatorname{id}\) versus \(\Delta_D\), not an entropy cost for all \(D\) dephasing outcomes. No environment measurement result is given to the receiver.

Now if \(P(M)>0\), the ordinary unassisted private coding theorem provides for \(M^{\otimes n}\) a sequence of private codes of positive rate with \(K_n\) equiprobable messages, decoding error \(\epsilon_n\to0\) and Holevo leakage \(I(X:E^n)\to0\). These are precisely the private codes used in [2, proof of Theorem S17]; nothing is conditioned on an external activation resource. For the codeword ensemble,
\[
 a_n=H(X|E^n)=\log K_n-o(1),\qquad
 b_n=H(X|B^n)\le h_2(\epsilon_n)+\epsilon_n\log(K_n-1)=o(\log K_n).
\]
The second inequality is data processing for the decoder and Fano's inequality. Since \(\log K_n\to\infty\), and the two strictly positive parameters \(q,\eta\) in (9) are fixed independent of \(n\), (11) is strictly positive for all sufficiently large \(n\):
\[
           I_c\ge(q\eta-o(1))\log K_n-qh_2(\eta)>0. \tag{12}
\]
For each chosen finite \(n\), the required auxiliary dimension \(D_n=\sum_x\operatorname{rank}\rho_x\) is finite, perhaps extremely large. By §2, \(T_{q,\eta}^{(D_n)}\) requires precisely \(D_n\) uses of \(N\) with local encoding and decoding. Thus (12) gives positive coherent information for a locally encoded/decoded version of one finite block \(M^{\otimes n}\otimes N^{\otimes D_n}\).

To verify the conclusion for \(Q(M\otimes N)\), set \(L=\max(n,D_n)\) and use \(L\) joint copies, feeding unused copies arbitrary fixed pure states. Pure padding contributes zero coherent information and can be ignored; tracing unused outputs and applying the receiver decoder are local output postprocessings, which cannot increase coherent information (conditional entropy data processing). The input encoding is isometric, preserving the reference. Therefore the actual channel \((M\otimes N)^{\otimes L}\) has an input with coherent information at least the strictly positive value in (12), and the regularized coherent-information coding theorem gives
\[
              Q(M\otimes N)\ge L^{-1} I_c>0 .
\]
Even though \(L\) can be large, this is one finite \(L\) and a strictly positive rate. We make no claim of a nonvanishing uniform rate as the blocklength or noise varies. This proves (2).

For \(M=N\) with \(P(N)>0\), alternatively the finite block in (12) uses \(n+D_n\) copies of \(N\) itself, so immediately \(Q(N)\ge I_c/(n+D_n)>0\). Equivalently \(Q(N\otimes N)>0\) contradicts \(Q(N)=0\) by exact grouping of the regularization (the capacity of a channel per pair is \(2Q(N)\)). The reverse \(Q(N)>0\Rightarrow P(N)>0\) is the usual unassisted inequality \(Q(N)\le P(N)\), since reliable quantum communication implies private classical communication. This proves Theorem 1.

## 4. Application to noisy Werner–Holevo channels in every dimension

### 4.1 A direct restriction for every positive noise

Fix \(d\ge3\), \(0<x\le1\), and set \(q=x/(d-1)\), \(u=1-x\). The channel (4) is CPTP with Kraus operators
\[
             K_0=\sqrt u\,I_d,\qquad
             K_{ij}=\sqrt q\,(E_{ij}-E_{ji}),\quad 0\le i<j<d .
 \tag{13}
\]
Indeed \(\sum_{i<j}(E_{ij}-E_{ji})X(E_{ij}-E_{ji})^\dagger=\operatorname{Tr}X\,I_d-X^{\mathsf T}\), and the squared adjoint products sum to \(u I_d+q(d-1)I_d=I_d\). The notation matches the exact sources [1–3]. At \(x=1\) the zero Kraus operator may be dropped, but retaining its empty flag is harmless.

Choose the orthonormal vectors
\[
           |g\rangle=(|0\rangle+i|1\rangle)/\sqrt2,\quad
           |k\rangle=\overline{|g\rangle}=(|0\rangle-i|1\rangle)/\sqrt2,\quad
           |h\rangle=|2\rangle .
\]
The ground output \(\Lambda_{d,x}(|g\rangle\langle g|)\) has kernel exactly \(\operatorname{span}\{|k\rangle\}\), because
\[
 \begin{split}
 \Lambda_{d,x}(|g\rangle\langle g|)
       &=u|g\rangle\langle g|+q(I-|k\rangle\langle k|),\\
 \Lambda_{d,x}(|h\rangle\langle h|)
       &=u|h\rangle\langle h|+q(I-|h\rangle\langle h|),\\
 \Lambda_{d,x}(|g\rangle\langle h|)
       &=u|g\rangle\langle h|-q|h\rangle\langle k|.
 \end{split} \tag{14}
\]
In particular the matrix element from \(k\) into \(h\) across the missing output support is \(-q\ne0\). Thus (1) holds, proving Theorem 2(i). More explicitly choose \(v=h,w=k\) in (7), with a sign on the second output row if desired, and map all remaining orthonormal basis vectors to ground by separate Kraus operators. Then (8) has excitation survival \(q=x/(d-1)>0\), coherence magnitude \(|c|=q\), and \(r=0\). Hence (10) has \(\eta=q\), also strictly positive. For \(d=3,x=1/2\) this reproduces exactly Zhu–Wang's values \(q=c=\eta=1/4\). The same restriction works for every \(d\ge3\) and every \(x>0\), so the universal activation argument applies without needing the special value \(1/2\).

### 4.2 Positive private information for every \(d\ge3\) and \(x<1/2\)

We extend the qutrit diagonal information comparison of Hirche [3, Theorem 5.1 and Eq. (5.3)]. Fix \(0<x<1/2\) and put
\[
             q=x/(d-1),\qquad b=1-x-q.
\]
When the input is diagonal with entries \(p_i\), the receiver output is diagonal with entries \(q+b p_i\). The complementary channel for the Kraus representation (13) has diagonal entries
\[
                  u\operatorname{Tr}\rho=u,\qquad
                           q(p_i+p_j)\quad(i<j),
 \tag{15}
\]
and all offdiagonal entries zero. To check (15), \(\operatorname{Tr}(K_0\rho K_{ij}^\dagger)=0\) for diagonal \(\rho\) because \(K_{ij}\) is offdiagonal; two distinct skew pairs yield zero trace against diagonal \(\rho\) as well, as their squared adjoint overlap has no matching diagonal entry. For a single pair \(K_{ij}^\dagger K_{ij}=q(E_{ii}+E_{jj})\), so the stated population follows. The diagonal formula applies equally to all diagonal traceless variations, with zero scalar \(u\) term.

Let
\[
  s_\varepsilon=\frac{1-2\varepsilon}{d-2},\qquad
  \sigma_\varepsilon=\operatorname{diag}
               (s_\varepsilon,\ldots,s_\varepsilon,\varepsilon,\varepsilon),
       \quad X=\operatorname{diag}(0,\ldots,0,1,-1),\quad 0<\varepsilon<1/2.
\]
The \(d-2\) entries before the final pair are all \(s_\varepsilon\). (For \(d=3\) this is exactly Hirche's background and variation, up to coordinate labelling.) For \(0<x<1/2\) all receiver and complementary probabilities of this faithful background are strictly positive. For a diagonal output probability vector \(p\) and real traceless variation \(y\), write \(F(p;y)=\sum_i y_i^2/p_i\). The respective forms are
\[
 \begin{split}
 F_B(\varepsilon)
       &=\frac{2b^2}{q+b\varepsilon},\\
 F_E(\varepsilon)
       &=\frac{2(d-2)q}{s_\varepsilon+\varepsilon}.
 \end{split} \tag{16}
\]
The receiver variation is nonzero only on the final two entries, with amplitudes \(\pm b\). In the environment variation, neither the scalar flag nor the pair containing both final entries varies; the only nonzero entries correspond to one final entry paired with one of the \(d-2\) earlier entries, giving \(2(d-2)\) entries of magnitude \(q\) with common background \(q(s_\varepsilon+\varepsilon)\). This yields the exact second line of (16), including the multiplicity. As \(\varepsilon\downarrow0\),
\[
                    F_B\longrightarrow 2b^2/q,\qquad
                    F_E\longrightarrow 2q(d-2)^2 .
\]
Here \(b=1-x-q> x-q=q(d-2)>0\) precisely when \(x<1/2\). Thus \(F_B(\varepsilon)>F_E(\varepsilon)\) for all sufficiently small positive \(\varepsilon\).

For any fixed such \(\varepsilon\), choose \(0<|\zeta|<\varepsilon\) sufficiently small and use the equiprobable two input states \(\sigma_\varepsilon\pm\zeta X\). Both are positive trace-one diagonal states. The receiver and environment output ensembles are commuting, with strictly positive average background \(p\). Their Holevo information is
\[
 H(p)-\tfrac12\{H(p+\zeta y)+H(p-\zeta y)\}
          =\frac{\zeta^2}{2\ln 2}\sum_i\frac{y_i^2}{p_i}+O(\zeta^4)
\]
by the Taylor expansion of the classical Shannon entropy (finite-dimensional and the fixed background is strictly positive). The private information of this ensemble is the receiver Holevo information minus the complementary one. By (16) its leading quadratic coefficient is strictly positive, and the remainder is of smaller order for this fixed \(\varepsilon\). Thus a sufficiently small nonzero \(\zeta\) gives strictly positive one-use private information. The regularized private coding theorem gives \(P(\Lambda_{d,x})>0\). Then Theorem 1 applied to the same channel as both factors (or its finite self-use version in §3) yields \(Q(\Lambda_{d,x})>0\). At \(x=0\) the channel is the identity and both capacities are \(\log_2 d>0\), proving Theorem 2(ii).

This proof yields positive quantum capacity arbitrarily close to one half in every fixed dimension \(d\ge3\). It uses a binary **private** information witness, then finite-block self-activation. It does not assert that coherent information is already positive for a single use or that a uniform finite blocklength works as \(x\uparrow1/2\). In particular this all-dimensional strict lower interval goes beyond the near-half restricted one-use examples explicitly treated by He [4], while crediting their exact lower antecedents and the recent activation toolbox.

### 4.3 Exact qutrit upper phase and threshold

For \(d=3\), Hirche [3, Theorem 5.1] gives
\[
 P(\Lambda_{3,x})=0\quad\Longleftrightarrow\quad x\ge1/2,
\]
in the same \(x\)-convention (4); his proof for the zero-private half uses the exact signed-lift certificate of Zhu–Wang at \(x=1/2\), the self-complementary endpoint \(\Lambda_{3,1}\) and closure under convex mixtures. The preceding Theorem 2(ii) gives strict Q positivity for all \(x<1/2\), while \(Q\le P\) gives zero for all \(x\ge1/2\); this proves (5). The earlier private threshold is an essential credited input, not a new proof of that half-interval zero statement.

For comparison, Theorem 5.1 of [3] proves antidegradability exactly for \(x\ge4/7\) and all members NPT, so the interval \(1/2\le x<4/7\) realizes the previously identified zero-Q nonantidegradable NPT channels. The new result supplies their exact lower-noise positivity boundary. Bhalerao–Bhatia–Leditzky [5, §8.3] explicitly discuss this family on the edge of their qutrit Brauer triangle and credit that zero-private/zero-quantum interval; that discussion is not a proof of strict Q positivity throughout its lower complement. Our derivation establishes that strict complement, without assuming a single-use optimizer or evaluating a regularized capacity numerically.

## 5. Boundaries of the results

The theorem identifies the exact qutrit noise threshold and the zero/nonzero equivalence of private and quantum capacities for channels satisfying the support-block criterion. It does not claim that the two capacities are equal as real-valued rates. The all-dimensional result establishes a strict positive interval \(0\le x<1/2\) and the equivalence \(P>0\Leftrightarrow Q>0\) for all \(x>0\) in (4); it does not determine the higher-dimensional zero-private or zero-quantum threshold beyond that interval. In dimension two the channel family (4) is different (a unitary dephasing mixture, and the three-coordinate restriction is unavailable); our all-dimensional assertion is intentionally \(d\ge3\). The support-block theorem (1) concerns a nonzero block from a pure output's support to its kernel, and is not a criterion for every channel with a rank-deficient pure output or for every channel with \(P>0\). The conversion uses only local encoders and decoders, potentially many independent uses; no assisted capacity is substituted for unassisted capacity. All positivity claims refer to a strictly positive coherent information from one **finite block**, divided by its finite number of uses.

Exact current primary sources [2,3,5] were directly read. Initial broad registry/current/own-title scan found He [4] as the exact nearby prior (directly read), the recent qutrit private/shadowing thresholds and activation certificate [2,3], and the recent broad Brauer-channel study [5]; no matching general support-block activation or exact qutrit positive-quantum half interval theorem was found. Independent cold mathematical reconstruction passed, including the complete coding and all-dimensional diagonal Fisher arguments. A fresh live registry screen (World Research State 14,045 entries and AIRR 5,269 entries), own recursive-path screen and targeted current primary-source search likewise found no exact matching general activation or positive-quantum qutrit half-interval theorem; the exact antecedents above are explicitly credited.

## References

[1] S. Roofeh and V. Karimipour, The noisy Werner–Holevo channel and its properties (noisy Landau–Streater/Werner–Holevo channel in arbitrary dimensions), [arXiv:2402.07700v5](https://arxiv.org/abs/2402.07700v5), Phys. Rev. A 109, 052620 (2024), definition of family and §6.3 capacity question.

[2] C. Zhu and X. Wang, Quantum incapacity from observable shadows, [arXiv:2607.24693v3](https://arxiv.org/abs/2607.24693v3), October 5, 2026 revision. Qutrit exact zero capacities at \(x=1/2\), Theorem S13; universal activation of that fixed qutrit, Theorem S17, Propositions S18–S19 and Lemma S20 (the private-to-coherent-information conversion), actual supplementary sections S6.1–S6.3.

[3] C. Hirche, Quantum estimation, channel orders, and private capacity, [arXiv:2610.03706v1](https://arxiv.org/abs/2610.03706v1), October 2, 2026, Theorem 5.1 and Eq. (5.3). Exact qutrit private threshold \(1/2\), complete-order and antidegradability thresholds and the qutrit diagonal test. Directly credited input to the zero-Q half interval; its positive-private result is also consistent with our explicit all-d test.

[4] Z. He, Biased logical qubits above the maximally mixed threshold of noisy Werner–Holevo channels, [WRS-P005685-v1](https://worldresearchstate.com/research/papers/WRS-P005685/v/1/paper.pdf), 2026. Explicit prior large-d biased-qubit one-use coherent information near one half and prior negative answer to the maximally mixed threshold question. Not an exact all-d positivity or qutrit Q threshold theorem.

[5] S. Bhalerao, M. Bhatia and F. Leditzky, On the capacities of orthogonally covariant quantum channels, [arXiv:2612.25015v1](https://arxiv.org/abs/2612.25015v1), December 15, 2026, §8, Eq. (8.11) and discussion. Exact source on the general Brauer family, explicitly credits the qutrit private/antidegradability thresholds and zero-Q interval.

[6] I. Devetak, The private classical capacity and quantum capacity of a quantum channel, IEEE Trans. Inf. Theory 51 (2005), 44–55, DOI [10.1109/TIT.2004.839515](https://doi.org/10.1109/TIT.2004.839515). Standard private and quantum coding theorem used in [2] and §3 here.
