# Exact environment Williamson spectra and minimum entropy in Gaussian channel dilations

## Abstract

For a finite bosonic Gaussian channel with noise covariance \(Y\) and symplectic defect \(\Sigma\), we characterize every possible Williamson spectrum of the joint Gaussian input environment of a prescribed mode count. The criterion is ordinary eigenvalue interlacing between two symmetric signed lists: the singular values of the normalized active skew defect and the reciprocal environment Williamson eigenvalues. We prove the relevant real-skew inverse-compression assertion, including repeated eigenvalues and degenerate restrictions. The characterization yields a componentwise optimal environment symplectic spectrum for every feasible mode count. In particular it gives the exact minimum von Neumann entropy and all Rényi entropies of the environment. The mode/mixedness counting theorem and the 2011 mixed-dilation conjecture are recovered as discrete consequences. The result concerns unrestricted Gaussian unitaries and finite normal Gaussian environment states, not arbitrary non-Gaussian simulation or total physical preparation costs.

## 1. Setup and statement

Use vacuum covariance \(I\) and \(J=\left(\begin{smallmatrix}0&1\\-1&0\end{smallmatrix}\right)\), \(\Omega_a=\bigoplus_1^a J\). Consider a finite Gaussian channel from \(n\) input to \(m\) output modes, with real matrices \(X\in\mathbb R^{2m\times2n}\), \(Y=Y^{\mathsf T}\), and
\[
\Sigma=\Omega_m-X\Omega_nX^{\mathsf T},\qquad Y+i\Sigma\succeq0.
\qquad \text{(1)}
\]
Displacements are immaterial. Write \(k=\operatorname{rank}Y\), \(r=\operatorname{rank}\Sigma=2q\), \(z=k-r\). Let \(U\) have orthonormal columns spanning \(\operatorname{ran}Y\) and \(Y_a=U^{\mathsf T}YU\). For \(k>0\), define the real normalized active skew matrix
\[
A=Y_a^{-1/2}U^{\mathsf T}\Sigma UY_a^{-1/2}.
\qquad \text{(2)}
\]
For \(k=0\) use the empty matrix. From (1), \(Y\succeq0\) and \(\ker Y\subseteq\ker\Sigma\): a real vector in \(\ker Y\) has zero quadratic form for the positive matrix \(Y+i\Sigma\), so that matrix annihilates it. Hence \(Y_a>0\) on its active space and (2) accounts for the entire defect. The orthogonal canonical form of \(A\) is
\[
\bigoplus_{i=1}^q \kappa_i J\oplus0_z,\qquad
1\ge\kappa_1\ge\cdots\ge\kappa_q>0. \qquad \text{(3)}
\]
The upper bound by \(1\) follows from \(I_k+iA\succeq0\).

For an environment with \(\ell\) modes write its prescribed joint Williamson spectrum in increasing order
\[
1\le\nu_1\le\cdots\le\nu_\ell<\infty,\qquad
\eta_j=\nu_j^{-1}.
\]
We count input environment modes, so that the discarded output has \(n+\ell-m\) modes. The environment is independent of the input; arbitrary correlations internal to it are permitted. A physical covariance \(V_E\) is positive definite, by the same zero-form argument and nondegeneracy of \(\Omega_\ell\). A Gaussian unitary dilation exists with \(V_E\) precisely when there is a real \(B\in\mathbb R^{2m\times2\ell}\) with
\[
B V_E B^{\mathsf T}=Y,\qquad
B\Omega_\ell B^{\mathsf T}=\Sigma. \qquad \text{(4)}
\]
The necessity is the covariance and symplectic action. Conversely the rows of \((X\ B)\) satisfy the prescribed nondegenerate symplectic Gram relation \(\Omega_m\), and a symplectic basis of their orthogonal complement completes them to a full symplectic matrix on \(n+\ell\) modes. Its Gaussian unitary and trace over the discarded output realize the channel. In particular, (4) itself ensures \(n+\ell\ge m\).

**Theorem 1 (complete dilation spectrum).** If \(\ell<q+z=k-r/2\), no dilation is possible. Otherwise put \(c=2\ell-k\ge0\). A prescribed finite Williamson spectrum is attainable if and only if
\[
\boxed{
\begin{aligned}
\eta_i&\ge\kappa_i &&(1\le i\le q),\\
\eta_{c+i}&\le\kappa_i &&(1\le i\le q,\ c+i\le\ell).
\end{aligned}}
\qquad \text{(5)}
\]
The inequalities use the decreasing order of the inverse Williamson eigenvalues. An equivalent criterion, useful also for a real skew matrix not necessarily arising from a channel, is the interlacing of the signed lists
\[
\lambda=(\eta_1,\ldots,\eta_\ell,-\eta_\ell,\ldots,-\eta_1),\qquad
\mu=(\kappa_1,\ldots,\kappa_q,\underbrace{0,\ldots,0}_z,-\kappa_q,\ldots,-\kappa_1):
\]
\[
\lambda_i\ge\mu_i\ge\lambda_{i+c}\quad(1\le i\le k). \qquad \text{(6)}
\]
All the inequalities are non-strict, so quantum-limited blocks are included.

**Theorem 2 (simultaneous entropy minima).** For \(\ell\ge q+z\), let \(h=\max(0,k-\ell)\), which satisfies \(h\le q\). The feasible environment spectrum with smallest Williamson eigenvalues componentwise is
\[
\nu^*=
(\underbrace{1,\ldots,1}_{\ell-h},
 \kappa_1^{-1},\ldots,\kappa_h^{-1}). \qquad \text{(7)}
\]
In particular its von Neumann entropy is the exact minimum
\[
S_{\min}(\ell)=
\sum_{i=1}^h g\left(\frac{\kappa_i^{-1}-1}{2}\right),
\quad
g(x)=(x+1)\log(x+1)-x\log x,\quad g(0)=0. \qquad \text{(8)}
\]
The same spectrum simultaneously minimizes every Rényi entropy of positive order, and maximizes purity and largest state eigenvalue. More generally it minimizes every function of the ordered Williamson eigenvalues that is nondecreasing in each coordinate. The statement is about state entropy, not squeezing energy or the energy of an implementation of the Gaussian unitary.

## 2. Reduction to a real-skew compression

Set \(D=UY_a^{1/2}\) as in (2), so \(Y=DD^{\mathsf T}\) and \(\Sigma=DAD^{\mathsf T}\). Write the environment covariance in Williamson form
\[
V_E=S\mathcal V S^{\mathsf T},\qquad
\mathcal V=\bigoplus_{j=1}^\ell \nu_j I_2,\qquad
S\Omega_\ell S^{\mathsf T}=\Omega_\ell.
\]
Any solution \(B\) of (4) has range equal to \(\operatorname{ran}Y\): indeed \(V_E>0\) implies \(\operatorname{ran}(BV_EB^{\mathsf T})=\operatorname{ran}B\). Thus \(BS=DF\) for a real \(k\times2\ell\) matrix \(F\). Since \(D\) has full column rank, (4) is exactly
\[
F\mathcal V F^{\mathsf T}=I_k,\qquad
F\Omega_\ell F^{\mathsf T}=A.
\]
Introduce \(T=F\mathcal V^{1/2}\). The two requirements become
\[
TT^{\mathsf T}=I_k,\qquad
T K T^{\mathsf T}=A,\qquad
K=\mathcal V^{-1/2}\Omega_\ell\mathcal V^{-1/2}
=\bigoplus_{j=1}^\ell\eta_j J. \qquad \text{(9)}
\]
Conversely a real row isometry \(T\) satisfying (9) gives a dilation of the prescribed channel with the diagonal environment covariance \(\mathcal V\) by setting \(B=DT\mathcal V^{-1/2}\).

Multiplication by \(i\) makes \(K,A\) Hermitian. Their eigenvalues are the signed lists in (6). Ordinary Cauchy interlacing gives necessity of (6). For sufficiency it is essential that the row isometry in (9) is **real**, not merely complex. We prove the real-skew converse explicitly.

## 3. A real inverse-compression lemma

**Lemma.** Let \(K\) be any real \(N\times N\) skew-symmetric matrix, and \(A\) any real \(k\times k\) skew-symmetric matrix, \(k\le N\). Write the eigenvalues of \(iK\) and \(iA\) as decreasing real lists \(\lambda\) and \(\mu\). There exists a real row isometry \(T\in\mathbb R^{k\times N}\) such that \(TKT^{\mathsf T}=A\) if and only if
\[
\lambda_i\ge\mu_i\ge\lambda_{i+N-k}\quad(1\le i\le k). \qquad \text{(10)}
\]

This is the real-skew version of the Hermitian inverse interlacing principle. Classical interlacing and inverse eigenvalue theory are the background, not a new general matrix interlacing claim; compare [3,4]. We include a proof to cover the exact real and non-strict conditions required here.

First suppose a dimension drop by one, with strict interlacing. Let \(H=iK\). The rational function
\[
f(w)=\frac{\prod_{j=1}^{N-1}(w-\mu_j)}
{\prod_{j=1}^{N}(w-\lambda_j)}
=\sum_{j=1}^N\frac{a_j}{w-\lambda_j} \qquad \text{(11)}
\]
has \(a_j>0\) by strict interlacing (numerator and denominator derivative have identical numbers of negative factors at each \(\lambda_j\)), and \(\sum_j a_j=1\) by the expansion at infinity. The two lists have reflection symmetry around \(0\), as eigenvalue lists of \(i\) times real skew-symmetric matrices. Their monic polynomials have parities \(N\) and \(N-1\), so \(f\) is odd. Consequently the residues at \(\lambda\) and \(-\lambda\) are equal.

For every positive eigenvalue \(\lambda_j\) of \(H\), its eigenspace and the eigenspace at \(-\lambda_j\) are complex conjugates. Indeed \(\overline H=-H\). Choose a normalized eigenvector \(v_j\), so \(\bar v_j\) is a normalized eigenvector at \(-\lambda_j\), orthogonal to \(v_j\). The vector
\[
w_0=\sum_{\lambda_j>0}\sqrt{a_j}(v_j+\bar v_j)
+\mathbf1_{\{0\text{ is an eigenvalue}\}}\sqrt{a_0}\,v_0
\]
is a real unit vector, where \(v_0\) is a normalized real zero eigenvector if present. Its scalar resolvent is \(f\). If \(T_0\) is the real row isometry onto \(w_0^\perp\), the cofactor formula in an orthonormal basis with last vector \(w_0\) gives
\[
\det(wI_{N-1}-T_0 H T_0^{\mathsf T})
=\det(wI_N-H)\langle w_0,(wI_N-H)^{-1}w_0\rangle
=\prod_j(w-\mu_j). \qquad \text{(12)}
\]
Thus the compressed real skew matrix has the required signed eigenvalue list. Two real skew matrices with the same signed eigenvalue list are real orthogonally similar, by their \(2\times2\) canonical blocks. A real row rotation therefore makes \(T_0KT_0^{\mathsf T}\) equal to \(A\).

For non-strict one-step interlacing, use the symmetric perturbation
\[
\lambda_i^\epsilon=(1-\epsilon)\lambda_i+\epsilon(N+1-2i),\quad
\mu_i^\epsilon=(1-\epsilon)\mu_i+\epsilon(N-2i).
\]
These lists are strictly decreasing, symmetric and strictly interlaced for \(0<\epsilon<1\). Choose \(K_\epsilon\) in a fixed canonical real orthogonal basis of \(K\), with perturbed nonnegative frequencies (including paired zeros), so \(K_\epsilon\to K\). The strict construction produces row isometries realizing the desired perturbed spectral lists. The real Stiefel manifold is compact, so a subsequence converges to a real row isometry whose compressed eigenvalue list is \(\mu\). Again a real row rotation produces \(A\). The dimension one to zero case is the empty compression.

For a larger dimension drop let \(c=N-k\ge2\). We insert a decreasing symmetric list \(\tau\) of length \(N-1\), with
\[
\lambda_i\ge\tau_i\ge\lambda_{i+1},\qquad
\tau_j\ge\mu_j\ge\tau_{j+c-1}\quad(1\le j\le k).
\]
At position \(i\) the first and second constraints give exactly the interval
\[
L_i=\max(\lambda_{i+1},\mu_i\ \text{if }i\le k),\qquad
U_i=\min(\lambda_i,\mu_{i-c+1}\ \text{if }i\ge c), \qquad \text{(13)}
\]
where an absent entry is omitted. These intervals are nonempty: (10) supplies the two cross inequalities \(\mu_i\le\lambda_i\) and \(\mu_{i-c+1}\ge\lambda_{i+1}\) where required, and whenever both \(\mu\) entries are present their ordering gives the other inequality. The lists \(L_i,U_i\) are decreasing, as all component lists are decreasing and a lower constraint can disappear only at the right end, while an upper constraint can appear only after the left end. Reflection gives \(L_{N-i}=-U_i\), \(U_{N-i}=-L_i\). Thus \(\tau_i=(L_i+U_i)/2\) is symmetric and decreasing, and meets all constraints. It is the signed spectrum of a real skew matrix of size \(N-1\), including any required zero. Compress first from \(K\) onto such a spectrum by the one-step result, then induct onto \(A\). Multiplication of real row isometries is a real row isometry. The cases \(k=N\) (orthogonal similarity) and \(k=0\) (empty compression) are immediate. This proves the lemma.

## 4. From signed lists to the exact resource inequalities

Applying the lemma to (9) proves the equivalence with (6). The zero segment of the list \(\mu\), if any, requires its last zero index \(q+z\) to lie within the positive half of \(\lambda\): all entries of \(\lambda\) are strictly nonzero. Thus \(\ell\ge q+z\). If \(z=0\), the positive entries of \(\mu\) alone likewise require \(\ell\ge q\), and this is the same inequality. Also the dimension restriction \(k\le2\ell\) is necessarily present and follows from \(\ell\ge q+z\). Therefore no extra cases occur if \(\ell<q+z\).

Conversely let \(\ell\ge q+z\), so \(c=2\ell-k\ge0\). At the positive index \(i\le q\), the upper inequality in (6) is exactly \(\kappa_i\le\eta_i\). The lower inequality is automatic if \(c+i>\ell\) and otherwise is exactly \(\kappa_i\ge\eta_{c+i}\). Reflection gives the corresponding negative-list inequalities without additional restrictions. At any zero index \(i\in[q+1,q+z]\), \(\lambda_i>0\) and \(\lambda_{i+c}<0\), since
\(i\le q+z\le\ell\) and
\(i+c\ge q+1+2\ell-(2q+z)\ge\ell+1\).
Thus (6) reduces exactly to (5), proving Theorem 1.

This also gives a direct answer to the historical 2011 mixed-mode minimum question [1, Sec. V, Eq. (48)], reiterated in [2, Remark 2, Eq. (22)]. That minimum is \(q+z\); the previously established mixed upper bound and pure result are credited. The independent radical argument and complete discrete mixedness tradeoff are presented in [5]. The present full-spectrum refinement is stronger: it determines all permissible positive real temperatures in Williamson coordinates.

## 5. Exact componentwise optimum and entropy consequences

Assume \(\ell\ge q+z\), and let \(h=\max(0,k-\ell)\le q\). If \(h=0\), then \(c\ge\ell\), so no second inequalities in (5) apply and all \(\eta_j=1\) are feasible. This means a fully pure environment of this count suffices (not necessarily the minimal pure mode count).

If \(h>0\), then \(c=\ell-h\) and the second inequalities in (5) apply exactly for \(1\le i\le h\). They require \(\eta_{c+i}\le\kappa_i\). The universal physical bound \(\eta_j\le1\) applies to every other coordinate. The list
\[
\eta^*=(\underbrace{1,\ldots,1}_{\ell-h},\kappa_1,\ldots,\kappa_h)
\]
saturates all those coordinatewise upper bounds. It is decreasing and it also satisfies the first inequalities of (5): if \(i\le c\) this is immediate, while if \(i>c\), then \(\eta_i^*=\kappa_{i-c}\ge\kappa_i\). Hence \(\eta^*\) is feasible. Every feasible \(\eta\) is bounded above by \(\eta^*\) coordinatewise. Taking reciprocals proves (7).

The Gaussian state with Williamson spectrum \(\nu\) is unitarily equivalent to a tensor product of thermal states with mean occupations \(x_j=(\nu_j-1)/2\). Its von Neumann entropy is the sum of \(g(x_j)\), and \(g\) is increasing for \(x_j\ge0\). Thus (8) follows. The thermal eigenvalues are \((1-u)u^a\), \(a\ge0\), with \(u=x/(x+1)\). For positive Rényi order \(s\ne1\) the entropy is
\[
\frac{s\log(1-u)-\log(1-u^s)}{1-s}.
\]
It is nondecreasing in \(u\): differentiation has sign given by
\[
\frac{s}{1-s}\left(\frac{u^{s-1}}{1-u^s}-\frac{1}{1-u}\right)
=\frac{s}{1-s}\frac{u^{s-1}-1}{(1-u^s)(1-u)}\ge0
\]
for \(0<u<1\), and continuity handles \(u=0\). Rényi entropies are additive for tensor products, including the infinite-order limit, so all are minimized by (7). Purity is the exponential of minus the order-two Rényi entropy, and the maximum eigenvalue is the exponential of minus the infinite-order Rényi entropy. This proves all statements of Theorem 2.

There is a simple physical realization of the optimal spectrum, independent of solving the inverse compression for a general \(\nu\). Begin with the \(q+z\) mode construction in [5], assigning thermal covariances \(\kappa_i^{-1} I_2\) to the skew pairs and pure covariances to the radical modes. As the budget \(\ell\) increases from \(q+z\), use one extra mode to purify each of the hottest thermal modes, in decreasing order of \(\kappa_i^{-1}\), until all are pure. A pure skew block need not be purified; additional modes are vacuum spectators. For \(\ell<k\) this leaves exactly the prefix of length \(h\), including any pure modes in it, and hence the same spectrum (7). The general spectral proof additionally handles prescribed covariances not of this special optimizing form.

## 6. Discrete consequences and examples

Let \(a=\#\{i:\kappa_i=1\}\). Then
\[
p=\operatorname{rank}_{\mathbb C}(Y+i\Sigma)=k-a.
\]
By (5), every unit inverse environment eigenvalue \(\eta_j=1\) mandated by the first inequalities occupies an initial segment of length at least \(a\). The second inequalities forbid a unit eigenvalue past index \(c+a\) when that index is less than \(\ell\). Thus the number of pure Williamson modes ranges from \(a\) to \(\min(\ell,c+a)\). Every intermediate integer is feasible: choose the desired pure prefix length, then assign the remaining inverse eigenvalues using their intervals from (5). More explicitly, for each \(j\) the lower requirement is \(\kappa_j\) when \(j\le q\) and \(0\) otherwise, and the upper requirement is \(1\) when \(j\le c\) and \(\kappa_{j-c}\) otherwise; all upper and lower bounds are compatible. For \(j\) past the chosen pure prefix take the corresponding lower bound if positive, or any common positive value smaller than \(1\), no larger than the smallest of the applicable upper bounds and also no larger than \(\kappa_q\) when \(q>0\), if it is zero. These choices are decreasing and meet the full inequalities; the pure prefix satisfies all upper bounds by its stipulated maximum length. If \(q=0\), only radical modes exist, \(\ell\ge k\), and the upper bound for every coordinate is \(1\); a common inverse eigenvalue \(1/2\) on the non-pure tail suffices. Consequently the exact mixedness range is
\[
\max(0,p-\ell)\le t\le\ell-k+p.
\]
This recovers [5] and makes its lack of continuous temperature constraints explicit. In fact the continuous result gives considerably more information than that rank count.

For example, a direct sum of three thermal attenuators with normalized frequencies \(\kappa=(1,1/2,1/4)\) has \(k=r=6\), \(q=3,z=0\). With only three environment modes, \(c=0\), and (5) fixes the environment spectrum uniquely at \((1,2,4)\); its entropy is \(g(1/2)+g(3/2)\). With four modes, the minimum is \((1,1,1,2)\); the hottest mode has been purified. With five modes, the pure spectrum is feasible and entropy zero. The previously known pure mode minimum is indeed \(p=5\).

By contrast a pure additive-noise channel has \(q=0,z=k\). Every finite environment Williamson spectrum is feasible once \(\ell\ge k\). In that case a pure environment suffices at the mixed mode minimum; it is the requirement of extra conjugate coordinates for the commuting noise, not environment mixedness, that fixes the mode count.

Finally, if \(k=r=2q\) and \(\ell=q\), then \(B\) has full rank into its entire environment and (5) forces \(\nu_i=\kappa_i^{-1}\) for all \(i\). This agrees with the direct uniqueness up to symplectic change of environment coordinates: in the full active skew case the environment covariance and commutation Gram together exhaust the environment. If \(z>0\), or if \(\ell>q\), the unused or radical directions can vary continuously subject to (5); no uniqueness of the dilation unitary is asserted.

## References and scope

[1] F. Caruso, J. Eisert, V. Giovannetti, and A. S. Holevo, *Optimal unitary dilation for bosonic Gaussian channels*, Phys. Rev. A **84**, 022306 (2011), https://doi.org/10.1103/PhysRevA.84.022306; https://arxiv.org/abs/1009.1108. Mixed-mode conjectured optimum and known pure-mode optimum.

[2] M. Idel and R. König, *On quantum additive Gaussian noise channels*, Quantum Information & Computation **17**, 283–302 (2017), https://arxiv.org/abs/1608.04305 and https://www.rintonpress.com/xxqic17/qic-17-34/0283-0302.pdf. Remark 2 explicitly notes the missing mixed-environment lower bound; passive dilation theory is prior and distinct.

[3] K. Fan and G. Pall, *Imbedding conditions for Hermitian and normal matrices*, Canadian Journal of Mathematics **9**, 298–304 (1957), https://doi.org/10.4153/CJM-1957-036-1. Classical Hermitian converse to interlacing.

[4] K. Hassani Monfared and S. Mallik, *Construction of real skew-symmetric matrices from interlaced spectral data, and graph*, Linear Algebra and its Applications **471**, 241–263 (2015), Publisher record: https://www.sciencedirect.com/science/article/pii/S0024379515000269. Real-skew inverse eigenvalue background with graph structure; the elementary lemma here needs no graph constraints.

[5] *Exact mixed-environment dilation of bosonic Gaussian channels and the complete mode–mixedness tradeoff* (2027), https://github.com/blakestone-x/math/blob/280329d2e8e581f789280ba6f47f437b630287ed/Mathematical-Physics/CarusoEisertGiovannettiHolevo-IdelKonig-GaussianChannelDilation-ExactMixedEnvironmentConjecture-CompleteModeMixednessTradeoff-20270101/paper.md. Independent symplectic-radical and Hermitian-compression proof of the rank tradeoff.

The classical interlacing theorem, Williamson theory, Gaussian state entropy formulas, earlier mixed upper and pure lower bounds are credited. The result here is the precise use of real-skew compression to characterize full environment spectra and optimize entropy at every finite input environment mode count. Direct current source searches returned the original channel dilation papers and related matrix interlacing literature, not an identical full-spectrum/entropy theorem. Independent cold mathematical reviews reconstructed the real-skew inverse-compression proof, including strict perturbations and symmetric intermediate lists, the sharp interlacing reduction, the componentwise optimum and entropy calculations. Direct primary literature and fresh public WRS/AIRR/recursive repository scope checks found no matching prescribed-spectrum and entropy theorem; classical matrix and Gaussian entropy ingredients remain explicitly credited.
