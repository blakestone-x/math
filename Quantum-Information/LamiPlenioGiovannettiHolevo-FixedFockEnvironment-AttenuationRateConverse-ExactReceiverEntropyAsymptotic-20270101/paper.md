# A fixed number-state environment cannot retain a positive constant quantum rate in the extreme-loss limit

Let a single-mode bosonic attenuator of transmissivity \(0\le\tau\le1\) mix the signal with a fresh fixed number state \(|n\rangle\), \(n\ge0\). Write \(Q_E\) for its unassisted regularized quantum capacity with mean input photon-number budget \(E\ge0\), and \(g(u)=(u+1)\log_2(u+1)-u\log_2u\), \(h_2\) for the bosonic thermal and binary entropies.

**Theorem.** Set \(C=(2n+1)E+n\), \(\theta=\arcsin\sqrt\tau\), and \(b=\theta^2 C\). If \(0<b\le 1/2\), then
\[
 Q_E\le h_2(b)+(1+g(2))b. \tag{1}
\]
The same bound holds for the maximum one-use receiver output entropy under the energy budget, and is zero when \(b=0\). At each fixed \(n,E\) with \(C>0\), the maximum receiver output entropy has the exact leading asymptotic
\[
 \sup_{\rho:\operatorname{Tr}(H\rho)\le E}S(N_{\tau,n}(\rho))
 = C\tau\log_2(1/\tau)+O_{n,E}(\tau)
       \quad(\tau\downarrow0). \tag{2}
\]
In particular \(Q_E=O_{n,E}(\tau\log(1/\tau))\) for fixed \(n,E\). For growing environmental number \(n=n(\tau)\) and fixed \(E\), maintaining a quantum rate bounded below by a positive constant as \(\tau\to0\) requires \(n(\tau)=\Omega(1/\tau)\).

The last condition is the necessary order within the number-state environment family; the known construction of Lami–Plenio–Giovannetti–Holevo [1, Theorem 2 and supplement IV.3] achieves a positive constant rate with the loss-dependent choice \(1/(n+1)\le\tau\le1/n\) at fixed input budget \(1/2\). Our result is complementary to the fixed finite pure environment and fixed single-photon positivity proofs [2,3]: one photon suffices for a strictly positive rate at each nonzero subhalf transmissivity, but cannot sustain a constant rate as attenuation tends to total loss. Equation (2) is a sharp receiver entropy statement, not a matching lower bound on coherent information or quantum capacity.

## Proof

Identify the receiver mode at \(\tau=0\) with the incident environment. From that point write the beam-splitter interaction as the rotation \(U_\theta=e^{\theta J}\), with anti-self-adjoint generator \(J=a^\dagger f-af^\dagger\) up to harmless port signs, where \(a,f\) are the incident signal and environment annihilators. For a signal Fock state \(|m\rangle\), let \(K\) be the receiver photon number, and let \(P\) be the joint output projection on receiver photon numbers different from \(n\). At zero rotation \(P|m,n\rangle=0\). Since the rotation preserves the total number \(m+n\), its restriction to this sector is finite dimensional. Integrating the derivative,
\[
 q_m=\Pr(K\ne n\mid m)=\|P e^{\theta J}|m,n\rangle\|^2
 \le\theta^2\|J|m,n\rangle\|^2
 =\theta^2 C_m,\qquad C_m=(2n+1)m+n. \tag{3}
\]
The last equality follows from the two orthogonal neighboring Fock states of squared amplitude \((m+1)n\) and \(m(n+1)\). Projection contraction and unitarity bound the integrand norm by \(\|J|m,n\rangle\|\).

The output photon-number distribution for an arbitrary input \(\rho\) agrees with that for its number-diagonal version: the beam splitter preserves total photon number, and distinct input numbers with the same fixed environment occupy different orthogonal total-number sectors. For the projection on receiver number \(K\), off-diagonal input-number contributions are therefore zero. Accordingly let \(m\) have the input number distribution, with \(\mathbb E m\le E\), and let \(K\) have the conditional number law after (3). With \(q=\Pr(K\ne n)\), averaging (3) gives \(q\le\theta^2 C=b\).

The exact conditional mean and variance are
\[
 \mu_m=n+\tau(m-n),\qquad
 \operatorname{Var}(K\mid m)=\tau(1-\tau)C_m. \tag{4}
\]
Indeed the conjugated receiver number observable is
\(\tau a^\dagger a+(1-\tau)f^\dagger f+
 \sqrt{\tau(1-\tau)}(a^\dagger f+af^\dagger)\)
(up to a sign in the last summand). Its centered diagonal part annihilates \(|m,n\rangle\); the off-diagonal part has the same squared norm \(C_m\) as in (3).

On the event \(K\ne n\), split \(|K-n|\le|\mu_m-n|+|K-\mu_m|\). The first term in expectation is at most \(\tau(E+n)\), using \(\mathbb E|m-n|\le E+n\); for the second apply Cauchy–Schwarz with the event indicator and (4). Consequently
\[
 D:=\mathbb E|K-n|
 \le \tau(E+n)+\sqrt{q\tau(1-\tau)C}
 \le 2b. \tag{5}
\]
Here \(E+n\le C\), \(q\le b\), and \(\sqrt\tau\le\theta\). No second input-number moment or input variance bound occurs: the conditional variance averages linearly in \(m\).

To bound the entropy of the photon number, first encode the zero-deviation flag, then on \(K\ne n\) encode the absolute deviation and its sign. Since a nonnegative integer random variable of mean \(u\) has entropy at most \(g(u)\) (the geometric law maximizes it), for \(q>0\),
\[
 H(K)\le h_2(q)+q[1+g(D/q)].
\]
The perspective \(qg(D/q)\) is nondecreasing in positive \(q\) for fixed \(D\) because \(g\) is concave with \(g(0)=0\); explicitly \(qg(D/q)\le bg(D/b)\) by concavity at weights \(q/b\) and \(1-q/b\). Since \(q\le b\le1/2\), \(h_2\) is increasing in this interval. Using \(D/b\le2\) gives
\[
 S(N_{\tau,n}(\rho))\le H(K)
 \le h_2(b)+(1+g(2))b. \tag{6}
\]
The first inequality is number dephasing, which increases entropy. Finite mean output energy ensures the entropies are finite, and the classical bound is also valid by monotone finite truncations. If \(q=0\), the receiver photon number is deterministic and its state is supported on that one-dimensional number eigenspace, so its entropy is zero. If \(b=0\) the same holds by (3).

For any correlated input \(\rho_k\) over \(k\) channel uses with total mean signal photon number at most \(kE\), let \(\bar\rho=k^{-1}\sum_{j=1}^k\rho_{k,j}\) be the averaged marginal. It has mean energy at most \(E\); individual marginals need not have that bound. Receiver entropy subadditivity and output entropy concavity imply
\[
 \frac1kS(N_{\tau,n}^{\otimes k}(\rho_k))
 \le \frac1k\sum_{j=1}^k S(N_{\tau,n}(\rho_{k,j}))
 \le S(N_{\tau,n}(\bar\rho)).
\]
Coherent information is no larger than receiver entropy. The energy-constrained regularized coding expression [1, Eq. (5)–(6)], and (6), prove (1) uniformly for every block. The same output entropy argument also bounds the unassisted classical and private capacity via their regularized Holevo and private information expressions, but only the quantum capacity is needed here.

For fixed \(n,E\), \(\theta^2=\tau+O(\tau^2)\) as \(\tau\downarrow0\), so (6) gives the upper estimate in (2). For the lower estimate on *maximum receiver entropy*, use a diagonal input supported on the two integers bracketing \(E\), with weights giving mean exactly \(E\) (if \(E\) is an integer take that number state). All these input sectors have bounded total number for this fixed \(n,E\). The finite-dimensional Taylor expansion of the unitary, together with \(P J|m,n\rangle=J|m,n\rangle\), gives
\(q_m=\theta^2 C_m+O_{m,n}(|\theta|^3)=\tau C_m+O_{m,n}(\tau^{3/2})\).
Averaging over the two numbers gives \(q=\tau C+O_{n,E}(\tau^{3/2})\). The output for this input is number diagonal (as are the individual number-state inputs), hence its entropy is at least the entropy \(h_2(q)\) of the zero-deviation flag. With \(C>0\), this equals \(C\tau\log_2(1/\tau)+O_{n,E}(\tau)\), proving (2). If \(C=0\), necessarily \(E=0,n=0\) and the receiver entropy is zero. If \(E=0,n>0\), the receiver entropy can of course be positive, although quantum capacity at zero signal energy is zero.

Finally if \(\tau n(\tau)\to0\) at fixed \(E\), then \(b\to0\), so (1) forces \(Q_E\to0\). If a rate is bounded below by a fixed positive number along all sufficiently small transmissivities, there cannot even be a subsequence with \(\tau n(\tau)\to0\). Thus \(\liminf_{\tau\downarrow0}\tau n(\tau)>0\), precisely the asserted necessary number-state growth order.

## Prior and scope

Lim–Lee–Kim–Jeong [4, §III, Eq. (14) and following bound] use conditional entropy-power inequalities for arbitrary environments. On a pure number-state environment their upper bound, also reproduced in [1, Lemma S3 Eq. (S27)], reduces to \(g(\tau E+(1-\tau)n)\), which does not vanish at total loss for \(n>0\). The present estimate uses the exact number deviation from the pure environment, rather than its nonzero mean photon number alone. The current focused search found those general antecedent bounds and the known loss-dependent Fock/GKP lower constructions, no exact rare-deviation converse of the form (1) or receiver entropy coefficient (2). Independent cold mathematical reconstruction passed, including the correlated-block averaging, exact conditional variance, receiver rare-deviation entropy inequality and asymptotic leading coefficient. Fresh targeted current and live registry screening (World Research State 14,045 entries; AIRR 5,277 entries) found no exact matching fixed-number rare-deviation upper rate; earlier general bounds and loss-dependent rate constructions are explicitly credited. The result does not claim an exact leading quantum-capacity coefficient, or a growth condition for arbitrary non-number-state environments.

## References

[1] L. Lami, M. B. Plenio, V. Giovannetti, A. S. Holevo, *Bosonic quantum communication across arbitrarily high loss channels*, Phys. Rev. Lett. 125, 110504 (2020), [arXiv:2003.08895](https://arxiv.org/abs/2003.08895), Theorem 2, Eq. (5)–(6), Lemma S3 Eq. (S27).

[2] *Exact quantum-capacity positivity for every finite-Fock pure environment of a bosonic attenuator*, [companion](https://github.com/blakestone-x/math/blob/80aa3d6fa914b7c1d6d46d159529da81cba53186/Quantum-Information/LamiPlenioGiovannettiHolevo-XiongKimZhaoFei-He-BosonicFiniteFockPureEnvironments-ExactQuantumCapacityPositivityClassification-TwoUseSinglePhoton-20270101/paper.pdf), 2027.

[3] *A single photon in the environment: exact single-use quantum-capacity positivity at every positive input-energy budget*, [companion](https://github.com/blakestone-x/math/blob/5093f4dee3efb328156b45399d2c7a88c6463f02/Quantum-Information/LamiPlenioGiovannettiHolevo-XiongKimZhaoFei-SinglePhotonBosonicAttenuator-ExactSingleUsePositivity-AllPositiveEnergyBudgets-BargmannDistributionKernel-20270101/paper.md), 2027.

[4] Y. Lim, S. Lee, J. Kim, K. Jeong, *Upper bounds on the quantum capacity for general attenuator and amplifier*, [arXiv:1903.04728v2](https://arxiv.org/abs/1903.04728v2), 2019, §III and §IV.

