# Two correction terms for killed-spine time survival in separable permutations

**Theorem.** Use the model and normalized positive harmonic function of [3663](https://github.com/blakestone-x/math/blob/1663e00d97c98e249d7fbecdbab3ed4abc43ecf1/Derangement-limits/separable-exact-derangement-prefactor-3663/spine.md) and its [second-order exterior profile](https://github.com/blakestone-x/math/blob/ffa0d2c5a357b7894ddee42f6d7be6216094bb17/Derangement-limits/separable-second-order-matching-3692/theorem.md). Let \(\mu\) be any initial distribution with \(\mu\{|x|>r\}\le C_\mu r^{-1/2}\) for \(r\ge1\); this includes any fixed start and the negative-root first jump. Let \(S_H=\Pr_\mu(\text{alive at time }H)\), \(v_\mu=\mathbb E_\mu V(X_0)>0\), \(a=\sqrt{1-\rho^2}\), and let \(c,d,B\) be the occupation constants of 3692, with \(d=-\pi-4\log2\). Then
\[
S_H=\frac{v_\mu}{4(\log H)^2}
\left[
1-\frac{d\log\log H+d\log 2+B/c+2\log a+\gamma_{\rm E}}{\log H}
+o\!\left(\frac1{\log H}\right)
\right].
\]
Here \(\gamma_{\rm E}\) is Euler's constant. The law of \(X_H/H^2\) conditional on survival tends to the symmetric stable law with characteristic function \(e^{-a\sqrt{|t|}}\). In particular this is a time result for the **infinite** killed spine; it does not assert this second term for finite uniform permutations or evaluate \(B\) or \(C_{\rm sep}\) numerically.

## Exact inputs and survival bounds

The integer jump distribution \(\nu\) has \(\widehat\nu(t)=1-a\sqrt{|t|}+O(|t|)\) near 0, is aperiodic, and has \(\nu(j)\ll(1+|j|)^{-3/2}\); see the Fourier computation in [3679](https://github.com/blakestone-x/math/blob/bb7ec26adeecbef0c54d071e214c655bad462c2f/Derangement-limits/separable-prefactor-effective-enclosure-3679/theorem.md). Its values at 0 and ±1 are positive; Fourier inversion gives
\[
\sup_z\nu^{*m}(z)\le C(m+1)^{-2}.
\]
Indeed near 0 bound the modulus by \(e^{-a\sqrt{|t|}/2}\); on a compact set excluding that neighborhood it is uniformly below one. Also, for every \(u\ge1\),
\[
\Pr\!\left(\left|\sum_{i=1}^m J_i\right|\ge u\right)\le C m/\sqrt u.
\]
This follows from a union bound for jumps larger than \(u\), then Markov's inequality on the truncated absolute jump sum, since \(\mathbb E[|J|;|J|\le u]=O(\sqrt u)\). The constants above are fixed, independent of \(u,m\).

The initial tail gives \(\mathbb E_\mu L(X_0)^2<\infty\), where \(L(x)=\log(2+|x|)\). Hence 3663 gives \(S_H\sim v_\mu/[4(\log H)^2]\). Throughout, therefore, \(S_m\le C_\mu/[\log(2+m)]^2\) and \(S_H\ge c_\mu/[\log(2+H)]^2\), adjusting constants for small times. We use disjoint increments drawn under the unrestricted walk, together with the independent Bernoulli coin at each step with acceptance \(P\) at the current state; this realizes the substochastic kernel. Future raw jumps are independent of all previous steps and coins.

## Exponential logarithmic tails under survival

Set \(Y_H=L(X_H)-2\log H\) on the survival event. There are constants \(C_\mu,c_0>0\) with
\[
\Pr_\mu(|Y_H|>u\mid\text{alive at }H)\le C_\mu e^{-c_0 u}\qquad(u\ge0,\ H\ge2).
\]

For the lower tail condition on survival and the state at \(m=\lfloor H/2\rfloor\). Discard killing in the remaining steps and use the heat-kernel supremum. The event \(L(X_H)<2\log H-u\) restricts the lattice endpoint to \(|X_H|<H^2e^{-u}-2\). It is empty when \(H^2e^{-u}\le2\); otherwise the interval has at most \(C H^2e^{-u}\) lattice sites. The unconditional probability with survival is at most \(C S_m e^{-u}\); dividing by \(S_H\) proves the lower tail.

For the upper tail write \(R=H^2e^u-2\ge H^2e^u/2\). If \(|X_H|\ge R\), either \(|X_0|\ge R/2\) or a raw block increment of the chronological blocks \((m_{j+1},m_j]\), \(m_j=\lfloor H2^{-j}\rfloor\), exceeds \(R2^{-j-2}\) in modulus. The thresholds sum to \(R/2\), and the final nonempty block has threshold at least a constant times \(H\). On survival the process is alive at each block start, so raw-jump independence bounds the probability with survival by
\[
C_\mu R^{-1/2}+\frac{CH}{\sqrt R}\sum_{j:m_j>0}2^{-j/2}S_{m_{j+1}}.
\]
For \(j\le\tfrac12\log_2 H-O(1)\) the survival factor is \(O_\mu((\log H)^{-2})\). The remaining geometric sum is \(O(H^{-1/4})\) using \(S_m\le1\). Division by \(S_H\) yields the bound \(C_\mu e^{-u/2}\) (the first term is smaller since \(R^{-1/2}=O(H^{-1}e^{-u/2})\)). This argument does not estimate survival-conditioned increments individually and never assumes that they are independent.

## Endpoint limit and its logarithmic mean

Fix \(0<\epsilon<1\) and put \(m=\lfloor\epsilon H\rfloor\). Under the conditional law given survival at time \(m\), the raw future displacement is independent of \(X_m\). By the characteristic-function expansion, that raw displacement divided by \(H^2\) tends to a law with characteristic function \(e^{-(1-\epsilon)a\sqrt{|t|}}\). The total variation change on this space upon imposing survival to \(H\) is at most \(1-S_H/S_m=o(1)\), by 3663. Moreover \(X_m/m^2\) under survival at \(m\) is uniformly tight by the preceding upper logarithmic tail. Thus \(X_m/H^2=(m/H)^2(X_m/m^2)\) can be dropped after \(\epsilon\downarrow0\); explicitly its effect on a bounded Lipschitz test is at most twice its uniform bound on a large-tail event plus the Lipschitz constant times \(\epsilon^2\) times a fixed quantile of \(|X_m|/m^2\). This proves \(X_H/H^2\Rightarrow Z\) under survival. The limiting law has no atom at zero. The two logarithmic tails prove uniform integrability, so convergence on every compact positive range of \(|Z|\) and truncation give
\[
\mathbb E_\mu[Y_H\mid\text{alive at }H]\longrightarrow \mathbb E\log |Z|.
\]

For evaluation let \(C\) be a standard symmetric Cauchy variable and \(G\) independent of it, with gamma density \(g^{-1/2}e^{-g}/\sqrt\pi\) on \(g>0\). Then \(\mathbb E\exp[-t\,a^2/(4G)]=e^{-a\sqrt t}\) for \(t\ge0\), by the elementary Gaussian integral \(\int_0^\infty x^{-1/2}e^{-x-\delta^2/(4x)}dx=\sqrt\pi e^{-\delta}\). Therefore \(Z\) has the law of \(a^2 C/(4G)\). The Cauchy magnitude is invariant in law under reciprocation and has integrable logarithm, giving mean zero for this logarithm. Gamma differentiation and duplication yield \(\mathbb E\log G=\psi(1/2)=-\gamma_{\rm E}-2\log2\), so \(\mathbb E\log |Z|=2\log a+\gamma_{\rm E}\).

## Harmonic identity gives both corrections

Write \(\ell=2\log H\) and \(m_*=2\log a+\gamma_{\rm E}\). The 3692 exterior estimate extends with a larger constant to all sites by finiteness there, in the form
\[
V(x)=L(x)^2+2dL(x)\log L(x)+(2B/c)L(x)+O(1+(\log L(x))^2).
\]
The logarithmic tails give under survival uniformly bounded absolute moments of \(Y_H\) of each fixed order. In particular
\(\mathbb E L^2=\ell^2+2\ell(m_*+o(1))+O(1)\),
\(\mathbb E[L\log L]=\ell\log\ell+O(\log\ell)\), by the mean value theorem on \(L\ge\log 2\), and
\(\mathbb E[(\log L)^2]=O(1+(\log\ell)^2)\).
Therefore
\[
\mathbb E[V(X_H)\mid\text{alive at }H]
 =\ell^2+2d\ell\log\ell+(2B/c+2m_*)\ell+o(\ell).
\]
Finite-step harmonicity and nonnegative summation give \(v_\mu=S_H\,\mathbb E[V(X_H)\mid\text{alive at }H]\) exactly. Inverting, with square of the relative correction \(o(1/\log H)\), proves the claimed expansion. This is independent of first-exit overshoot estimates and leaves the finite-tree terminal transfer open at the accuracy of these two terms.

Attribution: Davis's critical Schröder model is credited in 3663. Fourier decay, harmonicity, the first-order time law and the second-order exterior coefficients are dependencies, not repeated discoveries. The step here is the survival-conditioned stable endpoint limit with uniform integrability and its conversion to the two exact time coefficients. No external review or priority assertion.
