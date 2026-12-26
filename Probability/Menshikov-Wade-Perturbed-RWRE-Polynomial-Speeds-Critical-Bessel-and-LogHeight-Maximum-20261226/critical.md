# The critical null-recurrent boundary of the weakly perturbed RWRE: exact logarithmic position and maximum limit

**Review status:** Independent internal mathematical audits passed. Original frozen source SHA256 `98ef497adf6a7c5de2c3249ab83c43486b19deb150c17040130bc7fe490255af`. No external peer review or settled priority. 

Independently internally audited companion, same Menshikov–Wade source program, no separate named-problem count. Parent exact proof 17154B SHA80a6301b9bd8a93db10e3161c4ec9cc9188fac9a9ae485013159e12b36a61257 establishes quenched recurrence classification and all diffusive/strong-speed predictions in math/0608697 §2.3, but at α=1, κ=4μ=1 gives only collapse, upper scale and maximal log exponent. Here we identify the actual critical marginal and maximum law. Source's Eq(12)–(13) reflected at0 with holding probability p0=q0=1/2 and bounded iid perturbations. Further references: classical birth-death renewal, Karamata Abelian/Tauberian and Alexander2011 deterministic Bessel-like walks; priority provisional, not an assertion that this scaling law for deterministic critical Bessel-like models is new. The environment-specific conclusion follows from only asymptotic scale and speed measure, not a pointwise deterministic drift asymptotic. Parent exact source prior checked. No external edit.

## Theorem

At α=1, μ=1/4, for almost every environment and under the quenched law starting at zero,
\[
 \frac{\log(1+X_t)}{\log t}\Rightarrow {\rm Uniform}[0,1/2],
 \qquad
 \Pr_\omega\!\left(\frac{\max_{j\le t}X_j}{\sqrt{t/\log t}}\le x\right)
 \longrightarrow \exp(-2/x^2)\quad(x>0).
\]
The second is a Fréchet law of shape 2 with explicit scale, universal across admissible environment distributions (at this mean). Moreover the return probability
\[
 p_t(0,0)\sim\frac{2A_\omega}{\log t},
 \quad A_\omega=\lim_{n\to\infty}\frac{e^{V_n}}n\in(0,\infty),
\]
in the source p0=q0=1/2 convention. The number of completed successive returns to0 up to t, counting a holding step as a one-step return, is asymptotic in quenched probability to \(2A_\omega t/\log t\). The random constant cancels in the maximum law. These statements also hold for any fixed start after its initial finitely long first passage to0 (proof below). No claim about α=1/2 symmetric random potential or multi-time logarithmic position process.

## 1. Inputs and notation from parent

Fix an environment in the almost-sure event of parent. V_n=Σ log(p_j/q_j), A=e^{lim(V_n−log n)}>0. Reversible weights \(w_n=e^{-V_n}/q_n\) satisfy w_0=1/q_0=2, \(w_n\sim c_w/n\) with \(c_w=2/A\). Conductance across n,n+1 is e^-V_n. Chain irreducible, null recurrent. Its expected hitting function F(n)=E_0 T_n∼n² log n, increasing with \(\mathcal LF=1\). In particular \(\Pr_0(\max_{j\le t}X_j>\sqrt t)\to0\) by the parent submartingale inequality. The scale sum \(S(n)=\sum_{j=0}^{n-1}e^{V_j}\sim A n²/2\). For 1≤i≤R, gambler's ruin gives \(\Pr_i(T_R<T_0)=S(i)/S(R)\); this follows directly by solving the homogeneous nearest-neighbor difference equation with endpoints 0 and1. In this companion all probabilities and expectations are quenched.

## 2. Near-start hitting bound

For each fixed 0<a<b<1/2, put R=⌈t^b⌉. Uniformly over n≤t^a, \(\Pr_n(T_R<T_0)\le C t^{2(a-b)}\) for large t using S. Also \(\mathbf E_n(T_R\wedge T_0)\le E_n T_R=F(R)-F(n)\le F(R)\le C R²\log R\), where equality of expected hitting differences follows from the increasing sequence of hits and strong Markov in parent Eq(1), and the finite interval expectation. Markov inequality then gives, for all n≤t^a,
\[
 \Pr_n(T_0>t/2)\le \Pr_n(T_R<T_0)+\Pr_n(T_R\wedge T_0>t/2)
 \le C t^{2(a-b)}+C t^{2b-1}\log t.
\]
This is polynomially small, in particular o(1/log t). For n=0 the bound trivial with T_0=0. It will control errors uniformly over the subdiffusive positions.

## 3. Return probabilities: handling negative spectrum in discrete time

Let \(h_t=p_t(0,0)\). Reversibility gives the spectral representation \(h_t=\int_{-1}^1 \lambda^t\,d\nu(\lambda)\) for a probability measure ν on [-1,1] (P is self-adjoint contraction on ℓ²(w), normalized test vector 1_{0}/√w_0). Its positive-spectrum contribution \(h_t^+=\int_{[0,1]}\lambda^t\,d\nu\) is nonincreasing in integer t≥1. We show
\[
 |h_t-h_t^+|=O((t+1)^{-1}). \tag{3}
\]
Let τ be the strictly positive first return time to zero from zero. It is finite a.s. by recurrence; with probability p_0 the first step is a hold, τ=1, otherwise τ is even because all nonzero-site jumps are ±1, with no holds before return. Write \(\Phi(z)=E_0 z^\tau\). For |z|<1 the return renewal equation gives \(H(z)=\sum_{t\ge0}h_t z^t=1/(1-\Phi(z))\); the spectral expression also gives \(H(z)=\int(1-z\lambda)^{-1}d\nu\). Dominated convergence as real z↓−1 gives \(\Phi(z)\to q_0-p_0=0\) in source convention (more generally limit q0−p0<1 if p0>0), hence H(z) remains bounded. For z∈(−1,0) integrand nonnegative; on λ<0 monotone convergence yields \(\int_{\lambda<0}(1+\lambda)^{-1}d\nu<\infty\). In particular no mass at −1. With x=|\lambda|<1, \(x^t(1-x)\le1/(t+1)\), proved by maximizing the elementary function (also t=0 trivial). Therefore (3) follows. This avoids an unjustified monotonicity assertion for the original nonlazy discrete transition kernel.

## 4. Sharp return asymptotic and logarithmic marginal

Reversibility and convolution give
\[
 h_{2t}=w_0\sum_{n\ge0} p_t(0,n)^2/w_n.
\]
By Cauchy–Schwarz applied to n≤√t and parent collapse,
\[
 h_{2t}\ge
 w_0\frac{\Pr_0(X_t\le\sqrt t)^2}{\sum_{n\le\sqrt t} w_n}
 \sim\frac{2w_0}{c_w\log t}
 \quad\text{as a lower bound}.
\]
Precisely liminf log t h_{2t}≥2w0/c_w; w_n∼c_w/n implies partial sum c_w log R. By (3) and monotonicity of h_t^+, the same lower liminf holds for all integers t (for odd t compare to t+1 even and subtract O(1/t); log t and log(t/2) equivalent).

For upper bound fix 0<a<1/2. By strong Markov at T0 from n≤t^a,
\[
 p_t(n,0)=E_n[h_{t-T_0};\,T_0\le t]
 \ge \Pr_n(T_0\le t/2)(h_t-O(1/t)).
\]
Indeed on T0≤t/2 the monotone positive-spectrum component at t−T0 is ≥h_t^+, and both negative components have magnitude O(1/t) by (3). Using §2 probability 1−o(1) uniformly, and total mass via reversibility,
\[
 1=\sum_{n\ge0}\frac{w_n}{w_0}p_t(n,0)
 \ge (1-o(1))(h_t-O(1/t))\,w_0^{-1}\sum_{n\le t^a}w_n.
\]
Since last sum ∼c_w a log t, this yields limsup log t h_t≤w0/(c_w a). Send a↑1/2. Combining both bounds gives
\[
 h_t\sim\frac{2w_0}{c_w\log t}=\frac{2A}{\log t}. \tag{4}
\]
The last equality uses w0=2, c_w=2/A.

We can now sharpen the strong-Markov equation uniformly over n≤t^a: for T0≤t/2, h_{t-T0}/h_t→1 uniformly because (4) holds for all sufficiently large integer k and log k/log t→1 uniformly k∈[t/2,t]. The complementary contribution is at most the polynomial error in §2, which is o(h_t). Therefore \(p_t(n,0)\sim h_t\) uniformly for n≤t^a. Reversibility gives
\[
 \Pr_0(X_t\le t^a)=w_0^{-1}\sum_{n\le t^a}w_n p_t(n,0)\to2a,\qquad 0<a<1/2.
\]
The same holds if t^a replaced by floor(t^a−1), since the lost boundary term is negligible relative logarithm. Monotonicity squeezes the CDF at endpoints by a↓0 or a↑1/2 and gives 0 below zero,1 above half. Thus log(1+X_t)/log t ⇒ Uniform[0,1/2].

## 5. Renewal count and maximum

Successive returns to0 produce iid pairs \((\tau_i,K_i)\), duration and maximum height during each entire excursion, including zero-hold excursion of length1 and height0. Independence follows by strong Markov at successive return times. Within each pair dependence is allowed. Let \(N(t)=\max\{m:\sum_{i=1}^m\tau_i\le t\}\).

Set \(c_h=2w_0/c_w=2A\). From (4) and standard Abelian theorem for positive slowly varying sequences,
\[
 H(z)\sim\frac{c_h}{(1-z)\log(1/(1-z))},\quad z\uparrow1.
\]
The renewal identity thus yields
\[
 \sum_{j\ge0}\Pr(\tau>j)z^j=\frac{1-\Phi(z)}{1-z}
 \sim c_h^{-1}\log(1/(1-z)).
\]
Karamata's power-series Tauberian theorem for nonnegative coefficients (regular variation index0) gives \(\sum_{j\le t}\Pr(\tau>j)\sim c_h^{-1}\log t\). This directly gives \(E(\tau\wedge t)\sim c_h^{-1}\log t\); integer endpoint differences bounded by one. It also gives \(t\Pr(\tau>t)=o(\log t)\) since monotonicity of tail bounds (t/2) P(τ>t) by difference of truncated sums at t and t/2, which is o(log t).

For clarity derive the needed weak law without invoking a renewal limit theorem. For fixed a>0, m_t=floor(a t/log t), iid durations truncated at t have scaled total mean \((m_t/t)E(\tau\wedge t)\to a/c_h\). Their second moments satisfy \(E[(\tau\wedge t)^2]=o(t\log t)\): split the tail-integral/sum formula for the second moment at δt, part below at most (2δt+O(1)) times truncated mean O(log t), part above at most (2t+O(1)) times the difference of truncated means t versus δt =o(log t) for fixed δ>0. Send δ↓0. Thus variance of scaled sum is o(1), and Chebyshev yields convergence in probability to a/c_h. The probability some of these m_t durations exceeds t is ≤m_t P(τ>t)=o(1). Hence the untruncated sum has the same weak law. Inverting at a=(1±ε)c_h shows
\[
 N(t)/(t/\log t)\longrightarrow c_h=2A
\]
in probability.

An excursion reaches height n≥1 iff its initial step goes to1 and it hits n before zero, so
\[
 \Pr(K_i\ge n)=q_0/S(n)\sim\frac{2q_0}{A n^2}.
\]
For \(n_t\) any integer threshold with \(n_t/\sqrt{t/\log t}\to x>0\), and \(m_t=\lfloor a t/\log t\rfloor\), independence between complete excursion pairs implies
\[
 \Pr(\max_{1\le i\le m_t}K_i<n_t)
 =(1-\Pr(K_1\ge n_t))^{m_t}
 \longrightarrow\exp[-2q_0 a/(A x²)].
\]
The maximum up to calendar t lies between the maxima over first N(t) and first N(t)+1 excursions (the last incomplete excursion never exceeds its full maximum). On the event \(m_t^-\le N(t)\le m_t^+\) with \(m_t^\pm=\lfloor(1\pm\epsilon)c_h t/\log t\rfloor\), compare with deterministic first \(m_t^-\) and \(m_t^++1\) maxima. The event complement has probability o(1); no independence between N(t) and heights is asserted. Using the deterministic maximum limits and sending ε→0 gives exp[-2q0 c_h/(A x²)]. Since \(c_h=2 w0/c_w=A/q0\) (using c_w=2/A and w0=1/q0), the exponent equals −2/x², even if a different fixed positive holding probability at zero were used. Integer rounding of event ≤ x threshold is immaterial to the limit. This proves exact quenched maximum law.

For any fixed initial position the chain hits zero in finite time a.s. by null recurrence. The initial path maximum up to that hit is finite a.s. and divided by √(t/log t) tends0. On any fixed bounded set of possible initial return times h, the remaining path has law from zero at t−h by strong Markov, and all asymptotic laws just proved have same limits as t varies by bounded h. Restrict to H0≤K, pass t→∞, then K→∞. This gives the same one-time logarithmic marginal, maximum law, and return count for arbitrary fixed start. Return kernel asymptotic in (4) refers specifically p_t(0,0) as stated.

## Scope

This resolves the particularly subtle α=1, μ=1/4 null-recurrent boundary's actual distributional scale, beyond parent diffusive collapse and a.s. logarithmic maximal speed. It also supplies exact critical renewal constants. We do not claim a functional Fréchet process in time, multitime logarithmic height law, or quenched scaling at symmetric α=1/2. Same primary conjecture program and prior scope.
