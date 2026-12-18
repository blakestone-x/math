# Exact survival coefficient and the Q-process for the separable-permutation killed spine

**Theorem.** In the critical Boltzmann Schröder spine associated with separable permutations, let \(J\sim\nu\) be the displacement jump at a negative step and \(P(x)\) the probability that no off-spine child at the current positive step hits the target displacement \(-x\). Set
\[
Kf(x)=P(x)\mathbb E f(x+J),\qquad L(x)=\log(2+|x|).
\]
Thus a transition first kills with probability \(1-P(x)\) and otherwise makes an independent jump \(J\). There is a unique finite real \(K\)-harmonic function \(V\) with \(V(x)/L(x)^2\to1\) as \(|x|\to\infty\). It is strictly positive, even, and satisfies \(V(x)=L(x)^2+O(L(x)\log L(x))\) at infinity. For each fixed \(x\),
\[
\mathbb P_x(\text{alive at time }H)
=\frac{V(x)}{4(\log H)^2}
\left[1+O_x\left(\frac{\log\log H}{\log H}\right)\right].
\]
The analogous coefficient is \(\mathbb E V(X_0)\) when the initial location has any distribution with finite \(\mathbb E L(X_0)^2\) (the equivalent is asserted, without the displayed error rate). Conditioning on long survival yields the unique corresponding Doob \(V\)-transform in total variation on each fixed finite path prefix.

For uniform separable permutations of size \(n\), write \(q_n\) for the derangement probability. A consequence is
\[
\limsup_{n\to\infty}(\log n)^2 q_n
\le \frac12 V(0)(1+1/P(0)).
\]
This is an upper bound, not a claim that the finite-tree limiting constant has been determined.

## Inputs and exact attribution

The critical Schröder model and spine records, including the displacement law and finite record ratios, follow the original [Davis limit proof](https://itsdavis.com/solved-conjectures/results/separable-derangements-limit/proof/) and [power-law refutation](https://itsdavis.com/solved-conjectures/results/separable-derangements-asymptotic/proof/). The prior [Davis logarithmic bounds](https://itsdavis.com/solved-conjectures/results/separable-derangements-limit/logarithmic-bounds/) use spine occupation to give bounds with unspecified powers. Pinned [batch 3657](https://github.com/blakestone-x/math/blob/424480f1eeab89abf8615b97630007689d9ecba0/Derangement-limits/separable-sharp-logarithmic-derangements-3657/theorem.md) gives the exact order \(q_n\asymp(\log n)^{-2}\), but not its prefactor or a survival equivalent for the killed infinite spine. The following uses its exact quantitative inputs, adds a matching subsolution and converts exit to time survival. A targeted prior-art search found no same-model exact spine survival theorem; no priority certification.

Precisely, batch 3657 proves, for some \(b,\gamma>0\), as \(|x|\to\infty\), for \(\Delta=L(x+J)-L(x)\),
\[
\mathbb E\Delta=b|x|^{-1/2}+O(|x|^{-1/2-\gamma}),\quad
\mathbb E\Delta^2=O(|x|^{-1/2}),\quad
P(x)^{-1}-1=\frac{2b}{\sqrt{|x|}L(x)}
\left(1+O\left(\frac{\log L(x)}{L(x)}\right)\right).
\]
Also \(0<P(x)<1\) at every integer, \(\nu\) is even, \(\nu(k)>0\) for all nonzero integers (a binary negative spine branching with one Boltzmann sibling of any positive size already supplies both signs), and \(\nu(k)\ll (1+|k|)^{-3/2}\). These inputs imply \(\mathbb P(|J|>u)\ll u^{-1/2}\) and \(\mathbb E[|J|; |J|\le u]\ll\sqrt u\). In the proofs below all logarithms are natural and asymptotic constants may depend on these fixed laws.

## Matching barriers and normalized harmonicity

For fixed real \(d\), put \(g_d(t)=t^2+dt\log t\) and \(F_d(x)=g_d(L(x))\). For \(t\ge\log 2\), \(g_d''(t)\) is bounded; Taylor's estimate with the two increment moments gives
\[
\mathbb E F_d(x+J)-F_d(x)
=\frac{b}{\sqrt{|x|}}\bigl[2L(x)+d(\log L(x)+1)+O_d(1)\bigr].
\]
Here \(g_d'(L(x))O(|x|^{-1/2-\gamma})=O_d(|x|^{-1/2})\). Writing \(l=L(x)\) and \(E(x)=O(\log l/l)\) for the relative killing error, the corresponding killing term is
\[
(P(x)^{-1}-1)F_d(x)
=\frac b{\sqrt{|x|}}\bigl[2l+2d\log l+2lE(x)+2d(\log l)E(x)\bigr].
\]
The last summand is \(o_d(\log l)\), and the implicit bound on \(2lE(x)\) is independent of \(d\). Taking \(D\) larger than this bound's constant makes \(F_D\) superharmonic and \(F_{-D}\) subharmonic for large \(|x|\). Since \(K1=P<1\), adding \(C\) to \(F_D\) and subtracting \(C\) from \(F_{-D}\) preserves the inequalities and can enforce both on the remaining finite core. Choose \(C\) so that the resulting functions \(F_+\), \(F_-\) satisfy \(F_-\le L^2\le F_+\), \(F_+>0\) everywhere. Although \(F_-\) may be negative in the core, it is bounded below.

Let \(T_R\) be the first alive arrival at \(|x|\ge R\), or infinity if none occurs. Give the cemetery point value zero for all functions. For \(|x|<R\), let
\[
V_R(x)=\mathbb E_x[L(X_{T_R})^2;T_R<\infty],
\]
and define \(V_R=L^2\) on \(|x|\ge R\). Set \(\delta_R=\min_{|z|<R}(1-P(z))\), which is at least \(c/(\sqrt R\log R)\) for all large \(R\), by the killing expansion at infinity and strictly positive finite-core killing. The survival probability while staying inside to time \(t\) is at most \((1-\delta_R)^t\). Optional stopping at the first exit or killing, truncated by time \(t\), shows \(F_-\le V_R\le F_+\) as \(t\to\infty\): inside residual terms vanish since the barrier values are bounded on the finite interval, and exit terms converge by monotone convergence after adding a fixed bound for negative values (or by absolute convergence using exit integrability from \(F_+\)). The stopped barrier inequalities therefore hold for all starts. The first-step identity gives \(K V_R=V_R\) in the interior.

Diagonal subsequence compactness, \(0\le V_R\le F_+\), and integrability of \(F_+(x+J)\) at every fixed start imply a harmonic limit \(V\) by dominated convergence. The matching barriers give the stated normalization and error at infinity. A large state has positive \(V\), so one-step access proves strict positivity everywhere. Evenness follows by symmetry (indeed every \(V_R\) is even).

For any other real harmonic \(U\) with the same normalization, \(|U|\ll1+L^2\). Optional stopping on a fixed ball gives \(U(x)=\mathbb E_x[U(X_{T_R});T_R<\infty]\); the residual inside term vanishes by geometric killing, and the exit expectation is absolutely integrable by \(F_+\). The same holds for \(V\). Uniformly on the outside of a large ball \(|U-V|\le\varepsilon V\), so \(|U(x)-V(x)|\le\varepsilon V(x)\). Sending first \(R\) large and then \(\varepsilon\downarrow0\) proves uniqueness and convergence of the full exhaustion \(V_R\) pointwise.

## Sharp exit and time survival

For \(|x|<R\), the same stopping identity gives \(V(x)=\mathbb E_x[V(X_{T_R});T_R<\infty]\). Put \(M=R(\log R)^{10}\). Uniformly over each live pre-exit state \(z\) with \(|z|<R\), the expected one-step \(V\)-weight delivered to \(|z+J|>M\) is \(O(M^{-1/2}(\log M)^2)\), by \(V(y)\ll L(y)^2\), \(|J|\ge M-R\), and the jump tail estimate summed with the logarithmic weight. The expected number of live pre-exit steps is at most \(1/\delta_R\); hence total exit weight beyond \(M\) is \(O((\log R)^{-2})\). On \(R\le |y|\le M\), the two barriers give uniformly
\[
V(y)=(\log R)^2\left[1+O\left(\frac{\log\log R}{\log R}\right)\right].
\]
Since \(V\) has a uniformly positive infimum, and exit weight beyond \(M\) controls the corresponding exit probability by \(\inf_{|y|>M}V(y)\gg(\log R)^2\), this proves uniformly for \(|x|<R\)
\[
e_R(x):=\mathbb P_x(T_R<\infty)=
\frac{V(x)}{(\log R)^2}
\left[1+O\left(\frac{\log\log R}{\log R}\right)\right].
\]

For the upper time bound take \(R_-=H^2/(\log H)^8\); survival with no exit by \(H\) is at most \(\exp(-\delta_{R_-}H)\ll \exp(-c(\log H)^3)\). Otherwise an alive exit has occurred, so the upper bound is \(e_{R_-}(x)+\exp(-\delta_{R_-}H)\). For the lower bound take \(R_+=H^2(\log H)^8\). An alive exit eventually, not by time \(H\), implies survival up to \(H\). The probability of an early alive exit is bounded by the probability of an early exit of the coupled unrestricted walk. For fixed start (indeed \(|x|\le R_+/2\)), the latter is \(O(H/\sqrt{R_+})\): a jump larger than \(R_+/2\) is union-bounded, and for all other jumps use the triangle inequality and Markov on their truncated absolute sum. This is \(O((\log H)^{-4})\). Both radii satisfy \(\log R_\pm=2\log H+O(\log\log H)\). Combining proves the claimed coefficient and error. The scaled survival probabilities are bounded by \(C V(x)+1\) for all starts: use the upper argument inside \(R_-\), and the trivial bound outside, where \(V(x)\gg(\log H)^2\). Dominated convergence thus handles random starting laws.

For any fixed integer \(k\) and any alive path \((x_0,\ldots,x_k)\) with \(x_0=x\), its probability conditioned on survival to \(H\) is its path \(K\)-weight times \(\mathbb P_{x_k}(\mathrm{alive\ at}\ H-k)/\mathbb P_x(\mathrm{alive\ at}\ H)\), which converges to the weight times \(V(x_k)/V(x)\). Harmonicity makes the limit a probability distribution corresponding to the Markov kernel \(K(x,y)V(y)/V(x)\). Pointwise convergence on the countable path space to a distribution of mass one gives total variation convergence.

## Consequence for finite derangements

Use \(H=\lfloor\sqrt n/(\log n)^4\rfloor\) in the finite-hit transfer of batch 3657. The first \(H\) positive steps require \(O(H)\) full spine records; their side size \(L_{\mathrm{rec}}\) exceeds \(n/3\) with probability \(O(H/\sqrt n)=O((\log n)^{-4})\) in the independent infinite record law, as in the cited transfer. The exact weight of a specified finite spine record with \(L_{\mathrm{rec}}\le n/3\) is \(s_{n-L_{\mathrm{rec}}}/s_n\ge (1-O(n^{-1}))\rho^{L_{\mathrm{rec}}}\) uniformly; all these histories preserve the requisite largest-child spine. Thus the finite event of having a fixed point has probability at least \(1-O(n^{-1})\) times the independent infinite probability of a hit among those positive records with total side size at most \(n/3\). Taking complements gives a finite derangement upper bound by the infinite survival probability plus \(O((\log n)^{-4})\), for each root sign. In the positive-root case the starting displacement is zero; in the negative-root case it is \(J\). Their limiting constants at scale \((\log n)^2\) are \(V(0)\) and \(\mathbb E V(J)\), since \(\log H/\log n\to1/2\). The two signs have equal probabilities for \(n\ge2\). Finally \(V(0)=P(0)\mathbb E V(J)\) by harmonicity, proving the announced limsup inequality. This leaves terminal finite conditioning and a matching lower constant unresolved.
