# Normal-chain Poissonized mixing: simultaneous time-and-norm interpolation at the saturated \(L^2\) scale

Blake Stone — 31 December 2026

## Abstract

For a Poissonized finite normal Markov kernel, we obtain a simultaneous interpolation inequality transferring the worst-start \(L^2\) distance at time \(t\) into the \(L^p\) distance at time \(2(1-1/p)t\), for every \(2\le p\le\infty\). In combination with the no-jump contribution, this identifies the entire \(p\)-dependent cutoff curve whenever the \(L^2\) convergence asymptotically saturates its universal no-jump bound. The transfer includes nonreversible normal kernels by retaining the skew-adjoint motion as a fixed unitary factor during complex interpolation. The reversible interpolation ingredient is classical and is already implicit in the Stein interpolation argument of Montenegro and Tetali. The rate-one Poissonized random-transposition shuffle provides a benchmark illustration of the transfer, with center \((1-1/p)n\log n\) and an \(O(n)\) window uniformly over \(p\ge2\). Much sharper fixed-order transposition profiles were established by Eriksson (December 2026); we credit this result and claim no new fixed-order transposition cutoff theorem. The distinct contribution is the general finite normal-kernel saturation transfer, including nonreversibility and moving orders. Discrete-time transposition profiles are outside our scope.

## 1. Convention

Let \(K\) be an irreducible stochastic matrix on a finite state space \(\Omega\), with stationary probability \(\pi\) positive everywhere. We consider the rate-one Poissonization
\[
 H_t=e^{-t(I-K)}=e^{-t}\sum_{m\ge0}\frac{t^m}{m!}K^m
 \qquad(t\ge0).
\]
The operators act on functions in the complex Hilbert space \(L^2(\pi)\). Denote the adjoint by \(K^*\) and the projection onto constant functions by \(\Pi\). Assume \(K\) is normal on this Hilbert space, that is, \([K,K^*]=0\). This includes every reversible kernel but also allows nonreversible normal examples. No aperiodicity of the discrete kernel is required.

Write
\[
 h_t^x(y)=H_t(x,y)/\pi(y),\qquad
 d_p(t)=\max_{x\in\Omega}\|h_t^x-1\|_{L^p(\pi)}
 \quad(1\le p\le\infty).
\]
For \(p=\infty\) this means the essential supremum, equal to the maximum since the state space is finite and has full stationary support. Put \(\pi_*=\min_x\pi(x)\) and \(b_x(y)=1_{\{x=y\}}/\pi(x)-1\), a mean-zero function. The density identity is \(h_t^x-1=H_t^*b_x\), as follows directly by taking the adjoint in the measure \(\pi\).

## 2. A simultaneous time-and-norm transfer

**Theorem 1.** For every finite irreducible normal \(K\), every \(t>0\), and every \(2\le p\le\infty\), with \(\alpha=1-1/p\) and \(1/\infty=0\),
\[
 \boxed{\ d_p(2\alpha t)\le d_2(t)^{\,2\alpha}.\ }
 \tag{1}
\]
Moreover for every \(u\ge0\),
\[
 d_p(u)\ge \max\{0,e^{-u}\pi_*^{-\alpha}-\pi_*^{1/p}\}.
 \tag{2}
\]
For normal as well as reversible kernels (1) is uniform in the order \(p\). We do not assert its converse outside the usual reversible \(p=\infty\) endpoint.

**Proof.** Decompose the adjoint generator as
\[
 I-K^*=A+B,\qquad
 A=I-\frac{K+K^*}{2},\qquad
 B=\frac{K-K^*}{2}.
\]
The operator \(A\) is self-adjoint and positive semidefinite: \(K\) is an \(L^2(\pi)\) contraction by Jensen's inequality and stationarity, so \(\operatorname{Re}\langle Kf,f\rangle\le\|f\|_2^2\). The operator \(B\) is skew-adjoint. Normality gives \([A,B]=0\). Both preserve the constants and the mean-zero space, and \(B\) vanishes on constants. Define \(S_t=e^{-tA}\). The skew factor \(e^{-uB}\) is unitary for real \(u\), and commutes with \(A\) and \(S_t\). Consequently
\[
 H_t^*=S_t e^{-tB},\qquad
 \|S_t b_x\|_2=\|H_t^*b_x\|_2\le d_2(t).
 \tag{3}
\]

Fix an order \(p\) with \(2<p<\infty\), put \(\theta=1-2/p\), and keep the particular real time \(u=(1+\theta)t=2\alpha t\) fixed. For each starting state \(x\), consider the vector-valued function analytic on the strip \(0\le\operatorname{Re}z\le1\):
\[
 F_x(z)=e^{-t(1+z)A}e^{-uB}b_x.
 \tag{4}
\]
The skew evolution is fixed, not analytically continued in \(z\). This is important when the kernel is normal but nonreversible. The family is uniformly bounded on the whole strip since the imaginary-time factor \(e^{-it(\operatorname{Im}z)A}\) is unitary and \(A\ge0\), while the state space is fixed and finite. On the first boundary, all factors other than \(S_t\) are commuting unitaries, so for any real \(v\),
\[
 \|F_x(iv)\|_2=\|S_t b_x\|_2\le d_2(t).
 \tag{5}
\]
On the second boundary, write \(U_v=e^{-itvA}e^{-uB}\), a unitary commuting with \(A\) and preserving the mean-zero space. Then \(F_x(1+iv)=S_t U_v S_t b_x\). A mean-zero function \(f\) evaluates at \(y\) by pairing it with \(b_y\) in \(L^2(\pi)\). Thus self-adjointness of \(S_t\), Cauchy–Schwarz, and (3) give
\[
 |F_x(1+iv)(y)|
 =|\langle U_v S_t b_x,S_t b_y\rangle|
 \le \|S_t b_x\|_2\|S_t b_y\|_2
 \le d_2(t)^2 .
 \tag{6}
\]
Taking the maximum over \(y\) bounds its \(L^\infty\) norm by the same quantity.

The classical complex interpolation theorem for \(L^2(\pi)\) and \(L^\infty(\pi)\), at \(1/p=(1-\theta)/2\), now yields
\[
 \|F_x(\theta)\|_p
 \le d_2(t)^{1-\theta}(d_2(t)^2)^\theta
 = d_2(t)^{1+\theta}.
\]
If \(d_2(t)=0\), (3) directly gives \(F_x=0\) and the conclusion is trivial. At the real target \(\theta\), formula (4) is exactly \(H_u^*b_x=h_u^x-1\), by the choice of the fixed skew time \(u\). Take the maximum over \(x\). This proves (1); the endpoints \(p=2,\infty\) follow directly from (3) and (6) with their respective real target times, without interpolation.

For (2) choose a state \(x\) of mass \(\pi_*\). The zeroth term of the Poissonization gives \(H_u(x,x)\ge e^{-u}\). Hence
\[
 \|h_u^x-1\|_p\ge \pi_*^{1/p}|h_u^x(x)-1|
 \ge e^{-u}\pi_*^{-\alpha}-\pi_*^{1/p}.
\]
The right side may be negative, in which case the claimed maximum with zero is the trivial lower bound. The same argument works for \(p=\infty\), interpreting \(\pi_*^{1/p}=1\). This proves (2). \(\square\)

### Relation to classical interpolation

In the reversible case \(B=0\). The underlying interpolation inequality is a direct consequence of the Stein-interpolation argument of R. Montenegro and P. Tetali, *Mathematical Aspects of Mixing Times in Markov Chains* (2006), §4.3, Theorem 4.16 and the proof of Theorem 4.13. In their notation, interpolating the centered heat semigroup between imaginary time in \(L^2\to L^2\) and complex time with real part \(t\) in \(L^2\to L^\infty\) gives
\[
 \|H_{\theta t}-\Pi\|_{2\to2/(1-\theta)}
 \le d_2(t)^\theta.
\]
Composing with \(H_t-\Pi\) from \(L^1\) to \(L^2\), whose norm is \(d_2(t)\), produces (1) for reversible kernels. We explicitly credit this antecedent, not a new interpolation principle. The proof above records the nonreversible normal version by isolating the commuting skew-adjoint factor and gives a direct finite-state distance formulation. For a general nonnormal kernel this factorization and its exact boundary norms need not hold.

## 3. Saturation transfer for arbitrary moving orders

For a sequence of finite rate-one Poissonized normal kernels \(K_n\) with stationary probabilities \(\pi_n\), set
\[
 L_n=\log(1/\pi_{n,*})\to\infty.
\]
The no-jump lower bound implies that no worst-start \(L^2\) cutoff can occur earlier than \(\frac12 L_n(1-o(1))\). Consider the saturation hypothesis that for every fixed \(\delta>0\),
\[
 d_{2,n}((1+\delta)L_n/2)\to0. \tag{7}
\]
For any sequence \(p_n\in[2,\infty]\), let \(\alpha_n=1-1/p_n\in[1/2,1]\).

**Corollary 2.** Under (7), for every fixed \(\delta\in(0,1)\),
\[
 d_{p_n,n}((1+\delta)\alpha_n L_n)\to0,
 \qquad
 d_{p_n,n}((1-\delta)\alpha_n L_n)\to\infty.
 \tag{8}
\]
Thus there is a cutoff at \(\alpha_nL_n\), including for every fixed real order \(p\ge2\), and simultaneous along all moving orders \(p_n\in[2,\infty]\).

Further, suppose the upper \(L^2\) convergence is known on a window \(w_n>0\), \(w_n=o(L_n)\), in the form
\[
 \lim_{c\to+\infty}\limsup_{n\to\infty}
 d_{2,n}(L_n/2+c w_n)=0 .
 \tag{9}
\]
Then \(W_n=\max\{1,w_n\}=o(L_n)\) is an \(L^{p_n}\) cutoff window uniformly over the orders:
\[
 \lim_{c\to+\infty}\limsup_n
 d_{p_n,n}(\alpha_nL_n+cW_n)=0,\qquad
 \lim_{c\to+\infty}\liminf_n
 d_{p_n,n}(\alpha_nL_n-cW_n)=\infty.
 \tag{10}
\]
This is a sufficient window, not a claim of optimality.

Indeed, for (8) apply (1) at \(t=(1+\delta)L_n/2\) for the upper bound; its exponent \(2\alpha_n\) lies in \([1,2]\). For the lower bound (2) gives at least \(\exp(\delta\alpha_nL_n)-1\), which diverges uniformly. For (10), \(t=L_n/2+cW_n/(2\alpha_n)\ge L_n/2+(c/2)w_n\); Markov contraction makes \(d_{2,n}\) nonincreasing in time, so (9) supplies a vanishing upper bound through (1), uniformly in \(p_n\). The lower bound at the earlier time is at least \(e^{cW_n}-1\ge e^c-1\). The earlier time is eventually nonnegative for each fixed \(c\), since \(W_n=o(L_n)\) and \(\alpha_n\ge1/2\). The use of \(W_n\ge1\) ensures the lower implication even for a proposed upper window shrinking below a unit of Poissonized time.

This corollary identifies the cutoff curve throughout a class characterized by saturation of the universal \(L^2\) no-jump lower scale. It does not say that all normal kernels saturate that scale; many do not.

As a simple genuinely nonreversible example of its applicability, on the cyclic group of order \(n\ge3\) take \(K_n=(1-\eta_n)\Pi+\eta_n R_n\), where \(R_n\) is the directed cyclic shift and \(\eta_n=1/\log n\) for \(n\ge3\). It is irreducible and normal, but \(R_n\ne R_n^*\) so it is nonreversible. On the mean-zero space \(\operatorname{Re}(I-K_n^*)\ge(1-\eta_n)I\); hence \(d_{2,n}(t)\le\sqrt{n-1}\,e^{-(1-\eta_n)t}\), yielding (9) with \(w_n=1\). This example is illustrative only; the transfer is not restricted to group kernels.

## 4. A prior benchmark: Poissonized random transpositions

Let \(K_n\) be the random-transposition kernel on the symmetric group \(S_n\) that independently chooses two uniformly random positions in \([n]\) and swaps them. Thus the identity move has probability \(1/n\), and each specified unordered transposition has probability \(2/n^2\). We Poissonize the *steps* at rate one, exactly as in §1. The invariant measure is uniform, so \(L_n=\log(n!)=n\log n-n+O(\log n)\). The kernel is reversible.

The directly verified Proposition 4.6 of L. Saloff-Coste and J. Zúñiga, *Refined estimates for some basic random walks on the symmetric and alternating groups*, ALEA 4 (2008), 359–392, https://alea.math.cnrs.fr/articles/v4/04-17.pdf, gives the continuous-time \(L^2\) estimate
\[
 d_{2,n}((n/2)(\log n+c))\le e^{-(c-2)}
 \qquad(n\ge10,\ c\ge2).
 \tag{11}
\]
This is explicitly proved for the Poissonized kernel; it is not inferred from the discrete-time cutoff. The source's \(\chi\)-square distance is precisely our \(d_{2,n}\), since all starts are equivalent by group translation.

Applying (1) to (11), for any \(2\le p\le\infty\) and \(\alpha=1-1/p\),
\[
 d_{p,n}(\alpha n(\log n+c))
 \le e^{-2\alpha(c-2)}
 \qquad(c\ge2,\ n\ge10).
 \tag{12}
\]
On the other side, (2) gives
\[
 d_{p,n}(u)\ge e^{-u}(n!)^\alpha-(n!)^{-1/p}.
 \tag{13}
\]
A slightly sharper pointwise lower bound follows by retaining all trajectories with no *nonidentity* move: their probability is \(e^{-(1-1/n)u}\), but (13) already suffices. In particular for \(u=\alpha n\log n-c n\),
\[
 d_{p,n}(u)\ge \exp((c-\alpha)n+O(\log n))-1,
\]
where the remainder is uniform for \(\alpha\in[1/2,1]\) by Stirling's formula. For every fixed \(c>1\) this diverges uniformly over \(p\), and (12) gives an upper bound tending to zero when the positive multiple of \(n\) after the center tends to infinity.

The general transfer supplies the following benchmark consequence, not a first fixed-order cutoff result (see the sharper recent antecedent below).

**Corollary 3.** For rate-one Poissonized random transpositions, for every fixed order \(p\in[2,\infty]\) and more generally every sequence \(p_n\in[2,\infty]\), the cutoff center
\[
 \boxed{\ t_{n,p_n}=(1-1/p_n)n\log n\ }
\]
has an \(O(n)\) cutoff window in worst-start \(L^{p_n}\) distance. For fixed \(p\) the usual equivalent statement is that \(T_{n,p}(\varepsilon)/(n\log n)\to1-1/p\) for every fixed \(\varepsilon>0\), where \(T_{n,p}(\varepsilon)=\inf\{u:d_{p,n}(u)\le\varepsilon\}\). For continuous time one may alternatively center at \((1-1/p_n)\log(n!)\), since these centers differ by \(O(n)\) uniformly in \(p_n\). No exact optimal window or limiting cutoff profile is asserted.

For fixed \(1\le p\le2\), the same older source's total-variation and \(L^2\) cutoff bounds yield the ordinary center \((n/2)\log n\), by the norm inequalities \(d_1\le d_p\le d_2\) on the probability space. This latter rate is classical and is not a novel consequence here. In the range \(p>2\), the Poisson no-move obstruction alone already precludes a continuous-time center of \((n/2)\log n\).

## 5. Antecedents and precise scope

Lluis Eriksson, *Sharp extremal mixing profiles for continuous-time random transpositions*, AIRR ARR-2026-0YCREE26ZG989BM6, 26 December 2026, actual v1 PDF https://airr.science/papers/ARR-2026-0YCREE26ZG989BM6/ARR-2026-0YCREE26ZG989BM6-v1.pdf, Theorem 1.1 and profile equation (3), already establishes a considerably sharper fixed-order \(p>2\) Rényi-moment profile at a refined center with bounded window, for the uniform transposition rate example. Our Section 4 is a benchmark application of the general normal-kernel transfer rather than a first proof of the transposition cutoff. The much coarser \(O(n)\) window is presented only as what the general uniform-in-order estimate directly supplies. Separate current AIRR work ARR-2026-0GH3JS95QS9QGTGZ treats discrete-time finite-order transposition profiles; no discrete theorem is claimed here.

Guan-Yu Chen's 2006 Cornell doctoral thesis, *The Cutoff Phenomenon for Finite Markov Chains*, Example 2.10 (printed p90), direct institutional PDF https://ecommons.cornell.edu/server/api/core/bitstreams/5daec471-4f51-49af-ad14-254ee4af2837/content#page=99, establishes the lower bound
\[
 \liminf_n T^c_p(K_n,\varepsilon)/(n\log n)\ge(p-1)/p
\]
for continuous-time random transpositions and proves cutoff existence. Its subsequent Theorem 2.10 handles a different general regime, where the discrete mixing time is small compared to \(\log(1/\pi_*)\). Proposition 4.6 of Saloff-Coste–Zúñiga (2008) supplies a sharp continuous-time \(L^2\) upper bound after that thesis; applying the interpolation transfer above matches the thesis's lower constant at \(p\ge2\).

The article G.-Y. Chen and L. Saloff-Coste, *The Cutoff Phenomenon for Ergodic Markov Processes*, EJP 13 (2008), 26–78, DOI https://doi.org/10.1214/EJP.v13-474, actual PDF https://emis.de/ft/42532, Example 3.5 explicitly leaves the random-transposition \(L^p\) cutoff time for \(2<p<\infty\) unspecified in its discrete-time setting. Theorems 5.3–5.4 give the reversible maximum-\(L^\infty\) doubling relation and cutoff existence comparisons. Their Proposition 5.1 and the transitive counterpart Proposition 5.8 give general integer-multiplier comparisons of mixing times; the exact fractional multiplier in (1) follows from continuous-time normality. The discussion following Theorem 5.11 explicitly asks whether a max-\(L^2\) cutoff implies a max-\(L^\infty\) cutoff in the normal transitive setting. Corollary 2 supplies that implication for the saturated no-jump regime, even without transitivity, not in general. We do not claim a solution of the discrete-time transposition question. Indeed the lower bound used here relies on the exponential probability of no Poissonized steps, which is not the probability of all identity steps in the discrete shuffle. The continuous and discrete problems must not be conflated.

R. Montenegro and P. Tetali, *Mathematical Aspects of Mixing Times in Markov Chains*, Foundations and Trends in Theoretical Computer Science 1 (2006), 237–354, https://tetali.math.gatech.edu/PUBLIS/survey.pdf, §4.3, Theorem 4.16 and the proof of Theorem 4.13, provide the classical reversible Stein-interpolation argument. Our reversible formula (1) follows by composition from that argument. The finite normal nonreversible version uses commuting Hermitian/skew-Hermitian decomposition, and the saturation corollary combines it with the well-known no-jump lower bound. We neither claim a new general complex interpolation principle nor a new proof of the random-transposition \(L^2\) cutoff.

The result concerns rate-one Poissonization; changing the rate rescales times. It does not assert a general cutoff time for arbitrary nonsaturating normal chains, a nonnormal-chain transfer, a discrete-time random-transposition cutoff for \(p>2\), or a sharp constant-window profile. The distinct content is the full moving-order normal saturation formulation and the restricted affirmative implication for the older normal-chain cutoff question, with the classical reversible interpolation, no-jump lower-bound mechanisms and the substantially sharper recent transposition benchmark credited explicitly.
