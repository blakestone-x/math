# Phase-aware Perron smoothing for even paths on bipartite hosts

**Theorem.** Let \(W\) be a finite irreducible nonnegative symmetric weighted bipartite host, on positive masses \(\mu\) summing to 1 and with nonempty sides \(A,B\). Let \(\rho,f,\pi,K,\psi=1/f\) have the normalizations of [4179](../perron-pendant-chain-smoothing-4179/theorem.md): \(Tf=\rho f\), \(\mathbb E_\mu f^2=1\), \(\pi=f^2\mu\), and \(K_{ij}=W_{ij}\mu_jf_j/(\rho f_i)\). Set \(\pi_s=\pi(\,\cdot\mid s)\), \(a_s=\mathbb E_{\pi_s}\psi>0\), and \(D=a_Aa_B\). Fix \(h\ge1\). Suppose
\[
  \alpha_s a_s\le K^h\psi(x)\le \beta_s a_s
\]
whenever an \(h\)-step walk from \(x\) lands in side \(s\), where \(0<\alpha_s\le1\le\beta_s\). Write \(\alpha_*=\alpha_A\alpha_B\) and \(\beta_*=\min(\beta_A,\beta_B)\). For any source tree \(H\) with two pendant chains of lengths at least \(h\) (disjoint except possibly for their attachment; tips can have either relative parity), and odd target edge count \(m\ge h\), one has
\[
 t(H,W)\ge \rho^E\alpha_*D,\qquad
 t(P_{m+1},W)\le \rho^m\beta_*D,\qquad E=|E(H)|.
\]
In particular, when \(\beta_*D<1\),
\[
 E\ge m\,\frac{\log(\alpha_*D)}{\log(\beta_*D)}
 \quad\Longrightarrow\quad t(H,W)^{1/E}\ge t(P_{m+1},W)^{1/m}.
\]
When \(h=1\), the source hypothesis is automatic for every \(E\ge2\). The method does not require a bound on the ratio \(a_A/a_B\).

**Proof.** Reversibility and obligatory crossing give \(\pi(A)=\pi(B)=1/2\) and send \(\pi_A\) to \(\pi_B\), and conversely. The one-step averaging preserves each bound after arbitrarily many further steps, always using the conditional mean of the destination phase. For the source lower bound, use the stationary tree law and integrate only the two specified arm tips exactly as in 4179. Their factors become \(K^{\ell_i}\psi\) at their attachments. The other factors are \(f(X_v)^{\deg_H(v)-2}\), whose exponents sum to zero. Jensen on the logarithm with the stationary marginals cancels those terms. Each attachment sees each initial phase with probability \(1/2\); hence each of the two log-messages has average at least \(\frac12\log(\alpha_A\alpha_Ba_Aa_B)\), without requiring the two tips to sit in different source bipartition classes.

For the path, \(t(P_{m+1},W)/\rho^m=\mathbb E_\pi[\psi K^m\psi]\). The two conditional terms are equal: the joint stationary law at the first and last positions is symmetric by reversibility, and odd \(m\) puts the two positions on opposite sides. Starting from side \(A\), bound the expectation by \(a_A\beta_Ba_B\); starting from side \(B\) bounds the same value by \(a_B\beta_Aa_A\). This proves the upper bound. Comparison of powers gives the result. This is a refinement of the host-side inequality in 4179; the Jensen source lower bound is not a new entropy principle.

**Deficit form.** Cauchy--Schwarz gives \(a_s^2\le 2\mu(s)\), so \(D\le1\). If the phase-relative error is bounded by \(\eta(1-D)\) on both sides, \(0\le\eta<1\), one can take
\[
 E\ge\frac{1+2\eta}{1-\eta}\,m .
\]
Indeed \(1-\eta(1-D)\ge D^\eta\) by concavity of \(\log\), and \(1+\eta(1-D)\le D^{-\eta}\). If \(D=1\), both phase masses are \(1/2\) and Cauchy--Schwarz is sharp on each side, so \(\psi=1\) and the host is regular. In particular \(\eta\le1/4\) suffices for \(2m\). Exact classwise flattening gives \(E\ge m\). The equal-degree-on-each-side case already follows from simple orientation counts for biregular hosts and is not claimed as novel.

**A non-biregular simple-host family escaping the global bound.** Take \(0<s\le1/4\) and four types, two on each side, with \(\pi_i=1/4\) and the two cross blocks of \(K\) equal to
\[
 Q=\begin{pmatrix}3/4&1/4\\1/4&3/4\end{pmatrix}.
\]
Put \(\psi=(s,2s,1,2)/Z\), \(Z^2=5(1+s^2)/4\), \(\mu_i=\pi_i\psi_i^2\), and \(W_{ij}=\rho K_{ij}/(\pi_j\psi_i\psi_j)\) with \(\rho>0\) chosen small enough that \(W\le1\). The weights are symmetric; the stated Perron chain and probability masses follow directly. Degrees on the two sides are respectively \(\rho(5/(4s),7/(8s))\) and \(\rho(5s/4,7s/8)\), and hence neither side is biregular. The relative deviations from the destination mean after \(h\) steps are precisely \(\pm 2^{-h}/3\). At \(h=1\), take \(\alpha_A=\alpha_B=5/6\) and \(\beta_A=\beta_B=7/6\). Here
\[
 D=\frac{9s}{5(1+s^2)}\le \frac{36}{85}<\frac{25}{49}.
\]
Thus \(E\ge2m\) suffices for all trees of \(E\ge2\) edges and every odd \(m\); the phase threshold factor tends to one as \(s\downarrow0\).

In contrast, for the global pointwise criterion of 4179 on this *same* host, let \(a=(a_A+a_B)/2\) and use any smoothing time. The lower factor \(\alpha^2a^2\) is at most \(a_A^2=O(s^2)\), since the message has conditional mean \(a_A\) in the phase destined for \(A\). The upper factor \(\beta a^2\) must be at least \(a a_B\to9/10\), since the maximum in the other phase is at least \(a_B\). Thus if the global log-quotient criterion even applies, its coefficient diverges. This is a separation of sufficient criteria, not a failure of the actual comparison and not a lower bound on any optimized entropy method. The maximum of \(f\) diverges here, so the displayed spectral criterion of [4158](../perron-host-spectral-gap-4158/theorem.md) likewise does not furnish a uniform constant. The ordered-host test of [4173](../order-preserving-two-block-4173/theorem.md) also cannot apply: all \(A\)-degrees exceed the \(B\)-degrees, but the indicator of the top side \(A\) maps under \(T\) to zero on \(A\) and a positive value on \(B\).

For rational \(s\), choose \(\rho\) rational and ensure all cross weights strictly between zero and one. Then the four masses and weights are rational. Take a sufficiently large integer \(N\) for which \(n_i=N\mu_i\) and \(c_{ij}=N\mu_jW_{ij}\) are integral, and each positive cell quota \(c_{ij}\ge2\). For each positive cross cell build a simple \((c_{ij},c_{ji})\)-biregular graph between the two types: in consecutive rows choose consecutive cyclic intervals of length \(c_{ij}\), with starting points advancing by \(c_{ij}\), so every column is hit equally often by the equality \(n_i c_{ij}=n_j c_{ji}\). If the resulting graph is disconnected, every component contains vertices of all types and every nonempty positive cross cell has minimum degree at least two within that component. Choose an edge on a cycle from the same positive cross cell in each of two components, remove the edges, and reconnect them crosswise, maintaining the type quotas and reducing the number of components. The rooted-tree recursion proves exact transfer of all densities between the quotient and the finite connected simple graph. Its Perron function is the type-constant lift by irreducibility. This provides genuine simple hosts, not merely limiting weights.

**Prior art and scope.** [Csikvári--Lin, Theorem 3.1 and Remark 3.2](https://arxiv.org/html/1307.6721#S3.SS1) already give the one-step leaf entropy gain. [4179](../perron-pendant-chain-smoothing-4179/theorem.md) integrates longer chain messages, while [4158](../perron-host-spectral-gap-4158/theorem.md) already notes that the algebraic gap for odd path lengths is not obstructed by the negative Perron eigenvalue. [4128](../two-light-terminals-4128/theorem.md), [4136](../parity-compatible-pendant-arms-4136/theorem.md), and [4147](../mixed-pendant-arm-transport-4147/theorem.md) are host-independent criteria with different source conditions. The contribution here is preserving phase-specific means in both bounds, using reversibility to require an upper guard in only one destination phase, and the strict family of hosts separating phase-relative and global-relative pointwise tests. No universal linear threshold or novelty of the entropy expansion is claimed.

**Independent cold audit.** A separate reviewer, not the theorem's author, reconstructed and checked the stationary tree law, phase averages, exact upper and lower bounds, deficit version and equality case, constants in the separating host, and its connected finite-simple realization. The audit passed without corrections. No external peer review is claimed.
