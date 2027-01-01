# All-finite-mean planar VRJP: physical-time occupation, the quadratic clock, and empirical jump flows

Blake Stone — January 1, 2027

## Abstract

Using the exponential pinned-field localization for arbitrary independent, identically distributed positive finite-mean conductances established in the localization companion, we derive an infinite-volume laws-of-large-numbers description of the original physical-time vertex-reinforced jump process (VRJP) on the square lattice, and of its exchangeable time scale. There is no negative-moment assumption on the input weights. In a positive pinned field \(U\), the physical occupation distribution is asymptotically proportional to \(U\), whereas the exchangeable-time occupation is proportional to \(U^2\). Both limits hold in exponentially weighted total variation for a deterministic sufficiently small rate. The physical-to-exchangeable clock and the number of jumps are asymptotically quadratic, with explicit random coefficients, and all empirical directed jump counts converge in total variation after that normalization. This strengthens the discrete-jump positive recurrence conclusion in the localization companion; the underlying finite and infinite exchangeable-time mixing representations are classical. The additional step needed for the original clock on an infinite lattice is an \(\ell^1\) square-root occupation law, not merely the coordinatewise ergodic theorem. We obtain it by an exchangeability maximal inequality for regenerative occupation rewards.

## 1. Inputs and theorem

On \(\mathbb Z^2\), fix \(o=0\), let \(W_e\) be iid positive finite random edge weights with \(\mathbf E W_e<\infty\), and let \(Y_s\) be the VRJP started at \(o\) with initial local times one. Thus
\[
 L_i(s)=1+\int_0^s {\bf1}_{\{Y_r=i\}}\,dr,\qquad
 Y_s=i\ \Longrightarrow\ \text{jump rate to }j=W_{ij}L_j(s),\quad j\sim i.
\]
The process is initially constructed up to any finite jump index using the local rates. Its exchangeable clock is
\[
 D(s)=\sum_i(L_i(s)^2-1).
 \tag{1}
\]
For a path with finitely many jumps on bounded physical-time intervals this sum is finite at each finite time. It is continuous and strictly increasing, with derivative \(2L_{Y_s}(s)\) between jumps.

We use the localization input [1, §§6–7, equations (24), (25), (25a), (28)]: on increasing square tori, rooted at \(o\), the pinned field \(U_i=e^{u_i}\), \(U_o=1\), and the weights have strictly positive finite-coordinate tightness. The joint limit \((W,U)\) can be selected in the countable product of positive coordinate spaces; the limit retains the iid coupling marginal. For each \(0<t<1/2\), there are deterministic positive \(A_t,b_t\) with
\[
 \mathbf E U_i^t\le A_t e^{-b_t |i|_1}.
 \tag{2}
\]
For \(c_{ij}=W_{ij}U_iU_j\), \(\pi_i=\sum_{j\sim i}c_{ij}\), there are \(h>0,A,b>0\) with
\[
 \mathbf E\pi_i^h\le A e^{-b |i|_1}.
 \tag{3}
\]
These are exactly the positive finite-mean weight estimates, not the stronger Gamma-specific stationary-ratio estimate. They imply that, almost surely,
\[
 S_1=\sum_iU_i,\quad S_2=\sum_iU_i^2,\quad P=\sum_i\pi_i
 \quad\text{are finite and strictly positive}.
 \tag{4}
\]
In fact (2) gives an exponentially decaying bound on \(U_i\) with a finite random prefactor: pick \(0<\eta<b_t/t\); the expected sum of \(e^{\eta t|i|_1}U_i^t\) is finite. Thus \(U_i\le M e^{-\eta|i|_1}\) for a finite random \(M\).

**Theorem 1.** Under the above law of the couplings, the process \(Y\) is nonexplosive for almost every coupling realization, with probability one under its conditional reinforced path law. On the joint realization with the pinned field \(U\) described below, set \(Z_t=Y_{D^{-1}(t)}\), and let \(\ell_i(t)=\int_0^t{\bf1}_{\{Z_v=i\}}\,dv\). Then almost surely, as \(s,t\to\infty\),
\[
 \sum_i e^{\gamma |i|_1}
 \left|\frac{L_i(s)-1}{s}-\frac{U_i}{S_1}\right|\to0,\qquad
 \sum_i e^{\gamma |i|_1}\left|\frac{\ell_i(t)}t-\frac{U_i^2}{S_2}\right|\to0
 \tag{5}
\]
for a deterministic \(\gamma>0\) depending only on the input coupling law. In addition,
\[
 D(s)/s^2\longrightarrow S_2/S_1^2 .
 \tag{6}
\]
Let \(N(s)\) be the number of physical-time jumps by time \(s\), and \(N_{ij}(s)\) the number from \(i\) to its neighbor \(j\). Then
\[
 \frac{N(s)}{s^2}\to\frac{P}{2S_1^2},\qquad
 \sum_{i}\sum_{j\sim i}\left|\frac{N_{ij}(s)}{s^2}
            -\frac{c_{ij}}{2S_1^2}\right|\to0 .
 \tag{7}
\]
Consequently the physical-time empirical directed jump law converges to \(c_{ij}/P\). The same law is the discrete-jump-chain stationary directed flow. The occupation distributions in (5) differ from the discrete-chain invariant distribution \(\pi_i/P\). The theorem holds conditionally on \(W\) for almost every coupling configuration, with the remaining joint path and field randomness.

A general regenerative lemma used below applies far beyond this model: for a countable-state nonexplosive continuous-time positive recurrent Markov chain, if an iid return-cycle occupation vector has coordinate means \(m_i\) and \(\sum_i\sqrt{m_i}<\infty\), then the square roots of the empirical occupation frequencies converge in \(\ell^1\) to the square roots of the stationary probabilities. Exponential weighted versions hold if the corresponding weighted square roots are summable. This condition, substantially stronger than finite total stationary mass, is guaranteed here by (2).

## 2. Exact infinite exchangeable-time representation and nonexplosion

The finite-graph representation of Sabot–Tarrès [2, Theorem 2(ii)] states that (1), on a finite graph, transforms the VRJP into a mixture of ordinary continuous-time Markov chains conditional on the pinned field, with rates
\[
 q_{ij}=\frac12 W_{ij}\frac{U_j}{U_i}\quad(j\sim i).
 \tag{8}
\]
The common additive normalization of their log field does not affect these rates. Their Theorem 2(i) and Proposition 1 also identify the finite-graph limiting local-time field. Sabot–Zeng [3, Theorem 1(iii), equations (2.3)–(2.4)] established the corresponding infinite-graph mixture in terms of the random Schrödinger Green function. We do not claim these representations are new.

For exact compatibility with the randomly weighted limiting field \(U\) in (2), we spell out a direct finite-torus realization of the representation, including holding times. Before any finite number of jumps of the VRJP, the holding time at a fixed site has exponential law conditional on past physical holding times and sites: until a jump, all neighboring local times are constant, so the total physical rate is constant. The jump target has probability proportional to the corresponding rates, and is conditionally independent of the current holding duration. This recursively constructs each physical holding time and jump target for every finite jump index, using only positive finite weights incident to the vertices visited. At any finite jump index the clock (1), and the corresponding exchangeable holding durations, are functions of that finite local trajectory and its holding times.

For a fixed finite nearest-neighbor path \(i_0=o,i_1,\ldots,i_k\), the law of its first \(k\) jumps and their exchangeable holding times, tested by a bounded continuous function of those times, depends only on finitely many weight coordinates. On sufficiently large tori the local path and all its neighboring choices coincide exactly with those in the lattice. Multiply such a path test by any bounded continuous function of finitely many edge-weight coordinates; the resulting expectation under the finite VRJP is exactly the lattice expectation once the torus is large enough. On the finite mixing representation side of (8), the conditional expectation of the holding-time test equals the path probability \(\prod_{r<k} q_{i_r i_{r+1}}/\lambda_{i_r}\) times the expectation under the corresponding independent exponential durations of rates \(\lambda_i=\sum_{j\sim i}q_{ij}\). Both depend continuously on finitely many positive \(W,U\) coordinates: use independent unit exponential variables divided by the continuous positive rates and bounded convergence. The whole product with the weight test is bounded continuous. Hence these expectations pass to the joint subsequential product-space limit from [1]. Bounded continuous tests determine holding-time laws, and the finite site paths form a countable family. A monotone class extends the equality also to tests of the entire weight array. This proves equality of all finite path-and-duration cylinders and therefore equality of their joint sequence laws. Disintegration gives the mixture conditional on the infinite edge configuration for almost every such configuration. This construction does not rely on choosing the same infinite-volume field law as any other construction in [3].

In the limiting environment (8), the total holding rate is
\[
 \lambda_i=\frac{\pi_i}{2U_i^2}\in(0,\infty).
 \tag{9}
\]
The embedded jump chain has \(p_{ij}=c_{ij}/\pi_i\), reversible with finite total mass \(P\) by (4). It is irreducible positive recurrent and returns to \(o\) infinitely often. Conditional on this chain and environment, the continuous-time holding times are independent exponentials of rates (9). In particular the successive holding times at \(o\) are iid exponentials of fixed positive finite rate \(\lambda_o\). Their sum diverges almost surely, proving nonexplosion of \(Z\) across the infinite sequence of jumps.

We can now reconstruct the original path in all physical time. Each finite-time path of \(Z\) has finitely many jumps. Define
\[
 s(t)=\sum_i\big(\sqrt{1+\ell_i(t)}-1\big).
 \tag{10}
\]
It is finite, continuous and strictly increasing; on each holding interval its derivative is \(1/(2\sqrt{1+\ell_{Z_t}(t)})\). The infinitely many holding times at \(o\) imply \(\ell_o(t)\to\infty\), so \(s(t)\to\infty\). Denote its inverse by \(D\) and define \(Y_s=Z_{D(s)}\). A change of variables interval by interval shows that its accumulated physical local time satisfies
\[
 L_i(s(t))=\sqrt{1+\ell_i(t)}.
 \tag{11}
\]
Thus the inverse of (10) is precisely (1), since \(\sum_i\ell_i(t)=t\). The finite path-and-duration cylinder identity established above is preserved by applying the inverse clock on every finite trajectory: the physical holding duration at a given vertex is the change of its square-root local time in (11). Therefore the reconstructed \(Y\) has the original VRJP law. Since \(s(t)\to\infty\), no infinite number of jumps can occur before any finite physical time. This proves both nonexplosion assertions and the exact clock identity.

## 3. Regeneration and a countable square-root law

We give the key general argument, conditional on a fixed environment obeying (4). Let \(0=\tau_0<\tau_1<\cdots\) be the successive continuous-time arrival times at \(o\) after a jump-chain excursion away from \(o\). Each complete cycle includes the holding time at \(o\) before its departure, and excludes the next holding time at \(o\). Define
\[
 X_{ki}=\int_{\tau_{k-1}}^{\tau_k}{\bf1}_{\{Z_v=i\}}\,dv,\qquad
 m_i=\mathbf E^U X_{1i}.
\]
The notation \(\mathbf E^U\) here conditions on the entire environment \((W,U)\). The vectors \(X_k\) are iid by the strong Markov property. The discrete positive recurrent chain has expected visits per root-return cycle \(\pi_i/\pi_o\), including one visit to \(o\) at its start. This standard regenerative invariant measure formula follows by summing one-step transitions on a cycle: the expected occupation count vector is invariant, its root count is one, and the irreducible positive recurrent invariant probability is unique. The expected duration per visit to \(i\) is \(1/\lambda_i\). Consequently
\[
 m_i=\frac{\pi_i}{\pi_o\lambda_i}=\frac{2U_i^2}{\pi_o},\qquad
 m=\sum_i m_i=2S_2/\pi_o.
 \tag{12}
\]
The expected cycle duration \(m\) is finite. Thus \(\tau_k/k\to m\) almost surely by the ordinary iid strong law, and each \(\bar X_{ki}=k^{-1}\sum_{j\le k}X_{ji}\to m_i\). Set \(M_i^*=\sup_{k\ge1}\bar X_{ki}\).

We prove a maximal estimate that gives summable square-root domination. For any iid sequence of nonnegative integrable variables \(A_j\) with mean \(\mu\), let \(V_n=n^{-1}\sum_{j\le n}A_j\) and
\[
 \mathcal G_n=\sigma\left(\sum_{j\le n}A_j,A_{n+1},A_{n+2},\ldots\right).
\]
The sigma fields are decreasing. Exchangeability of the first \(n+1\) variables conditional on their sum and the independent future gives \(\mathbf E[V_n\mid\mathcal G_{n+1}]=V_{n+1}\). Thus for each \(K\), the sequence \(V_K,V_{K-1},\ldots,V_1\), with the corresponding increasing filtrations, is a nonnegative martingale. Its maximal inequality yields \(\Pr(\max_{n\le K}V_n>x)\le\mu/x\). Let \(K\to\infty\); integration of the resulting bound \(\min(1,\mu/x)\) gives
\[
 \mathbf E\sqrt{\sup_n V_n}
 =\int_0^\infty\Pr(\sup_n V_n>y^2)\,dy\le 2\sqrt\mu.
 \tag{13}
\]
The case \(\mu=0\) is trivial. Applying (13) to each coordinate of the iid cycle vector does not require its coordinates to be independent. By (12), (4), and Tonelli,
\[
 \mathbf E^U\sum_i e^{\gamma|i|_1}\sqrt{M_i^*}
 \le 2\sum_i e^{\gamma|i|_1}\sqrt{m_i}
 =2\sqrt{2/\pi_o}\sum_i e^{\gamma|i|_1}U_i<\infty
 \tag{14}
\]
for any fixed \(0<\gamma<\eta\) as after (4). This gives almost-sure weighted summable domination. Coordinatewise strong laws and dominated convergence now yield
\[
 \sum_i e^{\gamma|i|_1}\left|\sqrt{\bar X_{ki}}-\sqrt{m_i}\right|\to0.
 \tag{15}
\]
Dividing by \(\sqrt{\tau_k/k}\to\sqrt m>0\) proves weighted \(\ell^1\) convergence of \((\sqrt{\ell_i(\tau_k)/\tau_k})_i\) to \((\sqrt{m_i/m})_i\) at cycle endpoints.

For any intermediate time \(\tau_k\le t\le\tau_{k+1}\), each coordinate is squeezed:
\[
 \sqrt{\frac{\tau_k}{\tau_{k+1}}}\sqrt{\frac{\ell_i(\tau_k)}{\tau_k}}
 \le\sqrt{\frac{\ell_i(t)}t}
 \le\sqrt{\frac{\tau_{k+1}}{\tau_k}}\sqrt{\frac{\ell_i(\tau_{k+1})}{\tau_{k+1}}}.
 \tag{16}
\]
For all sufficiently large \(k\), the scalar multipliers are close to one since \(\tau_k/k\to m\). A vector lying coordinatewise between two vectors that converge to the same limit in weighted \(\ell^1\) itself converges in that norm (bound each absolute deviation by the sum of the endpoint deviations). Therefore
\[
 \sum_i e^{\gamma|i|_1}
 \left|\sqrt{\ell_i(t)/t}-U_i/\sqrt{S_2}\right|\to0.
 \tag{17}
\]
This proves the announced general regenerative square-root law; the same proof without weights only requires \(\sum_i\sqrt{m_i}<\infty\). In particular it does not require independent holding times across coordinates, any finite higher moment of the cycle length, or a uniform bound on holding rates. Taking squares in (17) proves the exchangeable-time limit in (5): both square-root coordinate vectors lie in \([0,1]\), where the squaring function is 2-Lipschitz.

## 4. Inverting the physical clock with quantitative summability

Set \(B_i(t)=(\sqrt{1+\ell_i(t)}-1)/\sqrt t\). For each \(i\), \(0\le B_i(t)\le\sqrt{\ell_i(t)/t}\), and its difference from the latter is at most \(1/\sqrt t\) by the elementary inequalities for the square root. Coordinatewise \(B_i(t)\to U_i/\sqrt{S_2}\). The weighted \(\ell^1\) convergence (17) implies uniform smallness of tails outside sufficiently large finite sets for sufficiently large \(t\). Since \(B_i(t)\) is bounded above by the same nonnegative vector, its tails are also uniformly small. Its coordinatewise convergence on finite sets therefore gives
\[
 \sum_i e^{\gamma|i|_1}|B_i(t)-U_i/\sqrt{S_2}|\to0 .
 \tag{18}
\]
The unweighted sum of \(B_i(t)\) is exactly \(s(t)/\sqrt t\) by (10). Hence
\[
 s(t)/\sqrt t\longrightarrow S_1/\sqrt{S_2}>0 .
 \tag{19}
\]
Using the exact continuous inverse established in §2 gives (6). Dividing (18) by the nonzero convergent scalar in (19), and using (11), yields
\[
 \sum_i e^{\gamma|i|_1}
 \left|\frac{L_i(s(t))-1}{s(t)}-\frac{U_i}{S_1}\right|\to0.
\]
Because \(s(t)\) is a continuous increasing bijection onto \([0,\infty)\), this proves the first limit in (5) at all physical times. In particular both occupation distributions are almost-sure tight in weighted total variation; no mass has escaped to infinitely many sites while each fixed coordinate converges. The square-root argument is essential to this conclusion: ordinary total variation convergence of a sequence of probability vectors alone does not imply \(\ell^1\) convergence of their coordinatewise square roots.

## 5. Jump counts and directed edge flows

Let \(J(t)\) be the number of exchangeable-time jumps up to \(t\), and \(J_{ij}(t)\) those from \(i\) to \(j\sim i\). Each complete cycle has expected jump count \(P/\pi_o\), by the same discrete regenerative visit formula, and expected directed count \(c_{ij}/\pi_o\). Counts are nonnegative; the cycle vector is iid of finite total expectation. The strong law yields coordinatewise convergence at cycle endpoints of counts divided by number of cycles, and total convergence of the total count divided by number of cycles. For nonnegative countable vectors these two conclusions imply \(\ell^1\) convergence to the mean vector: subtract their pointwise minimum with the limiting vector, whose sum converges by domination. Dividing by \(\tau_k/k\to m\) then gives
\[
 J(\tau_k)/\tau_k\to P/(2S_2),\qquad
 \sum_i\sum_{j\sim i}|J_{ij}(\tau_k)/\tau_k-c_{ij}/(2S_2)|\to0 .
\]
The count coordinates are nondecreasing, so the same endpoint squeezing as (16), without square roots, gives these limits for all continuous times. Changing to physical time preserves jump counts: \(N(s)=J(D(s))\), \(N_{ij}(s)=J_{ij}(D(s))\). Combining with (6) establishes (7).

For Gamma\((a,1)\) weights all \(a>0\), the annealed discrete skeleton is the linearly edge-reinforced random walk by [2, Theorem 1], so the limiting empirical discrete directed-edge distribution is \(c_{ij}/P\). The physical-time path here is the associated VRJP, not a new physical-time convention for the discrete reinforced walk. We do not assert that its clock constant or limiting occupation is deterministic; the formulas depend on the sampled pinned field.

## 6. General inverse-clock dichotomy

The square-root summability condition has an exact converse. Let \(Z\) be any irreducible nonexplosive positive recurrent continuous-time Markov chain on a countable state set, with finite positive holding rates, started at a chosen regeneration state, and stationary probability \(\mu\). Assume the process has finite holding trajectories on every bounded time interval, as follows from nonexplosion. Define \(\ell_i(t)\) and \(s(t)\) by (10); this clock is finite at each \(t\), is strictly increasing, and tends to infinity because the regenerative occupation law gives \(\ell_o(t)/t\to\mu_o>0\). Write \(D=s^{-1}\) for its inverse and \(L_i(s(t))=\sqrt{1+\ell_i(t)}\), as in (11). Then
\[
 \lim_{t\to\infty}\frac{s(t)}{\sqrt t}=\sum_i\sqrt{\mu_i}
 \quad\text{in }(0,\infty].
 \tag{20}
\]
Indeed the coordinate occupation laws follow by the finite-mean iid return cycles and the interpolation argument of §3. If \(\sum_i\sqrt{\mu_i}<\infty\), the unweighted version of (17)–(19) applies with cycle means \(m_i=m\mu_i\). The physical occupation distribution converges in \(\ell^1\) to the normalized vector \(\sqrt{\mu_i}/\sum_j\sqrt{\mu_j}\), and \(D(s)/s^2\to(\sum_i\sqrt{\mu_i})^{-2}\). If instead \(\sum_i\sqrt{\mu_i}=\infty\), the finite-subset lower bounds from the coordinate limits \(B_i(t)\to\sqrt{\mu_i}\) show that the left side of (20) diverges. For each finite set \(F\) the numerators \(\sum_{i\in F}B_i(t)\) have a finite limit, so division by the diverging left side of (20) proves
\[
 \sum_{i\in F}\frac{L_i(s)-1}{s}\longrightarrow0,\qquad
 D(s)/s^2\longrightarrow0 .
\]
The physical path thus spends an asymptotically vanishing fraction of time in every finite set, even though the original exchangeable-time chain is positive recurrent and the inverse clock preserves its infinite discrete trajectory. This dichotomy concerns the inverse-clock path of a general Markov chain; not every such chain is a VRJP mixture, and no assertion that the divergent branch occurs in the planar model of Theorem 1 is made.

## 7. Source scope

The classical mixing representations give (8) on finite and infinite graphs [2,3], and [2] computes the limiting centered occupation on finite graphs. The present conclusions on the infinite square lattice rely on the arbitrary iid positive finite-mean localization of [1]; they are not an independent proof of that input. The additional substantive observation is that (2) supplies summable square-root regenerative means, allowing the full physical-time empirical occupation and asymptotic clock rather than just the discrete jump chain or coordinate occupation ratios. All constructions are conditional on the limiting environment and then integrate over its law. No experimental validation, exact nonrandom coefficients, higher-dimensional all-weight statement, or new general infinite exchangeable-time representation is claimed.

[1] B. Stone, *Planar linearly edge-reinforced random walk: all weights, finite-mean localization, positive recurrence and sharp return exponent*, January 1, 2027, localization companion, §§6–7, equations (24), (25), (25a), (28). Immutable proof source: https://github.com/blakestone-x/math/blob/5a2c00a995aaf02aa673d6e432e37976072268de/Probability/BasuDharKozmaVelusamy-WangZeng-PlanarLERRW-AllWeights-FiniteMeanLocalization-PositiveRecurrence-SharpReturnExponent-20270101/paper.md .

[2] C. Sabot, P. Tarrès, *Edge-reinforced random walk, vertex-reinforced jump process and the supersymmetric hyperbolic sigma model*, J. Eur. Math. Soc. 17 (2015), 2353–2378, https://arxiv.org/abs/1111.3991, Theorem 1, Proposition 1, Theorem 2(i)–(ii).

[3] C. Sabot, X. Zeng, *A random Schrödinger operator associated with the Vertex Reinforced Jump Process on infinite graphs*, J. Amer. Math. Soc. 32 (2019), 311–349, https://arxiv.org/abs/1507.07944, Theorem 1(iii), equations (2.3)–(2.4). Infinite exchangeable-time representation and recurrence dichotomy.

[4] R. Basu, A. Dhar, G. Kozma, P. Velusamy, *On the First Return Time of the Linearly Edge Reinforced Random Walk*, arXiv:2612.47168v1, https://arxiv.org/abs/2612.47168v1, Remark 2. The recent conjectural all-weight localization context for [1].

