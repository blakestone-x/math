# Superpolynomial dispersion in slowly varying random lacunary crystals

Blake Stone — 1 January 2027

## Abstract

Leclerc, Sabri and Sahlsten proved arbitrarily high polynomial quantum dispersion in one-dimensional long-range crystals and explicitly left open whether a fixed crystal can exhibit superpolynomial but subexponential dispersion. He subsequently settled deterministic existence by explicit squared-log profiles and a stronger arbitrary-profile theorem. We give a different almost-sure construction with positive symmetric summable hopping, one vertex per cell, and independent Rajchman amplitudes at a slowly changing sequence of ratios. The ratios of consecutive hopping lengths are nondecreasing integers tending to infinity sufficiently slowly. Independent bounded continuous multipliers and a convex additive-energy transfer estimate give almost-sure upper bounds uniform over every spatial mode and all real times; a separate truncated-moment argument gives uniform lower bounds. If \(L_J\) is the logarithm of the hopping length at the geometric amplitude cutoff \(J\asymp\log |t|\), then the negative logarithm of the propagator norm is comparable to \(L_J\), which grows faster than \(\log |t|\) but much slower than \(|t|\). This proves the precise two-sided scale within the random slowly varying family and produces a smooth point spectral density; bare existence was already established by He. At the same time every positive-order position moment of a point-source initial state is infinite at each nonzero time. The construction uses random multipliers only to prove existence; almost every fixed realization is a deterministic translation-invariant crystal.

## 1. Exact problem and statement

G. Leclerc, M. Sabri and T. Sahlsten [1], *Arbitrarily Fast Quantum Dispersion in Long-Range Crystals*, arXiv:2608.27326v2, actual §1.6(d) (PDF p.7), ask whether a long-range crystal with superpolynomial but subexponential dispersion exists. They propose increasing lacunarity as one possible route, and distinguish this problem from their Theorem 1.1, in which each prescribed polynomial exponent is obtained by choosing a sufficiently large but fixed lacunarity. Their deterministic obstruction excludes exponential dispersion. Zixuan He [4], WRS-P005665-v1, 10 December 2026, actual Theorems 1–3, subsequently constructs a deterministic single one-dimensional crystal with matching squared-log upper/lower bounds, proves a universal subexponential lower profile theorem, and characterizes the attainable nondecreasing upper exponents. In particular he already answers the bare existence question. We give a different almost-sure result for independent Rajchman multipliers on a specially scheduled nondecreasing unbounded ratio sequence, controlling the actual scale of each resulting family rather than claiming the prior general existence. We do not assert that our particular ratios increase strictly at every index, or that randomization is necessary.

Fix \(0<\mu<1\), and let \((c_j)_{j\ge0}\) be iid on [0,1] with a common Rajchman probability law, meaning its characteristic function \(\varphi(z)\) tends to zero as \(|z|\to\infty\). Uniform variables are one example. There is a deterministic nondecreasing sequence of integers \(\lambda_j\ge2\) for \(j\ge1\), tending to infinity, such that, with
\[
N_0=1,\quad N_j=\lambda_1\lambda_2\cdots\lambda_j,\quad
L_j=\log N_j=\sum_{i=1}^j\log\lambda_i,
\tag{1}
\]
the Hamiltonian
\[
(Hf)(k)=\sum_{j\ge0}\mu^j c_j[f(k+N_j)+f(k-N_j)]
\]
has the claimed property almost surely. This is a bounded self-adjoint convolution operator, with real scalar Floquet function
\[
h(\theta)=2\sum_{j\ge0}\mu^j c_j\cos(N_j\theta),\quad
K_t(k)=\int e^{-ith(\theta)-ik\theta}\frac{d\theta}{2\pi},\quad
D(t)=\sup_{k\in\mathbb Z}|K_t(k)|.
\tag{2}
\]
Here \(D(t)\) is exactly the \(\ell^1\)-to-\ell^\infty\) operator norm of \(e^{-itH}\). The common Rajchman law has no atoms (the classical Cesàro Fourier squared-modulus identity proves this), so almost surely all c_j are strictly positive. In particular hopping at length one is positive, the graph is connected, and it has infinitely many distinct positive hopping lengths.

**Theorem.** Put \(a=\log(1/\mu)>0\). For the sequence constructed here \(L_j/j\to\infty\), \(L_j=O(j\log(j+2))\), and for every fixed integer \(d\),
\[
L_{j+d}/L_j\longrightarrow1
\]
as \(j\to\infty\) along valid indices. For each \(0<c<1/10\), almost surely, for all sufficiently large \(|t|\),
\[
D(t)\le C_c e^{-c L_{\lfloor \log|t|/a\rfloor}} .
\tag{3}
\]
On the same probability-one set, for all sufficiently large \(|t|\),
\[
D(t)\ge c_0 e^{-(1/2+o(1))L_{\lfloor\log|t|/a\rfloor}} .
\tag{4}
\]
In particular
\[
\lim_{|t|\to\infty}\frac{-\log D(t)}{\log |t|}=\infty,\qquad
\lim_{|t|\to\infty}\frac{-\log D(t)}{|t|}=0 .
\tag{5}
\]
The point spectral measure of \(\delta_0\) has a \(C^\infty\), compactly supported density and the operator is purely absolutely continuous. Nevertheless \(\sum_k |k|^p|K_t(k)|^2=\infty\) for every \(p>0\) and every \(t\ne0\).

The key quantitative estimate is a product of transfer contractions whose exponents grow with the scale. It differs from the fixed-lacunarity independent-multiplier theorem [2] by the exact scheduling of the changing lacunarity and uniform control of the spatial supremum. We explicitly reuse the convex additive-energy input and fixed-grid lemma of that companion. No new additive-energy theorem is claimed.

## 2. The finite-grid estimate and a slow deterministic schedule

Let \(F(x)=\sum_{i=1}^4\epsilon_i\cos x_i\) on the four-dimensional angular torus, with a fixed pattern of two plus and two minus signs. For integer \(\ell\ge2\) let \(\mathcal P_\ell\) denote the Haar transfer operator for simultaneous multiplication of the four angles by \(\ell\), namely
\[
(\mathcal P_\ell g)(x)=\ell^{-4}\sum_{d\in\{0,\dots,\ell-1\}^4}
g((x+2\pi d)/\ell).
\]
As in [2], there are numbers \(\eta_\ell>0\) and \(q_\ell\le C\ell^{-3/2}\) for all sufficiently large \(\ell\), such that uniformly over x, at most a fraction \(q_\ell-\ell^{-2}\) of these inverse branches have \(|F|<\eta_\ell\). For completeness, the proof partitions each shifted cosine grid into at most four angle quadrants, each of which supplies a strictly convex or concave increasing real set, up to reflection (strict consecutive-gap inequality follows from the sign of the second derivative on the interior). Distinct grid indices in different blocks are counted separately. The classical Garaev–Konyagin energy inequality \(E(B)\ll |B|^{5/2}\) for a convex set, stated and credited in actual p.1 of [3], and two Cauchy–Schwarz applications to the pair-sum representation counts bound exact zero four-coordinate tuples by \(C_0\ell^{5/2}\): for two sets B,C, the squared pair-sum representation count is at most \([E(B)E(C)]^{1/2}\); combine the two opposite pairs. Sum over the four block choices in each coordinate. Compactness of the shifted angles and finiteness of the tuple choices then gives a positive uniform near-zero tolerance \(\eta_\ell\): otherwise a fixed violating subset along a convergent sequence of offsets would violate the exact zero bound. Explicitly one may take \(q_\ell=\min(\ell^4,\lceil C_0\ell^{5/2}\rceil)/\ell^4+\ell^{-2}\). This derivation requires no estimate on how small \(\eta_\ell\) may be.

Put \(g_s(x)=|\varphi(2sF(x))|\le1\). By the Rajchman property choose finite \(s_\ell\ge1\) such that \(|\varphi(z)|\le\ell^{-2}\) whenever \(|z|\ge2s_\ell\eta_\ell\). Thus
\[
\|\mathcal P_\ell g_s\|_\infty\le q_\ell\le C\ell^{-3/2}
\qquad(s\ge s_\ell).
\tag{6}
\]
The tolerance and Fourier threshold could grow very badly with \(\ell\); we now choose the schedule to accommodate them.

Choose a sufficiently large integer \(\ell_0\) so that (6) holds with \(q_\ell<1\) for every \(\ell\ge\ell_0\), and \(\mu\ell_0\ge2\). Choose increasing integer stage starting indices \(B_\ell\), \(\ell=\ell_0,\ell_0+1,\ldots\), with \(B_{\ell_0}=1\) and for every \(\ell>\ell_0\),
\[
B_\ell\ge \max\{2B_{\ell-1},\ \ell,\ \ell\log s_\ell\}.
\tag{7}
\]
A finite integer satisfying these requirements exists at each step. Define \(\lambda_j=\ell\) for \(B_\ell\le j<B_{\ell+1}\). The resulting integer sequence is nondecreasing, unbounded, and increases by one at successive stage starts. In particular \(\lambda_j\le\ell_0+j\), and for \(j\) in a stage \(\ell>\ell_0\),
\[
\frac{\log s_{\lambda_j}}{j}\le\frac1{\lambda_j}.
\]
The finitely many initial indices are immaterial, so \(\log s_{\lambda_j}=o(j)\). Also (7) implies that at most two stage boundaries lie between \(\lfloor J/2\rfloor\) and J for all large J. Consequently \(\lambda_J\le\lambda_{\lfloor J/2\rfloor}+2\), and as the latter tends to infinity,
\[
\frac{\log\lambda_J}{\log\lambda_{\lfloor J/2\rfloor}}\longrightarrow1.
\tag{8}
\]
Monotonicity and unboundedness give \(L_J/J\to\infty\); the bound on \(\lambda_j\) gives \(L_J=O(J\log(J+2))\). Moreover \(L_J\ge (J/2)\log\lambda_{\lfloor J/2\rfloor}\), so \(\log\lambda_J=o(L_J)\) by (8). For each fixed d, the difference \(L_{J+d}-L_J\) is a sum of at most \(|d|\) terms bounded by \(\log(\lambda_J+|d|)\), since the sequence has jumps of size one. This proves the fixed-shift ratio.

For any fixed \(\delta\in(0,1/2)\), writing \(K=\lfloor(1-\delta)J\rfloor\), we also have
\[
L_J-L_K\le(\delta J+1)\log\lambda_J\le(2\delta+o(1))L_J.
\tag{9}
\]
This is why the controlled slow growth is useful beyond merely making the thresholds attainable.

## 3. Changing-scale fourth-moment estimate

For dyadic \(T\ge2\) put \(J=\lfloor\log T/a\rfloor\), and let \(K_{t,J}(k)\) denote the kernel computed using levels j=0 through J only. For all \(t\in[T,2T]\),
\[
1\le T\mu^J<\mu^{-1}.
\tag{10}
\]
Expand the fourth moment of the truncated kernel, integrate the independent \(c_j\), and take absolute values after discarding the modulus-one spatial Fourier factors. This yields
\[
\mathbb E|K_{t,J}(k)|^4\le
\int\prod_{j=0}^J g_{t\mu^j}(N_j x)\,dx
\tag{11}
\]
uniformly in the integer k. Here \(N_jx\) is simultaneous multiplication of all four torus coordinates and x has normalized Haar measure. To verify (11), write the product of two copies of the Fourier integral and two conjugates; the independent coefficients appear only through the corresponding sum of four cosines at \(N_jx\), with signs fixed in F. Characteristic functions factor by independence. The resulting integrand may be complex, but the integral of its absolute value is exactly the stated bound.

For fixed small \(\delta>0\) and \(K=\lfloor(1-\delta)J\rfloor\), every one of the first K factors (indices \(j=0,\ldots,K-1\)) satisfies \(t\mu^j\ge s_{\lambda_{j+1}}\) for all sufficiently large dyadic T. Indeed \(t\mu^j\ge \exp[a(J-j)]\ge\exp(a\delta J)\). Since \(\log s_{\lambda_n}=o(n)\), the maximum of these logarithms over \(1\le n\le J\) is \(o(J)\): fix an arbitrary small positive bound on the tail ratios and treat the finite prefix separately. Hence the inequality holds simultaneously over all these indices and all times in the block.

Discard all factors in (11) from index K onward, as they are bounded by one. The elementary normalized transfer identity for the multiplication map \(\ell\) is \(\int g(x) f(\ell x)\,dx=\int(\mathcal P_\ell g)(y) f(y)\,dy\). The remaining integrand is a product of successive compositions by \(\lambda_1,\dots,\lambda_{K-1}\). Apply the identity first with \(\lambda_1\) to the first factor; its transfer is bounded by \(q_{\lambda_1}\), and the remaining factors have the same composition structure with the first multiplier removed. Repeat; for the final factor use its integral equal to the integral of its transfer by \(\lambda_K\), also bounded by \(q_{\lambda_K}\). We obtain
\[
\mathbb E|K_{t,J}(k)|^4
\le\prod_{j=1}^K q_{\lambda_j}
\le \exp[-(3/2)L_K+K\log C].
\]
Using (9), and \(J=o(L_J)\), this gives the uniform bound
\[
\mathbb E|K_{t,J}(k)|^4
\le \exp[-(3/2-3\delta-o(1))L_J].
\tag{12}
\]
This transfer argument does not assume independence of the expanding-map iterates; the independent randomness is solely in the coefficients in (11).

## 4. Full spatial supremum at superpolynomial scale

The details of the mesh are important: a fixed polynomial-frequency cutoff would no longer suffice. On the same time block,
\[
t\|h-h_J\|_{\mathcal A}
\le 2t\sum_{j>J}\mu^j\le4/(1-\mu)
\]
by (10), where \(\|\cdot\|_{\mathcal A}\) is the Wiener algebra norm. Convolution of Fourier coefficients and the exponential series give
\[
D(t)\le e^{4/(1-\mu)}\sup_k |K_{t,J}(k)|.
\tag{13}
\]
This retains the entire infinite tail, rather than approximating it by a negligible error on the desired superpolynomial scale.

For \(|y|\le N_J^{-1}\) the truncated entire symbol has
\[
|\Im h_J(\theta+iy)|\le C\sum_{j=0}^J\mu^j N_j/N_J
\le C\mu^J\sum_{\ell\ge0}(\mu\ell_0)^{-\ell}
\le C'\mu^J.
\tag{14}
\]
Here \(N_j/N_J\le\ell_0^{-(J-j)}\) and \(|\sinh(N_jy)|\le C N_j|y|\). This bound is uniform over the sequence and realization because \(\mu\ell_0\ge2\). By (10) the modulus of the complex oscillatory exponential is uniformly bounded. Shift the contour to \(y=-\operatorname{sgn}(k)/N_J\); periodicity cancels the vertical segments and gives \(|K_{t,J}(k)|\le C e^{-|k|/N_J}\). In particular all modes \(|k|>B N_J L_J\), for any fixed \(B>c+1\), obey \(O(e^{-B L_J})\). The remaining number of modes is \(O(e^{L_J} L_J)\).

The time Lipschitz bound \(|K_{t,J}(k)-K_{u,J}(k)|\le [2/(1-\mu)]|t-u|\) follows directly from the bounded symbol. For \(0<c<1/10\), choose \(\delta>0\) so small that \(3\delta+5c<1/2\), and use a time grid in [T,2T] of spacing at most \(e^{-c L_J}\), containing \(O(T e^{c L_J})\) points. Markov's inequality applied to (12) bounds the probability that \(|K_{t,J}(k)|>e^{-c L_J}\) at a fixed grid point by \(\exp[-(3/2-3\delta-4c-o(1))L_J]\). The union over the grid and all relevant modes has probability at most
\[
C\,T L_J\,\exp[-(1/2-3\delta-5c-o(1))L_J].
\tag{15}
\]
Since \(\log T=O(J)=o(L_J)\) and \(\log L_J=o(L_J)\), this is at most \(e^{-\varepsilon L_J}\) for some \(\varepsilon>0\) and large T. It is summable over dyadic T. Borel–Cantelli, the deterministic time Lipschitz bound, the strip tail and (13) give the upper bound \(D(t)\le C_c e^{-c L_J}\) for every time in every sufficiently large dyadic block. If \(J(t)=\lfloor\log t/a\rfloor\), the difference \(J(t)-J\) is bounded by a constant (depending on \(\mu\)) uniformly on the block. The fixed-shift ratio from §2 gives \(L_J/L_{J(t)}\to1\). To obtain exactly (3) for any \(c<1/10\), run the preceding argument with a slightly larger \(c'<1/10\) first; then for large t, \(c'L_J\ge c L_{J(t)}\). Taking a countable sequence of \(c'\) increasing to \(1/10\) gives one probability-one set for all \(c<1/10\). Negative times follow by conjugation and spatial reflection. This proves (3).

## 5. Matching order from below and spectral properties

We give a direct subexponential lower bound, stronger in scope than merely excluding exponential decay. Fix a nonnegative integer d large enough that
\[
2\mu^{d}/(1-\mu)\le1/8.
\]
For \(t\ge1\), let \(J(t)=\lfloor\log t/a\rfloor\) and \(M=J(t)+d\). The deterministic tail satisfies
\[
t\|h-h_M\|_\infty\le2t\,\mu^{M+1}/(1-\mu)
\le2\mu^d/(1-\mu)\le1/8.
\]
The last inequality uses \(t\mu^{J(t)+1}<1\). By the scalar phase Lipschitz inequality and Parseval, the \(\ell^2\)-distance between the full and truncated kernel coefficient vectors is at most \(1/8\). Both vectors have norm one. The same geometric sum as in (14) for the angular derivative gives
\[
\|h'_M\|_\infty\le2\sum_{j=0}^M\mu^j N_j
\le C \mu^M N_M .
\]
Consequently Parseval and the ordinary differentiable chain rule give \(\sum_k k^2|K_{t,M}(k)|^2=t^2\|h'_M\|_2^2\le C_1 N_M^2\), since \(t\mu^M\le\mu^{d-1}\). Choose a fixed \(C_2\) large enough that the norm of the truncated coefficient vector outside \(|k|\le C_2N_M\) is at most \(1/8\) by Markov on that squared moment. The full coefficient vector has norm outside the same range at most \(1/4\), so at least \(15/16\) of its squared norm lies inside. There are \(O(N_M)\) such integer modes. Therefore
\[
D(t)\ge c_0 N_M^{-1/2}=c_0 e^{-L_M/2}.
\]
Since \(L_M/L_{J(t)}\to1\) for fixed d, this proves (4). The same argument or conjugation applies to negative times.

Equations (3)–(4), together with \(L_J/J\to\infty\) and \(L_J=O(J\log(J+2))\), give both limits in (5). In particular a fixed sample is superpolynomial for every prescribed power but is genuinely slower than exponential, not just uncontrolled from below. This exhibits the behavior in the stated distinct random family. It actually controls \(-\log D(t)\) up to fixed positive multiplicative constants on the logarithmic scale \(L_{J(t)}\). We do not claim a more specific explicit growth profile for \(L_J\), as the finite-grid tolerances in (7) are not quantitative.

The point spectral measure is \(h_*(d\theta/(2\pi))\), whose Fourier transform is \(K_t(0)\). Superpolynomial decay implies that its Fourier transform times every fixed power of t is integrable. Fourier inversion and differentiated dominated convergence give a \(C^\infty\) density. Its support lies in the bounded spectral interval of H. As in §1, all vector spectral measures are pushforwards \(h_*(|\widehat f|^2 d\theta/(2\pi))\), hence absolutely continuous with respect to that measure. This proves pure absolute continuity.

Finally, for any \(s>0\), the Sobolev norm of h would require the series \(\sum_j N_j^{2s}\mu^{2j}c_j^2\) to be finite. There exists an \(\epsilon>0\) with \(\Pr(c_j\ge\epsilon)>0\); independence gives infinitely many such j almost surely by Borel–Cantelli. Since \(L_j/j\to\infty\), the summands along those j tend to infinity, simultaneously for every \(s>0\). Thus \(h\notin H^s\) for every positive order. For any fixed \(t\ne0\), if the position moment of order \(p>0\) were finite, Parseval would imply \(e^{-ith}\in H^{p/2}\), hence \(H^\sigma\) with \(0<\sigma<\min(p/2,1)\). Continuity of h permits a finite interval cover on which a smooth inverse branch of the map \(h\mapsto e^{-ith}\) exists, because the image angles in each interval can be confined to an arc of length below \(\pi\). The branch is Lipschitz on a neighbourhood of that arc. The \(H^\sigma\) Gagliardo seminorm on each smaller interval is bounded under this Lipschitz composition, and a smooth finite partition of unity gives global \(H^\sigma\) regularity of h. This contradicts the preceding series. The argument is deterministic for every t nonzero on the single probability-one event that infinitely many \(c_j\ge\epsilon\). Thus all positive spatial moments are infinite at every such t.

The latter fact is compatible with the smooth spectral density: the regularity of the occupation measure of h and the spatial moment of its oscillatory Fourier coefficients are different questions. It is an illustration of the long-range mechanism, not a finite propagation speed or a laboratory realization claim.

## References and scope

[1] G. Leclerc, M. Sabri and T. Sahlsten, *Arbitrarily Fast Quantum Dispersion in Long-Range Crystals*, arXiv:2608.27326v2, https://arxiv.org/pdf/2608.27326v2. Actual §1.6(d), PDF p.7, explicitly leaves superpolynomial but subexponential dispersion open and proposes increasing ratios as a possible mechanism; the deterministic arbitrarily fast polynomial theorem and obstruction to exponential decay are prior.

[2] B. Stone, *Arbitrarily fast almost-sure quantum dispersion in random lacunary crystals*, 1 January 2027, companion manuscript in this research series. The fixed-lacunarity Rajchman-amplitude theorem, convex-grid lemma and strip method are antecedents explicitly reused. The variable schedule, superpolynomial uniform mesh and two-sided lower control establish the distinct random-family theorem here.

[3] T. Schoen and I. D. Shkredov, *On sumsets of convex sets*, arXiv:1105.3542, https://arxiv.org/pdf/1105.3542. Actual p.1 gives the classical Garaev–Konyagin convex-set energy estimate used above.

[4] Zixuan He, *Sharp dispersive profiles and coupled crystals with squared-log decay*, WRS-P005665-v1, 10 December 2026, https://worldresearchstate.com/research/papers/WRS-P005665/v/1/paper.pdf. Actual Theorems 1–3 already prove deterministic superpolynomial/subexponential existence, arbitrary attainable-profile classification, and universal lower-profile theorem; see also He’s higher-dimensional Theorem 4. The present result is an alternative probabilistic construction for the specified independent random-amplitude, slowly varying lacunarity family, not a first solution of the 1D existence question. No claim about atomic multipliers, strict step-by-step growth, or an optimal prescribed profile.
