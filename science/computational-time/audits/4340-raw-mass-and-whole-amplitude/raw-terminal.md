# Actual post-entrance raw mass: the ordinary background and the fresh packet

Use the 4311 models, \(L=\log_2N\), \(K=3\log_2L+O(1)\), \(T=\lfloor b_0L^2\rfloor\), fixed \(t=\lfloor bL^2\rfloor\), \(b,b_0>0\), and 4334's actual first selected \(K\)-hit \(\tau\le T\) with winning initial root \(J\). Work on compact initial-mass sets \(W/L^2\in[q_-,q_+]\) of a stationary start, with \(0<q_-<q_+<\infty\); hypotheses interpreted in stationary probability over those starts. The first result needs no microscopic packet theorem:
\[
 \Pr\left(\tau\le T,\ 
 \left|W^{-1}\!\sum_{u\ \text{selected at }\tau+t,\ {\rm root}(u)\ne J}2^{X_u}
       -e^{-\kappa(\tau+t)/L^2}\right|>\epsilon
 \mid\text{initial}\right)=o_{\mathbb P}(S),\quad S=W2^{-K}.
 \tag{1}
\]
The second result below needs tight convergence of the winning-root packet at entrance in the weighted norm \(\sum_{z\ge0}2^{-z}(z+1)P(z)\); in particular it is using the [verified packet theorem](../4336-uniform-projection-and-winning-packet/packet.md). If that theorem gives limiting packet \(P\), the actual raw winning-root contribution at time \(\tau+t\), divided by \(2^K/L\), has limit
\[
 \mathfrak f_b\sum_{z\ge0}\sum_{\ell\le P(z)}2^{-z}\mathscr D_{z,\ell},\qquad
 \mathfrak f_b=4\sum_{\substack{n\ge1\\ n\ {\rm odd}}} e^{-\kappa n^2 b},
 \tag{2}
\]
jointly with the packet and macroscopic marks; the derivative variables are fresh independent copies conditional on the packet and the earlier history. In contrast to a counterfactual marginal comparison these are the actual two label sums, so their sum determines the actual raw additive ratio. Combined with compact-Palm raw-log UI this identifies a genuine one-window expected logarithmic gain, not a repeated entrance-cycle reward or speed coefficient. The specific Palm distribution of initial mass and time, and lattice phase/subsequence of \(K-3\log_2L\), enter the normalization.

## Raw strip-width comparison at a fixed terminal time

Use narrow and wide lower walls \(-a_\pm\), \(a_\pm=\lfloor L\pm B\log_2L\rfloor\), fixed \(B>7\), and upper \(H=K+R\) for fixed integer \(R\ge1\). The original and root-deleted background comparisons use the same full forest, exact narrow retention below the global additive threshold, deep-lower charge, and global upper-hit failure at most \(S2^{-R}+O(S^2)\) on a rare entrance; see the post-entrance causal projected theorem. The only new difference is the raw upper/lower-width estimate.

For any specified subset of background roots and any deterministic \(s\in[t,t+T]\), the expected raw wide-minus-narrow mass at time \(s\) is \(o(W)\) uniformly. Charge to first narrow-lower contacts, including initial excluded roots between the walls; their expected raw sum is at most \(W\) by tilted stopping-line many-to-one. If such contact occurs at most \(s-\eta L^2\), its future raw mean under the wide **lower-only** kill until \(s\), divided by its initial raw weight, is at most \(C(a_+-a_-)/(\sqrt\eta L)\) by one-wall survival; its distance from the wide wall is at most \(a_+-a_-\). For later contacts (take \(0<\eta<b/2\)), the expected injected raw mass per generation from all roots is at most \(C_b W/L^2\). Indeed the simple nearest-neighbor walk's first hitting probability at time \(v\) from distance \(r\ge1\) is \((r/v)\Pr(S_v=r)\), at most \(C/v\) uniformly in \(r\) by the binomial Gaussian bound; \(v\ge bL^2/3\) here. The upper kill can be dropped in this bound. Summing \(O(\eta L^2)\) generations gives \(C_b\eta W\). Take \(N\to\infty\) then \(\eta\downarrow0\). The fixed-time assertion is a probability bound via Markov with deterministic uniform error, not a supremum bound on actual raw mass trajectories.

As a result the ordinary cap-\(N\) process from all roots and each specified root-deleted process have raw difference \(o_{\mathbb P}(W)\) at such deterministic \(s\), with a bound uniform in \(s,j\) under \(W\asymp L^2\). Compare both to wide/narrow forests. Ordered retention and deep charge bounds are uniform in time, while unconditional upper-crossing cost is at most \(W2^{-H}=o(1)\). The missing root's unrestricted raw mass is bounded in probability by the martingale inequality from \(w_j\le1\). This reasoning gives bounds on the same root-labeled realization; in particular the deleted process depends on the other roots alone.

## Conditioning on the rare marked time

For each root \(j\), let \(\sigma_j\) be its first narrow \(K\)-stopping time (depending only on that root). The 4334 common-forest identity and its distinct-root pair bound imply \(\tau=\sigma_J\) and uniqueness of the eligible winning root through \(T\), except with \(o(S)\) failure for typical stationary starts. The distinction from earliest unrestricted global hit is essential. Thus fixed-time wide/narrow raw errors of the other roots apply also at \(\sigma_j+t\) by independence, multiplied by the bound \(\Pr(\sigma_j<\infty)\le w_j2^{-K}\) and summed over \(j\); global retention, deep charge and upper exceptions are charged as in the projected theorem, send \(R\to\infty\) last. To compare the root-deleted raw observation at \(\sigma_j+t\) to the deterministic exponential limit, the following step avoids assuming any uniform quenched fixed-time error rate.

Fix \(\delta>0\) and discard \(\tau<\delta L^2\), whose rate divided by \(S\) is at most \((C_i/2)(1-e^{-\kappa\delta})+o_{\mathbb P}(1)\) by 4323. For \(q\ge\delta L^2\),
\[
 \Pr(\sigma_j=q\mid\mathrm{initial})\le C_\delta w_j2^{-K}/L^2
\]
by first-stop many-to-one and the same ballot bound at the upper wall. For a fixed \(s\), let \(e_N(s)\) be the initial-cloud-conditional failure probability for the nominal original-frame raw ratio to be close to \(e^{-\kappa s/L^2}\). By the fixed-time 4320 theorem, valid also for \(s/L^2\to b'>0\) (all its estimates and killed limits use this convergence), the annealed errors tend to zero uniformly on \(s\in[t,t+T]\) by subsequence compactness. Hence their average \(L^{-2}\sum_{q\le T}e_N(q+t)\) tends to zero in probability. The fixed-time raw deletion comparison bounds its conditional failure probability by \(e_N(s)\) at a slightly smaller tolerance plus an \(o(1)\) uniform in \(s,j\) on compact masses. This comparison bounds probabilities only; the deleted-process error test itself depends on other trees alone. Multiply by the ballot bound and sum over \(q,j\); the error divided by \(S\) is \(o_{\mathbb P}(1)\). Finally send \(\delta\downarrow0\). This proves (1).

## Boundary entrance asymptotic for one killed seed's raw descendants

Fix upper distance \(z_0\ge1\) and strip width \(D=H+a_\pm\) with \(D/L\to1\). For the symmetric tilted walk killed at \(0,D\), its survival to time \(u\) from \(z\) is \(q_u(z)\). When \(u/L^2\to b>0\) and \(z\) is fixed, the sine eigenexpansion gives
\[
 L q_u(z) \longrightarrow z\,\mathfrak f_b.
\]
Explicitly the summand for sine mode \(n\) is
\((2/D)\lambda_n^u \sin(n\pi z/D)\sum_{y=1}^{D-1}\sin(n\pi y/D)\),
where \(\lambda_n=\cos(n\pi/D)\). The inner sum is zero for even \(n\) and \(\cot(n\pi/(2D))\) for odd \(n\). After multiplication by \(L\), each fixed odd low mode gives \(4z e^{-\kappa n^2b}\). Low modes are dominated by \(C z e^{-c_b n^2}\) using \(\cot\le C D/n\); high reflected modes \(n=D-k\) are dominated by \(C z(k/D)^2e^{-c_b k^2}\) using \(\cot(n\pi/(2D))=O(k/D)\). This justifies the limit, including both lattice parities.

In the killed branching forest from a seed at height \(x_0=H-z_0\), the conditional expectation martingale of terminal raw mass normalized by \(2^{x_0}/L\) is
\[
 M_s=L\sum_{\mathrm{alive\ at}\ s}2^{X-x_0}q_{t-s}(H-X),\quad 0\le s\le t .
\]
For each fixed \(m\), the far wall is unreachable through \(m\) for large \(L\), and the spectral limit gives \(M_m\to\mathfrak f_b\sum 2^{X-x_0}(H-X)\) in the same upper-killed tree. For the tail use the one-wall upper bound \(q_u(z)\le C(z+1)/\sqrt{u+1}\) (also \(q\le1\)), and reflected kernel
\(\Pr_{z_0}(S_s=z,\tau_0>s)\le C z_0 z/(s+1)^{3/2}\).
The latter follows by telescoping the two reflected binomial point masses. Per-parent conditional variance before expectation is bounded by \(C L^2 4^{x-x_0}\max_{\pm}q_{t-s-1}(H-x\mp1)^2\). The tilted expected number at height \(H-z\) is at most \(2^{z-z_0}C z_0 z/(s+1)^{3/2}\). For \(s<t/2\) the variance sum over heights is therefore \(O_{z_0}((s+1)^{-3/2})\). For \(s\ge t/2\) it is \(O_{b,z_0}(1/[L(t-s)])\). Thus \(E|M_t-M_m|^2\le C_{z_0,b}(m^{-1/2}+\log L/L)\). Let \(m\uparrow\infty\) after \(N\), using the established half-line derivative martingale. This gives normalized seed reward \(\mathfrak f_b\mathscr D^{(z_0)}\) jointly for fixed finite families of seeds and either lower wall on the same forest; common approximation is the finite early generation \(m\). No eigenvalue normalization is hidden in \(\mathfrak f_b\).

For a seed at \(K-z\), \(z_0=R+z\) and multiplying by its relative scale \(2^{-z}\) gives the truncated analogue of (2). The rest of the joint packet proof is the same as the causal projected reward: exact lower retention and upper/deep bounds, fresh conditional reproduction at the stopping time, omitted packet expectation bounded via upper-only \(q_t(R+z)\le C(R+z+1)/L\), then large \(R\) to replace upper-truncated with unrestricted derivative limits. This gives (2) conditional on the packet theorem. In particular,
\[
 \frac{A_{\tau+t}}{W} \Longrightarrow e^{-\kappa(B_\tau+b)}+
    \frac{\omega}{Q}\,\mathfrak f_b \sum_{z,\ell\le P(z)}2^{-z}\mathscr D_{z,\ell},
 \qquad B_\tau=\lim\tau/L^2,\ Q=\lim W/L^2,\ \omega=\lim 2^K/L^3
\]
along lattice-aligned subsequences on the compact Palm ensemble, if those macroscopic entrance marks and the packet are jointly available. Here the sum and the first term arise from disjoint actual selected label sets, and \(\omega\) is deterministic along the subsequence. Applying [raw-log uniform integrability](raw-log-ui.md) gives the matching selected one-window expected logarithmic statistic on those ensembles. No invariant Palm versus successive-entrance coupling, net phase correction, or fine speed conclusion is obtained.