# Random-source identity and prior work

Take a finite connected positive-resistance multigraph, allowing bridges, and let \(\rho\) be any source probability on its vertices. Keep notation from tau-finite.md. Let \(a_{u,e}\) be current entering \(u\) on \(e=uv\) when the divergence is \(\rho-\delta_u\), and similarly for \(v\). These are also the probabilities that \(e\) points toward the indicated endpoint in a conductance spanning tree oriented away from an independent root of law \(\rho\). Define \(X_r(\rho)=2\sum_e r_e a_{u,e}a_{v,e}\), the expected total resistance of edges oppositely oriented in two independent such rooted trees.

For independent \(S,T\sim\rho\), the exact identity is
\[
 X_r(\rho)=\frac12\sum_e r_ep_e^2+\frac16\sum_e r_e q_e^2
            -2\tau(\Gamma)+\mathbb E R(S,T).
\]
Equivalently,
\[
 X_r(\rho)=\frac13\sum_e r_e p_e(2p_e-1)
            +2\big(\ell(\Gamma)/12-\tau(\Gamma)\big)+\mathbb E R(S,T).
\]
In particular \(X_r(\delta_s)\) does not depend on the choice of root. The random-source excess is precisely the mean pairwise resistance.

To prove the identity, put \(R_\rho=\sum_s\rho_s R_s\). Polarization gives \(a_{u,e}+a_{v,e}=p_e\) and \(a_{u,e}-a_{v,e}=(R_\rho(u)-R_\rho(v))/r_e\). Hence \(2X_r=\sum r_ep_e^2-\mathcal E(R_\rho)\). By \(L(R_s-R_t)=2(\delta_t-\delta_s)\),
\(\mathcal E(R_s-R_t)=4R(s,t)\). The quadratic variance formula therefore yields
\[
 \mathcal E(R_\rho)=\mathbb E\mathcal E(R_S)-\tfrac12\mathbb E\mathcal E(R_S-R_T)
 =4\tau-\tfrac13\sum_e r_eq_e^2-2\mathbb E R(S,T).
\]
Substitution proves both forms.

## Credit and scope

* Z. Çinkir, [The tau constant of a metrized graph and its behavior under graph operations](https://arxiv.org/abs/0901.0407), *Electronic Journal of Combinatorics* 18 (2011), Paper 81. Lemma 2.4, Proposition 2.9 and equations (5)–(6) give the resistance expression for tau. Theorem 5.7 and Corollary 5.8 give \(\tau\le\ell/12\) in the bridgeless case.
* R. de Jong and F. Shokrieh, [Tropical moments of tropical Jacobians](https://arxiv.org/abs/1810.02639), Theorem 10.2, explicitly give \(4\tau=\sum r_e q_e^2/3+\sum(\Delta_e R_s)^2/r_e\). Their Theorems 6.3, 6.9 and 8.1 express the expected rooted-tree energy, center moment and tropical moment using \(\sum_e(j_u(v,s)^2+j_v(u,s)^2)/r_e=\sum_e r_e(a_{u,e}^2+a_{v,e}^2)\) for a fixed root. Theorem 11.2 states \(\tau/2+I(\operatorname{Jac}(\Gamma))=\ell/8\).

Thus the deterministic identity is algebraically equivalent to known metric-graph formulas. The explicit opposite-orientation interpretation and random-root extension follow readily. Any originality claim should focus on their use in the new block/trace-gap estimates. The prior check was targeted and cannot establish priority for the random-source interpretation.
