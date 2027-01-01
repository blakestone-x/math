# An independent conditional-pair estimate for multiplicative lacunary dispersion

Blake Stone — 1 January 2027

## Abstract

Leclerc, Sabri and Sahlsten asked whether random multiplicative hopping amplitudes on a lacunary long-range crystal lead to fast almost-sure dispersion, and whether dispersion can be related to the Lyapunov exponent of the amplitude process. He already proved the affirmative result for all bounded positive multiplicative factors with negative mean logarithm and the Lyapunov-controlled scale. We give an independent conditional-pair proof for uniform logarithmic increments on a fixed nondegenerate compact interval of strictly positive values, with an explicit sufficient transfer exponent. The sufficient exponent is explicit in the logarithmic amplitude Lyapunov exponent and the lacunarity. The key is to condition on consecutive pair sums of logarithmic increments: the remaining intermediate amplitudes become independent despite multiplicative dependence across levels. Convex additive energy on the two-step expanding-map preimage grid then gives a fourth-moment contraction beating the spatial mode count. Typical logarithmic growth controls both truncation and the number of active random levels. We also record the full fractional Sobolev threshold; the root-mean-square transport threshold, including its critical divergence, and the general Lyapunov-controlled dispersive scale are exact prior in He. We do not claim the exact dispersive exponent or a theorem for arbitrary multiplicative laws.

## 1. Source problem and model

G. Leclerc, M. Sabri and T. Sahlsten [1], *Arbitrarily Fast Quantum Dispersion in Long-Range Crystals*, arXiv:2608.27326v2, §1.6(b) (actual PDF p.6, random and multiplicative hopping), explicitly propose amplitudes \(w_{\lambda^n}=X_1\cdots X_n\) and ask whether almost-sure fast dispersion, Lyapunov-exponent descriptions, and phase transitions hold. Their deterministic fast-dispersion results are antecedents. Zixuan He [4], WRS-P004515-v1, 10 December 2026, actual Theorems 1–2, proves the exact affirmative multiplicative conclusion in a broader class: all bounded positive iid factors bounded away from zero with negative mean logarithm (including factors above one), with upper decay exponent on the scale log lacunarity/mean logarithmic contraction, lower obstruction, and exact RMS phase and critical divergence. His proof is pathwise oscillatory transfer using bounded amplitude ratios. Our uniform-log subclass is contained in his theorem, so we do not claim the original multiplicative question or RMS threshold as a new answer. A separate companion [2] answers their independent-multiplier question for Rajchman laws using a convex-energy transfer bound. That direct product of characteristic functions is not available for multiplicative amplitudes. Here we give an alternative conditional-pair convex-energy transfer argument, with an explicit sufficient exponent in this concrete continuous law family and the fractional Sobolev threshold. Our sufficient lower bound on the attainable decay exponent is not an exact formula for that exponent and is not claimed as a first affirmative result for the source question.

Fix any \(0<a<A<\infty\). Let \(U_1,U_2,\dots\) be independent uniform variables on \([a,A]\), let \(X_i=e^{-U_i}\), and write
\[
S_0=0,\quad S_n=\sum_{i=1}^nU_i,\quad W_n=e^{-S_n},
\qquad m=\mathbb E U_1=\frac{a+A}2.
\]
Thus the amplitudes are exactly \(W_n=X_1\cdots X_n\), with \(W_0=1\) and \(-n^{-1}\log W_n\to m\) almost surely by the strong law. Let \(\lambda\ge2\) be an integer. On \(\ell^2(\mathbb Z)\) define the bounded self-adjoint translation-invariant Hamiltonian
\[
(Hf)(j)=\sum_{n\ge0}W_n[f(j+\lambda^n)+f(j-\lambda^n)]
\]
with \(2\sum W_n\le2/(1-e^{-a})\). Write, with normalized Haar measure \(d\theta/(2\pi)\),
\[
h(\theta)=2\sum_{n\ge0}W_n\cos(\lambda^n\theta),\quad
K_t(k)=\int e^{-it h(\theta)-ik\theta}\frac{d\theta}{2\pi},\quad
D(t)=\sup_{k\in\mathbb Z}|K_t(k)|.
\tag{1}
\]
The last quantity is exactly the \(\ell^1\)-to-\(\ell^\infty\) norm of the propagator. We have an infinite connected position graph with positive hopping coefficients, not a model of independently disordered sites.

**Theorem 1.** There are absolute constants \(C,\lambda_0\) and numbers \(Q_\lambda>0\) for integers \(\lambda\ge\lambda_0\), with \(Q_\lambda\le C\lambda^{-3}\), such that for every interval \(0<a<A<\infty\), every integer \(\lambda\ge\lambda_0\) with \(\lambda>e^A\), and every \(b>0\) satisfying
\[
\frac{\tfrac12\log(1/Q_\lambda)-\log\lambda}{m}>5b+1 ,
\tag{2}
\]
we have \(D(t)=O_\omega(|t|^{-b})\) almost surely as \(|t|\to\infty\). In particular, for every fixed interval \([a,A]\) and prescribed \(b>0\), all sufficiently large integers \(\lambda\) satisfy the hypotheses and give this rate, keeping the multiplicative law fixed. For each nonnegative integer \(k\), one can choose parameters with the point spectral measure of \(\delta_0\) having a \(C^k\) density, and the operator then being purely absolutely continuous almost surely.

There is no assertion of superpolynomial decay for a fixed parameter pair, nor of the exact best \(b\). In (2) the mean logarithmic amplitude contraction \(m\), not the deterministic fastest possible contraction A or slowest a, occurs in the rate. In particular the sufficient exponent grows at least as \(\log\lambda/(10m)-O(1)\) as \(\lambda\to\infty\) at fixed law (strict inequality in the sufficient condition).

**Theorem 2.** For every integer \(\lambda\ge2\) (not just the fast-dispersion range), almost surely
\[
h\in H^s(\mathbb T)\quad\Longleftrightarrow\quad s<m/\log\lambda
\tag{3}
\]
for every real \(s\ge0\), including failure at equality. The point-source second spatial moment is finite exactly when \(m>\log\lambda\), for every \(t\ne0\). In that case it equals \(t^2\|h'\|_2^2\), with the normalized angular derivative convention of (1); otherwise it is infinite for every \(t\ne0\). For \(m<\log\lambda\), every \(\epsilon>0\) gives the all-time deterministic-among-samples lower bound
\[
D(t)\ge c_{\omega,\epsilon}|t|^{-\log\lambda/(2m)-\epsilon},\qquad |t|\ge1.
\tag{4}
\]
Thus the attainable decay exponent is bounded above by \(\log\lambda/(2m)\), even in the fast regime. Theorem 1 supplies a sufficient fast rate strictly below that obstruction; we do not identify the exact exponent.

## 2. Two-step cosine transfer contraction

We record the classical convex-grid bound used in [2], with its proof to make the argument self-contained except for the standard additive-energy theorem. For a strictly convex finite real set B, increasing consecutive gaps, the Garaev–Konyagin bound is \(E(B)\le C_0|B|^{5/2}\); see actual p.1 of [3]. Here \(E(B)=\#\{b_1+b_2=b_3+b_4\}\). Reflection and translation preserve the energy, so strictly concave increasing listings are allowed as well.

For integer \(L\ge2\), shifted cosine grids
\[
b_i(d)=\cos((x_i+2\pi d)/L),\quad 0\le d<L,\quad x_i\in[0,2\pi],\quad i=1,\dots,4,
\]
can each be partitioned by angle quadrant into at most four strictly monotone, strictly convex or concave listings. The strict curvature on each open quadrant makes the consecutive differences strictly monotone, by integration of the derivative over equal intervals. The possible quadrant endpoints do not affect strictness. Blocks of size at most two satisfy the energy bound after adjusting the absolute constant. Repeated cosine values in different blocks are counted as different grid labels. For any fixed sign pattern \(\epsilon_i\in\{-1,1\}\), each choice of four blocks, with the signs absorbed into the sets, has at most
\[
[E(B_1)E(B_2)E(B_3)E(B_4)]^{1/4}
\le C_0L^{5/2}
\]
solutions of \(b_1+b_2+b_3+b_4=0\). Indeed the squared norm of the pair-sum representation function of \(B+C\) is the scalar product of the two difference representation functions; use Cauchy–Schwarz twice, once between the two pair sums and once for each pair-sum squared norm. Summing over at most \(4^4\) block choices gives a bound \(C_1 L^{5/2}\) on the total number of zero grid quadruples.

Let \(M_L=\min(L^4,\lceil C_1 L^{5/2}\rceil)\). By compactness in the four shifted angles and finiteness of the grid choices and signs, there is a number \(\zeta_L>0\) so that the number of quadruples with \(|\sum_i\epsilon_i b_i(d_i)|<\zeta_L\) is also at most \(M_L\). Otherwise a sequence of tolerances decreasing to zero and a subsequence of the shifts with the same violating subset of \(M_L+1\) quadruples would produce that many exact zeros. Define
\[
q_L=M_L/L^4+L^{-2}.
\]
For sufficiently large L, \(q_L\le C_2 L^{-3/2}<1\). On the four-angle torus let \(\mathcal T\) multiply all coordinates by \(\lambda\), and put \(F(\theta_1,\ldots,\theta_4)=\sum_i\epsilon_i\cos\theta_i\). The Haar-preserving map \(\mathcal T^2\) has \(L=\lambda^2\) inverse branches per coordinate. Its normalized transfer operator \(\mathcal P\) satisfies
\[
\int g(x) f(\mathcal T^2 x)\,d x
=\int (\mathcal P g)(x) f(x)\,dx,\qquad
(\mathcal P g)(x)=L^{-4}\sum_{d\in\{0,\ldots,L-1\}^4}
g((x+2\pi d)/L).
\tag{5}
\]
All torus integrals use probability Haar. In particular, for any characteristic function \(\varphi\) that obeys \(|\varphi(z)|\le L^{-2}\) on \(|z|\ge2s_0\zeta_L\), the nonnegative function \(g(x)=|\varphi(2sF(x))|\) has \(\|\mathcal P g\|_\infty\le q_L\) whenever \(s\ge s_0\). This is exactly the good-branch contraction used below.

## 3. Conditional independence of intermediate amplitudes

Group logarithmic increments in pairs and put
\[
V_j=U_{2j-1}+U_{2j},\quad j\ge1 .
\]
The \(V_j\) are independent, and all even \(S_{2j}\) are measurable functions of them. Given all pair sums up to J, the separate intermediates \(U_{2j-1}\) are independent, with conditional law uniform on
\[
I(V_j)=[\max(a,V_j-A),\,\min(A,V_j-a)] .
\]
This follows by the unit-Jacobian substitution \((u,v)\mapsto(u,u+v)\) on the square \([a,A]^2\); the conditional product follows from independence of those pairs. The interval length is \(\ell(v)=\min(v-2a,2A-v)\). Its almost surely positive values include arbitrarily small lengths, which we must not treat as uniformly nondegenerate.

Set \(\tau=(A-a)\lambda^{-2}>0\). Call pair j bad when \(\ell(V_j)<\tau\). By the triangular sum density or the area of the two corner triangles in the original square,
\[
p_{\mathrm{bad}}=\mathbb P(\ell(V_j)<\tau)
=\tau^2/(A-a)^2=\lambda^{-4}.
\tag{6}
\]
For the other pairs, the conditional multiplier \(Z_j=e^{-U_{2j-1}}\) has density \(1/(\ell(V_j)z)\) on an interval with endpoints in \([e^{-A},e^{-a}]\). For any such interval with length in logarithmic coordinates at least \(\tau\), integration by parts gives the uniform bound
\[
|\varphi_v(z)|=\left|\mathbb E(e^{iz Z_j}\mid V_j=v)\right|
\le \frac{2e^A}{\tau |z|},\qquad z\ne0.
\tag{7}
\]
Indeed the two endpoint absolute contributions plus the integral of the absolute derivative of \(1/x\) are exactly twice the inverse of the smaller endpoint, divided by the logarithmic length. Thus for \(L=\lambda^2\), choose a finite \(s_0\ge1\) so that \(2e^A/(\tau\,2s_0\zeta_L)\le L^{-2}\). The transfer bound following (5) holds for all good conditional laws with this same \(s_0\).

Truncate the symbol at even level \(2J\). The even terms from \(0,2,\dots,2J\) are fixed by \((V_j)_{1\le j\le J}\), and the odd terms have random amplitudes
\[
W_{2j-1}=e^{-S_{2j-2}}Z_j,\qquad 1\le j\le J .
\]
The intermediate randomness is conditionally independent. Define \(\kappa_j(t)=t e^{-S_{2j-2}}\). Expanding the fourth absolute moment of the kernel \(K_{t,2J}(k)\) of the truncated symbol, conditioning on the sums, and discarding the modulus-one phases of all even terms and the spatial Fourier factors gives the uniform bound
\[
\mathbb E\big(|K_{t,2J}(k)|^4\mid V_1,\ldots,V_J\big)
\le \int\prod_{j=1}^J
|\varphi_{V_j}(2\kappa_j(t) F(\mathcal T^{2j-1}x))|\,dx .
\tag{8}
\]
Here the signs in F are two plus and two minus; the sign convention of the characteristic function is immaterial to the modulus. Haar invariance removes the first \(\mathcal T\). For any \(J_*\le J\) for which \(\kappa_j(t)\ge s_0\) for all \(j\le J_*\), discard the other factors and iterate (5) on the first \(J_*\) factors. This gives a bound by \(\prod_{j\le J_*}c(V_j)\) where \(c(v)=q_{\lambda^2}\) for good v and 1 otherwise. This is a pointwise conditional statement; dependence between the active \(\kappa_j\) is allowed, since only their lower bound is used.

The expectation of that product is exactly \(Q_\lambda^{J_*}\), with
\[
Q_\lambda=(1-\lambda^{-4})q_{\lambda^2}+\lambda^{-4}
\le C_3\lambda^{-3},
\tag{9}
\]
by independent pair sums. This bound is independent of a,A; the finite constant \(s_0\) depends on the interval. The pointwise statement and (9) will be combined with a high-probability event, not by treating good pairs as independent of the active-count event.

## 4. Typical time scales and uniform supremum

Suppose (2) holds. Choose \(0<\delta<m\) small enough that
\[
\gamma_\delta-\frac{\log\lambda}{m-\delta}>5b+1,\qquad
\gamma_\delta=\frac{\log(1/Q_\lambda)}{2(m+\delta)} .
\tag{10}
\]
This follows by strictness and continuity. For dyadic \(T=2^n\to\infty\), put
\[
J=\left\lceil\frac{\log T}{2(m-\delta)}\right\rceil,\qquad
J_*=\left\lfloor\frac{\log(T/s_0)}{2(m+\delta)}\right\rfloor.
\]
For all large T, \(1\le J_*\le J\). Consider the event
\[
E_T=\{S_{2J}\ge\log T,\quad
S_{2J_*-2}\le\log(T/s_0)\}.
\tag{11}
\]
It depends only on the pair sums, and since the \(U_i\) are bounded, independent with mean m, its complement has probability \(O(T^{-c})\) for some \(c>0\). Indeed the first inequality fails only if the sum at time \(2J\) lies at least \(\delta(2J)\) below its mean, as \(\log T\le2J(m-\delta)\). For the second, \(\log(T/s_0)\ge2J_*(m+\delta)\), so failure requires upward deviation at least \(\delta(2J_*-2)\) from the mean. Apply the elementary bounded-iid Chernoff–Hoeffding bound at each deterministic length, both comparable to \(\log T\). Constants may depend on a,A,δ and \(s_0\). The complement is summable over dyadic T; crucially it is the *same event for every time and spatial mode in that block*, so we do not multiply its probability by a mesh size.

On \(E_T\), for every \(t\in[T,2T]\) and every \(j\le J_*\), \(\kappa_j(t)\ge T e^{-S_{2J_*-2}}\ge s_0\), by monotonicity of S. Multiply the conditional estimate (8) by \(\mathbf1_{E_T}\), integrate the pair sums, and bound the resulting nonnegative product by its unconditional expectation (9). We obtain
\[
\mathbb E[\mathbf1_{E_T}|K_{t,2J}(k)|^4]
\le Q_\lambda^{J_*}\le C T^{-\gamma_\delta}
\tag{12}
\]
uniformly on the entire time block and all integer k. This is the key use of the typical growth m without paying for atypical events separately at every mesh point.

On \(E_T\), the symbol tail is bounded in Wiener norm (sum of absolute Fourier coefficients):
\[
t\|h-h_{2J}\|_{\mathcal A}
\le2t W_{2J}\sum_{\ell\ge1}e^{-a\ell}
\le4/(1-e^{-a}).
\]
By the convolution inequality \(\|fg\|_{\mathcal A}\le\|f\|_{\mathcal A}\|g\|_{\mathcal A}\) and its exponential-series implication, convolution with the Fourier coefficients of the tail exponential gives
\[
D(t)\le e^{4/(1-e^{-a})}\sup_k|K_{t,2J}(k)|.
\tag{13}
\]
We also have \(\|h_{2J}\|_\infty\le2/(1-e^{-a})\) deterministically, giving the same Lipschitz constant for the truncated kernel in t.

For complex angles \(\theta+iy\) with \(|y|\le\lambda^{-2J}\), use \(\sinh u\le C|u|\) on \(|u|\le1\), and the amplitude ratio bound \(W_j/W_{2J}\le e^{A(2J-j)}\). Since \(\lambda>e^A\), the resulting geometric sum gives
\[
|\Im h_{2J}(\theta+iy)|
\le C\sum_{j=0}^{2J}W_j\lambda^{j-2J}
\le C W_{2J}\sum_{\ell\ge0}(e^A/\lambda)^\ell
\le C_{\lambda,A} W_{2J}.
\]
On \(E_T\), \(tW_{2J}\le2\). Therefore the truncated oscillatory exponential has uniformly bounded modulus on that strip. Moving the Fourier contour to \(y=-\operatorname{sgn}(k)\lambda^{-2J}\) gives
\[
|K_{t,2J}(k)|\le C_{\lambda,A}e^{-|k|\lambda^{-2J}} .
\tag{14}
\]
The analytic integrand is periodic with cancelling vertical edges. Thus for any fixed \(B>b+1\), modes outside \(|k|\le B\lambda^{2J}\log T\) already satisfy \(O(T^{-B})\) on \(E_T\). This leaves only \(O(T^{\log\lambda/(m-\delta)}\log T)\) modes.

Use a mesh of size \(O(T^{b+1})\) and spacing at most \(T^{-b}\) on [T,2T]. By (12) and Markov, the probability of \(E_T\) and a failure at some relevant mode and mesh time (threshold \(T^{-b}\)) is at most
\[
C(\log T)T^{\log\lambda/(m-\delta)+5b+1-\gamma_\delta}.
\tag{15}
\]
Condition (10) makes this summable over dyadic T. Add the summable probability of \(E_T^c\) once per block. Borel–Cantelli gives that almost surely all sufficiently late blocks have \(E_T\) and no mesh failure. Deterministic time Lipschitz continuity and (14) extend to all times and modes in those blocks. Equation (13) recovers the entire symbol. Negative times follow by conjugation and mode reflection since h is real. This proves the dispersion bound.

By (9), \(\frac12\log(1/Q_\lambda)-\log\lambda\ge\frac12\log\lambda-\frac12\log C_3\to\infty\). Hence every fixed interval and b admit all sufficiently large integer \(\lambda\). This gives the claimed Lyapunov-dependent sufficient exponent. At a selected \(b>k+1\), the point spectral measure has integrable Fourier transform with kth polynomial weight by (1); Fourier inversion yields the \(C^k\) density. All vector spectral measures are absolutely continuous with respect to the pushforward \(h_*(d\theta/(2\pi))\), as Fourier diagonalization turns them into \(h_*(|\widehat f|^2 d\theta/(2\pi))\). This completes Theorem 1.

## 5. Exact Lyapunov transport threshold and the obstruction

The Fourier coefficients of h are precisely \(W_n\) at \(\pm\lambda^n\), with no overlap. The Sobolev sum for \(s\ge0\) is therefore finite exactly when \(\sum_{n\ge0}\lambda^{2sn}e^{-2S_n}<\infty\). The strong law immediately gives finiteness when \(s\log\lambda<m\) and divergence when \(s\log\lambda>m\). For equality the summands are \(\exp[-2(S_n-mn)]\). The uniform increments are nondegenerate with finite positive variance, so the classical law of the iterated logarithm implies that \(S_n-mn\le0\) infinitely often almost surely. The series diverges at equality. All assertions follow on the same probability-one event (no uncountable intersection is needed). This proves (3).

At any nonzero real t the point-source second moment is \(\sum_k k^2|K_t(k)|^2\), which by Parseval is finite exactly when \(e^{-ith}\in H^1(\mathbb T)\). If \(h\in H^1\), the Sobolev chain rule gives its squared angular derivative norm \(t^2\|h'\|_2^2\). Conversely, suppose \(e^{-ith}\in H^1\). Since h is continuous and t nonzero, cover the circle by finitely many open intervals on which \(-th\) varies by less than \(\pi\). On each such interval there is a smooth inverse branch of the angle map on a neighbourhood of the corresponding compact subarc of the unit circle. Composition by that smooth local branch, with bounded derivative on the relevant compact range, preserves \(H^1\) locally on a smaller interval. Hence h is locally \(H^1\) on a finite cover and globally \(H^1\) by a partition of unity. This argument applies to every t separately for each realization, so the exact threshold holds simultaneously for all nonzero t.

For \(m<\log\lambda\) let \(0<s<m/\log\lambda<1\). The fractional Sobolev seminorm characterization for \(0<s<1\) and \(|e^{-itx}-e^{-ity}|\le|t||x-y|\) give
\[
\sum_k|k|^{2s}|K_t(k)|^2\le C_s t^2\|h\|_{H^s}^2
\tag{16}
\]
for \(|t|\ge1\). Since \(\sum_k|K_t(k)|^2=1\), take \(R=C_{\omega,s}|t|^{1/s}\) large enough so that (16) bounds the mass outside \(|k|\le R\) by \(1/2\). Then \((2\lfloor R\rfloor+1)D(t)^2\ge1/2\), giving \(D(t)\ge c_{\omega,s}|t|^{-1/(2s)}\). By choosing \(s<m/\log\lambda\) sufficiently close to the endpoint we obtain (4). This obstruction is the standard fractional-moment/dispersion relation (also discussed in [1]); its exact Lyapunov substitution and critical RMS threshold are specific to this multiplicative model.

## 6. Scope

The crucial averaging step is conditional independence of the *odd* amplitudes given the *pair sums of logarithmic increments*. It does not assume independent \(W_j\), nor a uniform density bound for a nearly degenerate conditional bridge. Those bridges are explicitly retained as bad pairs in (6)–(9). The law of large numbers enters the exponent through the time truncation and active-layer count in (11); rare atypical paths are removed on entire dyadic blocks before the mesh union. The proof is for the exact source multiplicative-amplitude model with any compact nondegenerate uniform positive logarithmic interval. Other laws may admit similar conditional estimates, but atomic log-laws and general dependent cascades are not treated here. The derived lower and upper constraints on the possible decay exponents do not coincide; an exact exponent and the full spectral-type phase at all parameters remain open.

## References

[1] G. Leclerc, M. Sabri and T. Sahlsten, *Arbitrarily Fast Quantum Dispersion in Long-Range Crystals*, arXiv:2608.27326v2, https://arxiv.org/pdf/2608.27326v2. Actual §1.6(b), printed p.6, multiplicative weights and Lyapunov/phase questions; deterministic dispersion antecedent and deterministic Sobolev/dispersion restrictions credited.

[2] B. Stone, *Arbitrarily fast almost-sure quantum dispersion in random lacunary crystals*, 1 January 2027, companion manuscript in this research series. Independent Rajchman multiplier theorem, convex-energy transfer and strip truncation credited. The conditional bridge and random amplitude scale in this paper are new steps relative to that argument.

[3] T. Schoen and I. D. Shkredov, *On sumsets of convex sets*, arXiv:1105.3542v1, https://arxiv.org/pdf/1105.3542. Actual p.1 states the earlier Garaev–Konyagin energy bound for the strictly convex consecutive-gap condition. We use that classical theorem, not a new additive-energy bound.

[4] Zixuan He, *Quenched dispersion and second-moment transitions for positive lacunary hopping*, WRS-P004515-v1, 10 December 2026, https://worldresearchstate.com/research/papers/WRS-P004515/v/1/paper.pdf. Actual Theorems 1–2 and Eqs. (3)–(4), (13): broader pathwise and iid-multiplicative Lyapunov rate and RMS dichotomy, including the critical boundary. The present proof is an independent conditional-pair derivation on a subclass, and its fractional-order threshold is recorded as a refinement. No first-claim about the original multiplicative problem, the Lyapunov rate scale or the RMS threshold.
