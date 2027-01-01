# Exact single-use quantum-capacity classification at balanced bosonic attenuation with arbitrary normal pure environments

## Abstract

A balanced bosonic beam splitter, with the same transmissivity \(1/2\) on any finite number of mode pairs and a fixed arbitrary normal pure environment, has positive quantum capacity if and only if the environment is not invariant under parity about a phase-space point. Whenever capacity is positive, some finite-photon-support single-use input already has positive coherent information; this also gives positive capacity at every positive signal-energy budget. In the zero case the channel is selfcomplementary up to a fixed output unitary and hence both quantum and private capacities vanish. The proof extends the finite-field entropy-expansion mechanism of Xiong–Kim–Zhao–Fei [1] to the infinite oscillator Hilbert space using broad finite-photon cutoffs and trace-controlled Weyl perturbations. For finite-energy environments, balanced output entropies with their common diverging logarithmic terms subtracted approach tracial Weyl entropy functionals; for general normal environments a finite-label entropy comparison gives the same functionals. Equality of the latter recovers all local phase characters by cubic terms and extends them to arbitrary nonzero characteristic-function labels by collinear repeated-label cycles. No analyticity of the environmental characteristic function and no global nonvanishing assumption are needed. Finite energy gives a quantitative cutoff estimate and a direct output-entropy expansion; a finite-label Holevo interpolation then removes the environmental-energy hypothesis entirely, without subtracting possibly infinite individual entropies. The parity obstruction and the single-mode antidegradability characterization have antecedents [2,3]; we specifically establish the converse at the level of single-use coherent information and actual capacity for arbitrary normal pure environments, in any finite number of mode pairs.

## 1. Channels and statements

We first prove the theorem with finite environmental energy, obtaining an explicit polynomial trace cutoff rate and direct entropy limit. Section 7 removes this restriction using only finite-label Holevo information; the resulting classification is for every normal pure environment, whether or not its mean photon number is finite.

Fix \(s\geq1\) oscillator modes on the signal and on the environment, each with Hilbert space \(\mathcal H=\ell^2(\mathbb N_0^s)\). Let \(\mathcal N=\sum_{a=1}^s a_a^\dagger a_a\) be total photon number. The environment \(\sigma=|\psi\rangle\langle\psi|\) is fixed independently of the input, pure, and satisfies
\[
E_\sigma=\operatorname{Tr}(\sigma\mathcal N)<\infty.
\]
No assumption of Fock support, parity, Gaussianity, product form, or analyticity is made. For \(z\in\mathbb R^{2s}\), write \(W(z)\) for Weyl unitaries with convention
\[
W(z)^*=W(-z),\qquad W(z)W(w)=e^{-i\omega(z,w)/2}W(z+w),
\tag{1}
\]
where \(\omega\) is the standard nondegenerate symplectic form. We use \(\chi_\rho(z)=\operatorname{Tr}(\rho W(-z))\). The normalization of \(z\) is such that phase-space translations are the unitaries \(W(z)\); the corresponding complex mode displacements are fixed linear functions of \(z\). Let \(\Pi=(-1)^{\mathcal N}\), so that \(\Pi W(z)\Pi=W(-z)\). Parity about a phase-space point \(c\) is
\[
A(c)=W(c)\Pi W(c)^*.
\tag{2}
\]

Apply balanced beam splitters to each pair, in the convention that the first output annihilator is \((a_a+b_a)/\sqrt2\) and the second is \((-a_a+b_a)/\sqrt2\). The first output defines the signal channel \(\Phi_\sigma\). Apply parity to the second output so that its annihilator becomes \((a_a-b_a)/\sqrt2\); this does not change entropy or capacities. Its channel is then precisely \(\Phi_{\sigma^-}\) where \(\sigma^-=\Pi\sigma\Pi\). Indeed the Weyl characteristic of either output is obtained by substituting the appropriate linear image under the beam-splitter unitary. In particular
\[
\chi_{\Phi_\sigma(\rho)}(z)=\chi_\rho(z/\sqrt2)\chi_\sigma(z/\sqrt2),
\quad
\chi_{\Phi_{\sigma^-}(\rho)}(z)=\chi_\rho(z/\sqrt2)\chi_\sigma(-z/\sqrt2).
\tag{3}
\]
Since the environment is pure, \(\Phi_{\sigma^-}\) is a complementary channel. Write
\[
I_c(\rho,\Phi_\sigma)= S(\Phi_\sigma(\rho))-S(\Phi_{\sigma^-}(\rho)),
\tag{4}
\]
where \(S=-\operatorname{Tr}\rho\log\rho\) is in natural units. For finite input energy both entropies are finite by total-number conservation and the Gibbs entropy bound.

**Theorem 1.** For every such pure finite-energy environment, the following conditions are equivalent:

(i) \(A(c)\sigma A(c)=\sigma\) for some \(c\in\mathbb R^{2s}\).

(ii) \(\Phi_\sigma\) and its complement are related by a fixed output unitary, and hence the channel is antidegradable.

(iii) The quantum capacity is zero.

(iv) The private capacity is zero.

(v) No finite-photon-support input has strictly positive single-use coherent information.

The equivalence of vanishing capacities with (i) also holds at every strictly positive energy budget imposed per use in the usual block-average sense (even a maximum total photon-number budget across the block is sufficient in the positive direction). If (i) fails, a positive single-use witness exists with finite photon support. By padding a finite-energy witness with vacuum uses, a strictly positive achievable rate exists at every positive mean-energy budget. No assertion of additivity or of a sharp positive rate is made.

The proof of the difficult implication (v)\(\Rightarrow\)(i) is entirely operator-theoretic and uses finite-support inputs of a special broad-cutoff form. The remaining implications, including coding under a budget, are given in Section 6.

## 2. Extension of the attenuation map to bounded operators

We first give the useful formulas for a general transmissivity \(0<\tau<1\), with signal and environment each of \(s\) modes. The ordinary input-output map \(\Phi_\sigma^{(\tau)}\) on trace-class operators extends to a normal completely positive map on bounded operators, with
\[
\Phi_\sigma^{(\tau)}(I)=\tau^{-s}I,\qquad
\Phi_\sigma^{(\tau)}(W(\xi))
=\tau^{-s}\chi_\sigma\left(\sqrt{(1-\tau)/\tau}\,\xi\right)W(\xi/\sqrt\tau).
\tag{5}
\]
The map in (5) is the extension of the Schrödinger map, not its usual Heisenberg adjoint.

For the first identity, use the coherent-state resolution of identity and displacement covariance. In the usual complex coherent-amplitude normalization, \(\int |\alpha\rangle\langle\alpha|\,d^{2s}\alpha/\pi^s=I\) weakly. For the output of a coherent state displaced by amplitude \(\alpha\), covariance gives the output of vacuum conjugated by the displacement \(\sqrt\tau\,\alpha\). Integrating and changing variables yields \(\tau^{-s}I\), using the displacement-twirl identity \(\int D(\beta) T D(\beta)^*\,d^{2s}\beta/\pi^s =(\operatorname{Tr}T)I\) weakly for positive trace-class \(T\). This identity is the ordinary orthogonality relation for Weyl operators (equivalently integrate a rank-one kernel in position representation and then sum its spectral decomposition). All integrals of nonnegative matrix elements and both resolutions are justified by monotone convergence. One can equivalently use a Kraus family \(K_\ell\) from the beam splitter, with \(\sum_\ell K_\ell^*K_\ell=I\). The resulting \(\sum_\ell K_\ell K_\ell^*=\tau^{-s}I\) means the same Kraus formula defines a normal bounded completely positive map on all bounded operators, agreeing with the trace-class map there. This justifies the extension without a formal infinite trace.

For the second identity, denote by \(\Psi\) the predual of this bounded extension; it maps trace-class operators to trace-class operators. For trace-class \(T,F\), the Weyl Plancherel formula and the usual characteristic identity
\[
\chi_{\Phi_\sigma^{(\tau)}(F)}(z)=\chi_F(\sqrt\tau\,z)\chi_\sigma(\sqrt{1-\tau}\,z)
\]
give
\[
\begin{aligned}
\operatorname{Tr}[\Psi(T)F]
&=\operatorname{Tr}[T\Phi_\sigma^{(\tau)}(F)]\\
&=(2\pi)^{-s}\tau^{-s}\int_{\mathbb R^{2s}}
\chi_T(-\xi/\sqrt\tau)
\chi_\sigma(\sqrt{(1-\tau)/\tau}\,\xi)\chi_F(\xi)\,d\xi .
\end{aligned}
\tag{6}
\]
Here the standard real-coordinate Weyl normalization in (1) is used, and the product is integrable by Hilbert-Schmidt Plancherel and Cauchy-Schwarz. By the same trace formula, uniqueness of the Hilbert-Schmidt Weyl transform and then continuity of the characteristic functions, (6) identifies \(\chi_{\Psi(T)}(-\xi)\) pointwise with the multiplier of \(\chi_F(\xi)\) in (6), including \(\tau^{-s}\). As \(\chi_{\Psi(T)}(-\xi)=\operatorname{Tr}[T\Phi_\sigma^{(\tau)}(W(\xi))]\), the trace-class duality proves (5). All these identities also hold for mixed environments; purity is not needed in this section.

At balance put \(\mathcal L_\sigma=2^{-s}\Phi_\sigma\) on bounded operators. It is unital and completely positive. From (5),
\[
\mathcal L_\sigma(W(\xi))=\chi_\sigma(\xi)W(\sqrt2\,\xi),\qquad
\mathcal L_{\sigma^-}(W(\xi))=\overline{\chi_\sigma(\xi)}W(\sqrt2\,\xi).
\tag{7}
\]

## 3. Broad cutoff approximation

For integer \(N\geq1\) let \(P_N\) project onto one-mode photon numbers \(0,\ldots,N-1\) in every signal mode, so \(\operatorname{rank}P_N=N^s\). Write \(P_M\) for the same product cutoff on either output. In what follows
\[
M=M_N=\left\lceil N/2+N^{7/8}\right\rceil,\qquad d_N=N^s,\quad d_M=M^s .
\tag{8}
\]

### Lemma 2 (output concentration)

For either environmental state \(\sigma\) or \(\sigma^-\), the normalized output \(\rho_N^0=\Phi_\sigma(P_N/d_N)\) satisfies
\[
\operatorname{Tr}[(I-P_M)\rho_N^0]=O(N^{-1/8})
\tag{9}
\]
as \(N\to\infty\), with constants depending only on \(s,E_\sigma\).

**Proof.** Project the environment onto total photon numbers at most \(L_N=\lfloor N^{1/4}\rfloor\) and normalize, calling the resulting state \(\sigma_N\). The discarded probability is at most \(E_\sigma/(L_N+1)\) by Markov's inequality. By the gentle measurement bound, the trace-norm distance to \(\sigma_N\) is \(O(N^{-1/8})\) (for a pure state this also follows directly from the overlap; the estimate holds mixed as well). For sufficiently large \(N\) the normalization is well-defined. Propagation through a channel and measurement of the output projection cannot increase this error.

In the truncated environment, consider a fixed mode pair. The signal marginal \(P_N^{(1)}/N\) is diagonal in number. The output photon-number distribution in the mode depends only on the diagonal of the environmental marginal: for a fixed signal number \(n\), two different environmental numbers \(k,k'\) give different total photon numbers in that pair, so an output-number measurement (which commutes with total pair photon number) has zero cross term. Other pairs can be traced out since the beam splitter is a product; internal correlations of the environment do not change this marginal argument. Thus it suffices to treat product number vectors \(|n\rangle|k\rangle\), \(n<N\), \(k\leq L_N\).

In either output port the number operator has mean \((n+k)/2\) and variance \((2nk+n+k)/4\). Indeed at balance it is one half the sum of the two number operators plus or minus one half the hopping term \(a^\dagger b+b^\dagger a\); the term has zero expectation and its square has expectation \(2nk+n+k\). The mean is at most \(N/2+N^{1/4}/2\) and the variance is \(O(N^{5/4})\). Chebyshev's inequality bounds the probability of number at least \(M\) by \(O(N^{-1/2})\), since the distance from the mean is at least a positive multiple of \(N^{7/8}\). Union bound over the \(s\) commuting output-number cutoffs gives \(O_s(N^{-1/2})\). Restoring the original environment contributes \(O(N^{-1/8})\). \(\square\)

We will compare normalized outputs of finite Weyl perturbations with normalized compressions of their bounded-operator images. In fact the comparison works for any fixed bounded strictly positive operator \(A\):
\[
aI\leq A\leq bI\quad\text{with }0<a\leq b<\infty.
\]
Define
\[
\rho_N(A)=\frac{P_NAP_N}{\operatorname{Tr}(P_NAP_N)},\qquad
\widehat\rho_M(A;\sigma)
=\frac{P_M\mathcal L_\sigma(A)P_M}
{\operatorname{Tr}(P_M\mathcal L_\sigma(A)P_M)}.
\tag{10}
\]
The compression in (10) is viewed as a positive operator on the whole output space, extended by zero outside \(P_M\).

**Lemma 3 (trace and entropy comparison).** For either environment \(\sigma,\sigma^-\) and any such \(A\),
\[
\|\Phi_\sigma(\rho_N(A))-\widehat\rho_M(A;\sigma)\|_1=O(N^{-1/16}),
\qquad
S(\Phi_\sigma(\rho_N(A)))-S(\widehat\rho_M(A;\sigma))\longrightarrow0 .
\tag{11}
\]
The constants can depend on \(a,b,s,E_\sigma\), but not on \(N\).

**Proof.** Write \(\Phi=\Phi_\sigma\) and \(Q_N=I-P_N\). The trace of \(X_N=\Phi(P_NAP_N)\) lies between \(a d_N\) and \(b d_N\), by trace preservation. Since \(0\leq X_N\leq b\Phi(P_N)\), Lemma 2 shows
\[
\operatorname{Tr}[(I-P_M)X_N]\leq O(b d_N N^{-1/8}).
\]
The gentle projection bound (or the Hilbert-Schmidt factorization of the two off-diagonal blocks and the tail block) then gives
\[
\|X_N-P_M X_N P_M\|_1=O(d_N N^{-1/16}).
\tag{12}
\]
Next let
\[
D_N=\operatorname{Tr}[P_M\Phi(Q_N)P_M].
\]
The bounded extension identity \(\Phi(I)=2^sI\) and (9) imply
\[
0\leq D_N=2^sd_M-d_N+\operatorname{Tr}[(I-P_M)\Phi(P_N)]
=O(d_N N^{-1/8}),
\tag{13}
\]
since \(2^s M^s-N^s=O_s(N^{s-1/8})\).

For completeness, for a bounded normal completely positive map with Stinespring form \(\Phi(B)=V^*\pi(B)V\), and finite-rank projection \(P\), the following trace-norm Cauchy-Schwarz inequality holds:
\[
\|P\Phi(B^*C)P\|_1
\leq \sqrt{\operatorname{Tr}[P\Phi(B^*B)P]}\,
\sqrt{\operatorname{Tr}[P\Phi(C^*C)P]}.
\tag{14}
\]
This is the trace-ideal product inequality for \(\pi(B)VP\) and \(\pi(C)VP\), both Hilbert-Schmidt. Now
\[
A-P_NAP_N=Q_N A+P_N A Q_N.
\]
Use (14) with \(P=P_M\), \(B=Q_N,C=A\) for the first term, and \(B=A P_N,C=Q_N\) for the second. Both terms contain a factor \(D_N^{1/2}\) and the other factor is at most \(b(2^s d_M)^{1/2}\), since \(A^2\leq b^2I\) and \(P_NA^2P_N\leq b^2I\). Hence
\[
\|P_M\Phi(A)P_M-P_M X_NP_M\|_1=O(d_N N^{-1/16}).
\tag{15}
\]
Combining (12),(15), and normalizing the two positive operators (their traces differ by at most the trace norm and \(\operatorname{Tr}X_N\geq a d_N\)) proves the trace estimate. The normalization of \(P_M\Phi(A)P_M\) equals that of \(P_M\mathcal L_\sigma(A)P_M\).

To pass to entropy, both states have total mean photon number \(O(N)\). The first is an output of a signal supported in \(P_N\), so the total input photon number of the joint state has expectation at most \(s(N-1)+E_\sigma\), and the beam splitter conserves it. The second is supported in \(P_M\). A direct continuity argument in this setting is as follows. For any state with total mean \(\leq C N\), project onto total photon numbers \(\leq \lceil N^2\rceil\). Its discarded probability \(p\) is \(O(1/N)\). Binary pinching changes entropy by between zero and \(h_2(p)\): implement it by a binary flag, whose marginal entropy is \(h_2(p)\), and use subadditivity and the entropy of the joint isometric image. The entropy of the pinched state is \(h_2(p)+(1-p)S(\rho_\mathrm{low})+p S(\rho_\mathrm{high})\), with normalized blocks. The low block has dimension no larger than \((\lceil N^2\rceil+1)^s\) and entropy \(O(\log N)\). The high block has total mean at most \(CN/p\); by the thermal maximum-entropy formula its entropy is bounded by \(s g(CN/(sp))\), where \(g(x)=(x+1)\log(x+1)-x\log x\). Thus
\[
|S(\rho)-S(\rho_\mathrm{low})|
\leq h_2(p)+p\,O(\log N)+p\,s g(CN/(sp))+h_2(p)=o(1).
\]
For the last conclusion use \(g(x)\leq 1+\log(1+x)\) and the monotonicity of the perspective \(p\log(1+CN/(sp))\) for \(p>0\); \(p=0\) is understood by continuity. The two normalized low blocks from (11) have trace distance \(O(N^{-1/16})\), by trace-norm contraction of compression and the normalization estimate. Their entropy difference tends to zero by the finite-dimensional entropy-continuity bound, since the logarithm of their common dimension is \(O(\log N)\). The result follows. \(\square\)

The proof makes no demand for a higher moment of the environment. It also does not assume environmental independence across the \(s\) pairs: the marginal concentration estimate relies only on finite total mean. The use of a polynomially small error, rather than just convergence in trace norm, ensures that the diverging output entropy is handled correctly.

## 4. The tracial finite Weyl-polynomial limit

For a finite linear combination of Weyl operators \(H=\sum_{\xi\in F}h_\xi W(\xi)\), define \(t(H)=h_0\), with a missing coefficient interpreted as zero after grouping equal labels. By (1) products are again finite combinations, and \(t\) is tracial on this algebra: in pair products the only identity contributions have opposite labels and the corresponding phase is 1. We establish the cutoff limit directly, including positivity and boundedness where used.

**Lemma 4.** For any fixed finite collection \(H_1,\ldots,H_k\) of bounded Weyl polynomials,
\[
\lim_{M\to\infty}\frac{1}{M^s}\operatorname{Tr}
[P_M H_1P_M H_2P_M\cdots P_M H_kP_M]
=t(H_1 H_2\cdots H_k).
\tag{16}
\]
In particular the normalized compression trace of any fixed polynomial tends to its identity coefficient.

**Proof.** First consider a fixed one-mode displacement \(D(\alpha)\). On a number vector \(|n\rangle\) the photon-number distribution after displacement has mean \(n+|\alpha|^2\) and variance \(|\alpha|^2(2n+1)\). This follows by conjugating number by the displacement, replacing \(a\) by \(a+\alpha\), and taking the two moments. For \(n\leq M-M^{3/4}\), Chebyshev bounds the probability of output number \(\geq M\) by \(O_\alpha(M^{-1/2})\). For the remaining \(O(M^{3/4}+1)\) values of \(n<M\) use the trivial bound 1. The average crossing probability therefore tends to zero. The same is true for product \(s\)-mode displacements by summing the marginal crossing probabilities, starting from the uniform product number distribution. Thus, with \(D_M=M^s\),
\[
\|(I-P_M) W(\xi)P_M\|_2^2=o(D_M),\qquad
\|[P_M,W(\xi)]\|_2=o(\sqrt{D_M}).
\tag{17}
\]
The second follows from the first applied to both \(\xi\) and \(-\xi\); \(\|\cdot\|_2\) here is the Hilbert-Schmidt norm. Consequently \(\|W(\eta)P_MW(\eta)^*-P_M\|_1=o(D_M)\): the difference has rank at most \(2D_M\) and Hilbert-Schmidt norm \(o(\sqrt{D_M})\).

For \(\xi\neq0\), choose \(\eta\) with \(e^{i\omega(\xi,\eta)}\neq1\), possible by nondegeneracy. From Weyl conjugation, trace cyclicity and the preceding difference estimate,
\[
|1-e^{i\omega(\xi,\eta)}|\,
|\operatorname{Tr}(P_M W(\xi))|
\leq \|W(\eta)P_M W(\eta)^*-P_M\|_1=o(D_M).
\]
For \(\xi=0\), the trace is \(D_M\). This proves the one-product trace limit. Finally, because any fixed finite Weyl polynomial has commutator \(o(\sqrt{D_M})\) with the cutoff by (17), one can remove each intermediate cutoff in (16) at a cost \(o(D_M)\). More explicitly, at each replacement the difference is a trace with a factor \(P_M H_j(I-P_M)\), of Hilbert-Schmidt norm \(o(\sqrt{D_M})\), multiplied by fixed bounded operators and an end factor \(P_M\) of Hilbert-Schmidt norm \(\sqrt{D_M}\). The Hilbert-Schmidt trace inequality and finitely many replacements prove the claim. \(\square\)

We now set \(A=I+\epsilon H\), where \(H\) is any selfadjoint finite Weyl polynomial with \(h_0=0\), and \(\epsilon\) is real with \(|\epsilon|\|H\|<1/2\). Then \(A\) strictly positive and \(a,b\) in Lemma 3 may be taken as \(1/2,3/2\). Denote \(K_\sigma=\mathcal L_\sigma(H)\), another selfadjoint finite Weyl polynomial, with zero identity coefficient and \(\|K_\sigma\|\leq\|H\|\) by unital positivity. Let \(B_M=P_M K_\sigma P_M\) on the \(D_M\)-dimensional range \(P_M\), and \(C_M=I_{P_M}+\epsilon B_M\). The normalized state in (10) is \(C_M/\operatorname{Tr} C_M\), giving
\[
S(\widehat\rho_M(I+\epsilon H;\sigma))
=\log D_M+\log t_M(C_M)-\frac{t_M(C_M\log C_M)}{t_M(C_M)},
\qquad
t_M=D_M^{-1}\operatorname{Tr}_{P_M}.
\tag{18}
\]
Lemma 4 gives \(t_M(C_M)\to1\) and \(t_M(B_M^k)\to t(K_\sigma^k)\) for every fixed \(k\). The norm-convergent series of \((1+x)\log(1+x)\) for \(|x|<1\) is
\[
(1+x)\log(1+x)=x+\sum_{k=2}^{\infty}\frac{(-1)^k}{k(k-1)}x^k .
\tag{19}
\]
Because the normalized moments are bounded in absolute value by \(\|H\|^k\), the series is uniformly summable and can be passed to the limit in (18). Thus, combining Lemma 3 and (18),
\[
\lim_{N\to\infty}
\big[
S(\Phi_\sigma(\rho_N(I+\epsilon H)))-\log d_{M_N}
\big]
=-\sum_{k=2}^{\infty}\frac{(-1)^k\epsilon^k}{k(k-1)}
\,t(K_\sigma^k).
\tag{20}
\]
All entropy and trace limits in (20) are ordinary state limits, with the explicit common diverging term subtracted. No infinite maximally mixed state or algebraic entropy of an unnormalizable state is asserted.

## 5. Equality of entropy forces displaced parity

Suppose condition (v) of Theorem 1 holds. For every finite-support input \(\rho\), both it and \(\Pi\rho\Pi\) have finite support, and from (3)
\[
I_c(\Pi\rho\Pi,\Phi_\sigma)=-I_c(\rho,\Phi_\sigma).
\tag{21}
\]
Indeed conjugating the receiver output of \(\Phi_{\sigma^-}(\rho)\) by parity gives \(\Phi_\sigma(\Pi\rho\Pi)\), and conversely. Since both coherent informations are nonpositive by (v), both must be zero. Apply this exact equality to \(\rho_N(I+\epsilon H)\) for every \(N\), and use (20) for the two environments to obtain
\[
\sum_{k=2}^\infty\frac{(-1)^k\epsilon^k}{k(k-1)}
\left[t(K_\sigma^k)-t(K_{\sigma^-}^k)\right]=0
\]
for all sufficiently small real \(\epsilon\). Analytic uniqueness of the convergent power series yields
\[
t((\mathcal L_\sigma H)^k)=t((\mathcal L_{\sigma^-}H)^k)
\quad\text{for every }k\geq2
\tag{22}
\]
and every selfadjoint finite Weyl polynomial \(H\) with zero identity coefficient. The proof will use a local cubic condition and certain higher collinear cycles.

Let
\[
\chi(\xi)=\chi_\sigma(\xi),\qquad
\Omega_\chi=\{\xi:\chi(\xi)\neq0\},\qquad
r(\xi)=\frac{\overline{\chi(\xi)}}{\chi(\xi)} \quad(\xi\in\Omega_\chi).
\tag{23}
\]
The characteristic function is continuous (strong continuity of Weyl unitaries and trace class), \(\chi(0)=1\), and \(\chi(-\xi)=\overline{\chi(\xi)}\). Thus \(r\) is continuous on the open set \(\Omega_\chi\), is unimodular, and \(r(-\xi)=r(\xi)^{-1}\). A whole neighborhood of 0 lies in \(\Omega_\chi\).

We record carefully how to extract tuple conditions from (22). For any finite set of nonzero labels closed under sign, choose one representative of each \(\{\xi,-\xi\}\). The general selfadjoint Weyl polynomial supported there is
\[
H=\sum_{\xi\text{ representative}}\big(a_\xi W(\xi)+\overline{a_\xi}W(-\xi)\big),\qquad a_\xi\in\mathbb C.
\]
The equations (22) are polynomial identities in the real and imaginary parts of these arbitrary coefficients. Consequently the coefficients of monomials in the variables \(a_\xi,\overline{a_\xi}\) agree separately, since this is an invertible complex linear change from the formal real and imaginary variables. For any ordered multiset of nonzero labels \(\xi_1,\ldots,\xi_k\) summing to zero, with no ambiguity from grouping equal labels, the coefficient of the corresponding monomial on the receiver side is
\[
\left(\prod_{j=1}^k\chi(\xi_j)\right)
\sum_{\text{distinct orderings }\pi}
\exp\left(-i\sum_{u<v}\omega(\xi_{\pi(u)},\xi_{\pi(v)})\right).
\tag{24}
\]
This formula follows from (7), (1) and the identity coefficient \(t\); the factor of 2 from the output labels \(\sqrt2\,\xi\) cancels the half in (1). It applies with repeated labels and with both signs of a label: the monomial determines the multiset of all labels, and the sum counts each distinct ordering once. The complementary side has \(\overline{\chi}\) in place of \(\chi\), with exactly the same ordering sum. Whenever this sum and all the characteristic factors are nonzero, (22) therefore implies
\[
\prod_{j=1}^k r(\xi_j)=1.
\tag{25}
\]

### Local character

For small nonzero \(\xi,\eta\) and \(\zeta=-\xi-\eta\) nonzero, first assume the three labels are pairwise distinct up to sign, a dense condition in the neighborhood. The symplectic phase sum of the ordering \(\xi,\eta,\zeta\) equals \(\omega(\xi,\eta)\), since the sum of the three labels vanishes. Cyclic permutations preserve it and reversal negates it. Thus the ordering sum in (24) is \(6\cos(\omega(\xi,\eta))\). On taking the neighborhood of 0 sufficiently small this is nonzero. Equation (25) gives
\[
r(\xi+\eta)=r(\xi)r(\eta)
\tag{26}
\]
whenever \(\xi,\eta,\xi+\eta\) are in that small ball; the exceptional coincidences and zero cases follow by continuity from the dense generic tuples (or directly from \(r(0)=1\) and reflection when appropriate).

Select a still smaller ball so that \(r\) has a continuous real argument \(\theta\) there with \(\theta(0)=0\) and \(|\theta|<\pi/4\). Then (26) implies actual additive equality \(\theta(\xi+\eta)=\theta(\xi)+\theta(\eta)\) in this ball, rather than equality merely modulo \(2\pi\), because their difference has magnitude less than \(3\pi/4\). A continuous locally additive function on a real vector ball is a linear functional there. For clarity, along each coordinate line the usual rational subdivision and continuity imply linearity on the small segment. On a sufficiently small cube, decompose a vector into coordinate pieces, whose partial sums stay in the ball, and add their values; this yields a real linear functional \(\ell\) on a neighborhood of 0. Hence \(r(\xi)=e^{i\ell(\xi)}\) near zero.

### Global character, including disconnected characteristic support

Let \(\xi\in\Omega_\chi\setminus\{0\}\) be arbitrary. Choose an integer \(m\geq2\) large enough that \(\xi/m\) lies in the above small neighborhood. Consider the multiset
\[
\xi,\underbrace{-\xi/m,\ldots,-\xi/m}_{m\text{ copies}}.
\tag{27}
\]
All labels are nonzero, both participating magnitudes have nonzero characteristic factors, and they are collinear, so every symplectic phase in (24) is zero. The ordering sum is exactly \(m+1\), positive. Equation (25) for \(k=m+1\) yields
\[
r(\xi)=r(\xi/m)^m=e^{i\ell(\xi)}.
\tag{28}
\]
At zero this is trivial. At labels where \(\chi=0\), the identity \(\overline{\chi}=e^{i\ell}\chi\) holds automatically. Thus it holds everywhere on real phase space. This is the step that avoids assuming nonvanishing of the characteristic function beyond a small neighborhood. It also requires no moment expansion of the characteristic function.

By nondegeneracy of the symplectic form, there is a phase-space point \(c\) such that
\[
\ell(\xi)=2\omega(c,\xi).
\tag{29}
\]
Using (1), parity conjugation, and (2), one checks
\[
A(c)W(z)A(c)=e^{2i\omega(c,z)}W(-z).
\tag{30}
\]
For example \(A(c)=W(2c)\Pi\), and \(W(2c)W(-z)W(2c)^*=e^{2i\omega(c,z)}W(-z)\). Therefore
\[
\chi_{A(c)\sigma A(c)}(\xi)
=e^{-2i\omega(c,\xi)}\chi_\sigma(-\xi)
=e^{-2i\omega(c,\xi)}\,\overline{\chi(\xi)} .
\tag{31}
\]
Equations (28), (29), and (31) give equality of all characteristics. Weyl uniqueness for trace-class states (e.g. their Hilbert-Schmidt transforms) implies \(A(c)\sigma A(c)=\sigma\). This proves (v)\(\Rightarrow\)(i). For a pure environment the condition means its vector is an eigenvector of the Hermitian unitary \(A(c)\), with eigenvalue \(+1\) or \(-1\).

## 6. Parity obstruction, capacities and budgets

For completeness, parity symmetry in (i) is sufficient without any finite-energy restriction. Indeed \(A(c)\sigma A(c)=\sigma\) is equivalent to \(\sigma^-=W(2c)^*\sigma W(2c)\) by \(A(c)=W(2c)\Pi\). A fixed displacement in the environment creates only fixed displacements on the two output ports, scaled by their environment coefficients. Thus, from (3), \(\Phi_{\sigma^-}\) is a fixed output displacement conjugation of \(\Phi_\sigma\). For pure \(\sigma\) this means the actual complement, including the allowed parity rotation on the second port, is related to the receiver by a fixed unitary. This is the selfcomplementary case; the channel is antidegradable, and antidegradable channels have zero quantum and private capacities. The latter statements follow from no cloning and from environmental ability to reproduce the receiver's entire classical decoding statistics, respectively (or from the standard data-processing inequalities for their regularized information expressions). This proves the implication from (i) to (ii), (iii), (iv).

If condition (v) fails, there is some finite-photon-support input \(\rho\) with positive coherent information \(c_0>0\), by its very negation. In fact the proof above shows such a witness is among the probes (10) with \(A=I+\epsilon H\), or their parity conjugates, whenever the environment is not displaced-parity invariant. The usual unassisted quantum coding theorem [4] gives a strictly positive asymptotic rate from positive single-use coherent information. One can reduce precisely to a finite-dimensional coding theorem if desired: restrict the input to the finite-dimensional photon support of \(\rho\), purify it using a finite-dimensional reference, and truncate the receiver to a sufficiently large photon cutoff with a replacement flag for the discarded component. The probability of discarded photons tends to zero (the fixed purification has a finite-energy receiver marginal here), so the output-reference joint states converge in trace norm after embedding the flagged output back into an enlarged output space. The conditional entropy with a fixed finite-dimensional reference is uniformly continuous in trace norm, independently of receiver dimension, so the coherent information of this receiver-postprocessed finite-dimensional channel remains positive for a sufficiently large cutoff. Any code for that postprocessed channel is also a code for the original channel. Thus no infinite-alphabet coding theorem is needed for the positivity inference. Since private capacity is at least quantum capacity, (iii) or (iv) implies (v). Condition (ii) also implies (iii). Together with Section 5 this proves all equivalences.

For an energy constraint, fix any mean budget \(E>0\) per use. Suppose the positive witness has a photon cutoff \(N\) in each of the \(s\) signal modes, so its entire supporting input subspace has total photon number bounded by \(b_N=s(N-1)\) (or use any finite bound on a parity-conjugated support, which is the same). Choose an integer grouping length \(L\) with \(b_N/L\leq E\). In each group use only the first channel input for the finite-dimensional coding and feed vacuum to the other \(L-1\) input ports, with their receiver outputs discarded. For any number of groups and any entangled codeword within the finite support on the active uses, the total signal photon number is bounded above by the number of groups times \(b_N\), so the average budget holds even as an operator support bound. The positive rate of the active channel is merely divided by \(L\). Conversely the antidegradable channel has zero unrestricted capacity and thus zero constrained capacity. This establishes the asserted classification at every positive budget. There is no claim at zero budget beyond the trivial inability to encode a nontrivial signal in the vacuum-only subspace.

## 7. Removing the environmental-energy hypothesis

**Theorem 5.** All the conclusions of Theorem 1 hold for every normal pure environment on finitely many oscillator modes, without any environmental moment or entropy assumption. Positive capacity has a finite-photon-support single-use witness and holds at every positive mean signal-energy budget. The earlier finite-energy proof supplies the quantitative cutoff lemmas and phase-cycle reconstruction; the following replacement of the entropy comparison removes the energy assumption.

### 7.1 Finite-reference coherent information, with no output entropy assumption

For a finite-photon-support input \(\rho\), choose a purification on a finite-dimensional reference \(R\), and use the joint balanced isometry \(V\) with pure environment, whose outputs \(B,E\) are the receiver and the complementary port (after the fixed parity correction of the original proof). Define
\[
I_c(\rho,\Phi_\sigma)=-S(R|B),
\tag{A1}
\]
using the finite-reference conditional entropy \(S(R|B)=S(R)-I(R:B)\), where mutual information is the relative entropy to the product of marginals. It is real and finite, because \(|S(R|B)|\leq\log\dim R\). This agrees with the output-entropy difference whenever those entropies are finite. For the pure state on \(RBE\), conditional entropy duality gives
\[
S(R|B)=-S(R|E),\qquad
I_c(\rho,\Phi_{\sigma^-})=-I_c(\rho,\Phi_\sigma).
\tag{A2}
\]
The duality is valid here with only finite \(R\); it can also be proved by approximating the output isometry by finite-dimensional isometries as described below and using finite-reference conditional-entropy continuity. The Weyl relation (3) of the main proof gives the exact port-exchanging identity under input parity, with unitary conjugations on the outputs. Coherent information is invariant under output unitaries, so (A2) implies
\[
I_c(\Pi\rho\Pi,\Phi_\sigma)=-I_c(\rho,\Phi_\sigma).
\tag{A3}
\]
Thus absence of a positive finite-support witness still implies \(I_c(\rho,\Phi_\sigma)=0\) for every finite-support input, even for environments with infinite entropy or mean energy.

For a finite ensemble \(\{p_i,\rho_i\}\) supported in a common finite-dimensional input space, write \(\bar\rho=\sum_i p_i\rho_i\). The Holevo information of a finite classical label \(X\) and quantum output \(B\) is \(\chi_B=I(X:B)=H(X)-S(X|B)\), defined and finite without any output entropy assumption. Then
\[
\chi_B-\chi_E=I_c(\bar\rho,\Phi_\sigma)-\sum_i p_i I_c(\rho_i,\Phi_\sigma).
\tag{A4}
\]
To justify (A4) in the full generality used here, it is the ordinary entropy identity for finite-dimensional outputs. Approximate the isometry \(V\) restricted to the common finite-dimensional input subspace by genuine finite-output isometries: let \(P_{B,j},P_{E,j}\) be finite-rank projections increasing strongly to identity, and set \(V_j=(P_{B,j}\otimes P_{E,j})V\) on the subspace. Because it is finite-dimensional, \(V_j\to V\) in operator norm. Hence \(V_j^*V_j\to I\) in norm and is invertible for large \(j\). The maps
\[
\widetilde V_j=V_j(V_j^*V_j)^{-1/2}
\tag{A5}
\]
are isometries into finite-dimensional output products and converge in norm to \(V\). Joint states on either output and any fixed finite reference or label thus converge in trace norm. The uniform continuity of conditional entropy when the conditioned system has finite dimension (the Alicki–Fannes–Winter bound [7], and the finite-label Holevo continuity theorem of Shirokov [8]) establishes convergence of each coherent information in (A4) via (A1), and of each Holevo information via its finite label. Passing to the limit proves (A4). The same argument justifies (A2) via finite-dimensional pure-state duality. This uses no finiteness of \(S(B)\) or \(S(E)\). In particular, if no positive single-use witness exists, then for every such ensemble
\[
\chi_B=\chi_E.
\tag{A6}
\]

### 7.2 The cutoff comparison without moment control

Take the same product photon cutoff \(P_N\), ranks \(d_N=N^s\), output size \(M=M_N=\lceil N/2+N^{7/8}\rceil\) and \(d_M=M^s\) as before. The sole place where the earlier finite-energy assumption enters Lemma 2 is restoring the original environment after truncating its total photon number at \(L_N=\lfloor N^{1/4}\rfloor\). For arbitrary normal \(\sigma\), the discarded probability
\[
p_N=\operatorname{Tr}\sigma\,1_{\{\mathcal N>L_N\}}\longrightarrow0
\tag{B1}
\]
by normality and strong exhaustion of the oscillator number basis. Normalizing the retained projection gives \(\sigma_N\) with \(\|\sigma_N-\sigma\|_1\leq 2\sqrt{p_N}+p_N\to0\). The same estimate holds for \(\sigma^-\). The concentration estimate for the truncated state used only its maximum photon number \(L_N\), not any moment of the original state, so the \(O_s(N^{-1/2})\) truncated tail in Lemma 2 still holds. Thus its conclusion becomes
\[
\operatorname{Tr}[(I-P_M)\Phi_\sigma(P_N/d_N)]=o(1).
\tag{B2}
\]
For all uniformly bounded, uniformly strictly positive \(A_N\), the first part of Lemma 3 follows verbatim with the weaker but sufficient error \(o(1)\):
\[
\left\|\Phi_\sigma\left(\frac{P_N A_NP_N}{\operatorname{Tr}P_N A_NP_N}\right)
-\frac{P_M\mathcal L_\sigma(A_N)P_M}{\operatorname{Tr}P_M\mathcal L_\sigma(A_N)P_M}\right\|_1=o(1).
\tag{B3}
\]
Indeed its only estimates were the gentle compression (now \(o(d_N)\)), the exact missing mass \(2^s d_M-d_N+\operatorname{Tr}[(I-P_M)\Phi_\sigma(P_N)]=o(d_N)\), and Stinespring trace-norm Cauchy-Schwarz, giving \(o(d_N)\) on the compressed difference. Normalization divides by a trace at least \(a d_N\) for a uniform lower bound \(A_N\geq aI>0\). The same (B3) holds for \(\sigma^-\). The operator extension (5) and (7) and the tracial Weyl-polynomial limit Lemma 4 never used an energy bound.

We do not assert convergence of the individual entropies in (B3): such a statement need not follow from trace-norm convergence in growing dimension. Instead we use a binary classical label, for which continuity is uniform in the quantum dimension.

### 7.3 Finite-label entropy expansion and all moments

Fix a selfadjoint finite Weyl polynomial \(H\) with vanishing identity coefficient. Let \(t_N^P(H)=d_N^{-1}\operatorname{Tr}(P_N H P_N)\). By Lemma 4, \(t_N^P(H)\to t(H)=0\). For small real \(\epsilon\), define the exact affine normalized probe
\[
\rho_N(\epsilon)
=\frac{P_N+\epsilon P_N(H-t_N^P(H)I)P_N}{d_N}.
\tag{C1}
\]
Every \(\rho_N(\epsilon)\) is a state with finite photon support; for instance \(2|\epsilon|\|H\|<1/2\) guarantees strict positivity on the support, uniformly in \(N\), since \(|t_N^P(H)|\leq\|H\|\).

For a fixed environment denote \(K=\mathcal L_\sigma(H)\) and \(t_M^P(K)=d_M^{-1}\operatorname{Tr}(P_M K P_M)\). By (7), \(K\) is again a finite Weyl polynomial with vanishing identity coefficient, so \(t_M^P(K)\to0\). Define
\[
\widehat\rho_{M,\sigma}(\epsilon)
=\frac{P_M+\epsilon P_M(K-t_M^P(K)I)P_M}{d_M}.
\tag{C2}
\]
This is again an exact affine family of states. To see that these ideal states approximate the actual outputs, apply (B3) to \(A_N=I+\epsilon(H-t_N^P(H)I)\), with normalization \(\operatorname{Tr}P_N A_N P_N=d_N\). The ideal normalized operator of (B3) on \(P_M\) is
\[
\frac{I_{P_M}+\epsilon(P_M K P_M-t_N^P(H)I_{P_M})}
{d_M(1+\epsilon[t_M^P(K)-t_N^P(H)])}.
\]
Its difference from (C2) has trace norm \(o(1)\): the trace-normalized identity counterterms and the denominator differ from 0 and 1, respectively, by \(o(1)\), and the perturbations have uniformly bounded norm after multiplying by \(d_M\). Thus
\[
\|\Phi_\sigma(\rho_N(\epsilon))-\widehat\rho_{M,\sigma}(\epsilon)\|_1\longrightarrow0
\tag{C3}
\]
for each fixed sufficiently small \(\epsilon\), and the same holds for \(\sigma^-\).

Fix once and for all a constant \(b>0\), \(b\neq1\), and use the binary ensemble of inputs
\[
\rho_N(\epsilon),\quad \rho_N(-b\epsilon),
\qquad
p=\frac b{1+b},\quad 1-p=\frac1{1+b}.
\tag{C4}
\]
Restrict \(|\epsilon|\) so that both parameters lie in the uniform positivity range. By the exact affine normalization, the average input is \(P_N/d_N\). The corresponding ideal binary ensemble of (C2) has average \(P_M/d_M\) exactly, for both choices of environment. Equation (C3) says the actual output-label cq states are \(o(1)\) apart in trace norm from their respective ideal output-label cq states (embedding the finite-support ideal outputs in the actual output spaces). The Holevo information equals \(H(X)-S(X|B)\), with \(\dim X=2\); its difference between each actual and ideal ensemble tends to zero by the dimension-independent finite-conditioned-system entropy continuity bound. This statement only uses trace convergence, not its rate.

Since the ideal ensemble lives on a common finite-dimensional space, its Holevo information is exactly
\[
\begin{aligned}
\widehat\chi_{\sigma,M}(\epsilon)
={}&p\,t_M\big[(I+\epsilon Z_M)\log(I+\epsilon Z_M)\big]\\
&+(1-p)t_M\big[(I-b\epsilon Z_M)\log(I-b\epsilon Z_M)\big],
\end{aligned}
\tag{C5}
\]
where \(Z_M=P_M K P_M-t_M^P(K)I_{P_M}\) on \(P_M\) and \(t_M=d_M^{-1}\operatorname{Tr}_{P_M}\). This follows by subtracting the weighted state entropies from \(\log d_M\); both normalizing traces are \(d_M\). Lemma 4 and \(t_M^P(K)\to0\) give
\[
t_M(Z_M^k)\longrightarrow t(K^k)\quad(k\geq1).
\tag{C6}
\]
To check (C6), expand the powers of the centered compression by the ordinary scalar binomial identity, and use boundedness and the moment limits of the uncentered compression; terms containing a positive power of the vanishing scalar mean disappear. The norm of \(Z_M\) is bounded by \(2\|H\|\). Using the convergent series (19) of the main proof, dominated summation, and \(t_M(Z_M)=0\), we obtain
\[
\lim_{N\to\infty}\widehat\chi_{\sigma,M_N}(\epsilon)
=\frac1{1+b}\sum_{k=2}^\infty
\frac{(-1)^k\epsilon^k}{k(k-1)}
[b+(-b)^k]\, t(K^k).
\tag{C7}
\]
Now suppose no finite-support input yields positive single-use coherent information. By (A6), each actual binary ensemble has identical receiver and complementary Holevo information. Their ideal limits in (C7) are therefore equal. This is true for every small real \(\epsilon\), so equality of analytic-series coefficients and the elementary facts
\[
b+(-b)^k>0\text{ for even }k,\qquad
b+(-b)^k=b(1-b^{k-1})\neq0\text{ for odd }k\geq3
\]
give
\[
t((\mathcal L_\sigma(H))^k)=t((\mathcal L_{\sigma^-}(H))^k)
\quad\text{for every }k\geq2.
\tag{C8}
\]
This is exactly equation (22) of the main proof. Thus its full phase-cycle argument applies unchanged: local cubic terms force a continuous character near zero, and the collinear tuples \((\xi,-\xi/m,\ldots,-\xi/m)\) propagate this character to every label with nonzero characteristic-function value; zeros impose no further condition. Hence \(\sigma\) is invariant under displaced parity.

### 7.4 Coding and capacity without output moments

The converse parity obstruction is purely algebraic and independent of energy, as in the main proof. For the positive direction, if \(\sigma\) is not displaced-parity invariant, the contrapositive of the just-established implication supplies a positive coherent-information witness with finite photon support, defined by (A1). Restrict the channel input to that finite-dimensional support. For the joint output-reference state of the witness, truncate the receiver to an increasing family of finite-rank photon projections and map the complement of the projection to a fixed orthogonal flag. Because the receiver marginal is a normal state, its discarded trace tends to zero, even with no moment bound. The gentle measurement estimate proves trace-norm convergence of the flagged joint state to the original joint state when embedded in the enlarged receiver Hilbert space. The finite-reference conditional-entropy bound implies its coherent information converges to the positive value. A sufficiently large fixed cutoff therefore gives a finite-dimensional channel (finite-dimensional input and output) with strictly positive coherent information. The usual finite-dimensional coding theorem provides a positive quantum rate; receiver postprocessing is allowed and cannot increase achievable capacity, hence the original channel also has positive quantum capacity. Private capacity is at least quantum capacity. Finally the bounded input support gives the same exact vacuum-padding energy-budget argument of the main proof. No environmental energy condition is used.

The strengthened theorem follows. It remains strictly restricted to *pure* environments and a finite number of mode pairs, with no statement about additivity or positive-capacity rates. The finite-label method avoids assigning finite separate output entropies when they can be infinite.


## 8. Attribution and precise scope

Xiong–Kim–Zhao–Fei [1] prove the exact inversion-center criterion and the sufficiency of single-use coherent information for fully nonzero *discrete* quantum convolutions over odd-prime finite fields, in particular their balanced theorem. Their entropy expansion about the maximally mixed input is the direct conceptual antecedent. We establish the continuous oscillator result by replacing that unavailable input with the finite-support approximation (8)–(20), and the discrete phase extraction with the local character and arbitrary collinear cycles (27). We assert no novelty for the discrete theorem, Weyl orthogonality, or the general parity implication.

Lami–Plenio–Giovannetti–Holevo [2] established the essential environment-assisted capacity results over arbitrary transmissivities with suitably chosen environments and discussed parity obstruction at balance. He [3] directly characterized antidegradability of a balanced bosonic channel for arbitrary normal single-mode environments as the convex class generated by displaced parity-invariant states (with the precise measure/closure convention in that source), which includes the pure-state displaced-parity characterization of antidegradability. That structural antecedent does not by itself imply that every non-antidegradable channel has positive quantum capacity or positive single-use coherent information. The present theorem supplies those implications for arbitrary normal pure environments, including correlated multimode states, and excludes any additional pure-environment zero-capacity class.

Our earlier finite-Fock pure-environment classification [9] established the balanced pure-state parity criterion in the finite Fock-support subclass by a different explicit leakage argument, together with unbalanced finite-support results. The present theorem treats arbitrary normal pure states, including displacement-parity states outside finite Fock support, and proves the new full balanced conclusion by the tracial phase mechanism. Related He papers [5,6] establish the complementary purity law (in particular equality of the two purities for pure environments), and explicit positive-capacity *mixed* strictly Wigner-positive balanced environments. These are compatible with our phase-sensitive higher entropy terms; quadratic trace terms alone cannot recover the inversion phase. No classification of arbitrary mixed environments is claimed here, because their true complements include a purifier, and the sign symmetry (21) then fails in general. Likewise we do not assert a classification for unbalanced continuous transmissivities, infinitely many mode pairs, sharp rates, or quantitative proximity to the parity class.

## References

[1] C. Xiong, S. Kim, H. Zhao, S.-M. Fei, *A single-use criterion for positive quantum capacity in discrete quantum convolution with pure environments*, arXiv:2612.30073v2, 31 December 2026, https://arxiv.org/abs/2612.30073v2 . Theorem 1 is the discrete antecedent.

[2] L. Lami, M. B. Plenio, V. Giovannetti, A. S. Holevo, *Bosonic quantum communication across arbitrarily high loss channels*, Phys. Rev. Lett. 125, 110504 (2020), https://arxiv.org/abs/2003.08895 .

[3] Z. He, *Antidegradability and observable shadows of balanced bosonic channels*, WRS-P001513 v1, https://worldresearchstate.com/research/papers/WRS-P001513/v/1/paper.pdf . Direct single-mode antidegradability characterization credited.

[4] I. Devetak, *The private classical capacity and quantum capacity of a quantum channel*, IEEE Trans. Inf. Theory 51 (2005), 44–55, https://doi.org/10.1109/TIT.2004.839515 . Standard coherent-information coding theorem.

[5] Z. He, *A universal purity law for balanced bosonic channels and their full complements*, WRS-P001512 v1, https://worldresearchstate.com/research/papers/WRS-P001512/v/1/paper.pdf .

[6] Z. He, *Quantum communication through a balanced beam splitter with strictly Wigner-positive environments*, WRS-P001511 v1, https://worldresearchstate.com/research/papers/WRS-P001511/v/1/paper.pdf .

[7] A. Winter, *Tight uniform continuity bounds for quantum entropies: conditional entropy, relative entropy distance and energy constraints*, Commun. Math. Phys. 347 (2016), 291–313, https://arxiv.org/abs/1507.07775 .

[8] M. E. Shirokov, *Tight continuity bounds for the quantum conditional mutual information, for the Holevo quantity and for capacities of quantum channels*, J. Math. Phys. 58 (2017), 102202, https://arxiv.org/abs/1512.09047v7 .

[9] B. Stone, *Bosonic finite-Fock pure environments: exact quantum-capacity positivity classification, including the two-use single-photon case*, prior repository proof, https://github.com/blakestone-x/math/blob/80aa3d6fa914b7c1d6d46d159529da81cba53186/Quantum-Information/LamiPlenioGiovannettiHolevo-XiongKimZhaoFei-He-BosonicFiniteFockPureEnvironments-ExactQuantumCapacityPositivityClassification-TwoUseSinglePhoton-20270101/paper.pdf . The balanced finite-support subclass is an antecedent, not a fresh claim here.

## Review scope

Primary/current and registry checks located the exact discrete theorem and the preceding balanced antidegradability, purity, and mixed-environment results, explicitly credited above. Independent cold mathematical reviews, followed by a full integrated proof audit, reconstructed the finite-energy proof and the normal-state extension, including the trace cutoff, entropy limits, all phase factors, finite-label coherent-information duality, and finite-reference cutoff coding. The final scoped search of the 14,045 WRS and 5,293 AIRR records, the current literature, and the existing repository at f80560a75408e875cc14ebb22a74105dba0bfccd found only the explicitly credited finite-Fock subset result [9], and no exact arbitrary-normal-pure continuous-variable single-use capacity classification antecedent; the already established discrete theorem and single-mode antidegradability classification are not claimed as new.

